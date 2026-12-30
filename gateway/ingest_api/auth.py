# Copyright © 2026 Isaiah Dallas Jefferson, Jr. AgentShroud™. All rights reserved.
from __future__ import annotations

# AgentShroud™ is a trademark of Isaiah Dallas Jefferson, Jr. (USPTO Serial No. 99728633)
# Patent Pending — U.S. Provisional Application No. 64/018,744
# Unauthorized reproduction, distribution, or use of the AgentShroud name or brand is strictly prohibited.
"""Authentication and rate limiting for AgentShroud Gateway

Implements Bearer token authentication with constant-time comparison
and simple token-bucket rate limiting.
"""


import hmac
import logging
import time
from collections import defaultdict
from typing import Any, Callable, Optional

from fastapi import HTTPException, Request, status
from fastapi.security import HTTPBearer

from .config import GatewayConfig

logger = logging.getLogger("agentshroud.gateway.auth")

security = HTTPBearer()


class RateLimiter:
    """Simple token-bucket rate limiter

    Limits requests per client IP to prevent runaway automation.
    Since gateway binds to 127.0.0.1, this is primarily a safety net.
    """

    def __init__(self, max_requests: int = 100, window_seconds: int = 60):
        """
        Args:
            max_requests: Maximum requests allowed in the time window
            window_seconds: Time window in seconds
        """
        self.max_requests = max_requests
        self.window_seconds = window_seconds
        self.requests: dict[str, list[float]] = defaultdict(list)

    def check(self, client_id: str) -> bool:
        """Check if client is within rate limit

        Args:
            client_id: Usually client IP address

        Returns:
            True if request allowed, False if rate limited
        """
        now = time.time()
        cutoff = now - self.window_seconds

        # Clean old requests
        self.requests[client_id] = [
            req_time for req_time in self.requests[client_id] if req_time > cutoff
        ]

        # Check limit
        if len(self.requests[client_id]) >= self.max_requests:
            return False

        # Record this request
        self.requests[client_id].append(now)
        return True


# Global rate limiter instance
rate_limiter = RateLimiter(max_requests=100, window_seconds=60)


# SCRUM-869 (SEC-001): two principals, two credentials.
#   owner — gateway_password (GatewayConfig.auth_token). Never mounted into an
#           agent container. Accepted on every authenticated route.
#   agent — gateway_agent_token (GatewayConfig.agent_token). Mounted into the
#           untrusted agent containers. Accepted ONLY on AGENT_ROUTE_ALLOWLIST;
#           every other route answers 403 (default deny). IEC 62443 FR2.
PRINCIPAL_OWNER = "owner"
PRINCIPAL_AGENT = "agent"
_PRINCIPAL_STATE_ATTR = "agentshroud_principal"

# (HTTP method, FastAPI route template) the agent containers call with a bearer
# token. Evidence (caller -> route):
#   docker/scripts/agentshroud-ssh-exec.sh:184          POST /ssh/exec
#   docker/scripts/agentshroud-ssh-write-file.sh:177    POST /ssh/write_file
#   docker/scripts/mcp-proxy-wrapper.js:140,213         POST /mcp/proxy, /mcp/result
#   docker/scripts/op-wrapper.sh:29,
#   docker/config/hermes/workspace/jira_*.py            POST /credentials/op-proxy
#   docker/bots/hermes/email_helper.sh:93, start.sh:160,
#   docker/config/openclaw/cron/jobs.json (2 jobs)       POST /email/send-owner
# LLM (/v1, /v1beta, /api/v1, /chat), /telegram-api and /slack-api carry no
# gateway bearer check, so they are not listed here.
AGENT_ROUTE_ALLOWLIST: frozenset[tuple[str, str]] = frozenset(
    {
        ("POST", "/ssh/exec"),
        ("POST", "/ssh/write_file"),
        ("POST", "/mcp/proxy"),
        ("POST", "/mcp/result"),
        ("POST", "/credentials/op-proxy"),
        ("POST", "/email/send-owner"),
    }
)


def _digest_eq(presented: str, expected: str) -> bool:
    """Constant-time compare on bytes; empty ``expected`` never matches."""
    if not expected:
        return False
    return hmac.compare_digest(presented.encode("utf-8"), expected.encode("utf-8"))


def resolve_principal(token: str, config: Any) -> Optional[str]:
    """Map a presented bearer token to a principal, or None if it matches neither.

    Both comparisons always run so timing does not reveal which credential
    matched. An agent token equal to the owner token is ignored (owner only):
    the split must never collapse back into one shared secret.
    """
    owner_token = getattr(config, "auth_token", "") or ""
    agent_token = getattr(config, "agent_token", "") or ""
    if agent_token == owner_token:
        agent_token = ""
    is_owner = _digest_eq(token, owner_token)
    is_agent = _digest_eq(token, agent_token)
    if is_owner:
        return PRINCIPAL_OWNER
    if is_agent:
        return PRINCIPAL_AGENT
    return None


def get_principal(request: Any) -> Optional[str]:
    """Principal set by the auth dependency for this request, if any."""
    state = getattr(request, "state", None)
    value = getattr(state, _PRINCIPAL_STATE_ATTR, None) if state is not None else None
    return value if isinstance(value, str) else None


def is_agent_principal(request: Any) -> bool:
    """True when the caller authenticated with the agent credential."""
    return get_principal(request) == PRINCIPAL_AGENT


def _set_principal(request: Any, principal: str) -> None:
    state = getattr(request, "state", None)
    if state is not None:
        setattr(state, _PRINCIPAL_STATE_ATTR, principal)


def agent_route_allowed(request: Any) -> bool:
    """True if (method, route template) of ``request`` is on the agent allowlist.

    Matches the FastAPI route template (``request.scope["route"].path``), not
    the raw URL, so path tricks cannot widen the list. No route -> deny.
    """
    scope = getattr(request, "scope", None)
    route = scope.get("route") if isinstance(scope, dict) else None
    template = getattr(route, "path", None)
    method = str(getattr(request, "method", "") or "").upper()
    if not isinstance(template, str):
        return False
    return (method, template) in AGENT_ROUTE_ALLOWLIST


def verify_token(token: str, expected_token: str) -> bool:
    """Verify token using constant-time comparison

    Uses hmac.compare_digest to prevent timing attacks.

    Args:
        token: Token from Authorization header
        expected_token: Expected token from configuration

    Returns:
        True if tokens match
    """
    return hmac.compare_digest(token, expected_token)


async def get_auth_dependency(config: GatewayConfig) -> Callable:
    """Factory that returns authentication dependency for FastAPI

    This allows us to inject the config into the auth dependency.

    Returns:
        Async function that validates Bearer tokens
    """

    async def auth_check(request: Request) -> None:
        """Verify Bearer token from Authorization header

        Raises:
            HTTPException 401: If token is missing or invalid
            HTTPException 403: If token format is wrong
            HTTPException 429: If rate limit exceeded
        """
        # Check rate limit first
        client_ip = request.client.host if request.client else "unknown"
        if not rate_limiter.check(client_ip):
            logger.warning(f"Rate limit exceeded for {client_ip}")
            raise HTTPException(
                status_code=status.HTTP_429_TOO_MANY_REQUESTS,
                detail="Rate limit exceeded. Try again later.",
                headers={"Retry-After": "60"},
            )

        # Extract Authorization header
        auth_header = request.headers.get("Authorization")
        if not auth_header:
            raise HTTPException(
                status_code=status.HTTP_401_UNAUTHORIZED,
                detail="Authentication required",
                headers={"WWW-Authenticate": "Bearer"},
            )

        # Check Bearer scheme
        parts = auth_header.split()
        if len(parts) != 2 or parts[0].lower() != "bearer":
            raise HTTPException(
                status_code=status.HTTP_401_UNAUTHORIZED,
                detail="Invalid authentication scheme. Expected 'Bearer <token>'",
                headers={"WWW-Authenticate": "Bearer"},
            )

        token = parts[1]

        # Resolve the token to a principal (constant-time comparisons).
        principal = resolve_principal(token, config)
        if principal is None:
            logger.warning(f"Invalid token attempt from {client_ip}")
            raise HTTPException(
                status_code=status.HTTP_401_UNAUTHORIZED,
                detail="Invalid authentication token",
                headers={"WWW-Authenticate": "Bearer"},
            )

        # SCRUM-869: the agent credential is default-deny outside its allowlist.
        if principal == PRINCIPAL_AGENT and not agent_route_allowed(request):
            route = (getattr(request, "scope", {}) or {}).get("route")
            logger.warning(
                "Agent principal denied on %s %s from %s",
                getattr(request, "method", "?"),
                getattr(route, "path", "?"),
                client_ip,
            )
            raise HTTPException(
                status_code=status.HTTP_403_FORBIDDEN,
                detail="Agent credential is not permitted on this route",
            )

        _set_principal(request, principal)
        logger.debug(f"Authenticated request from {client_ip} as {principal}")

    return auth_check


def create_auth_dependency(config: GatewayConfig) -> Callable:
    """Create authentication dependency callable

    This is a synchronous wrapper that creates the async dependency.

    Args:
        config: Gateway configuration containing auth_token

    Returns:
        Callable suitable for FastAPI Depends()
    """

    async def dependency(request: Request) -> None:
        auth_func = await get_auth_dependency(config)
        await auth_func(request)

    return dependency
