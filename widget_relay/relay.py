# Copyright © 2026 Isaiah Dallas Jefferson, Jr. AgentShroud™. All rights reserved.
# AgentShroud™ is a trademark of Isaiah Dallas Jefferson, Jr. (USPTO Serial No. 99728633)
# Patent Pending — U.S. Provisional Application No. 64/018,744
"""Read-only AgentShroud status relay for home-screen widgets.

Holds the gateway password on this Mac and serves a few non-secret fields.
Only a fixed list of GET paths is ever sent to the gateway. Standard library only.
"""

import hmac
import json
import logging
import os
import pathlib
import stat
import subprocess
import threading
import time
import urllib.error
import urllib.parse
import urllib.request
from concurrent.futures import ThreadPoolExecutor
from datetime import datetime, timezone
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer

log = logging.getLogger("relay")

# name -> (GET path, needs auth, cache seconds or None for the default)
SOURCES = {
    "status": ("/status", False, None),
    "health": ("/soc/v1/health", True, None),
    "agents": ("/soc/v1/agents?mode=auto", True, None),
    "edge": ("/soc/v1/edge/status", True, None),
    "approvals": ("/soc/v1/approvals/pending", True, None),
    "egress": ("/soc/v1/egress/pending", True, None),
    # The gateway asks GitHub on every call, so ask rarely.
    "updates": ("/soc/v1/updates", True, 3600),
    "risk": ("/soc/v1/security/risk", True, None),
}
DOCKER_TTL = None
MAX_BODY = 2_000_000
PROD_PORT = 8080


class ConfigError(Exception):
    pass


class SourceError(Exception):
    """Carries a short, secret-free reason."""


def load_env_file(path):
    out = {}
    p = pathlib.Path(path)
    if p.exists():
        for line in p.read_text().splitlines():
            line = line.strip()
            if line and not line.startswith("#") and "=" in line:
                k, v = line.split("=", 1)
                out[k.strip()] = v.strip()
    return out


class Config:
    def __init__(self, values):
        g = lambda k, d: values.get(k) or d  # noqa: E731
        base = "~/.config/agentshroud-widget-relay/"
        self.gateway_url = g("GATEWAY_URL", "http://127.0.0.1:9080").rstrip("/")
        self.password_file = os.path.expanduser(g("GATEWAY_PASSWORD_FILE", base + "gateway_password"))
        self.token_file = os.path.expanduser(g("WIDGET_TOKEN_FILE", base + "widget_token"))
        self.container_prefix = g("CONTAINER_PREFIX", "agentshroud-dev-")
        self.docker_host = values.get("DOCKER_HOST") or ""
        self.port = int(g("PORT", "9091"))
        self.cache_seconds = float(g("CACHE_SECONDS", "60"))
        self.timeout = float(g("SOURCE_TIMEOUT", "5"))
        allow_prod = g("ALLOW_PROD", "0") == "1"
        u = urllib.parse.urlsplit(self.gateway_url)
        # The password is sent to this URL, so it must be this machine.
        if u.scheme not in ("http", "https") or u.hostname not in ("127.0.0.1", "localhost", "::1"):
            raise ConfigError("GATEWAY_URL must be http(s) on localhost")
        if u.path or u.query or u.username:
            raise ConfigError("GATEWAY_URL must be just scheme://host:port")
        port = u.port or (443 if u.scheme == "https" else 80)
        if port == PROD_PORT and not allow_prod:
            raise ConfigError("GATEWAY_URL is the prod gateway (port 8080); set ALLOW_PROD=1 to use it")

    @classmethod
    def load(cls, env=None):
        here = pathlib.Path(__file__).resolve().parent
        vals = load_env_file(os.environ.get("RELAY_ENV_FILE") or here / "relay.env")
        env = os.environ if env is None else env
        # DOCKER_HOST is inherited from the shell only if set for the relay.
        for k in ("GATEWAY_URL", "GATEWAY_PASSWORD_FILE", "WIDGET_TOKEN_FILE", "CONTAINER_PREFIX",
                  "PORT", "CACHE_SECONDS", "SOURCE_TIMEOUT", "ALLOW_PROD", "DOCKER_HOST"):
            if env.get(k):
                vals[k] = env[k]
        return cls(vals)


def read_secret(path):
    """Read a secret file. Errors never include its contents."""
    try:
        mode = os.stat(path).st_mode
    except OSError:
        raise SourceError("secret file missing") from None
    if mode & (stat.S_IRWXG | stat.S_IRWXO):
        raise SourceError("secret file must be chmod 600")
    try:
        # Normalise the configured path and require a regular file
        # (CWE-22 hygiene; the path comes from the owner's relay.env).
        p = pathlib.Path(path).resolve(strict=True)
        if not p.is_file():
            raise SourceError("secret file unreadable")
        value = p.read_text().strip()
    except (OSError, UnicodeDecodeError):
        raise SourceError("secret file unreadable") from None
    if not value or any(ord(c) < 33 or ord(c) > 126 for c in value):
        raise SourceError("secret file is empty or malformed")
    return value


class _NoRedirect(urllib.request.HTTPRedirectHandler):
    def redirect_request(self, *a, **k):
        return None  # never forward the Authorization header anywhere else


_opener = urllib.request.build_opener(urllib.request.ProxyHandler({}), _NoRedirect)


def fetch_json(cfg, path, auth):
    req = urllib.request.Request(cfg.gateway_url + path, method="GET")
    if auth:
        req.add_header("Authorization", "Bearer " + read_secret(cfg.password_file))
    try:
        with _opener.open(req, timeout=cfg.timeout) as r:
            body = r.read(MAX_BODY + 1)
        if len(body) > MAX_BODY:
            raise SourceError("response too large")
        return json.loads(body)
    except urllib.error.HTTPError as e:
        raise SourceError(f"http {e.code}") from None
    except (urllib.error.URLError, OSError):
        raise SourceError("unreachable") from None
    except ValueError:
        raise SourceError("bad json") from None


def fetch_containers(cfg):
    """`docker ps -a`, kept to names starting with the prefix."""
    cmd = ["docker", "ps", "-a", "--filter", "name=^/?" + cfg.container_prefix,
           "--format", "{{.Names}}\t{{.State}}\t{{.Status}}"]
    env = {k: v for k, v in os.environ.items() if k != "DOCKER_HOST"}
    if cfg.docker_host:
        env["DOCKER_HOST"] = cfg.docker_host
    try:
        p = subprocess.run(cmd, capture_output=True, text=True, timeout=cfg.timeout + 3, env=env)
    except (OSError, subprocess.TimeoutExpired):
        raise SourceError("docker unavailable") from None
    if p.returncode != 0:
        raise SourceError("docker error")
    rows = []
    for line in p.stdout.splitlines():
        parts = line.split("\t")
        if len(parts) == 3 and parts[0].startswith(cfg.container_prefix):
            rows.append({"name": parts[0], "state": parts[1], "status": parts[2]})
    if not rows:
        raise SourceError("no containers found with that prefix")
    return rows


def container_ok(c):
    s = c["status"].lower()
    return c["state"] == "running" and "unhealthy" not in s and "health: starting" not in s


class Cache:
    """Per-source cache; failures are cached too, so a dead gateway is not hammered."""

    def __init__(self, cfg, fetchers=None):
        self.cfg = cfg
        self._fetchers = fetchers or self._default_fetchers()
        self._data = {}
        self._lock = threading.Lock()

    def _default_fetchers(self):
        f = {n: (lambda p=p, a=a: fetch_json(self.cfg, p, a)) for n, (p, a, _) in SOURCES.items()}
        f["docker"] = lambda: fetch_containers(self.cfg)
        return f

    def _run(self, name):
        try:
            return (True, self._fetchers[name]())
        except SourceError as e:
            return (False, str(e))
        except Exception as e:  # unexpected: keep only the type, not its text
            log.warning("source %s failed: %s", name, type(e).__name__)
            return (False, "error")

    def get_all(self):
        with self._lock:
            now = time.monotonic()
            stale = []
            for name in self._fetchers:
                ttl = SOURCES[name][2] if name in SOURCES else DOCKER_TTL
                ttl = self.cfg.cache_seconds if ttl is None else ttl
                hit = self._data.get(name)
                # A failed source is retried on the normal schedule.
                if hit is None or now - hit[0] >= (ttl if hit[1][0] else self.cfg.cache_seconds):
                    stale.append(name)
            if stale:
                with ThreadPoolExecutor(max_workers=len(stale)) as ex:
                    for name, res in zip(stale, ex.map(self._run, stale)):
                        self._data[name] = (now, res)
            return {n: r for n, (_, r) in self._data.items()}


def _num(v):
    return v if isinstance(v, (int, float)) and not isinstance(v, bool) else 0


def build_summary(data, now=None):
    """Pure: results dict -> flat widget JSON. A failed source nulls its own field."""

    def get(name, kind):
        ok, v = data.get(name, (False, "not fetched"))
        return v if ok and isinstance(v, kind) else None

    unavailable = {}
    for name, (ok, v) in data.items():
        if not ok:
            unavailable[name] = v
    reasons, warn, down = [], False, False

    st = get("status", dict)
    up = bool(st) and st.get("status") == "healthy"
    gateway = {"up": up, "version": (st or {}).get("version")}
    if not up:
        down = True
        reasons.append("gateway down")

    rows = get("docker", list)
    containers = None
    if rows is not None:
        bad = [c["name"] for c in rows if not container_ok(c)]
        containers = {"healthy": len(rows) - len(bad), "total": len(rows), "unhealthy": bad}
        if bad:
            warn = True
            reasons.append("unhealthy containers: " + ", ".join(bad))
    else:
        warn = True
        reasons.append("containers unknown: " + unavailable.get("docker", "bad data"))

    ag = get("agents", dict)
    agents = None
    if ag is not None and isinstance(ag.get("agents"), list):
        agents = [{"name": a.get("name"), "status": a.get("status")} for a in ag["agents"] if isinstance(a, dict)]
        bad = [str(a["name"]) for a in agents if a["status"] in ("unhealthy", "stopped")]
        if bad:
            warn = True
            reasons.append("agents down: " + ", ".join(bad))

    ed = get("edge", dict)
    vendors = None
    if ed is not None:
        vs = [v for v in (ed.get("vendors") or {}).values() if isinstance(v, dict)]
        locked = [v for v in vs if v.get("lockdown") not in (None, "normal", "unknown")]
        killed = [v for v in vs if v.get("killed")]
        vendors = {
            "edge_enabled": bool(ed.get("enabled")),
            "active": sum(1 for v in vs if v.get("enabled") and not v.get("killed")
                          and v.get("lockdown") != "suspended" and v.get("clients")),
            "killed": len(killed),
            "lockdown": len(locked),
            "calls": sum(_num(v.get("calls")) for v in vs),
            "denials": sum(_num(n) for v in vs for n in (v.get("denials") or {}).values()),
        }
        if killed:
            warn = True
            reasons.append(f"{len(killed)} vendor(s) killed")
        if locked:
            warn = True
            reasons.append(f"{len(locked)} vendor(s) in lockdown")

    ap, eg = get("approvals", list), get("egress", list)
    pending = {"approvals": None if ap is None else len(ap), "egress": None if eg is None else len(eg)}
    if any(pending.values()):
        warn = True
        reasons.append(f"pending: {pending['approvals'] or 0} approvals, {pending['egress'] or 0} egress")

    upd = get("updates", dict)
    updates = None
    if upd is not None and "check_error" not in upd:
        av = upd.get("available")
        updates = len(av) if isinstance(av, list) else None

    rk = get("risk", dict)
    risk = None
    if rk is not None:
        risk = {"score": rk.get("risk_score"), "level": rk.get("level")}
        if risk["level"] != "low":
            warn = True
            reasons.append(f"risk {risk['level']}")

    # Unknown is not OK. Updates and the (informational) SOC health are exempt.
    for name in ("agents", "edge", "approvals", "egress", "risk"):
        if name in unavailable:
            warn = True
            reasons.append(f"{name} unknown: {unavailable[name]}")

    soc = get("health", dict)
    return {
        "overall": "down" if down else "warn" if warn else "ok",
        "reasons": reasons,
        "gateway": gateway,
        "containers": containers,
        "agents": agents,
        "vendors": vendors,
        "pending": pending,
        "updates_available": updates,
        "risk": risk,
        "soc_health": soc.get("status") if soc else None,
        "updated_at": (now or datetime.now(timezone.utc)).isoformat(timespec="seconds"),
    }


def make_handler(cfg, cache):
    class Handler(BaseHTTPRequestHandler):
        server_version = "relay"
        sys_version = ""
        timeout = 15

        def log_message(self, *a):  # request lines may carry ?token=
            pass

        def _send(self, code, obj):
            body = json.dumps(obj).encode()
            self.send_response(code)
            self.send_header("Content-Type", "application/json")
            self.send_header("Content-Length", str(len(body)))
            self.send_header("Cache-Control", "no-store")
            try:
                self.end_headers()
                if self.command != "HEAD":
                    self.wfile.write(body)
            except (BrokenPipeError, ConnectionResetError):
                # The widget hung up before the reply (SCRUM-856). Normal for a
                # poller; drop the connection instead of logging a traceback.
                self.close_connection = True

        def _authorized(self, query):
            try:
                want = read_secret(cfg.token_file)
            except SourceError as e:
                return None, str(e)
            try:
                if hmac.compare_digest(want, read_secret(cfg.password_file)):
                    return None, "widget token must differ from the gateway password"
            except SourceError:
                pass  # no password yet: nothing to compare with
            h = self.headers.get("Authorization", "")
            got = h[7:].strip() if h.startswith("Bearer ") else (query.get("token") or [""])[0]
            return hmac.compare_digest(got.encode(), want.encode()), ""

        def do_GET(self):
            u = urllib.parse.urlsplit(self.path)
            if u.path == "/healthz":
                return self._send(200, {"status": "ok"})
            if u.path != "/summary":
                return self._send(404, {"error": "not found"})
            ok, why = self._authorized(urllib.parse.parse_qs(u.query))
            if ok is None:
                return self._send(503, {"error": why})
            if not ok:
                return self._send(401, {"error": "unauthorized"})
            self._send(200, build_summary(cache.get_all()))

        do_HEAD = do_GET

    return Handler


def serve(cfg, cache=None):
    cache = cache or Cache(cfg)
    return ThreadingHTTPServer(("127.0.0.1", cfg.port), make_handler(cfg, cache))


def main():
    logging.basicConfig(level=logging.INFO, format="%(asctime)s %(message)s")
    try:
        cfg = Config.load()
    except (ConfigError, ValueError) as e:
        raise SystemExit(f"config: {e}")
    log.info("relay on 127.0.0.1:%s -> %s, containers %s*", cfg.port, cfg.gateway_url, cfg.container_prefix)
    try:
        serve(cfg).serve_forever()
    except KeyboardInterrupt:
        pass


if __name__ == "__main__":
    main()
