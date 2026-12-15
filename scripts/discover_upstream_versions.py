#!/usr/bin/env python3
# Copyright © 2026 Isaiah Dallas Jefferson, Jr. AgentShroud™. All rights reserved.
# AgentShroud™ is a trademark of Isaiah Dallas Jefferson, Jr. (USPTO Serial No. 99728633)
# Patent Pending — U.S. Provisional Application No. 64/018,744
"""Discover the latest upstream releases of the tools AgentShroud wraps.

WHY THIS EXISTS (owner escalation 2026-09-15)
---------------------------------------------
For seven weeks every Sunday upgrade reported PASS while rebuilding the SAME
upstream version. OPENCLAW_VERSION was introduced as 2026.7.1 on 2026-07-29 and
moved exactly once since — to 2026.7.1-2, a downstream rebuild counter — while
npm had shipped 2026.8.1, 2026.8.2, 2026.9.1, 2026.9.2, 2026.9.3 and 2026.9.4.
HERMES_VERSION moved once, in a feature PR, never in a Sunday run.

The cause was architectural, not an oversight by any one run:
sunday-upgrade-apply.sh says of itself "the agent proposes versions; this script
disposes" — it builds whatever docker/versions.env already says and never asks
what the latest release is. Version discovery was delegated to an LLM session's
judgement, and the deterministic gates then verified only that the rebuild
worked. Rebuilding an identical version passes every one of those gates.

So discovery belongs HERE: mechanical, verifiable, no judgement required.

Sources (authoritative, matching how each tool is actually installed):
  OpenClaw — the npm registry. docker/bots/openclaw/Dockerfile:141 runs
             `npm install -g openclaw@${OPENCLAW_VERSION}` and then asserts the
             installed version equals the pin, so npm IS the source of truth.
  Hermes   — Docker Hub tags for nousresearch/hermes-agent, which publishes
             date-based tags (vYYYY.M.D). docker/versions.env pins an immutable
             sha256 digest; this resolves the newest tag and its digest.

Stable only: a pre-release (-beta/-rc/-alpha/-dev/-next) is never proposed for
an unattended production upgrade.

Usage:
    python3 scripts/discover_upstream_versions.py              # human report
    python3 scripts/discover_upstream_versions.py --json
    python3 scripts/discover_upstream_versions.py --shell      # KEY=VALUE for bash eval

Exit codes:
    0  discovery succeeded (whether or not anything is behind)
    1  no source could be reached — callers must treat this as "unknown",
       never as "already current"
"""

from __future__ import annotations

import argparse
import contextlib
import json
import re
import socket
import subprocess
import sys
import threading
import time
from collections.abc import Callable, Iterator
from pathlib import Path
from typing import Any, Optional, TypeVar

_T = TypeVar("_T")

# Hard wall-clock bound per fetch attempt, enforced from OUTSIDE the call.
# 2026-10-16 on marvin: the Sunday job's `python3` (Homebrew 3.15 / OpenSSL
# 4.0.3) sat for 10+ minutes at 0% CPU inside a single urlopen(timeout=60) to
# hub.docker.com — the socket was in CLOSE_WAIT on an IPv6 Cloudflare address
# and the read never returned. A socket timeout does not cover every state an
# SSL read can block in, and urllib also walks every resolved address
# sequentially (an attempt with timeout=20 was observed to take 84s). An
# unattended run has no one to notice a hang; it would sit until
# sunday-upgrade.sh's 180-minute watchdog killed the whole session.
FETCH_DEADLINE_S = 90.0

# Set inside _ipv4_only(); read by curl-based fetches, which bypass getaddrinfo.
_FORCE_IPV4 = False

# Bounded retry for the two upstream fetches. 2026-10-16 on marvin: two
# consecutive runs failed the Hermes lookup ("<urlopen error timed out>", then
# "SSL: UNEXPECTED_EOF_WHILE_READING") while the identical URL succeeded 10/10
# from both urllib and curl immediately before and after. This host has a
# documented pattern of intermittent transport failures (scripts/sunday-
# upgrade.sh retries `git fetch` 5x for the same reason). A single-shot fetch
# turns one blip into "latest = UNKNOWN" for the whole unattended Sunday run,
# and the no-op gate in sunday-upgrade-apply.sh then cannot tell "behind" from
# "already current". ~35s of total backoff is negligible against a weekly job.
RETRY_ATTEMPTS = 4
RETRY_DELAYS: tuple[float, ...] = (5, 10, 20)

NPM_PACKAGE = "openclaw"
HERMES_REPO = "nousresearch/hermes-agent"
DOCKERHUB_TAGS = (
    "https://hub.docker.com/v2/repositories/{repo}/tags"
    "?page_size=100&ordering=last_updated"
)

# A hyphenated suffix that is a pure integer is a downstream patch release
# (OpenClaw publishes e.g. 2026.7.1-2 as a real release; the running container
# reports exactly that string). Anything alphabetic after the hyphen is a
# pre-release and must never ship unattended.
_PRERELEASE_RE = re.compile(r"-(?![0-9]+$)", re.IGNORECASE)
_HERMES_TAG_RE = re.compile(r"^v(\d+(?:\.\d+)+)$")


# ── pure selection logic ──────────────────────────────────────────────────────
def is_stable(version: Optional[str]) -> bool:
    """True when ``version`` is a shippable release rather than a pre-release."""
    if not version:
        return False
    return not _PRERELEASE_RE.search(version)


def _sortable(version: str) -> Optional[tuple[int, ...]]:
    """Version -> comparable int tuple, or None if not numeric.

    A trailing ``-N`` patch counter becomes an extra component so that
    2026.7.1-2 sorts ABOVE 2026.7.1, which is the real publication order.
    """
    base, _, suffix = version.partition("-")
    try:
        parts = [int(p) for p in base.split(".")]
    except ValueError:
        return None
    parts.append(int(suffix) if suffix.isdigit() else 0)
    return tuple(parts)


def pick_latest_stable(versions: list[str]) -> Optional[str]:
    """Newest stable release from an npm version list, or None."""
    best: Optional[str] = None
    best_key: Optional[tuple[int, ...]] = None
    for v in versions:
        if not is_stable(v):
            continue
        key = _sortable(v)
        if key is None:
            continue
        if best_key is None or key > best_key:
            best, best_key = v, key
    return best


def pick_latest_hermes_tag(tags: list[str]) -> Optional[str]:
    """Newest ``vYYYY.M.D`` Docker tag, ignoring floating tags.

    'latest' and 'main' move under you — pinning to them would defeat the point
    of having a pin at all.
    """
    best: Optional[str] = None
    best_key: Optional[tuple[int, ...]] = None
    for tag in tags:
        m = _HERMES_TAG_RE.match(tag)
        if not m:
            continue
        try:
            key = tuple(int(p) for p in m.group(1).split("."))
        except ValueError:
            continue
        if best_key is None or key > best_key:
            best, best_key = tag, key
    return best


# ── network fetches ───────────────────────────────────────────────────────────
def fetch_npm_versions(package: str = NPM_PACKAGE) -> list[str]:
    """All published versions of an npm package (via the npm CLI)."""
    out = subprocess.run(
        ["npm", "view", package, "versions", "--json"],
        capture_output=True,
        text=True,
        timeout=120,
    )
    if out.returncode != 0:
        raise RuntimeError(f"npm view {package} failed: {out.stderr.strip()[:200]}")
    data = json.loads(out.stdout)
    return [data] if isinstance(data, str) else list(data)


def fetch_dockerhub_tags(repo: str = HERMES_REPO) -> list[dict[str, Any]]:
    """Tag records for a Docker Hub repository, newest first (via curl).

    curl, not urllib: 2026-10-23 on marvin every Python HTTPS read to
    hub.docker.com hung (Homebrew 3.15 and /usr/bin/python3 alike) while curl
    fetched the same URL in 0.2s, so Hermes came back UNKNOWN after ~6.5 minutes
    of retries. The deadline/retry guards below still bound it.
    """
    url = DOCKERHUB_TAGS.format(repo=repo)
    cmd = [
        "curl",
        "--fail",
        "--silent",
        "--show-error",
        "--location",
        "--max-time",
        "60",
    ]
    if _FORCE_IPV4:
        cmd.append("-4")
    out = subprocess.run(
        cmd + [url], capture_output=True, text=True, timeout=90, check=False
    )
    if out.returncode != 0:
        raise RuntimeError(
            f"curl {url} failed (exit {out.returncode}): {out.stderr.strip()[:200]}"
        )
    return json.loads(out.stdout).get("results", [])


def _digest_for_tag(tags: list[dict[str, Any]], tag: str) -> Optional[str]:
    for rec in tags:
        if rec.get("name") == tag:
            return rec.get("digest")
    return None


def _call_with_deadline(fn: Callable[[], _T], seconds: float) -> _T:
    """Run ``fn`` in a daemon thread; raise ``TimeoutError`` if it outlives ``seconds``.

    The hung thread is abandoned (daemon, so it cannot keep the process alive
    at exit). This is the only bound that holds when the socket layer itself
    stops honouring its timeout — see FETCH_DEADLINE_S.
    """
    outcome: dict[str, Any] = {}

    def _run() -> None:
        try:
            outcome["value"] = fn()
        except BaseException as exc:  # noqa: BLE001 - re-raised in the caller
            outcome["error"] = exc

    worker = threading.Thread(target=_run, name="discover-fetch", daemon=True)
    worker.start()
    worker.join(seconds)
    if worker.is_alive():
        raise TimeoutError(f"fetch exceeded hard deadline of {seconds:g}s")
    if "error" in outcome:
        raise outcome["error"]
    return outcome["value"]


@contextlib.contextmanager
def _ipv4_only() -> Iterator[None]:
    """Force AF_INET for name resolution inside the block.

    Every Docker Hub failure seen on marvin (timeout, SSL EOF, the CLOSE_WAIT
    hang) was on an IPv6 path; `curl -4` to the same URL succeeded 100% of the
    time. Used from the SECOND attempt onwards — the first attempt keeps the
    system default so a healthy dual-stack host is never second-guessed.
    """
    global _FORCE_IPV4
    original = socket.getaddrinfo

    def _getaddrinfo_v4(
        host: Any,
        port: Any,
        family: int = 0,
        type: int = 0,
        proto: int = 0,
        flags: int = 0,
    ) -> Any:
        return original(host, port, socket.AF_INET, type, proto, flags)

    socket.getaddrinfo = _getaddrinfo_v4  # type: ignore[assignment]
    _FORCE_IPV4 = True  # curl resolves names itself; tell it with -4
    try:
        yield
    finally:
        socket.getaddrinfo = original  # type: ignore[assignment]
        _FORCE_IPV4 = False


def _guarded_fetch(fetch: Callable[[], _T], attempt: int, deadline: float) -> _T:
    """One attempt of ``fetch``: hard-bounded, IPv4-only after the first failure."""
    ctx = _ipv4_only() if attempt >= 1 else contextlib.nullcontext()
    with ctx:
        return _call_with_deadline(fetch, deadline)


def _retry(
    fn: Callable[[int], _T],
    *,
    attempts: int = RETRY_ATTEMPTS,
    delays: tuple[float, ...] = RETRY_DELAYS,
    sleep: Callable[[float], Any] = time.sleep,
) -> _T:
    """Call ``fn(attempt)`` up to ``attempts`` times; re-raise the last error if all fail.

    ``attempt`` is 0-based so a callee can change strategy on retries.
    ``delays[i]`` is slept after the i-th failure (the last delay repeats if
    there are more gaps than delays). ``sleep`` is injectable so tests never
    actually wait.
    """
    if attempts < 1:
        raise ValueError("attempts must be >= 1")
    last_exc: Optional[BaseException] = None
    for i in range(attempts):
        try:
            return fn(i)
        except Exception as exc:  # noqa: BLE001 - retried, then re-raised
            last_exc = exc
            if i < attempts - 1:
                delay = delays[min(i, len(delays) - 1)] if delays else 0
                print(
                    f"[discover] attempt {i + 1}/{attempts} failed ({str(exc)[:80]}) "
                    f"— retrying in {delay}s",
                    file=sys.stderr,
                )
                sleep(delay)
    assert last_exc is not None  # attempts >= 1 guarantees a raise or a return
    raise last_exc


# ── discovery ─────────────────────────────────────────────────────────────────
def discover(
    fetch_npm: Callable[[], list[str]] = fetch_npm_versions,
    fetch_hub: Callable[[], list[dict[str, Any]]] = fetch_dockerhub_tags,
    sleep: Callable[[float], Any] = time.sleep,
    deadline: float = FETCH_DEADLINE_S,
) -> dict[str, Any]:
    """Resolve the latest stable release of each wrapped tool.

    Each entry is independent: one source being unreachable must not mask the
    other. A failed lookup reports ``error`` and a null version — "unknown",
    never "already current", which would silently re-introduce the exact no-op
    this module exists to prevent.
    """
    result: dict[str, Any] = {}

    try:
        result["openclaw"] = {
            "latest": pick_latest_stable(
                _retry(lambda i: _guarded_fetch(fetch_npm, i, deadline), sleep=sleep)
            ),
            "source": f"npm:{NPM_PACKAGE}",
            "error": None,
        }
    except Exception as exc:  # noqa: BLE001 - reported, not swallowed
        result["openclaw"] = {
            "latest": None,
            "source": f"npm:{NPM_PACKAGE}",
            "error": str(exc),
        }

    try:
        tags = _retry(lambda i: _guarded_fetch(fetch_hub, i, deadline), sleep=sleep)
        latest = pick_latest_hermes_tag([t.get("name", "") for t in tags])
        result["hermes"] = {
            "latest": latest,
            "digest": _digest_for_tag(tags, latest) if latest else None,
            "source": f"dockerhub:{HERMES_REPO}",
            "error": None,
        }
    except Exception as exc:  # noqa: BLE001
        result["hermes"] = {
            "latest": None,
            "digest": None,
            "source": f"dockerhub:{HERMES_REPO}",
            "error": str(exc),
        }

    return result


# ── full inventory: every pin in the repo ─────────────────────────────────────
# Owner escalation 2026-12-15: "the unattended upgrade has not completed once".
# Every dev report since 2026-11-22 was PARTIAL with the same tail (Fluent Bit,
# Wazuh, ClamAV, Conduit, base-image digests "NOT INVENTORIED this run"): only
# the two wrapped agents above had mechanical discovery, and the rest was left
# to an LLM session that spent its 90-minute budget on builds first. The same
# defect class as the seven-week no-op, one layer down.
#
# build_inventory() gives EVERY pin a row — a pin with no configured source is
# a row with status UNKNOWN, never an absence — and apply_inventory() writes
# every bump that needs no judgement. What needs judgement is a row, too:
#   HELD                  owner policy requires review (Conduit's new hooks)
#   UPSTREAM_UNPUBLISHED  released, but the artifact we install is not out yet
#   REPORT_ONLY           tracked elsewhere (Debian, Dependabot) or a floor
# Statuses: CURRENT, BEHIND, UPDATED (after --apply), UNKNOWN, and the three above.

#: Dockerfile ``ARG *_VERSION=`` pins -> (GitHub repo, "releases"|"tags", major or None).
GITHUB_ARG_PINS: dict[str, tuple[str, str, Optional[int]]] = {
    "TRIVY_VERSION": ("aquasecurity/trivy", "releases", None),
    "SYFT_VERSION": ("anchore/syft", "releases", None),
    "COSIGN_VERSION": ("sigstore/cosign", "releases", None),
    # Deliberately held on 2.x: the bootstrap verifies with 2.x verify-blob
    # flags (gateway/Dockerfile comment, SCRUM-100). Newest 2.x still applies.
    "COSIGN_BOOTSTRAP_VERSION": ("sigstore/cosign", "releases", 2),
    "FALCO_VERSION": ("falcosecurity/falco", "releases", None),
    "FALCOCTL_VERSION": ("falcosecurity/falcoctl", "releases", None),
    "FLUENT_BIT_VERSION": ("fluent/fluent-bit", "releases", None),
    "SLSA_VERSION": ("slsa-framework/slsa-verifier", "releases", None),
    "DOCKER_CLI_VERSION": ("docker/cli", "tags", None),
}
WAZUH_REPO = "wazuh/wazuh"
WAZUH_DEB = "https://packages.wazuh.com/{major}.x/apt/pool/main/w/wazuh-agent/wazuh-agent_{v}-1_arm64.deb"
#: Minimums the build asserts against; the build installs the newest package.
FLOOR_ARG_PINS = {"OP_CLI_MIN_VERSION"}
#: Our own build args, or pins that live in docker/versions.env (agent rows).
NOT_UPSTREAM_ARGS = {
    "AGENTSHROUD_VERSION",
    "OPENCLAW_VERSION",
    "HERMES_VERSION",
    "WAZUH_VERSION",
}
#: Image lines that move to the newest tag line on their own: build-only Go
#: stages and the edge sidecar. Runtime bases (python, node) only refresh their
#: digest; a newer line is reported as a note — it needs a tested migration.
AUTO_LINE_REPOS = {"library/golang", "tailscale/tailscale"}
#: Digest-only pins and the tag whose digest they follow. tecnativa rebuilds
#: `latest` for HAProxy security fixes while its semver tag (v0.5.0, 2026-07)
#: never moves, so newest-semver would pin a stale build.
UNTAGGED_TRACK = {"tecnativa/docker-socket-proxy": "latest"}
_EXCLUDED_DIRS = {
    "docs",
    "graphify-out",
    ".obsidian-vaults",
    ".obsidian-personal",
    "node_modules",
    ".git",
}
_ARG_RE = re.compile(r"^ARG\s+([A-Z0-9_]*VERSION[A-Z0-9_]*)=(\S+)", re.MULTILINE)
_IMAGE_RE = re.compile(
    r"(?:^FROM\s+(?:--platform=\S+\s+)?|^\s*image:\s*[\"']?)"
    r"(?P<name>[a-z0-9][a-z0-9._/-]*)(?::(?P<tag>[A-Za-z0-9._-]+))?@sha256:(?P<digest>[0-9a-f]{64})",
    re.MULTILINE,
)
_WAZUH_IMAGE_RE = re.compile(r"\b(wazuh/wazuh-(?:manager|agent)):(\d+(?:\.\d+)+)\b")
_WAZUH_APT_RE = re.compile(r"packages\.wazuh\.com/(\d+)\.x/apt/")


class LiveSources:
    """Network lookups for build_inventory(). Every call is retried and
    hard-deadlined exactly like the agent lookups above."""

    def _run(self, cmd: list[str]) -> str:
        def once() -> str:
            out = subprocess.run(
                cmd, capture_output=True, text=True, timeout=90, check=False
            )
            if out.returncode != 0:
                raise RuntimeError(
                    f"{cmd[0]} failed (exit {out.returncode}): {out.stderr.strip()[:200]}"
                )
            return out.stdout

        return _retry(lambda i: _guarded_fetch(once, i, FETCH_DEADLINE_S))

    def github_versions(self, repo: str, kind: str) -> list[str]:
        data = json.loads(self._run(["gh", "api", f"repos/{repo}/{kind}?per_page=100"]))
        if kind == "releases":
            return [
                r["tag_name"]
                for r in data
                if not r.get("draft") and not r.get("prerelease")
            ]
        return [t["name"] for t in data]

    def hub_tags(self, repo: str, name_filter: str) -> list[dict[str, Any]]:
        url = DOCKERHUB_TAGS.format(repo=repo) + (
            f"&name={name_filter}" if name_filter else ""
        )
        body = self._run(
            [
                "curl",
                "--fail",
                "--silent",
                "--show-error",
                "--location",
                "--max-time",
                "60",
                url,
            ]
        )
        return [
            {"name": t.get("name"), "digest": t.get("digest")}
            for t in json.loads(body).get("results", [])
        ]

    def url_ok(self, url: str) -> bool:
        code = self._run(
            [
                "curl",
                "-s",
                "-o",
                "/dev/null",
                "-I",
                "-w",
                "%{http_code}",
                "--max-time",
                "30",
                url,
            ]
        )
        return code.strip() == "200"

    def conduit_plugin_yaml(self, repo: str, ref: str) -> str:
        import base64

        raw = self._run(
            [
                "gh",
                "api",
                f"repos/{repo}/contents/plugin.yaml?ref={ref}",
                "--jq",
                ".content",
            ]
        )
        return base64.b64decode(raw).decode()

    def conduit_head(self, repo: str) -> tuple[str, str]:
        sha = self._run(
            ["gh", "api", f"repos/{repo}/commits/HEAD", "--jq", ".sha"]
        ).strip()
        return sha, self.conduit_plugin_yaml(repo, sha)

    def debian_version(self, package: str, suite: str) -> Optional[str]:
        body = self._run(
            [
                "curl",
                "--fail",
                "--silent",
                "--max-time",
                "60",
                f"https://sources.debian.org/api/src/{package}/",
            ]
        )
        for rec in json.loads(body).get("versions", []):
            if suite in rec.get("suites", []):
                return rec.get("version")
        return None

    def dependabot_prs(self) -> list[dict[str, Any]]:
        body = self._run(
            [
                "gh",
                "pr",
                "list",
                "--author",
                "app/dependabot",
                "--state",
                "open",
                "--json",
                "number,title,headRefName,statusCheckRollup",
            ]
        )
        prs = []
        for pr in json.loads(body):
            checks = pr.get("statusCheckRollup") or []
            states = [
                (c.get("status"), c.get("conclusion") or c.get("state")) for c in checks
            ]
            green = bool(states) and all(
                st in (None, "COMPLETED") and concl in ("SUCCESS", "SKIPPED", "NEUTRAL")
                for st, concl in states
            )
            prs.append(
                {
                    "number": pr["number"],
                    "title": pr["title"],
                    "headRefName": pr["headRefName"],
                    "green": green,
                }
            )
        return prs


def _pin_files(root: Path) -> list[Path]:
    """Tracked Dockerfiles and compose files — never doc copies of them."""
    try:
        # -z: git quotes paths with non-ASCII characters otherwise.
        out = subprocess.run(
            ["git", "ls-files", "-z"],
            cwd=root,
            capture_output=True,
            text=True,
            check=True,
        ).stdout
        rels = [Path(p) for p in out.split("\0") if p]
    except (subprocess.CalledProcessError, FileNotFoundError):
        rels = []
    if not rels:
        rels = [p.relative_to(root) for p in root.rglob("*") if p.is_file()]
    picked = []
    for rel in rels:
        if any(part in _EXCLUDED_DIRS for part in rel.parts) or rel.suffix == ".md":
            continue
        name = rel.name
        if name.startswith("Dockerfile") or (
            "compose" in name and rel.suffix in (".yml", ".yaml")
        ):
            picked.append(rel)
    return sorted(picked)


def _numeric(v: str) -> str:
    """'v5.2.2' / 'clamav-1.5.5' -> '5.2.2'."""
    m = re.search(r"\d.*", v)
    return m.group(0) if m else v


def _vkey(v: str) -> Optional[tuple[int, ...]]:
    return _sortable(_numeric(v))


def _row(component: str, kind: str, **kw: Any) -> dict[str, Any]:
    row = {
        "component": component,
        "kind": kind,
        "current": None,
        "latest": None,
        "status": "UNKNOWN",
        "source": "",
        "note": "",
        "error": None,
        "edits": [],
    }
    row.update(kw)
    # One edit per (file, old): the same pin can appear twice in one file (two
    # golang build stages), and one regex substitution already covers both.
    seen: set[tuple[str, str]] = set()
    row["edits"] = [
        e
        for e in row["edits"]
        if (e["file"], e["old"]) not in seen and not seen.add((e["file"], e["old"]))
    ]
    return row


def _read_env(root: Path) -> dict[str, str]:
    env: dict[str, str] = {}
    path = root / "docker" / "versions.env"
    if path.exists():
        for line in path.read_text().splitlines():
            if "=" in line and not line.lstrip().startswith("#"):
                k, _, v = line.partition("=")
                env[k.strip()] = v.strip()
    return env


def _edit(rel: Path, old: str, new: str) -> dict[str, str]:
    return {"file": str(rel), "old": old, "new": new}


def _arg_rows(root: Path, files: list[Path], sources: Any) -> list[dict[str, Any]]:
    found: dict[str, list[tuple[Path, str]]] = {}
    for rel in files:
        for m in _ARG_RE.finditer((root / rel).read_text()):
            found.setdefault(m.group(1), []).append((rel, m.group(2)))
    rows = []
    for name in sorted(found):
        if name in NOT_UPSTREAM_ARGS:
            continue
        hits = found[name]
        current = ", ".join(sorted({v for _, v in hits}))
        if name in FLOOR_ARG_PINS:
            rows.append(
                _row(
                    name,
                    "build-arg",
                    current=current,
                    status="REPORT_ONLY",
                    note="minimum version the build asserts; the build installs the newest package",
                )
            )
            continue
        if name not in GITHUB_ARG_PINS:
            rows.append(
                _row(
                    name,
                    "build-arg",
                    current=current,
                    error="no upstream source configured in GITHUB_ARG_PINS — add one",
                )
            )
            continue
        repo, kind, major = GITHUB_ARG_PINS[name]
        source = f"github:{repo} ({kind})"
        try:
            cands = [_numeric(t) for t in sources.github_versions(repo, kind)]
        except Exception as exc:  # noqa: BLE001 - reported as UNKNOWN
            rows.append(
                _row(
                    name,
                    "build-arg",
                    current=current,
                    source=source,
                    error=str(exc)[:200],
                )
            )
            continue
        if major is not None:
            cands = [c for c in cands if c.split(".")[0] == str(major)]
        latest = pick_latest_stable(cands)
        if latest is None:
            rows.append(
                _row(
                    name,
                    "build-arg",
                    current=current,
                    source=source,
                    error="no stable release found",
                )
            )
            continue
        edits = [
            _edit(rel, f"ARG {name}={v}", f"ARG {name}={latest}")
            for rel, v in hits
            if _vkey(v) is not None and _vkey(v) < _vkey(latest)
        ]  # type: ignore[operator]
        rows.append(
            _row(
                name,
                "build-arg",
                current=current,
                latest=latest,
                source=source,
                status="BEHIND" if edits else "CURRENT",
                edits=edits,
            )
        )
    return rows


def _wazuh_row(root: Path, files: list[Path], sources: Any) -> Optional[dict[str, Any]]:
    args, images, apt = [], [], []
    for rel in files:
        text = (root / rel).read_text()
        args += [
            (rel, m.group(2))
            for m in _ARG_RE.finditer(text)
            if m.group(1) == "WAZUH_VERSION"
        ]
        images += [
            (rel, m.group(1), m.group(2)) for m in _WAZUH_IMAGE_RE.finditer(text)
        ]
        apt += [(rel, m.group(1)) for m in _WAZUH_APT_RE.finditer(text)]
    if not args and not images:
        return None
    current = ", ".join(sorted({v for _, v in args} | {v for _, _, v in images}))
    source = f"github:{WAZUH_REPO} + packages.wazuh.com + hub:wazuh/wazuh-manager"
    try:
        releases = [
            _numeric(t) for t in sources.github_versions(WAZUH_REPO, "releases")
        ]
    except Exception as exc:  # noqa: BLE001
        return _row(
            "WAZUH_VERSION",
            "build-arg+image",
            current=current,
            source=source,
            error=str(exc)[:200],
        )
    newest = pick_latest_stable(releases)
    cur_key = max((_vkey(v) for _, v in args), default=None)
    # Newest release whose agent package AND manager image actually exist: a
    # GitHub release lands before packages.wazuh.com publishes it.
    target, note = None, ""
    for cand in sorted(
        {c for c in releases if is_stable(c) and _vkey(c)}, key=_vkey, reverse=True
    ):
        if cur_key is not None and _vkey(cand) <= cur_key:  # type: ignore[operator]
            break
        major = cand.split(".")[0]
        manager_ok = any(
            t["name"] == cand for t in sources.hub_tags("wazuh/wazuh-manager", cand)
        )
        if sources.url_ok(WAZUH_DEB.format(major=major, v=cand)) and manager_ok:
            target = cand
            break
        note += f"{cand} released but not yet published (agent .deb or manager image missing); "
    if target is None:
        status = "UPSTREAM_UNPUBLISHED" if note else "CURRENT"
        return _row(
            "WAZUH_VERSION",
            "build-arg+image",
            current=current,
            latest=newest,
            source=source,
            status=status,
            note=note.strip(),
        )
    edits = [
        _edit(rel, f"ARG WAZUH_VERSION={v}", f"ARG WAZUH_VERSION={target}")
        for rel, v in args
        if v != target
    ]
    edits += [
        _edit(rel, f"{img}:{v}", f"{img}:{target}")
        for rel, img, v in images
        if v != target
    ]
    tmajor = target.split(".")[0]
    edits += [
        _edit(
            rel, f"packages.wazuh.com/{m}.x/apt/", f"packages.wazuh.com/{tmajor}.x/apt/"
        )
        for rel, m in apt
        if m != tmajor
    ]
    return _row(
        "WAZUH_VERSION",
        "build-arg+image",
        current=current,
        latest=newest,
        source=source,
        status="BEHIND",
        edits=edits,
        note=(note + f"bumping to {target}").strip(),
    )


def _tag_pattern(tag: str) -> tuple[re.Pattern[str], str]:
    parts = re.split(r"(\d+)", tag)
    pat = "".join(r"(\d+)" if p.isdigit() else re.escape(p) for p in parts)
    filt = re.sub(r"^[v]?[\d.]+", "", tag)
    return re.compile(f"^{pat}$"), (filt if len(filt) >= 2 else "")


def _image_rows(root: Path, files: list[Path], sources: Any) -> list[dict[str, Any]]:
    refs: dict[tuple[str, Optional[str]], list[tuple[Path, str]]] = {}
    for rel in files:
        for m in _IMAGE_RE.finditer((root / rel).read_text()):
            refs.setdefault((m.group("name"), m.group("tag")), []).append(
                (rel, m.group("digest"))
            )
    rows = []
    for (name, tag), hits in sorted(
        refs.items(), key=lambda kv: (kv[0][0], kv[0][1] or "")
    ):
        comp = f"image:{name}:{tag}" if tag else f"image:{name}"
        digests = {d for _, d in hits}
        current = (
            f"{tag or '<untagged>'}@sha256:{'/'.join(sorted(d[:12] for d in digests))}"
        )
        first = name.split("/")[0]
        if "." in first or ":" in first:
            rows.append(
                _row(
                    comp,
                    "image",
                    current=current,
                    error="registry other than Docker Hub — no lookup",
                )
            )
            continue
        repo = name if "/" in name else f"library/{name}"
        source = f"hub:{repo}"
        try:
            if tag:
                pat, filt = _tag_pattern(tag)
            elif repo in UNTAGGED_TRACK:
                pat, filt = (
                    re.compile("^" + re.escape(UNTAGGED_TRACK[repo]) + "$"),
                    UNTAGGED_TRACK[repo],
                )
            else:
                pat, filt = re.compile(r"^v?(\d+)\.(\d+)\.(\d+)$"), ""
            tags = {
                t["name"]: t.get("digest")
                for t in sources.hub_tags(repo, filt)
                if t.get("name")
            }
        except Exception as exc:  # noqa: BLE001
            rows.append(
                _row(
                    comp, "image", current=current, source=source, error=str(exc)[:200]
                )
            )
            continue
        line = [t for t in tags if pat.match(t)]
        newest = max(line, key=lambda t: tuple(int(x) for x in pat.match(t).groups()), default=None)  # type: ignore[union-attr]
        if not tag and repo in UNTAGGED_TRACK:
            newest = UNTAGGED_TRACK[repo] if UNTAGGED_TRACK[repo] in tags else None
        note = ""
        if not tag:
            target_tag = None
            want = tags.get(newest) if newest else None
            latest = newest
        else:
            target_tag = tag
            if newest and newest != tag:
                if repo in AUTO_LINE_REPOS:
                    target_tag = newest
                else:
                    note = f"newer line {newest} available — not moved automatically (runtime base; needs a tested migration)"
            want = tags.get(target_tag)
            latest = target_tag
        if not want or not str(want).startswith("sha256:"):
            rows.append(
                _row(
                    comp,
                    "image",
                    current=current,
                    latest=latest,
                    source=source,
                    error=f"no digest for {target_tag or newest} on Docker Hub",
                    note=note,
                )
            )
            continue
        new_digest = str(want)[len("sha256:") :]
        new_ref = (
            f"{name}:{target_tag}@sha256:{new_digest}"
            if target_tag
            else f"{name}@sha256:{new_digest}"
        )
        edits = []
        for rel, d in hits:
            old_ref = f"{name}:{tag}@sha256:{d}" if tag else f"{name}@sha256:{d}"
            if old_ref != new_ref:
                edits.append(_edit(rel, old_ref, new_ref))
        rows.append(
            _row(
                comp,
                "image",
                current=current,
                latest=latest,
                digest=f"sha256:{new_digest[:12]}",
                source=source,
                status="BEHIND" if edits else "CURRENT",
                edits=edits,
                note=note,
            )
        )
    return rows


def _yaml_list(text: str, key: str) -> set[str]:
    m = re.search(rf"^{key}:\s*\n((?:\s+-\s+.*\n?)+)", text, re.MULTILINE)
    return (
        {ln.strip()[1:].strip() for ln in m.group(1).splitlines() if ln.strip()}
        if m
        else set()
    )


def _yaml_scalar(text: str, key: str) -> Optional[str]:
    m = re.search(rf"^{key}:\s*[\"']?([^\"'\s]+)", text, re.MULTILINE)
    return m.group(1) if m else None


def _conduit_row(env: dict[str, str], sources: Any) -> Optional[dict[str, Any]]:
    repo, ref, ver = (
        env.get("CONDUIT_PUSH_REPO"),
        env.get("CONDUIT_PUSH_REF"),
        env.get("CONDUIT_PUSH_VERSION"),
    )
    if not repo or not ref:
        return None
    source = f"github:{repo} plugin.yaml@HEAD"
    try:
        head_sha, head_yaml = sources.conduit_head(repo)
        old_yaml = sources.conduit_plugin_yaml(repo, ref)
    except Exception as exc:  # noqa: BLE001
        return _row(
            "conduit_push", "plugin", current=ver, source=source, error=str(exc)[:200]
        )
    latest = _yaml_scalar(head_yaml, "version")
    if head_sha == ref:
        return _row(
            "conduit_push",
            "plugin",
            current=ver,
            latest=latest,
            source=source,
            status="CURRENT",
        )
    widened = []
    for key in ("provides_hooks", "provides_tools", "provides_middleware"):
        added = sorted(_yaml_list(head_yaml, key) - _yaml_list(old_yaml, key))
        if added:
            widened.append(f"{key} +{', +'.join(added)}")
    if widened:
        return _row(
            "conduit_push",
            "plugin",
            current=ver,
            latest=f"{latest} ({head_sha[:10]})",
            source=source,
            status="HELD",
            note="new since the pinned ref: "
            + "; ".join(widened)
            + " — owner review required before the pin moves (policy 2026-10-22)",
        )
    env_rel = Path("docker/versions.env")
    edits = [_edit(env_rel, f"CONDUIT_PUSH_REF={ref}", f"CONDUIT_PUSH_REF={head_sha}")]
    if ver and latest and ver != latest:
        edits.append(
            _edit(
                env_rel, f"CONDUIT_PUSH_VERSION={ver}", f"CONDUIT_PUSH_VERSION={latest}"
            )
        )
    return _row(
        "conduit_push",
        "plugin",
        current=ver,
        latest=latest,
        source=source,
        status="BEHIND",
        edits=edits,
        note="no new hooks/tools/middleware; install with scripts/update-conduit-push.sh",
    )


def _agent_rows(env: dict[str, str], agents: dict[str, Any]) -> list[dict[str, Any]]:
    env_rel = Path("docker/versions.env")
    rows = []
    oc = agents.get("openclaw", {})
    cur = env.get("OPENCLAW_VERSION")
    if oc.get("latest") is None:
        rows.append(
            _row(
                "openclaw",
                "agent",
                current=cur,
                source=oc.get("source", ""),
                error=oc.get("error") or "unknown",
            )
        )
    else:
        behind = _vkey(oc["latest"]) is not None and cur is not None and _vkey(cur) is not None and _vkey(oc["latest"]) > _vkey(cur)  # type: ignore[operator]
        rows.append(
            _row(
                "openclaw",
                "agent",
                current=cur,
                latest=oc["latest"],
                source=oc.get("source", ""),
                status="BEHIND" if behind else "CURRENT",
                edits=(
                    [
                        _edit(
                            env_rel,
                            f"OPENCLAW_VERSION={cur}",
                            f"OPENCLAW_VERSION={oc['latest']}",
                        )
                    ]
                    if behind
                    else []
                ),
            )
        )
    hm = agents.get("hermes", {})
    cur = env.get("HERMES_VERSION")
    if hm.get("latest") is None or not hm.get("digest"):
        rows.append(
            _row(
                "hermes",
                "agent",
                current=cur,
                source=hm.get("source", ""),
                error=hm.get("error") or "unknown",
            )
        )
    else:
        latest = _numeric(hm["latest"])
        behind = cur is not None and _vkey(cur) is not None and _vkey(latest) > _vkey(cur)  # type: ignore[operator]
        edits = []
        if behind:
            edits = [
                _edit(env_rel, f"HERMES_VERSION={cur}", f"HERMES_VERSION={latest}"),
                _edit(
                    env_rel,
                    f"HERMES_IMAGE={env.get('HERMES_IMAGE')}",
                    f"HERMES_IMAGE={HERMES_REPO}@{hm['digest']}",
                ),
            ]
        rows.append(
            _row(
                "hermes",
                "agent",
                current=cur,
                latest=latest,
                source=hm.get("source", ""),
                status="BEHIND" if behind else "CURRENT",
                edits=edits,
            )
        )
    return rows


def _report_rows(sources: Any) -> list[dict[str, Any]]:
    rows = []
    try:
        forky = sources.debian_version("clamav", "forky")
        upstream = pick_latest_stable(
            [
                _numeric(t)
                for t in sources.github_versions("Cisco-Talos/clamav", "releases")
            ]
        )
        rows.append(
            _row(
                "clamav",
                "debian-package",
                current=f"debian forky {forky}",
                latest=upstream,
                source="sources.debian.org + github:Cisco-Talos/clamav",
                status="REPORT_ONLY",
                note="gateway/Dockerfile apt-pins clamav to forky, so every build takes the newest forky package; "
                "upstream releases reach it when Debian packages them",
            )
        )
    except Exception as exc:  # noqa: BLE001
        rows.append(_row("clamav", "debian-package", error=str(exc)[:200]))
    try:
        prs = sources.dependabot_prs()
        note = "; ".join(
            f"#{p['number']} {p['title']} ({'CI green' if p['green'] else 'CI not green'})"
            for p in prs
        )
        rows.append(
            _row(
                "dependabot",
                "pip/github-actions",
                status="REPORT_ONLY",
                source="gh pr list --author app/dependabot",
                current=f"{len(prs)} open PR(s)",
                note=note or "no open Dependabot PRs",
            )
        )
    except Exception as exc:  # noqa: BLE001
        rows.append(_row("dependabot", "pip/github-actions", error=str(exc)[:200]))
    return rows


def build_inventory(
    root: Path, sources: Any, agents: dict[str, Any]
) -> list[dict[str, Any]]:
    """One row per pinned component in ``root``. Never omits a pin."""
    root = Path(root)
    files = _pin_files(root)
    env = _read_env(root)
    rows = _agent_rows(env, agents)
    rows += _arg_rows(root, files, sources)
    wz = _wazuh_row(root, files, sources)
    if wz:
        rows.append(wz)
    rows += _image_rows(root, files, sources)
    cd = _conduit_row(env, sources)
    if cd:
        rows.append(cd)
    rows += _report_rows(sources)
    return rows


def _apply_row(root: Path, row: dict[str, Any]) -> bool:
    """Write one BEHIND row's edits; mark it UPDATED. A row whose edit no
    longer matches the file is marked UNKNOWN rather than half-applied."""
    texts: dict[str, str] = {}
    for e in row["edits"]:
        text = texts.get(e["file"]) or (root / e["file"]).read_text()
        pat = re.compile(re.escape(e["old"]) + r"(?=[\s\"'@]|$)", re.MULTILINE)
        text, n = pat.subn(e["new"].replace("\\", "\\\\"), text)
        if n == 0:
            row["status"], row["error"] = (
                "UNKNOWN",
                f"edit did not match {e['file']}: {e['old']!r}",
            )
            return False
        texts[e["file"]] = text
    for f, text in texts.items():
        (root / f).write_text(text)
    row["status"] = "UPDATED"
    return True


def apply_inventory(root: Path, rows: list[dict[str, Any]]) -> list[dict[str, Any]]:
    """Write every BEHIND row's edits, without committing."""
    for row in rows:
        if row["status"] == "BEHIND" and row["edits"]:
            _apply_row(Path(root), row)
    return rows


def apply_and_commit(
    root: Path, rows: list[dict[str, Any]], git: Optional[list[str]] = None
) -> int:
    """Apply each BEHIND row and commit it on its own (pathspec-scoped), so a
    bump that breaks the build can be reverted alone. Rows are applied one at a
    time because several components share a file (gateway/Dockerfile).
    Returns the number of commits made."""
    git = git or ["git"]
    root = Path(root)
    made = 0
    for row in rows:
        if row["status"] != "BEHIND" or not row["edits"] or not _apply_row(root, row):
            continue
        paths = sorted({e["file"] for e in row["edits"]})
        latest = (
            f"{row['latest']}@{row['digest']}" if row.get("digest") else row["latest"]
        )
        msg = f"chore(upgrade): {row['component']} {row['current']} -> {latest}"
        subprocess.run(git + ["add", "--"] + paths, cwd=root, check=True)
        done = subprocess.run(
            git + ["commit", "-q", "-m", msg, "--"] + paths,
            cwd=root,
            capture_output=True,
            text=True,
            check=False,
        )
        if done.returncode != 0:
            # A repo hook refused it: put this component back and carry on —
            # one refused bump must not strand the others or a dirty tree.
            subprocess.run(git + ["reset", "-q", "--"] + paths, cwd=root, check=False)
            subprocess.run(
                git + ["checkout", "-q", "--"] + paths, cwd=root, check=False
            )
            row["status"] = "UNKNOWN"
            row["error"] = (
                "commit failed: " + (done.stderr or done.stdout).strip()[-200:]
            )
            continue
        row["commit"] = subprocess.run(
            git + ["rev-parse", "HEAD"],
            cwd=root,
            capture_output=True,
            text=True,
            check=True,
        ).stdout.strip()
        made += 1
    return made


def merge_green_dependabot(
    root: Path,
    prs: list[dict[str, Any]],
    git: Optional[list[str]] = None,
    remote: str = "origin",
) -> dict[int, str]:
    """Merge each Dependabot PR whose CI is green into the run's branch, so its
    bump is built, scanned and soaked on dev with everything else instead of
    waiting for a human merge. A PR that is not green, or conflicts, is left
    open and reported. Returns {pr number: outcome}."""
    git = git or ["git"]
    out: dict[int, str] = {}
    for pr in prs:
        num = pr["number"]
        if not pr.get("green"):
            out[num] = "skipped: CI not green"
            continue
        fetched = subprocess.run(
            git + ["fetch", "-q", remote, pr["headRefName"]],
            cwd=root,
            capture_output=True,
            text=True,
            check=False,
        )
        if fetched.returncode != 0:
            out[num] = "fetch failed: " + fetched.stderr.strip()[-120:]
            continue
        merged = subprocess.run(
            git
            + [
                "merge",
                "-q",
                "--no-ff",
                "--no-edit",
                "-m",
                f"chore(upgrade): merge Dependabot #{num}: {pr['title']}",
                "FETCH_HEAD",
            ],
            cwd=root,
            capture_output=True,
            text=True,
            check=False,
        )
        if merged.returncode != 0:
            subprocess.run(
                git + ["merge", "--abort"], cwd=root, capture_output=True, check=False
            )
            out[num] = (
                "conflict: left open — "
                + (merged.stdout or merged.stderr).strip()[-120:]
            )
            continue
        out[num] = "merged"
    return out


def render_markdown(rows: list[dict[str, Any]]) -> str:
    """The report's upgrade table — one line per row, nothing dropped."""
    out = [
        "| Component | Kind | Current | Latest | Status | Source | Note |",
        "|---|---|---|---|---|---|---|",
    ]
    for r in rows:
        note = (
            (r.get("error") or "")
            + (" " if r.get("error") and r.get("note") else "")
            + (r.get("note") or "")
        )
        latest = (
            f"{r['latest']}@{r['digest']}"
            if r.get("digest") and r.get("latest")
            else (r.get("latest") or "")
        )
        cells = [
            r["component"],
            r["kind"],
            r.get("current") or "",
            latest,
            r["status"],
            r.get("source") or "",
            note,
        ]
        out.append("| " + " | ".join(str(c).replace("|", "/") for c in cells) + " |")
    return "\n".join(out) + "\n"


def run_inventory(root: Path, apply: bool, commit: bool, out: Optional[Path]) -> int:
    sources = LiveSources()
    rows = build_inventory(root, sources, discover())
    if commit:
        apply_and_commit(root, rows)
        try:
            merged = merge_green_dependabot(root, sources.dependabot_prs())
        except Exception as exc:  # noqa: BLE001 - reported in the row
            merged = {0: f"lookup failed: {str(exc)[:120]}"}
        for r in rows:
            if r["component"] == "dependabot":
                r["note"] = (
                    "; ".join(f"#{n}: {o}" for n, o in merged.items()) or r["note"]
                )
                r["status"] = (
                    "UPDATED"
                    if any(o == "merged" for o in merged.values())
                    else r["status"]
                )
    elif apply:
        apply_inventory(root, rows)
    counts: dict[str, int] = {}
    for r in rows:
        counts[r["status"]] = counts.get(r["status"], 0) + 1
    doc = {"rows": rows, "counts": counts}
    if out:
        out.parent.mkdir(parents=True, exist_ok=True)
        out.write_text(json.dumps(doc, indent=2) + "\n")
        out.with_suffix(".md").write_text(render_markdown(rows))
    else:
        print(json.dumps(doc, indent=2))
    print(
        "[inventory] " + ", ".join(f"{k}={v}" for k, v in sorted(counts.items())),
        file=sys.stderr,
    )
    return 1 if rows and all(r["status"] == "UNKNOWN" for r in rows) else 0


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--json", action="store_true")
    ap.add_argument(
        "--shell", action="store_true", help="KEY=VALUE lines for bash eval"
    )
    ap.add_argument(
        "--inventory", action="store_true", help="one row per pin in the repo (JSON)"
    )
    ap.add_argument(
        "--apply", action="store_true", help="with --inventory: write every BEHIND row"
    )
    ap.add_argument(
        "--commit",
        action="store_true",
        help="with --inventory: apply and commit one row at a time",
    )
    ap.add_argument(
        "--out",
        type=Path,
        help="with --inventory: write JSON here and a .md table beside it",
    )
    ap.add_argument("--root", type=Path, default=Path(__file__).resolve().parents[1])
    args = ap.parse_args()

    if args.inventory:
        return run_inventory(args.root, args.apply, args.commit, args.out)

    found = discover()

    if args.shell:
        oc = found["openclaw"]["latest"] or ""
        hm = found["hermes"]["latest"] or ""
        hd = found["hermes"].get("digest") or ""
        print(f"DISCOVERED_OPENCLAW_VERSION={oc}")
        print(f"DISCOVERED_HERMES_TAG={hm}")
        print(f"DISCOVERED_HERMES_DIGEST={hd}")
    elif args.json:
        print(json.dumps(found, indent=2))
    else:
        print("AgentShroud™ — upstream release discovery")
        for name, info in found.items():
            if info["error"]:
                print(
                    f"  {name:<9} UNKNOWN — {info['source']} failed: {info['error'][:80]}"
                )
            else:
                print(f"  {name:<9} latest={info['latest']}  ({info['source']})")

    if all(info["latest"] is None for info in found.values()):
        print("ERROR: no upstream source could be reached", file=sys.stderr)
        return 1
    return 0


if __name__ == "__main__":
    sys.exit(main())
