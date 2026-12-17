# Copyright © 2026 Isaiah Dallas Jefferson, Jr. AgentShroud™. All rights reserved.
from __future__ import annotations

# AgentShroud™ is a trademark of Isaiah Dallas Jefferson, Jr. (USPTO Serial No. 99728633)
# Patent Pending — U.S. Provisional Application No. 64/018,744
# Unauthorized reproduction, distribution, or use of the AgentShroud name or brand is strictly prohibited.
"""Multi-Agent Router for AgentShroud Gateway

Routes sanitized content to registered bot containers.
Handles graceful degradation when agents are offline.
"""


import json
import logging
import os
from collections.abc import AsyncIterator
from datetime import datetime
from typing import Any
from zoneinfo import ZoneInfo

import httpx

from .config import RouterConfig
from .models import AgentTarget, ForwardRequest

logger = logging.getLogger("agentshroud.gateway.router")


# Docker secrets mount; a module constant so tests can point it at a temp dir.
_SECRETS_DIR = "/run/secrets"


class RouterError(Exception):
    """Raised when no valid routing target found"""

    pass


class ForwardError(Exception):
    """Raised when forwarding to agent fails"""

    pass


class MultiAgentRouter:
    """Routes content to appropriate agent containers

    Routing priority:
    1. Explicit route_to field in request
    2. Metadata tags matching agent tags
    3. Content type matching
    4. Default target from configuration
    """

    def __init__(self, config: RouterConfig):
        """Initialize router

        Args:
            config: Router configuration
        """
        self.config = config
        self.targets: dict[str, AgentTarget] = {}

        # Create default target from RouterConfig (URL computed from default BotConfig)
        self.targets[config.default_target] = AgentTarget(
            name=config.default_target,
            url=config.default_url,
            content_types=["text", "url", "photo", "file"],
            tags=[],
        )

        # Add any additional configured targets
        for name, url in config.targets.items():
            if name not in self.targets:
                self.targets[name] = AgentTarget(name=name, url=url, content_types=[], tags=[])

        logger.info(f"Router initialized with {len(self.targets)} target(s)")

    def register_bots(self, bots: dict) -> None:
        """Populate routing targets from the bots registry.

        Iterates all BotConfig entries and registers each as a named
        AgentTarget so they can be addressed by bot_id in forward requests.
        The default bot's target is already registered in __init__; this
        method adds the remaining bots and updates the default target URL
        to match the BotConfig-computed base_url.

        Args:
            bots: Mapping of bot_id → BotConfig from GatewayConfig.bots.
        """
        for bot_id, bot in bots.items():
            # Read the bot's bearer token from a Docker secret: api_key_secret
            # when set (validated to a bare secret name), else <bot_id>_api_key.
            # Absent or empty → None.
            secret_name = getattr(bot, "api_key_secret", None) or f"{bot_id}_api_key"
            secret_path = os.path.join(_SECRETS_DIR, secret_name)
            api_key: str | None = None
            if os.path.isfile(secret_path):
                with open(secret_path) as _f:
                    api_key = _f.read().strip() or None

            target = AgentTarget(
                name=bot_id,
                url=bot.base_url,
                content_types=["text", "url", "photo", "file"],
                tags=[],
                chat_path=bot.chat_path,
                health_path=bot.health_path,
                api_key=api_key,
                chat_model=getattr(bot, "chat_model", None),
            )
            self.targets[bot_id] = target
            logger.info(
                "Router: registered bot target '%s' → %s (api_key=%s)",
                bot_id,
                bot.base_url,
                "set" if api_key else "absent",
            )

        logger.info("Router: %d bot target(s) registered", len(self.targets))

    async def resolve_target(self, request: ForwardRequest) -> AgentTarget:
        """Determine which agent should receive this content

        Args:
            request: Forward request with routing hints

        Returns:
            AgentTarget to forward to

        Raises:
            RouterError: If no valid target found
        """
        # Priority 1: Explicit route_to
        if request.route_to:
            if request.route_to in self.targets:
                logger.debug(f"Explicit routing to {request.route_to}")
                return self.targets[request.route_to]
            else:
                logger.warning(
                    f"Explicit route_to '{request.route_to}' not found, " "falling back to default"
                )

        # Priority 2: Metadata tags (future enhancement)
        # For now, skip to default

        # Priority 3: Content type matching (future enhancement)
        # For now, skip to default

        # Priority 4: Default target
        default_target = self.targets.get(self.config.default_target)
        if not default_target:
            raise RouterError(f"Default target '{self.config.default_target}' not found")

        logger.debug(f"Routing to default target: {self.config.default_target}")
        return default_target

    def _build_forward_payload(
        self,
        target: AgentTarget,
        sanitized_content: str,
        ledger_id: str,
        metadata: dict[str, Any],
        *,
        stream: bool = False,
    ) -> dict[str, Any]:
        """Build the outbound payload for `target`, shared by the blocking and
        streaming forward paths so both stay in lock-step (same model,
        same date/time injection, same metadata) — only `stream` differs."""
        # OpenAI-compatible endpoints (chat/completions) expect a different payload
        # shape than the gateway's custom format.  The hermes agent exposes such
        # an endpoint; detect by path rather than by name so any future OpenAI-
        # compatible bot benefits automatically.
        if "chat/completions" in target.chat_path:
            # Inject current date/time as a system message so the model can
            # answer time-aware queries ("what time is it?", "what day is it?").
            # Timezone is owner-configurable via GATEWAY_TZ (default: US/Eastern).
            _tz = ZoneInfo(os.environ.get("GATEWAY_TZ", "America/New_York"))
            _now = datetime.now(_tz).strftime("%A, %B %d, %Y at %-I:%M %p %Z")
            # Use a fast model for gateway-routed chat (voice terminal).  Opus takes
            # 30-60 s which is unusable for voice; Haiku responds in 3-8 s.
            # GATEWAY_CHAT_MODEL overrides the default without a code change.
            # A target's own chat_model wins: OpenClaw reads "model" as an agent
            # target ("openclaw/default"), not a provider model id.
            _chat_model = target.chat_model or os.environ.get(
                "GATEWAY_CHAT_MODEL", "claude-haiku-4-5-20251001"
            )
            payload: dict[str, Any] = {
                "model": _chat_model,
                "messages": [
                    {"role": "system", "content": f"The current date and time is {_now}."},
                    {"role": "user", "content": sanitized_content},
                ],
                "metadata": metadata,
            }
            if stream:
                payload["stream"] = True
        else:
            payload = {
                "content": sanitized_content,
                "ledger_id": ledger_id,
                "source": metadata.get("source", "unknown"),
                "content_type": metadata.get("content_type", "text"),
                "metadata": metadata,
            }
        return payload

    async def forward_to_agent(
        self,
        target: AgentTarget,
        sanitized_content: str,
        ledger_id: str,
        metadata: dict[str, Any],
    ) -> dict:
        """Forward sanitized content to agent via HTTP POST

        Args:
            target: Agent target to forward to
            sanitized_content: PII-redacted content
            ledger_id: Ledger entry UUID for tracing
            metadata: Original request metadata

        Returns:
            Agent's response as dict

        Raises:
            ForwardError: If forwarding fails
        """
        payload = self._build_forward_payload(target, sanitized_content, ledger_id, metadata)

        headers: dict[str, str] = {}
        if target.api_key:
            headers["Authorization"] = f"Bearer {target.api_key}"

        logger.info(f"Forwarding to {target.name} at {target.url} (ledger_id={ledger_id})")

        # OpenAI-compatible targets (Hermes/Anthropic) can take 60+ s for
        # long Opus replies.  Use a generous read timeout; keep connect tight.
        _timeout = (
            httpx.Timeout(connect=10.0, read=120.0, write=30.0, pool=10.0)
            if "chat/completions" in target.chat_path
            else httpx.Timeout(30.0)
        )
        try:
            async with httpx.AsyncClient(timeout=_timeout) as client:
                response = await client.post(
                    f"{target.url}{target.chat_path}",
                    json=payload,
                    headers=headers,
                )
                response.raise_for_status()

                logger.info(
                    f"Successfully forwarded to {target.name} " f"(status={response.status_code})"
                )

                data = response.json()

                # For OpenAI-compatible targets, extract the assistant reply string
                # so the rest of the pipeline sees a consistent text value.
                if "chat/completions" in target.chat_path:
                    try:
                        text = data["choices"][0]["message"]["content"]
                    except (KeyError, IndexError, TypeError) as exc:
                        raise ForwardError(
                            f"Malformed OpenAI response from {target.name}: {exc}"
                        ) from exc
                    return text

                return data

        except httpx.ConnectError as e:
            # Agent is offline - this is expected in Phase 2
            logger.warning(
                f"Agent {target.name} offline at {target.url}: {e}. "
                "Content logged but not forwarded."
            )
            raise ForwardError(f"Agent {target.name} offline. Content saved to ledger.") from e

        except httpx.TimeoutException as e:
            logger.error(f"Timeout forwarding to {target.name}: {e}")
            raise ForwardError(f"Timeout contacting agent {target.name}") from e

        except httpx.HTTPStatusError as e:
            logger.error(
                f"HTTP error forwarding to {target.name}: "
                f"{e.response.status_code} - {e.response.text}"
            )
            raise ForwardError(
                f"Agent {target.name} returned error: {e.response.status_code}"
            ) from e

        except ForwardError:
            raise  # preserve specific ForwardError messages (e.g. Malformed OpenAI response)

        except Exception as e:
            logger.error(f"Unexpected error forwarding to {target.name}: {e}")
            raise ForwardError(f"Failed to forward to {target.name}") from e

    async def forward_to_agent_stream(
        self,
        target: AgentTarget,
        sanitized_content: str,
        ledger_id: str,
        metadata: dict[str, Any],
    ) -> AsyncIterator[str]:
        """Stream sanitized content to an OpenAI-compatible agent, yielding text
        deltas as they arrive.

        Only meaningful for `chat/completions`-style targets (Hermes) — the
        gateway's custom bot protocol has no streaming equivalent, so callers
        must not use this for non-OpenAI-compat targets.

        Yields:
            Successive `delta.content` string fragments, in order.

        Raises:
            ForwardError: If the connection fails, the agent returns an error
                status, or a stream line can't be parsed as valid SSE/JSON.
        """
        if "chat/completions" not in target.chat_path:
            raise ForwardError(f"Agent {target.name} has no streaming-compatible chat_path")

        payload = self._build_forward_payload(
            target, sanitized_content, ledger_id, metadata, stream=True
        )
        headers: dict[str, str] = {}
        if target.api_key:
            headers["Authorization"] = f"Bearer {target.api_key}"

        logger.info(f"Streaming to {target.name} at {target.url} (ledger_id={ledger_id})")

        _timeout = httpx.Timeout(connect=10.0, read=120.0, write=30.0, pool=10.0)
        try:
            async with httpx.AsyncClient(timeout=_timeout) as client:
                async with client.stream(
                    "POST",
                    f"{target.url}{target.chat_path}",
                    json=payload,
                    headers=headers,
                ) as response:
                    response.raise_for_status()
                    async for line in response.aiter_lines():
                        if not line or not line.startswith("data:"):
                            continue
                        data_str = line[len("data:") :].strip()
                        if data_str == "[DONE]":
                            return
                        try:
                            chunk = json.loads(data_str)
                        except json.JSONDecodeError as exc:
                            raise ForwardError(
                                f"Malformed SSE chunk from {target.name}: {exc}"
                            ) from exc
                        try:
                            delta = chunk["choices"][0].get("delta", {})
                        except (KeyError, IndexError, TypeError) as exc:
                            # Not every SSE data line an agent emits is a
                            # content delta — Hermes's own internal LLM
                            # failover (credit-balance exhaustion, local-model
                            # unavailability, etc.) can inject non-content
                            # status frames mid-stream.  Treating those as
                            # fatal killed the ENTIRE reply (live 2026-08-07:
                            # "second request no response") even though later
                            # chunks in the same stream carried real content.
                            # Skip the one malformed line and keep streaming.
                            logger.warning(
                                f"Skipping malformed SSE chunk shape from " f"{target.name}: {exc}"
                            )
                            continue
                        content = delta.get("content")
                        if content:
                            yield content

        except httpx.ConnectError as e:
            logger.warning(f"Agent {target.name} offline at {target.url}: {e}.")
            raise ForwardError(f"Agent {target.name} offline. Content saved to ledger.") from e

        except httpx.TimeoutException as e:
            logger.error(f"Timeout streaming from {target.name}: {e}")
            raise ForwardError(f"Timeout contacting agent {target.name}") from e

        except httpx.HTTPStatusError as e:
            logger.error(
                f"HTTP error streaming from {target.name}: "
                f"{e.response.status_code} - {e.response.text}"
            )
            raise ForwardError(
                f"Agent {target.name} returned error: {e.response.status_code}"
            ) from e

        except ForwardError:
            raise

        except Exception as e:
            logger.error(f"Unexpected error streaming from {target.name}: {e}")
            raise ForwardError(f"Failed to stream from {target.name}") from e

    async def health_check(self, target: AgentTarget | None = None) -> dict[str, Any]:
        """Check health of one or all agent targets

        Args:
            target: Specific target to check, or None to check all

        Returns:
            Dictionary with health status
        """
        targets_to_check = [target] if target else list(self.targets.values())
        results = {}

        for t in targets_to_check:
            try:
                async with httpx.AsyncClient(timeout=5.0) as client:
                    from datetime import timezone

                    response = await client.get(f"{t.url}{t.health_path}")
                    t.healthy = response.status_code == 200
                    t.last_health_check = (
                        datetime.now(timezone.utc).isoformat().replace("+00:00", "Z")
                    )

                    results[t.name] = {
                        "healthy": t.healthy,
                        "status_code": response.status_code,
                        "last_check": t.last_health_check,
                    }

            except Exception as e:
                from datetime import timezone

                t.healthy = False
                t.last_health_check = datetime.now(timezone.utc).isoformat().replace("+00:00", "Z")

                results[t.name] = {
                    "healthy": False,
                    "error": type(e).__name__,
                    "last_check": t.last_health_check,
                }

        return results

    def list_targets(self) -> list[AgentTarget]:
        """Return all configured agent targets

        Returns:
            List of AgentTarget objects
        """
        return list(self.targets.values())
