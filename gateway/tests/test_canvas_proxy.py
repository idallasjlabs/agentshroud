# Copyright © 2026 Isaiah Dallas Jefferson, Jr. AgentShroud™. All rights reserved.
# AgentShroud™ is a trademark of Isaiah Dallas Jefferson, Jr. (USPTO Serial No. 99728633)
# Patent Pending — U.S. Provisional Application No. 64/018,744
"""Canvas reverse-proxy upstream wiring regression tests.

The v1.1.0 container rename (agentshroud-bot → agentshroud-openclaw) removed the
"bot" hostname from agentshroud-isolated. The proxy's default upstream silently
kept pointing at the dead name, so every Canvas request 502'd in production with
"[Errno -5] No address associated with hostname". These tests pin the default to
the live container name and verify the env override still works.
"""

from __future__ import annotations

import importlib

import gateway.proxy.canvas_proxy as canvas_proxy


def test_default_upstream_is_current_container_name(monkeypatch):
    monkeypatch.delenv("CANVAS_BOT_URL", raising=False)
    mod = importlib.reload(canvas_proxy)
    assert mod._BOT_CANVAS_URL == "http://agentshroud-openclaw:18789"
    assert "//bot:" not in mod._BOT_CANVAS_URL, (
        "Upstream default regressed to the pre-v1.1.0 'bot' hostname, which no "
        "longer resolves on agentshroud-isolated"
    )


def test_env_override_takes_precedence(monkeypatch):
    monkeypatch.setenv("CANVAS_BOT_URL", "http://example-bot:1234")
    mod = importlib.reload(canvas_proxy)
    assert mod._BOT_CANVAS_URL == "http://example-bot:1234"
    # Restore module state for other tests
    monkeypatch.delenv("CANVAS_BOT_URL", raising=False)
    importlib.reload(canvas_proxy)


# Found 2026-12-17 (Tailscale Serve route test): Serve adds X-Forwarded-For
# with the tailnet client's address. The canvas proxy passed it through, and
# OpenClaw answers a forwarded header from a proxy it does not trust (the
# gateway's isolated-network address) with 403 "Proxy client attribution is
# required". A client-supplied forwarding header is also spoofable. The
# proxy drops every one of them; OpenClaw then sees each request as coming
# from the gateway, the same as the WebSocket path, which sends none.
_FORWARDING = {
    "X-Forwarded-For": "100.64.1.2",
    "X-Real-IP": "127.0.0.1",
    "Forwarded": "for=127.0.0.1",
    "X-Forwarded-Host": "evil.example",
    "X-Forwarded-Proto": "https",
    "X-Forwarded-Port": "443",
    "X-Client-IP": "127.0.0.1",
    "True-Client-IP": "127.0.0.1",
    "CF-Connecting-IP": "127.0.0.1",
    "Tailscale-User-Login": "someone@example.com",
}


def test_client_forwarding_headers_are_never_forwarded():
    out = canvas_proxy._build_proxy_headers({**_FORWARDING, "Accept": "text/html"})
    lowered = {k.lower() for k in out}
    for name in _FORWARDING:
        assert name.lower() not in lowered, f"{name} must not reach OpenClaw"
    assert out["Accept"] == "text/html"
    assert out["host"] == "localhost:18789"


def test_forwarding_headers_dropped_in_any_case():
    out = canvas_proxy._build_proxy_headers({"x-forwarded-for": "1.2.3.4", "X-REAL-IP": "5.6.7.8"})
    assert {k.lower() for k in out} == {"host"}


def test_every_tailscale_header_is_dropped():
    # Tailscale Serve always sends Tailscale-Headers-Info; OpenClaw answered it
    # with 403 "proxy_attribution_required" on prod (2026-12-17).
    out = canvas_proxy._build_proxy_headers(
        {
            "Tailscale-Headers-Info": "https://tailscale.com/s/serve-headers",
            "Tailscale-App-Capabilities": "{}",
            "tailscale-future-header": "x",
            "Accept": "text/html",
        }
    )
    assert {k.lower() for k in out} == {"accept", "host"}


def _run_http(monkeypatch, upstream_response, method="GET"):
    """Drive _handle_http against a mocked upstream; return (start, body) events."""
    import asyncio

    import httpx

    real_client = httpx.AsyncClient
    transport = httpx.MockTransport(lambda request: upstream_response)
    monkeypatch.setattr(
        canvas_proxy.httpx,
        "AsyncClient",
        lambda **kw: real_client(transport=transport, **kw),
    )
    monkeypatch.setattr(canvas_proxy, "_SKIP_BASIC_AUTH", True)
    sent = []

    async def receive():
        return {"type": "http.request", "body": b"", "more_body": False}

    async def send(event):
        sent.append(event)

    scope = {"type": "http", "method": method, "path": "/", "query_string": b"", "headers": []}
    asyncio.run(canvas_proxy._handle_http(scope, receive, send))
    return sent[0], sent[1]


def test_gzip_upstream_body_matches_content_length(monkeypatch):
    import gzip

    import httpx

    page = b"<html>" + b"openclaw " * 500 + b"</html>"
    packed = gzip.compress(page)
    start, body = _run_http(
        monkeypatch,
        httpx.Response(
            200,
            content=packed,
            headers={
                "content-encoding": "gzip",
                "content-length": str(len(packed)),
                "content-type": "text/html",
            },
        ),
    )
    headers = {k.decode(): v.decode() for k, v in start["headers"]}
    assert body["body"] == page
    assert "content-encoding" not in headers
    assert headers["content-length"] == str(len(page))
    assert headers["content-type"] == "text/html"


def test_plain_upstream_keeps_exact_content_length(monkeypatch):
    import httpx

    start, body = _run_http(
        monkeypatch,
        httpx.Response(200, content=b"ok", headers={"content-type": "text/plain"}),
    )
    pairs = [(k.decode(), v.decode()) for k, v in start["headers"]]
    assert body["body"] == b"ok"
    assert [v for k, v in pairs if k == "content-length"] == ["2"]


def test_head_response_headers_pass_through(monkeypatch):
    import httpx

    start, body = _run_http(
        monkeypatch,
        httpx.Response(200, headers={"content-encoding": "gzip", "content-length": "1234"}),
        method="HEAD",
    )
    headers = {k.decode(): v.decode() for k, v in start["headers"]}
    assert headers["content-length"] == "1234"
    assert headers["content-encoding"] == "gzip"
    assert body["body"] == b""


def _run_http_capture(monkeypatch, upstream_response, client_headers):
    """Like _run_http, but sends client headers and records the upstream request."""
    import asyncio

    import httpx

    seen = {}

    def _handler(request):
        seen["request"] = request
        return upstream_response

    real_client = httpx.AsyncClient
    transport = httpx.MockTransport(_handler)
    monkeypatch.setattr(
        canvas_proxy.httpx,
        "AsyncClient",
        lambda **kw: real_client(transport=transport, **kw),
    )
    monkeypatch.setattr(canvas_proxy, "_SKIP_BASIC_AUTH", True)
    sent = []

    async def receive():
        return {"type": "http.request", "body": b"", "more_body": False}

    async def send(event):
        sent.append(event)

    scope = {
        "type": "http",
        "method": "GET",
        "path": "/chat",
        "query_string": b"session=main",
        "headers": [(k.encode(), v.encode()) for k, v in client_headers],
    }
    asyncio.run(canvas_proxy._handle_http(scope, receive, send))
    return seen["request"], sent[0], sent[1]


def test_browser_accept_encoding_is_not_forwarded_upstream(monkeypatch):
    """Safari sends Accept-Encoding: br. The gateway's httpx has no brotli
    decoder, so forwarding it made OpenClaw answer in Brotli, which httpx
    passed through still compressed (marvin, 2026-12-22: Control UI rendered
    as garbage). Upstream may only be offered codings httpx can decode."""
    import httpx

    request, start, body = _run_http_capture(
        monkeypatch,
        httpx.Response(200, content=b"<html>ok</html>", headers={"content-type": "text/html"}),
        [("accept-encoding", "gzip, deflate, br"), ("accept", "text/html")],
    )
    offered = {
        c.strip() for c in request.headers.get("accept-encoding", "").split(",") if c.strip()
    }
    assert offered, "httpx should still offer the codings it can decode"
    assert offered <= canvas_proxy.DECODABLE_ENCODINGS
    assert body["body"] == b"<html>ok</html>"


def test_undecoded_upstream_encoding_is_relayed_with_its_header(monkeypatch):
    """If upstream still returns a coding httpx cannot decode, the bytes are
    still encoded: Content-Encoding and the real Content-Length must reach the
    browser, or it renders compressed bytes as text."""
    import httpx

    packed = b"\x1b\x03\x00\xf8compressed-bytes"
    _, start, body = _run_http_capture(
        monkeypatch,
        httpx.Response(
            200,
            content=packed,
            headers={
                "content-encoding": "x-not-decodable",
                "content-length": str(len(packed)),
                "content-type": "text/html",
            },
        ),
        [("accept", "text/html")],
    )
    headers = {k.decode(): v.decode() for k, v in start["headers"]}
    assert body["body"] == packed
    assert headers["content-encoding"] == "x-not-decodable"
    assert headers["content-length"] == str(len(packed))
