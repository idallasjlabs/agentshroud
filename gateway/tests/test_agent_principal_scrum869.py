# Copyright © 2026 Isaiah Dallas Jefferson, Jr. AgentShroud™. All rights reserved.
# AgentShroud™ is a trademark of Isaiah Dallas Jefferson, Jr. (USPTO Serial No. 99728633)
# Patent Pending — U.S. Provisional Application No. 64/018,744
# Unauthorized reproduction, distribution, or use of the AgentShroud name or brand is strictly prohibited.
"""SCRUM-869 (code review C1: SEC-001, SECP-001, SEC-006).

The gateway used ONE bearer token (gateway_password) for every authenticated
route, and the same secret was mounted into the untrusted agent containers.
These tests pin the split:

- an agent-scoped token resolves to the ``agent`` principal and is accepted
  ONLY on the routes the agent containers actually call (default deny);
- the owner token still works everywhere it did;
- an agent cannot claim the owner identity with X-AgentShroud-User-Id;
- approval decisions record the authenticated principal, not "admin";
- a missing agent-token secret is a loud startup error, never a silent
  fallback to sharing gateway_password;
- the compose file and secret tooling never hand gateway_password to an agent.

IEC 62443 FR1 (identification and authentication) / FR2 (use control).
"""

from __future__ import annotations

import logging
import re
from pathlib import Path
from unittest.mock import AsyncMock, MagicMock

import pytest
import yaml
from fastapi.routing import APIRoute
from fastapi.testclient import TestClient

from gateway.ingest_api import auth as auth_mod
from gateway.ingest_api.config import GatewayConfig, load_config
from gateway.ingest_api.main import app
from gateway.ingest_api.models import ApprovalQueueItem
from gateway.ingest_api.state import app_state

REPO_ROOT = Path(__file__).resolve().parents[2]

# Test fixtures only — not real credentials.
OWNER_TOKEN = "owner-fixture-token-scrum869"  # pragma: allowlist secret
AGENT_TOKEN = "agent-fixture-token-scrum869"  # pragma: allowlist secret
OWNER_ID = "424242"

# (method, route template) the agent containers call with a bearer token.
EXPECTED_AGENT_ROUTES = {
    ("POST", "/ssh/exec"),
    ("POST", "/ssh/write_file"),
    ("POST", "/mcp/proxy"),
    ("POST", "/mcp/result"),
    ("POST", "/credentials/op-proxy"),
    ("POST", "/email/send-owner"),
}


@pytest.fixture
def cfg(monkeypatch) -> GatewayConfig:
    config = GatewayConfig(auth_token=OWNER_TOKEN, agent_token=AGENT_TOKEN)
    monkeypatch.setattr(app_state, "config", config, raising=False)
    # The global per-IP rate limiter would 429 a route sweep; isolate it.
    monkeypatch.setattr(auth_mod, "rate_limiter", auth_mod.RateLimiter(max_requests=10_000))
    import gateway.web.api as web_api

    monkeypatch.setattr(web_api, "load_config", lambda: config)
    return config


@pytest.fixture
def client(cfg) -> TestClient:
    # No context manager: lifespan (real services) must not start.
    return TestClient(app, raise_server_exceptions=False)


def _bearer(token: str) -> dict[str, str]:
    return {"Authorization": f"Bearer {token}"}


# ---------------------------------------------------------------------------
# Principal resolution (unit)
# ---------------------------------------------------------------------------


class TestResolvePrincipal:
    def test_owner_token_is_owner(self, cfg):
        assert auth_mod.resolve_principal(OWNER_TOKEN, cfg) == auth_mod.PRINCIPAL_OWNER

    def test_agent_token_is_agent(self, cfg):
        assert auth_mod.resolve_principal(AGENT_TOKEN, cfg) == auth_mod.PRINCIPAL_AGENT

    def test_unknown_token_is_none(self, cfg):
        assert auth_mod.resolve_principal("nope", cfg) is None

    def test_empty_agent_token_never_matches(self):
        config = GatewayConfig(auth_token=OWNER_TOKEN, agent_token="")
        assert auth_mod.resolve_principal("", config) is None

    def test_agent_token_equal_to_owner_token_is_owner_only(self):
        # A misconfigured identical pair must not create an agent that is also owner.
        config = GatewayConfig(auth_token=OWNER_TOKEN, agent_token=OWNER_TOKEN)
        assert auth_mod.resolve_principal(OWNER_TOKEN, config) == auth_mod.PRINCIPAL_OWNER

    def test_non_ascii_token_does_not_raise(self, cfg):
        assert auth_mod.resolve_principal("tökén", cfg) is None

    def test_allowlist_is_exactly_the_agent_routes(self):
        assert set(auth_mod.AGENT_ROUTE_ALLOWLIST) == EXPECTED_AGENT_ROUTES


# ---------------------------------------------------------------------------
# Route sweep: agent token gets 403 on every authenticated route not on the list
# ---------------------------------------------------------------------------


def _auth_callables() -> set:
    from gateway.ingest_api import main as main_mod
    from gateway.ingest_api.routes import approval, dashboard, forward, health
    from gateway.web import api as web_api

    return {
        main_mod.auth_dep,
        approval.auth_dep,
        dashboard.auth_dep,
        forward.auth_dep,
        health.auth_dep,
        web_api.require_auth,
    }


def _uses_auth(dependant, calls: set) -> bool:
    for dep in dependant.dependencies:
        if dep.call in calls or _uses_auth(dep, calls):
            return True
    return False


def _walk(routes, prefix: str, inherited_auth: bool, calls: set, out: list) -> None:
    for route in routes:
        if isinstance(route, APIRoute):
            if inherited_auth or _uses_auth(route.dependant, calls):
                for method in sorted(route.methods):
                    out.append((method, prefix + route.path))
            continue
        # FastAPI >= 0.16x keeps included routers lazily as _IncludedRouter.
        ctx = getattr(route, "include_context", None)
        original = getattr(route, "original_router", None)
        if ctx is not None and original is not None:
            ctx_auth = any(d.dependency in calls for d in (ctx.dependencies or []))
            _walk(
                original.routes, prefix + (ctx.prefix or ""), inherited_auth or ctx_auth, calls, out
            )


def _authenticated_routes() -> list[tuple[str, str]]:
    out: list[tuple[str, str]] = []
    _walk(app.routes, "", False, _auth_callables(), out)
    return sorted(set(out))


AUTH_ROUTES = _authenticated_routes()
DENIED_FOR_AGENT = [r for r in AUTH_ROUTES if r not in EXPECTED_AGENT_ROUTES]


def _concrete(path: str) -> str:
    return re.sub(r"\{[^}]+\}", "x1", path)


def test_route_sweep_found_management_and_approval_routes():
    paths = {p for _, p in DENIED_FOR_AGENT}
    assert "/approve/{request_id}/decide" in paths
    assert "/approve/pending" in paths
    assert "/forward" in paths
    assert "/manage/egress/{request_id}/approve" in paths
    assert any(p.startswith("/api/") for p in paths)
    assert len(DENIED_FOR_AGENT) > 60
    # Every allowlisted route really exists and is authenticated.
    assert EXPECTED_AGENT_ROUTES <= set(AUTH_ROUTES)


@pytest.mark.parametrize("method,path", DENIED_FOR_AGENT)
def test_agent_token_forbidden_on_route(client, method, path):
    resp = client.request(method, _concrete(path), headers=_bearer(AGENT_TOKEN), json={})
    assert resp.status_code == 403, f"{method} {path} -> {resp.status_code} {resp.text[:200]}"


def test_agent_token_rejected_by_soc_api(client):
    # /soc/v1 has its own bearer check against the owner credential only.
    resp = client.get("/soc/v1/health", headers=_bearer(AGENT_TOKEN))
    assert resp.status_code in (401, 403)


def test_agent_token_rejected_on_dashboard_cookie(client):
    client.cookies.set("dashboard_token", AGENT_TOKEN)
    resp = client.get("/dashboard/ws-token")
    assert resp.status_code in (401, 403)


# ---------------------------------------------------------------------------
# Allowed routes: agent passes auth; owner token still works
# ---------------------------------------------------------------------------


def test_agent_token_passes_auth_on_mcp_proxy(client, monkeypatch):
    proxy = MagicMock()
    captured = {}

    async def _process(tool_call, execute=False):
        captured["agent_id"] = tool_call.agent_id
        res = MagicMock(
            blocked=False,
            allowed=True,
            call_id="c1",
            sanitized_params={},
            audit_entry_id="a1",
            findings_count=0,
            threat_level="none",
            processing_time_ms=0.1,
        )
        return res

    proxy.process_tool_call = _process
    monkeypatch.setattr(app_state, "mcp_proxy", proxy, raising=False)
    resp = client.post(
        "/mcp/proxy",
        headers={**_bearer(AGENT_TOKEN), "X-AgentShroud-User-Id": "openclaw-bot"},
        json={"server_name": "s", "tool_name": "t", "agent_id": "openclaw-bot"},
    )
    assert resp.status_code == 200, resp.text
    assert captured["agent_id"] == "openclaw-bot"


def test_owner_token_still_lists_pending_approvals(client, monkeypatch):
    queue = MagicMock()
    queue.get_pending = AsyncMock(return_value=[])
    monkeypatch.setattr(app_state, "approval_queue", queue, raising=False)
    resp = client.get("/approve/pending", headers=_bearer(OWNER_TOKEN))
    assert resp.status_code == 200
    assert resp.json() == []


@pytest.mark.parametrize("method,path", sorted(EXPECTED_AGENT_ROUTES))
def test_agent_token_passes_auth_on_every_allowlisted_route(client, method, path):
    # Empty bodies fail validation or the handler, but never the auth gate.
    resp = client.request(method, path, headers=_bearer(AGENT_TOKEN), json={})
    assert resp.status_code not in (401, 403), f"{path} -> {resp.status_code} {resp.text[:200]}"


def test_unknown_token_still_401(client):
    resp = client.get("/approve/pending", headers=_bearer("wrong"))
    assert resp.status_code == 401


def test_owner_token_on_web_management_api_passes_auth(client):
    resp = client.get("/api/mode", headers=_bearer(OWNER_TOKEN))
    assert resp.status_code not in (401, 403)


# ---------------------------------------------------------------------------
# SECP-001: identity binding
# ---------------------------------------------------------------------------


@pytest.fixture
def owner_id(monkeypatch):
    monkeypatch.setenv("AGENTSHROUD_OWNER_USER_ID", OWNER_ID)
    return OWNER_ID


def test_agent_cannot_claim_owner_via_header_on_mcp_proxy(client, monkeypatch, owner_id):
    proxy = MagicMock()
    proxy.process_tool_call = AsyncMock()
    monkeypatch.setattr(app_state, "mcp_proxy", proxy, raising=False)
    resp = client.post(
        "/mcp/proxy",
        headers={**_bearer(AGENT_TOKEN), "X-AgentShroud-User-Id": OWNER_ID},
        json={"server_name": "s", "tool_name": "t", "agent_id": OWNER_ID},
    )
    assert resp.status_code == 403
    proxy.process_tool_call.assert_not_called()


def test_agent_cannot_claim_owner_via_header_on_mcp_result(client, monkeypatch, owner_id):
    proxy = MagicMock()
    proxy.process_tool_result = AsyncMock()
    monkeypatch.setattr(app_state, "mcp_proxy", proxy, raising=False)
    resp = client.post(
        "/mcp/result",
        headers={**_bearer(AGENT_TOKEN), "X-AgentShroud-User-Id": OWNER_ID},
        json={"server_name": "s", "tool_name": "t", "agent_id": "x"},
    )
    assert resp.status_code == 403
    proxy.process_tool_result.assert_not_called()


def test_owner_token_may_assert_owner_on_mcp_proxy(client, monkeypatch, owner_id):
    captured = {}

    async def _process(tool_call, execute=False):
        captured["agent_id"] = tool_call.agent_id
        return MagicMock(
            blocked=False,
            allowed=True,
            call_id="c1",
            sanitized_params={},
            audit_entry_id="a1",
            findings_count=0,
            threat_level="none",
            processing_time_ms=0.1,
        )

    proxy = MagicMock()
    proxy.process_tool_call = _process
    monkeypatch.setattr(app_state, "mcp_proxy", proxy, raising=False)
    resp = client.post(
        "/mcp/proxy",
        headers={**_bearer(OWNER_TOKEN), "X-AgentShroud-User-Id": OWNER_ID},
        json={"server_name": "s", "tool_name": "t", "agent_id": OWNER_ID},
    )
    assert resp.status_code == 200, resp.text
    assert captured["agent_id"] == OWNER_ID


def test_is_agent_principal_helper():
    req = MagicMock()
    req.state = type("S", (), {})()
    assert auth_mod.get_principal(req) is None
    req.state.agentshroud_principal = auth_mod.PRINCIPAL_AGENT
    assert auth_mod.is_agent_principal(req) is True
    req.state.agentshroud_principal = auth_mod.PRINCIPAL_OWNER
    assert auth_mod.is_agent_principal(req) is False
    # A MagicMock attribute is not a principal.
    assert auth_mod.get_principal(MagicMock()) is None


@pytest.mark.asyncio
async def test_forward_drops_owner_claim_from_agent_principal(owner_id, monkeypatch):
    """Defence in depth: even if /forward were reachable by an agent, an owner
    user_id plus a matching header must not survive under the agent principal."""
    from gateway.ingest_api.routes import forward as fwd

    pipeline = MagicMock()
    pipeline._owner_user_id = OWNER_ID
    pipeline.process_inbound = AsyncMock(side_effect=RuntimeError("stop-after-antispoof"))
    target = MagicMock()
    target.name = "openclaw"
    router = MagicMock()
    router.resolve_target = AsyncMock(return_value=target)
    monkeypatch.setattr(fwd.app_state, "pipeline", pipeline, raising=False)
    monkeypatch.setattr(fwd.app_state, "router", router, raising=False)
    monkeypatch.setattr(fwd.app_state, "middleware_manager", None, raising=False)

    request = fwd.ForwardRequest(content="hi", content_type="text", source="api", user_id=OWNER_ID)
    req = MagicMock()
    req.headers = {"x-agentshroud-user-id": OWNER_ID}
    req.state = type("S", (), {})()
    req.state.agentshroud_principal = auth_mod.PRINCIPAL_AGENT
    try:
        await fwd._process_inbound(request, req)
    except Exception:
        pass
    assert request.user_id is None


# ---------------------------------------------------------------------------
# SEC-006: decided_by records the authenticated principal
# ---------------------------------------------------------------------------


def _queue_item() -> ApprovalQueueItem:
    return ApprovalQueueItem(
        request_id="r1",
        action_type="email_sending",
        description="d",
        details={},
        agent_id="openclaw",
        submitted_at="2026-12-29T00:00:00Z",
        expires_at="2026-12-30T00:00:00Z",
        status="approved",
    )


def test_owner_decision_records_owner_principal(client, monkeypatch):
    queue = MagicMock()
    queue.decide = AsyncMock(return_value=_queue_item())
    bus = MagicMock()
    bus.emit = AsyncMock()
    monkeypatch.setattr(app_state, "approval_queue", queue, raising=False)
    monkeypatch.setattr(app_state, "event_bus", bus, raising=False)
    resp = client.post(
        "/approve/r1/decide",
        headers=_bearer(OWNER_TOKEN),
        json={"request_id": "r1", "approved": True},
    )
    assert resp.status_code == 200, resp.text
    assert queue.decide.await_args.kwargs["decided_by"] == auth_mod.PRINCIPAL_OWNER


def test_agent_decision_rejected_and_never_reaches_queue(client, monkeypatch):
    queue = MagicMock()
    queue.decide = AsyncMock(return_value=_queue_item())
    monkeypatch.setattr(app_state, "approval_queue", queue, raising=False)
    resp = client.post(
        "/approve/r1/decide",
        headers=_bearer(AGENT_TOKEN),
        json={"request_id": "r1", "approved": True},
    )
    assert resp.status_code == 403
    queue.decide.assert_not_called()


@pytest.mark.asyncio
async def test_base_queue_decide_accepts_decided_by():
    from gateway.approval_queue.queue import ApprovalQueue
    from gateway.ingest_api.config import ApprovalQueueConfig
    from gateway.ingest_api.models import ApprovalRequest

    q = ApprovalQueue(ApprovalQueueConfig(enabled=True, actions=[], timeout_seconds=3600))
    item = await q.submit(
        ApprovalRequest(action_type="x", description="d", details={}, agent_id="a")
    )
    out = await q.decide(item.request_id, approved=False, decided_by="owner")
    assert out.status == "rejected"


# ---------------------------------------------------------------------------
# Startup: missing / unsafe agent token secret
# ---------------------------------------------------------------------------


def test_missing_agent_token_secret_logs_clear_error(tmp_path, monkeypatch, caplog):
    monkeypatch.setenv("GATEWAY_AGENT_TOKEN_FILE", str(tmp_path / "absent.txt"))
    monkeypatch.delenv("GATEWAY_AUTH_TOKEN_FILE", raising=False)
    with caplog.at_level(logging.ERROR, logger="agentshroud.gateway.config"):
        config = load_config()
    assert config.agent_token == ""
    msgs = " ".join(r.getMessage() for r in caplog.records if r.levelno >= logging.ERROR)
    assert "gateway_agent_token" in msgs
    assert "DISABLED" in msgs


def test_agent_token_loaded_from_secret_file(tmp_path, monkeypatch):
    f = tmp_path / "gateway_agent_token"
    f.write_text(AGENT_TOKEN + "\n")
    monkeypatch.setenv("GATEWAY_AGENT_TOKEN_FILE", str(f))
    config = load_config()
    assert config.agent_token == AGENT_TOKEN


def test_agent_token_equal_to_owner_token_is_refused(tmp_path, monkeypatch, caplog):
    owner = tmp_path / "gateway_password"
    owner.write_text(OWNER_TOKEN)
    agent = tmp_path / "gateway_agent_token"
    agent.write_text(OWNER_TOKEN)
    monkeypatch.setenv("GATEWAY_AUTH_TOKEN_FILE", str(owner))
    monkeypatch.setenv("GATEWAY_AGENT_TOKEN_FILE", str(agent))
    with caplog.at_level(logging.ERROR, logger="agentshroud.gateway.config"):
        config = load_config()
    assert config.auth_token == OWNER_TOKEN
    assert config.agent_token == ""
    assert any("must differ" in r.getMessage() for r in caplog.records)


def test_agent_token_is_not_hot_reloadable():
    from gateway.ingest_api.config import STARTUP_ONLY_FIELDS

    assert "agent_token" in STARTUP_ONLY_FIELDS


def test_agent_auth_disabled_returns_401_not_owner(monkeypatch):
    config = GatewayConfig(auth_token=OWNER_TOKEN, agent_token="")
    monkeypatch.setattr(app_state, "config", config, raising=False)
    monkeypatch.setattr(auth_mod, "rate_limiter", auth_mod.RateLimiter(max_requests=10_000))
    c = TestClient(app, raise_server_exceptions=False)
    resp = c.post("/ssh/exec", headers=_bearer(AGENT_TOKEN), json={})
    assert resp.status_code == 401


# ---------------------------------------------------------------------------
# Deployment wiring: compose + secret tooling
# ---------------------------------------------------------------------------


def _compose() -> dict:
    return yaml.safe_load((REPO_ROOT / "docker/docker-compose.yml").read_text())


def _secret_names(svc: dict) -> list[str]:
    return [s if isinstance(s, str) else s.get("source") for s in svc.get("secrets") or []]


def _env(svc: dict) -> dict:
    env = svc.get("environment") or {}
    if isinstance(env, list):
        return dict(e.split("=", 1) if "=" in e else (e, "") for e in env)
    return env


AGENT_SERVICES = ("openclaw", "hermes")


@pytest.mark.parametrize("svc", AGENT_SERVICES)
def test_agent_services_do_not_mount_owner_secret(svc):
    s = _compose()["services"][svc]
    assert "gateway_password" not in _secret_names(s)
    assert "gateway_agent_token" in _secret_names(s)
    assert not any("gateway_password" in str(v) for v in _env(s).values())


def test_openclaw_vendor_env_points_at_agent_token():
    env = _env(_compose()["services"]["openclaw"])
    assert env["OPENCLAW_GATEWAY_PASSWORD_FILE"] == "/run/secrets/gateway_agent_token"


def test_gateway_mounts_both_credentials():
    compose = _compose()
    gw = compose["services"]["gateway"]
    assert {"gateway_password", "gateway_agent_token"} <= set(_secret_names(gw))
    assert _env(gw)["GATEWAY_AGENT_TOKEN_FILE"] == "/run/secrets/gateway_agent_token"
    assert compose["secrets"]["gateway_agent_token"]["file"] == "./secrets/gateway_agent_token.txt"


def test_asb_stages_agent_token():
    asb = (REPO_ROOT / "scripts/asb").read_text()
    assert asb.count("  gateway_agent_token:\n    file: ${tmpdir}/gateway_agent_token.txt") == 2
    placeholders = asb.split("for name in gateway_password", 1)[1].split("; do", 1)[0]
    assert "gateway_agent_token" in placeholders


def test_setup_secrets_generates_agent_token():
    s = (REPO_ROOT / "docker/setup-secrets.sh").read_text()
    assert "agent-token-ensure) cmd_agent_token_ensure" in s
    assert "cmd_agent_token_ensure" in s.split("cmd_edge_ensure() {", 1)[1].split("\n}\n", 1)[0]


def test_hermes_standalone_and_secret_injection_use_agent_token():
    rs = (REPO_ROOT / "docker/bots/hermes/run-standalone.sh").read_text()
    keys = rs.split("HERMES_SECRET_KEYS=(", 1)[1].split(")", 1)[0].split()
    assert "gateway_agent_token" in keys and "gateway_password" not in keys
    inj = (REPO_ROOT / "docker/bots/hermes/agentshroud-secrets.sh").read_text()
    assert "inject GATEWAY_AUTH_TOKEN   /run/secrets/gateway_agent_token" in inj
    assert "/run/secrets/gateway_password" not in inj


def test_openclaw_start_reads_agent_token():
    s = (REPO_ROOT / "docker/scripts/start-agentshroud.sh").read_text()
    assert "/run/secrets/gateway_password" not in s
    assert "gateway_agent_token" in s


@pytest.mark.parametrize(
    "rel",
    [
        "docker/config/openclaw/cron/jobs.json",
        "docker/bots/openclaw/config/cron/jobs.json",
        "docker/scripts/agentshroud-ssh-exec.sh",
        "docker/scripts/agentshroud-ssh-write-file.sh",
    ],
)
def test_agent_side_files_never_read_owner_secret(rel):
    assert "/run/secrets/gateway_password" not in (REPO_ROOT / rel).read_text()


def test_openclaw_router_secret_is_agent_token():
    ex = yaml.safe_load((REPO_ROOT / "agentshroud.yaml.example").read_text())
    oc = ex["bots"]["openclaw"]
    assert oc["api_key_secret"] == "gateway_agent_token"  # pragma: allowlist secret
