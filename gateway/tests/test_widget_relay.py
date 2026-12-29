import json
import os
import subprocess
import sys
import threading
import urllib.error
import urllib.request
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer

import pytest

# SCRUM-856: the widget relay moved into this repo as widget_relay/ (standard
# library only, run by launchd from the checkout). Import it from there.
sys.path.insert(0, os.path.join(os.path.dirname(__file__), "..", "..", "widget_relay"))
import relay  # noqa: E402

PW, TOK = "test-gateway-pw", "test-widget-token"
OK = {
    "/status": {"status": "healthy", "version": "9.9.9"},
    "/soc/v1/health": {"status": "healthy", "services": [], "risk_score": 0},
    "/soc/v1/agents": {"agents": [{"name": "OpenClaw", "status": "healthy", "route": "x"}]},
    "/soc/v1/edge/status": {
        "enabled": True,
        "vendors": {
            "poke": {
                "enabled": True,
                "killed": False,
                "lockdown": "normal",
                "calls": 5,
                "denials": {"schema": 2},
                "clients": [{"client_id": "c"}],
            }
        },
    },
    "/soc/v1/approvals/pending": [],
    "/soc/v1/egress/pending": [],
    "/soc/v1/updates": {"current_version": "9.9.9", "available": []},
    "/soc/v1/security/risk": {"risk_score": 3, "level": "low"},
}
ROWS = (
    "agentshroud-dev-gateway\trunning\tUp 1 hour (healthy)\n"
    "agentshroud-dev-openclaw\trunning\tUp 1 hour (healthy)\n"
    "other\trunning\tUp 1 hour\n"
)


class Gateway:
    def __init__(self):
        self.routes, self.seen, self.codes = json.loads(json.dumps(OK)), [], {}
        gw = self

        class H(BaseHTTPRequestHandler):
            def log_message(self, *a):
                pass

            def _any(self):
                path = self.path.split("?")[0]
                gw.seen.append((self.command, self.path))
                code = gw.codes.get(path, 200)
                if path != "/status" and self.headers.get("Authorization") != "Bearer " + PW:
                    code = 401
                self.send_response(code)
                if code == 302:
                    self.send_header("Location", "http://127.0.0.1:1/")
                self.end_headers()
                self.wfile.write(json.dumps(gw.routes.get(path, {})).encode())

            do_GET = do_POST = do_PUT = do_DELETE = _any

        self.srv = ThreadingHTTPServer(("127.0.0.1", 0), H)
        threading.Thread(target=self.srv.serve_forever, daemon=True).start()
        self.url = f"http://127.0.0.1:{self.srv.server_address[1]}"


@pytest.fixture
def env(tmp_path, monkeypatch):
    gw = Gateway()
    pw, tok = tmp_path / "pw", tmp_path / "tok"
    for f, v in ((pw, PW), (tok, TOK)):
        f.write_text(v + "\n")
        f.chmod(0o600)
    cfg = relay.Config(
        {"GATEWAY_URL": gw.url, "GATEWAY_PASSWORD_FILE": str(pw), "WIDGET_TOKEN_FILE": str(tok)}
    )
    cfg.port = 0
    monkeypatch.setattr(
        relay.subprocess, "run", lambda *a, **k: subprocess.CompletedProcess(a, 0, ROWS, "")
    )
    yield type(
        "E",
        (),
        {
            "gw": gw,
            "cfg": cfg,
            "pw": pw,
            "tok": tok,
            "summary": lambda s: relay.build_summary(relay.Cache(cfg).get_all()),
        },
    )()
    gw.srv.shutdown()
    gw.srv.server_close()


def test_all_ok(env):
    s = env.summary()
    assert s["overall"] == "ok" and s["reasons"] == []
    assert s["gateway"] == {"up": True, "version": "9.9.9"}
    assert s["containers"] == {"healthy": 2, "total": 2, "unhealthy": []}
    assert s["agents"] == [{"name": "OpenClaw", "status": "healthy"}]
    assert s["vendors"] == {
        "edge_enabled": True,
        "active": 1,
        "killed": 0,
        "lockdown": 0,
        "calls": 5,
        "denials": 2,
    }
    assert s["pending"] == {"approvals": 0, "egress": 0}
    assert s["updates_available"] == 0 and s["risk"] == {"score": 3, "level": "low"}
    assert "T" in s["updated_at"]


def test_only_allowlisted_gets(env):
    env.summary()
    assert {m for m, _ in env.gw.seen} == {"GET"}
    assert {p for _, p in env.gw.seen} == {v[0] for v in relay.SOURCES.values()}


def test_no_secret_in_output(env):
    out = json.dumps(env.summary())
    assert PW not in out and TOK not in out


@pytest.mark.parametrize("path,code", [(p, 500) for p in OK if p != "/status"])
def test_one_failed_source_only_degrades_itself(env, path, code):
    env.gw.codes[path] = code
    s = env.summary()
    assert s["overall"] in ("ok", "warn") and s["gateway"]["up"] is True
    assert s["containers"]["total"] == 2


def test_down_when_status_fails(env):
    env.gw.codes["/status"] = 503
    assert env.summary()["overall"] == "down"


def test_gateway_unreachable(env):
    env.cfg.gateway_url = "http://127.0.0.1:1"
    s = env.summary()
    assert s["overall"] == "down" and s["agents"] is None


@pytest.mark.parametrize(
    "path,value",
    [
        ("/soc/v1/approvals/pending", [{}]),
        ("/soc/v1/egress/pending", [{}]),
        ("/soc/v1/security/risk", {"risk_score": 50, "level": "medium"}),
        (
            "/soc/v1/edge/status",
            {"enabled": True, "vendors": {"a": {"killed": True, "lockdown": "normal"}}},
        ),
        (
            "/soc/v1/edge/status",
            {"enabled": True, "vendors": {"a": {"killed": False, "lockdown": "alert"}}},
        ),
        ("/soc/v1/agents", {"agents": [{"name": "X", "status": "unhealthy"}]}),
    ],
)
def test_warn_rules(env, path, value):
    env.gw.routes[path] = value
    s = env.summary()
    assert s["overall"] == "warn" and s["reasons"]


@pytest.mark.parametrize(
    "row",
    [
        "agentshroud-dev-x\texited\tExited (1) 2 hours ago\n",
        "agentshroud-dev-x\trunning\tUp 1 hour (unhealthy)\n",
    ],
)
def test_bad_container_warns(env, monkeypatch, row):
    monkeypatch.setattr(
        relay.subprocess, "run", lambda *a, **k: subprocess.CompletedProcess(a, 0, ROWS + row, "")
    )
    s = env.summary()
    assert s["overall"] == "warn" and s["containers"]["unhealthy"] == ["agentshroud-dev-x"]


def test_no_containers_is_not_ok(env, monkeypatch):
    monkeypatch.setattr(
        relay.subprocess, "run", lambda *a, **k: subprocess.CompletedProcess(a, 0, "", "")
    )
    s = env.summary()
    assert s["containers"] is None and s["overall"] == "warn"


def test_docker_missing(env, monkeypatch):
    def boom(*a, **k):
        raise FileNotFoundError

    monkeypatch.setattr(relay.subprocess, "run", boom)
    assert env.summary()["containers"] is None


def test_cache_and_failure_cache(env):
    c = relay.Cache(env.cfg)
    c.get_all()
    n = len(env.gw.seen)
    c.get_all()
    assert len(env.gw.seen) == n
    env.cfg.cache_seconds = 0
    c.get_all()  # updates keeps its own hour-long TTL
    assert len(env.gw.seen) == 2 * n - 1


def test_wrong_password_degrades(env):
    env.pw.write_text("wrong")
    s = env.summary()
    assert s["gateway"]["up"] is True and s["overall"] == "warn" and s["agents"] is None


def test_no_redirects(env):
    env.gw.codes["/soc/v1/agents"] = 302
    assert env.summary()["agents"] is None


def test_open_permissions_refused(env):
    env.pw.chmod(0o644)
    s = env.summary()
    assert s["agents"] is None and any("chmod 600" in r for r in s["reasons"])
    assert all(a == "/status" for _, a in env.gw.seen)


def test_secret_path_must_be_a_regular_file(tmp_path):
    # SCRUM-856: the path is normalised and must name a regular file, so a
    # directory or a dangling path is refused without reading anything.
    d = tmp_path / "dir"
    d.mkdir(mode=0o700)
    for bad in (d, tmp_path / "missing", tmp_path / "dangling"):
        if bad.name == "dangling":
            bad.symlink_to(tmp_path / "nowhere")
        with pytest.raises(relay.SourceError) as e:
            relay.read_secret(str(bad))
        assert str(e.value) in ("secret file missing", "secret file unreadable")
    good = tmp_path / "pw"
    good.write_text("s3cret\n")
    good.chmod(0o600)
    assert relay.read_secret(str(good)) == "s3cret"


@pytest.mark.parametrize(
    "url",
    [
        "http://example.com:9080",
        "http://127.0.0.1:8080",
        "http://localhost:8080",
        "http://127.0.0.1:9080/x",
        "ftp://127.0.0.1",
    ],
)
def test_config_refuses(url):
    with pytest.raises(relay.ConfigError):
        relay.Config({"GATEWAY_URL": url})


def test_prod_needs_flag():
    assert relay.Config({"GATEWAY_URL": "http://127.0.0.1:8080", "ALLOW_PROD": "1"})


def call(env, path, headers=None):
    srv = relay.serve(env.cfg)
    threading.Thread(target=srv.serve_forever, daemon=True).start()
    try:
        req = urllib.request.Request(
            f"http://127.0.0.1:{srv.server_address[1]}{path}", headers=headers or {}
        )
        with urllib.request.urlopen(req, timeout=10) as r:
            return r.status, json.loads(r.read())
    except urllib.error.HTTPError as e:
        with e:
            return e.code, json.loads(e.read())
    finally:
        srv.shutdown()
        srv.server_close()


def test_http(env, capfd):
    assert call(env, "/healthz") == (200, {"status": "ok"})
    assert call(env, "/summary")[0] == 401
    assert call(env, "/summary?token=nope")[0] == 401
    assert call(env, "/summary", {"Authorization": "Bearer " + PW})[0] == 401
    assert call(env, "/nope")[0] == 404
    code, body = call(env, "/summary", {"Authorization": "Bearer " + TOK})
    assert code == 200 and body["overall"] == "ok"
    assert call(env, "/summary?token=" + TOK)[0] == 200
    out = capfd.readouterr()
    assert TOK not in out.out + out.err and PW not in out.out + out.err


def test_http_token_missing_or_same_as_password(env):
    env.tok.unlink()
    assert call(env, "/summary")[0] == 503
    env.tok.write_text(PW)
    env.tok.chmod(0o600)
    assert call(env, "/summary?token=" + PW)[0] == 503


def test_post_rejected(env):
    srv = relay.serve(env.cfg)
    threading.Thread(target=srv.serve_forever, daemon=True).start()
    req = urllib.request.Request(
        f"http://127.0.0.1:{srv.server_address[1]}/summary", data=b"x", method="POST"
    )
    with pytest.raises(urllib.error.HTTPError) as e:
        urllib.request.urlopen(req, timeout=10)
    e.value.close()
    assert e.value.code == 501
    srv.shutdown()
    srv.server_close()


class _GoneClient:
    """A socket file whose peer already hung up (SCRUM-856)."""

    def __init__(self, exc):
        self.exc = exc

    def write(self, _data):
        raise self.exc

    def flush(self):
        pass


@pytest.mark.parametrize(
    "exc", [BrokenPipeError(32, "Broken pipe"), ConnectionResetError(54, "reset")]
)
def test_send_to_a_client_that_hung_up_does_not_raise(exc):
    # 2026-12-20/21: a widget closed its connection before the reply, and
    # _send's write raised BrokenPipeError, which http.server logged as a
    # full traceback. A vanished client is normal; it must be ignored.
    handler_cls = relay.make_handler(None, None)
    h = object.__new__(handler_cls)
    h.command = "GET"
    h.request_version = "HTTP/1.1"
    h.requestline = "GET /summary HTTP/1.1"
    h.client_address = ("127.0.0.1", 0)
    h.wfile = _GoneClient(exc)
    h._send(200, {"ok": True})
    assert h.close_connection is True
