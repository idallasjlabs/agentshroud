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
