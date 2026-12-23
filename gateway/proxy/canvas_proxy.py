# Copyright © 2026 Isaiah Dallas Jefferson, Jr. AgentShroud™. All rights reserved.
# AgentShroud™ is a trademark of Isaiah Dallas Jefferson, Jr. (USPTO Serial No. 99728633)
# Patent Pending — U.S. Provisional Application No. 64/018,744
# Unauthorized reproduction, distribution, or use of the AgentShroud name or brand is strictly prohibited.
"""Canvas Reverse Proxy with HTTP Basic Auth Gate (CVE-2026-34871 fix).

Intercepts all Canvas (OpenClaw Web UI) traffic on port 18789 and validates
the gateway password via HTTP Basic Auth before forwarding to the bot container
on the agentshroud-isolated network (http://agentshroud-openclaw:18789).

Mitigates CVE-2026-34871: OpenClaw Canvas Authentication Bypass — the upstream
``authorizeCanvasRequest()`` unconditionally allows local-direct requests without
validating tokens. This proxy adds an application-layer auth gate that the bot
container itself cannot provide.

Architecture:
  Host :18789 → [gateway canvas_proxy] → agentshroud-openclaw:18789 (agentshroud-isolated network)

Auth: HTTP Basic Auth
  - Username: any (ignored)
  - Password: contents of GATEWAY_AUTH_TOKEN_FILE (/run/secrets/gateway_password)

WebSocket: auth via Authorization header on the initial HTTP upgrade.

Security scan assessment — WHY the SecurityPipeline is NOT wired here:
  These are owner-facing control UI connections (human → dashboard), not agent
  outputs. The threat model for agent traffic (prompt injection, PII exfiltration,
  unauthorised egress) does not apply to a human browsing their own control panel.
  Running PII redaction or prompt-guard on dashboard HTML/JS/API responses would
  add latency with no meaningful security gain. The relevant control here is auth
  (already present) + network isolation (Tailscale-only, 127.0.0.1 binding).
  Re-evaluate if the dashboard ever relays agent-generated content to third parties.
"""

from __future__ import annotations

import base64
import logging
import os
from typing import Any
from urllib.parse import parse_qsl, urlencode

import httpx

logger = logging.getLogger("agentshroud.proxy.canvas")

# Default tracks the v1.1.0 container rename (agentshroud-bot → agentshroud-openclaw);
# the old "bot" hostname no longer resolves on agentshroud-isolated.
_BOT_CANVAS_URL = os.environ.get("CANVAS_BOT_URL", "http://agentshroud-openclaw:18789")
# Skip HTTP Basic Auth on the Canvas proxy.  The port is already bound to
# 127.0.0.1, and OpenClaw has its own gateway-token auth in the web UI.
_SKIP_BASIC_AUTH = os.environ.get("CANVAS_SKIP_BASIC_AUTH", "").lower() in ("1", "true", "yes")

# Headers that must not be forwarded upstream (hop-by-hop)
_HOP_BY_HOP = frozenset(
    {
        "connection",
        "keep-alive",
        "proxy-authenticate",
        "proxy-authorization",
        "te",
        "trailers",
        "transfer-encoding",
        "upgrade",
    }
)

# Response headers that describe the encoded upstream body, which httpx decodes.
_DECODED_BODY_HEADERS = frozenset({"content-encoding", "content-length"})


def _httpx_decodable_encodings() -> frozenset[str]:
    """Content codings this process's httpx can decode. "br" and "zstd" appear
    only when brotli/zstandard are installed; the gateway image has neither."""
    try:
        from httpx._decoders import SUPPORTED_DECODERS
    except ImportError:  # private module moved: assume httpx's built-in codings only
        return frozenset({"identity", "gzip", "deflate"})
    return frozenset(SUPPORTED_DECODERS)


DECODABLE_ENCODINGS = _httpx_decodable_encodings()


def body_was_decoded(content_encoding: str | None) -> bool:
    """True when httpx decoded every listed coding, so the body we hold is plain.

    httpx skips codings it cannot decode and returns those bytes unchanged:
    their Content-Encoding must then reach the client (marvin 2026-12-22, a
    Brotli Control UI page rendered as garbage in Safari).
    """
    codings = [c.strip().lower() for c in (content_encoding or "").split(",") if c.strip()]
    return bool(codings) and all(c in DECODABLE_ENCODINGS for c in codings)


def _read_gateway_password() -> str:
    """Return gateway password from secret file or env var."""
    path = os.environ.get("GATEWAY_AUTH_TOKEN_FILE", "/run/secrets/gateway_password")
    try:
        with open(path) as fh:
            return fh.read().strip()
    except OSError:
        return os.environ.get("GATEWAY_AUTH_TOKEN", "")


def _check_token_auth(query_string: str) -> bool:
    """Validate token query parameter against the gateway password."""
    from urllib.parse import parse_qs

    params = parse_qs(query_string)
    token = params.get("token", [""])[0]
    if not token:
        return False
    expected = _read_gateway_password()
    return bool(expected) and token == expected


def _check_basic_auth(authorization_header: str) -> bool:
    """Validate HTTP Basic Auth credentials against the gateway password."""
    if not authorization_header.startswith("Basic "):
        return False
    try:
        decoded = base64.b64decode(authorization_header[6:]).decode("utf-8", errors="replace")
        _, _, password = decoded.partition(":")
        expected = _read_gateway_password()
        if not expected:
            logger.error("Canvas proxy: gateway password unavailable — denying all requests")
            return False
        return password == expected
    except Exception:
        return False


# Client-supplied forwarding and identity headers are never relayed. Tailscale
# Serve adds X-Forwarded-For; OpenClaw answers a forwarded header from a proxy
# outside gateway.trustedProxies (the gateway's isolated-network address is
# not in it) with 403 "Proxy client attribution is required" (2026-12-17).
# Trusting the gateway instead would let any caller of this port pick its own
# client address, the XFF-spoofing class OpenClaw fixed in 2026.3.22. Dropped,
# OpenClaw sees every request as coming from the gateway, as on the WebSocket
# path, which never sent them. Every ``tailscale-*`` header is dropped by
# prefix: Serve also sends Tailscale-Headers-Info, which OpenClaw answered with
# the same 403 on prod (2026-12-17), and later Serve releases may add more.
_CLIENT_FORWARDING = frozenset(
    {
        "x-forwarded-for",
        "x-forwarded-host",
        "x-forwarded-proto",
        "x-forwarded-port",
        "x-forwarded-prefix",
        "x-real-ip",
        "forwarded",
        "x-client-ip",
        "true-client-ip",
        "cf-connecting-ip",
        "tailscale-user-login",
        "tailscale-user-name",
        "tailscale-user-profile-pic",
    }
)


def _build_proxy_headers(incoming_headers: dict[str, str]) -> dict[str, str]:
    """Build headers to forward upstream, stripping hop-by-hop, Authorization
    and every client-supplied forwarding/identity header."""
    forwarded: dict[str, str] = {}
    for key, value in incoming_headers.items():
        lower = key.lower()
        if (
            lower in _HOP_BY_HOP
            or lower == "authorization"
            # httpx then offers only the codings it can decode (no "br" here).
            or lower == "accept-encoding"
            or lower in _CLIENT_FORWARDING
            or lower.startswith("tailscale-")
        ):
            continue
        forwarded[key] = value
    forwarded["host"] = "localhost:18789"
    return forwarded


async def canvas_proxy_app(scope: dict[str, Any], receive: Any, send: Any) -> None:
    """ASGI application: auth-gated transparent reverse proxy for Canvas.

    Handles lifespan, HTTP, and WebSocket scopes.
    """
    if scope["type"] == "lifespan":
        while True:
            event = await receive()
            if event["type"] == "lifespan.startup":
                await send({"type": "lifespan.startup.complete"})
            elif event["type"] == "lifespan.shutdown":
                await send({"type": "lifespan.shutdown.complete"})
                return

    elif scope["type"] == "http":
        await _handle_http(scope, receive, send)

    elif scope["type"] == "websocket":
        await _handle_websocket(scope, receive, send)


async def _handle_http(scope: dict[str, Any], receive: Any, send: Any) -> None:
    """Proxy an HTTP request after validating Basic Auth."""
    headers = dict((k.decode("latin-1"), v.decode("latin-1")) for k, v in scope.get("headers", []))
    auth_header = headers.get("authorization", "")

    if not _SKIP_BASIC_AUTH and not _check_basic_auth(auth_header):
        logger.info(
            "Canvas proxy: unauthorized HTTP request from %s %s",
            scope.get("client"),
            scope.get("path"),
        )
        body = b"Authentication required"
        await send(
            {
                "type": "http.response.start",
                "status": 401,
                "headers": [
                    [b"www-authenticate", b'Basic realm="AgentShroud Canvas"'],
                    [b"content-type", b"text/plain; charset=utf-8"],
                    [b"content-length", str(len(body)).encode()],
                ],
            }
        )
        await send({"type": "http.response.body", "body": body, "more_body": False})
        return

    # OpenClaw's OpenAI-compatible surface (/v1/chat/completions, /v1/models,
    # /v1/embeddings) runs as operator/owner with the gateway token. Only the
    # gateway's router may call it, over agentshroud-isolated; never through
    # this Serve-facing port, even though Authorization is stripped below.
    if scope.get("path", "/").lower().startswith("/v1/"):
        body = b"Not found"
        await send(
            {
                "type": "http.response.start",
                "status": 404,
                "headers": [
                    [b"content-type", b"text/plain; charset=utf-8"],
                    [b"content-length", str(len(body)).encode()],
                ],
            }
        )
        await send({"type": "http.response.body", "body": body, "more_body": False})
        return

    # Collect request body
    body_chunks: list[bytes] = []
    while True:
        event = await receive()
        body_chunks.append(event.get("body", b""))
        if not event.get("more_body", False):
            break
    request_body = b"".join(body_chunks)

    # Build target URL
    path = scope.get("path", "/")
    qs = scope.get("query_string", b"")
    target_url = _BOT_CANVAS_URL + path
    if qs:
        target_url += "?" + qs.decode("latin-1")

    proxy_headers = _build_proxy_headers(headers)

    try:
        async with httpx.AsyncClient(timeout=httpx.Timeout(30.0, connect=5.0)) as client:
            upstream = await client.request(
                method=scope["method"],
                url=target_url,
                headers=proxy_headers,
                content=request_body,
                follow_redirects=False,
            )
    except httpx.RequestError as exc:
        logger.error("Canvas proxy: upstream request failed: %s", exc)
        error_body = b"Canvas unavailable"
        await send(
            {
                "type": "http.response.start",
                "status": 502,
                "headers": [
                    [b"content-type", b"text/plain; charset=utf-8"],
                    [b"content-length", str(len(error_body)).encode()],
                ],
            }
        )
        await send({"type": "http.response.body", "body": error_body, "more_body": False})
        return

    # Forward upstream response. When httpx decoded the content-encoding, the
    # upstream content-encoding and compressed content-length no longer describe
    # the body; relaying them made the ASGI server raise "Response content longer
    # than Content-Length". A coding httpx cannot decode is relayed as-is.
    # HEAD responses carry no body, so their headers pass through unchanged.
    body = upstream.content
    decoded = body_was_decoded(upstream.headers.get("content-encoding")) and (
        scope["method"] != "HEAD"
    )
    response_headers = [
        [k.lower().encode("latin-1"), v.encode("latin-1")]
        for k, v in upstream.headers.items()
        if k.lower() not in _HOP_BY_HOP and not (decoded and k.lower() in _DECODED_BODY_HEADERS)
    ]
    if decoded:
        response_headers.append([b"content-length", str(len(body)).encode()])
    await send(
        {
            "type": "http.response.start",
            "status": upstream.status_code,
            "headers": response_headers,
        }
    )
    await send({"type": "http.response.body", "body": body, "more_body": False})


async def _handle_websocket(scope: dict[str, Any], receive: Any, send: Any) -> None:
    """Proxy a WebSocket connection after validating auth.

    Auth is extracted from the Authorization header on the HTTP upgrade
    (passed in scope["headers"] for WebSocket connections).
    """
    import asyncio

    import websockets
    import websockets.exceptions

    headers = dict((k.decode("latin-1"), v.decode("latin-1")) for k, v in scope.get("headers", []))
    auth_header = headers.get("authorization", "")
    qs_raw = scope.get("query_string", b"")
    qs_str = (
        qs_raw.decode("latin-1", errors="replace") if isinstance(qs_raw, bytes) else str(qs_raw)
    )

    # Accept WS if any auth method succeeds: Basic auth header, token query param,
    # or gateway password in Sec-WebSocket-Protocol (OpenClaw dashboard pattern).
    sec_ws_protocol = headers.get("sec-websocket-protocol", "")
    has_proto_token = (
        any(t.strip() == _read_gateway_password() for t in sec_ws_protocol.split(","))
        if sec_ws_protocol and _read_gateway_password()
        else False
    )

    # OpenClaw dashboard JS opens a bare WebSocket with no auth headers.
    # The page itself is behind Basic auth, so we trust WS from allowed origins.
    origin = headers.get("origin", "")
    allowed_origins = os.environ.get(
        "AGENTSHROUD_CONTROL_UI_ORIGINS",
        "http://localhost:18789,https://localhost:18789,http://127.0.0.1:18789,https://127.0.0.1:18789",
    ).split(",")
    origin_trusted = origin in allowed_origins

    if not _SKIP_BASIC_AUTH and not (
        _check_basic_auth(auth_header)
        or _check_token_auth(qs_str)
        or has_proto_token
        or origin_trusted
    ):
        logger.info(
            "Canvas proxy: unauthorized WebSocket from %s %s",
            scope.get("client"),
            scope.get("path"),
        )
        await send({"type": "websocket.close", "code": 4401, "reason": "Unauthorized"})
        return

    # Build upstream WebSocket URL — strip token from forwarded query to avoid leaking it.
    path = scope.get("path", "/")
    qs = urlencode([(k, v) for k, v in parse_qsl(qs_str) if k != "token"])
    ws_url = _BOT_CANVAS_URL.replace("http://", "ws://").replace("https://", "wss://") + path
    if qs:
        ws_url += "?" + qs

    # Accept the client connection
    await receive()  # websocket.connect
    await send({"type": "websocket.accept"})

    # Forward Origin and set Host so OpenClaw's origin check passes.
    extra_headers = {"Host": "localhost:18789"}
    if origin:
        extra_headers["Origin"] = origin

    try:
        async with websockets.connect(
            ws_url, additional_headers=extra_headers, max_size=10 * 1024 * 1024
        ) as upstream_ws:

            async def client_to_upstream() -> None:
                while True:
                    event = await receive()
                    if event["type"] == "websocket.disconnect":
                        await upstream_ws.close()
                        return
                    elif event["type"] == "websocket.receive":
                        data = event.get("bytes") or (event.get("text") or "").encode()
                        await upstream_ws.send(data)

            async def upstream_to_client() -> None:
                async for message in upstream_ws:
                    if isinstance(message, bytes):
                        await send({"type": "websocket.send", "bytes": message})
                    else:
                        await send({"type": "websocket.send", "text": message})

            done, pending = await asyncio.wait(
                [
                    asyncio.create_task(client_to_upstream()),
                    asyncio.create_task(upstream_to_client()),
                ],
                return_when=asyncio.FIRST_COMPLETED,
            )
            for task in pending:
                task.cancel()

    except websockets.exceptions.WebSocketException as exc:
        logger.warning("Canvas proxy WebSocket upstream error: %s", exc)
    except Exception as exc:
        logger.error("Canvas proxy WebSocket error: %s", exc)
    finally:
        try:
            await send({"type": "websocket.close", "code": 1000})
        except Exception:
            pass
