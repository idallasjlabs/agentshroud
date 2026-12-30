# Copyright © 2026 Isaiah Dallas Jefferson, Jr. AgentShroud™. All rights reserved.
# AgentShroud™ is a trademark of Isaiah Dallas Jefferson, Jr. (USPTO Serial No. 99728633)
"""OpenClaw OpenAI-compatible chat endpoint for gateway /forward (owner decision 2026-12-17).

OpenClaw 2026.12.12 serves no HTTP message endpoint by default, so /forward to
OpenClaw could never deliver. The gateway now reaches it on
/v1/chat/completions over agentshroud-isolated with the gateway token. That
token is operator/owner authority in OpenClaw, so the endpoint must stay
unreachable through the canvas (Tailscale Serve) port.
"""

from __future__ import annotations

import asyncio
import json
import shutil
import subprocess
from pathlib import Path

import pytest
import yaml

REPO_ROOT = Path(__file__).resolve().parents[2]
PATCH_SCRIPT = REPO_ROOT / "docker" / "config" / "openclaw" / "apply-patches.js"


def _run_patch(tmp_path: Path, extra_env: dict[str, str] | None = None) -> dict:
    node = shutil.which("node")
    assert node, "node is required to run docker/config/openclaw/apply-patches.js"
    cfg = tmp_path / "openclaw.json"
    if not cfg.exists():
        cfg.write_text("{}")
    env = {"PATH": "/usr/bin:/bin", "HOME": str(tmp_path), "OPENCLAW_GATEWAY_PASSWORD": "t0k"}
    env.update(extra_env or {})
    subprocess.run([node, str(PATCH_SCRIPT), str(cfg)], check=True, env=env, capture_output=True)
    return json.loads(cfg.read_text())


def test_patch_enables_chat_completions_only(tmp_path):
    gw = _run_patch(tmp_path)["gateway"]
    endpoints = gw["http"]["endpoints"]
    assert endpoints["chatCompletions"]["enabled"] is True
    # URL-sourced images would let a prompt make OpenClaw fetch arbitrary URLs.
    assert endpoints["chatCompletions"]["images"]["allowUrl"] is False
    # /v1/responses is a second surface nobody asked for: pinned off.
    assert endpoints["responses"]["enabled"] is False
    assert gw["auth"]["token"] == "t0k"


def test_patch_is_idempotent(tmp_path):
    first = _run_patch(tmp_path)
    second = _run_patch(tmp_path)
    assert first["gateway"]["http"] == second["gateway"]["http"]


def test_patch_kill_switch_disables_endpoint(tmp_path):
    _run_patch(tmp_path)
    gw = _run_patch(tmp_path, {"AGENTSHROUD_OPENCLAW_CHAT_API": "0"})["gateway"]
    assert gw["http"]["endpoints"]["chatCompletions"]["enabled"] is False


def test_example_config_routes_openclaw_to_chat_completions():
    bots = yaml.safe_load((REPO_ROOT / "agentshroud.yaml.example").read_text())["bots"]
    oc = bots["openclaw"]
    assert oc["chat_path"] == "/v1/chat/completions"
    # A Docker secret name, not a value.
    # SCRUM-869 going-live is held until after the 2027-01-03 Sunday run: the
    # example matches the compose wiring (gateway_password) until then.
    assert oc["api_key_secret"] == "gateway_password"  # pragma: allowlist secret
    assert oc["chat_model"] == "openclaw/main"


def test_chat_model_names_the_owner_agent_the_patch_seeds(tmp_path):
    # The roster always holds several agents (main, collaborator, collab-*), so
    # OpenClaw answers "openclaw/default" with 400 "Multiple agents are
    # configured ... Select an agent explicitly" (seen on dev 2026-12-18).
    # chat_model must name an agent the patch creates and binds to the owner.
    bots = yaml.safe_load((REPO_ROOT / "agentshroud.yaml.example").read_text())["bots"]
    agent_id = bots["openclaw"]["chat_model"].split("/", 1)[1]
    cfg = _run_patch(tmp_path)
    ids = [a["id"] for a in cfg["agents"]["list"]]
    assert agent_id in ids
    owner_bound = [
        b
        for b in cfg.get("bindings", [])
        if b.get("agentId") == agent_id and (b.get("match") or {}).get("peer", {}).get("id")
    ]
    assert owner_bound, f"agent {agent_id!r} must be the owner's Telegram-bound agent"


def _bot(**kw):
    from gateway.ingest_api.bot_config import BotConfig

    base = dict(
        id="openclaw",
        name="OpenClaw",
        hostname="agentshroud-openclaw",
        port=18789,
        workspace_path="/w",
        config_dir="/c",
    )
    base.update(kw)
    return BotConfig(**base)


@pytest.mark.parametrize("bad", ["../etc/passwd", "a/b", "", "UPPER", "x y"])
def test_api_key_secret_rejects_non_secret_names(bad):
    with pytest.raises(ValueError):
        _bot(api_key_secret=bad)


def test_register_bots_reads_named_secret(tmp_path, monkeypatch):
    from gateway.ingest_api import router as router_mod

    (tmp_path / "gateway_password").write_text("s3cret\n")
    monkeypatch.setattr(router_mod, "_SECRETS_DIR", str(tmp_path))
    r = router_mod.MultiAgentRouter.__new__(router_mod.MultiAgentRouter)
    r.targets = {}
    r.register_bots(
        {
            "openclaw": _bot(
                chat_path="/v1/chat/completions",
                api_key_secret="gateway_password",  # pragma: allowlist secret
                chat_model="openclaw/main",
            )
        }
    )
    t = r.targets["openclaw"]
    assert t.api_key == "s3cret"  # pragma: allowlist secret (test fixture)
    assert t.chat_model == "openclaw/main"


def test_register_bots_default_secret_name_unchanged(tmp_path, monkeypatch):
    from gateway.ingest_api import router as router_mod

    (tmp_path / "hermes_api_key").write_text("hk")
    monkeypatch.setattr(router_mod, "_SECRETS_DIR", str(tmp_path))
    r = router_mod.MultiAgentRouter.__new__(router_mod.MultiAgentRouter)
    r.targets = {}
    r.register_bots({"hermes": _bot(id="hermes", hostname="agentshroud-hermes-v2", port=8642)})
    assert r.targets["hermes"].api_key == "hk"  # pragma: allowlist secret (test fixture)
    assert r.targets["hermes"].chat_model is None


def test_payload_uses_target_chat_model(monkeypatch):
    from gateway.ingest_api import router as router_mod
    from gateway.ingest_api.models import AgentTarget

    monkeypatch.setenv("GATEWAY_CHAT_MODEL", "claude-haiku-x")
    r = router_mod.MultiAgentRouter.__new__(router_mod.MultiAgentRouter)
    oc = AgentTarget(
        name="openclaw",
        url="http://agentshroud-openclaw:18789",
        chat_path="/v1/chat/completions",
        chat_model="openclaw/main",
    )
    hermes = AgentTarget(name="hermes", url="http://h:8642", chat_path="/v1/chat/completions")
    assert r._build_forward_payload(oc, "hi", "l", {})["model"] == "openclaw/main"
    assert r._build_forward_payload(hermes, "hi", "l", {})["model"] == "claude-haiku-x"


@pytest.mark.parametrize(
    "path", ["/v1/chat/completions", "/v1/models", "/v1/embeddings", "/V1/chat/completions"]
)
def test_canvas_proxy_refuses_openai_surface(monkeypatch, path):
    import gateway.proxy.canvas_proxy as canvas_proxy

    called = []

    class _NoClient:
        def __init__(self, **kw):
            called.append(kw)

    monkeypatch.setattr(canvas_proxy.httpx, "AsyncClient", _NoClient)
    monkeypatch.setattr(canvas_proxy, "_SKIP_BASIC_AUTH", True)
    sent = []

    async def receive():
        return {"type": "http.request", "body": b"{}", "more_body": False}

    async def send(event):
        sent.append(event)

    scope = {"type": "http", "method": "POST", "path": path, "query_string": b"", "headers": []}
    asyncio.run(canvas_proxy._handle_http(scope, receive, send))
    assert sent[0]["status"] == 404
    assert called == [], "the OpenAI surface must never be proxied upstream"
