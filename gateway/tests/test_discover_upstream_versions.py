"""Tests for scripts/discover_upstream_versions.py — latest-release discovery.

Copyright © 2026 Isaiah Dallas Jefferson, Jr. AgentShroud™. All rights reserved.
AgentShroud™ is a trademark of Isaiah Dallas Jefferson, Jr. (USPTO Serial No. 99728633)
Patent Pending — U.S. Provisional Application No. 64/018,744

Why this module exists at all: for seven weeks every Sunday upgrade reported
PASS while rebuilding the SAME upstream version, because nothing in the
pipeline ever asked what the latest release was — version selection was left to
an LLM session's judgement and silently never happened. OPENCLAW_VERSION moved
exactly once between 2026-07-29 and 2026-09-15, and only to a downstream
rebuild counter.

These cover the PURE selection logic (which version wins, which are rejected).
Network fetches are exercised via injected payloads — no test here touches npm
or Docker Hub.
"""

from __future__ import annotations

import socket
import sys
import threading
from pathlib import Path

_REPO_ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(_REPO_ROOT / "scripts"))

import pytest  # noqa: E402
from discover_upstream_versions import (  # noqa: E402
    _call_with_deadline,
    _guarded_fetch,
    _ipv4_only,
    _retry,
    discover,
    is_stable,
    pick_latest_hermes_tag,
    pick_latest_stable,
)


class TestIsStable:
    """Pre-release builds must never be shipped to production automatically."""

    def test_plain_releases_are_stable(self):
        assert is_stable("2026.9.4")
        assert is_stable("2026.8.1")

    def test_downstream_rebuild_counter_is_stable(self):
        """'2026.7.1-2' is a real published OpenClaw release, not a prerelease
        marker — the running container reports exactly this string."""
        assert is_stable("2026.7.1-2")

    def test_beta_rc_alpha_are_not_stable(self):
        assert not is_stable("2026.9.1-beta.1")
        assert not is_stable("2026.8.1-beta.3")
        assert not is_stable("2026.7.2-rc.1")
        assert not is_stable("2026.7.2-alpha")
        assert not is_stable("1.0.0-dev")
        assert not is_stable("2026.9.1-NEXT")  # case-insensitive

    def test_empty_is_not_stable(self):
        assert not is_stable("")
        assert not is_stable(None)


class TestPickLatestStable:
    """Selecting the newest shippable npm release."""

    def test_picks_the_highest_stable_version(self):
        versions = ["2026.8.1", "2026.9.4", "2026.9.2", "2026.8.2"]
        assert pick_latest_stable(versions) == "2026.9.4"

    def test_ignores_prereleases_even_when_numerically_highest(self):
        versions = ["2026.9.4", "2026.9.5-beta.1", "2026.9.5-rc.2"]
        assert pick_latest_stable(versions) == "2026.9.4"

    def test_real_openclaw_tail_picks_2026_9_4(self):
        """The actual npm tail as of 2026-09-15."""
        versions = [
            "2026.7.2-beta.6",
            "2026.7.2-beta.7",
            "2026.8.1-beta.1",
            "2026.8.1-beta.2",
            "2026.8.1-beta.3",
            "2026.8.1",
            "2026.8.2",
            "2026.9.1-beta.1",
            "2026.9.1",
            "2026.9.2",
            "2026.9.3",
            "2026.9.4",
        ]
        assert pick_latest_stable(versions) == "2026.9.4"

    def test_numeric_ordering_not_lexicographic(self):
        """'2026.10.1' must beat '2026.9.4' — string compare gets this wrong."""
        assert pick_latest_stable(["2026.9.4", "2026.10.1"]) == "2026.10.1"

    def test_downstream_counter_sorts_above_its_base_release(self):
        """2026.7.1-2 is a patch published after 2026.7.1, so it must win."""
        assert pick_latest_stable(["2026.7.1", "2026.7.1-2"]) == "2026.7.1-2"

    def test_unparseable_entries_are_skipped_not_crashed_on(self):
        assert pick_latest_stable(["garbage", "2026.9.4", ""]) == "2026.9.4"

    def test_no_stable_versions_returns_none(self):
        assert pick_latest_stable(["1.0.0-beta.1", "2.0.0-rc.1"]) is None

    def test_empty_returns_none(self):
        assert pick_latest_stable([]) is None


class TestPickLatestHermesTag:
    """Hermes publishes date-based image tags (vYYYY.M.D)."""

    def test_picks_newest_date_tag(self):
        tags = ["latest", "main", "v2026.9.14", "v2026.9.11", "v2026.8.31"]
        assert pick_latest_hermes_tag(tags) == "v2026.9.14"

    def test_rejects_floating_tags(self):
        """'latest'/'main' float and would defeat the whole point of pinning."""
        assert pick_latest_hermes_tag(["latest", "main"]) is None

    def test_handles_four_component_tags(self):
        tags = ["v2026.8.16", "v2026.8.16.2"]
        assert pick_latest_hermes_tag(tags) == "v2026.8.16.2"

    def test_real_hermes_tail_picks_latest_date(self):
        tags = [
            "latest",
            "main",
            "v2026.9.14",
            "v2026.9.11",
            "v2026.9.7",
            "v2026.8.31",
            "v2026.8.16.2",
            "v2026.7.7.2",
        ]
        assert pick_latest_hermes_tag(tags) == "v2026.9.14"

    def test_empty_returns_none(self):
        assert pick_latest_hermes_tag([]) is None


class TestRetry:
    """Upstream fetches must survive a transient blip.

    2026-10-16, dev host marvin: two consecutive runs of this script failed
    the Hermes lookup ("<urlopen error timed out>", then
    "SSL: UNEXPECTED_EOF_WHILE_READING") while the identical URL succeeded
    10/10 immediately before and after from both curl and urllib. This host
    has a documented pattern of intermittent transport failures (see
    scripts/sunday-upgrade.sh's git-fetch retry loop). A single-shot fetch
    turns one blip into "Hermes latest = UNKNOWN" for the whole unattended
    Sunday run, which the no-op gate then cannot catch.
    """

    def test_returns_result_after_transient_failures(self):
        calls = {"n": 0}

        def flaky(_attempt):
            calls["n"] += 1
            if calls["n"] < 3:
                raise OSError("transient")
            return "ok"

        slept: list[float] = []
        assert _retry(flaky, attempts=4, delays=(5, 10, 20), sleep=slept.append) == "ok"
        assert calls["n"] == 3
        assert slept == [5, 10]

    def test_gives_up_after_attempts_and_reraises_last_error(self):
        calls = {"n": 0}

        def always_fails(_attempt):
            calls["n"] += 1
            raise OSError(f"boom {calls['n']}")

        slept: list[float] = []
        with pytest.raises(OSError, match="boom 4"):
            _retry(always_fails, attempts=4, delays=(5, 10, 20), sleep=slept.append)
        assert calls["n"] == 4
        assert slept == [5, 10, 20]

    def test_single_attempt_never_sleeps(self):
        slept: list[float] = []
        with pytest.raises(OSError):
            _retry(
                lambda _i: (_ for _ in ()).throw(OSError("x")),
                attempts=1,
                sleep=slept.append,
            )
        assert slept == []

    def test_passes_zero_based_attempt_index(self):
        seen: list[int] = []

        def fn(attempt):
            seen.append(attempt)
            if attempt < 2:
                raise OSError("again")
            return attempt

        assert _retry(fn, attempts=3, delays=(0,), sleep=lambda _s: None) == 2
        assert seen == [0, 1, 2]


class TestCallWithDeadline:
    """A fetch that never returns must not hang the unattended run.

    2026-10-16: the Sunday job's python3 (Homebrew 3.15 / OpenSSL 4.0.3) sat
    10+ minutes at 0% CPU inside one urlopen(timeout=60) to hub.docker.com,
    socket in CLOSE_WAIT on an IPv6 address — the socket timeout never fired.
    """

    def test_returns_value_when_fn_finishes_in_time(self):
        assert _call_with_deadline(lambda: "done", seconds=5) == "done"

    def test_propagates_fn_exception(self):
        def boom():
            raise OSError("SSL: UNEXPECTED_EOF_WHILE_READING")

        with pytest.raises(OSError, match="UNEXPECTED_EOF"):
            _call_with_deadline(boom, seconds=5)

    def test_raises_timeout_when_fn_hangs(self):
        release = threading.Event()
        try:
            with pytest.raises(TimeoutError, match="hard deadline"):
                _call_with_deadline(release.wait, seconds=0.05)
        finally:
            release.set()  # free the abandoned daemon thread


class TestIPv4Only:
    """Every Docker Hub failure on marvin was on IPv6; curl -4 was 100% clean."""

    def test_forces_af_inet_inside_block_and_restores_after(self, monkeypatch):
        seen: list[tuple] = []

        def recorder(host, port, family=0, type=0, proto=0, flags=0):
            seen.append((host, port, family))
            return []

        monkeypatch.setattr(socket, "getaddrinfo", recorder)
        with _ipv4_only():
            socket.getaddrinfo("hub.docker.com", 443)
            assert socket.getaddrinfo is not recorder
        assert seen == [("hub.docker.com", 443, socket.AF_INET)]
        assert socket.getaddrinfo is recorder  # restored on exit

    def test_restores_even_when_block_raises(self, monkeypatch):
        def recorder(host, port, family=0, type=0, proto=0, flags=0):
            return []

        monkeypatch.setattr(socket, "getaddrinfo", recorder)
        with pytest.raises(RuntimeError), _ipv4_only():
            raise RuntimeError("inside")
        assert socket.getaddrinfo is recorder


class TestGuardedFetch:
    def test_first_attempt_keeps_default_resolver(self, monkeypatch):
        def recorder(host, port, family=0, type=0, proto=0, flags=0):
            return []

        monkeypatch.setattr(socket, "getaddrinfo", recorder)
        observed = {}

        def fetch():
            observed["resolver_is_default"] = socket.getaddrinfo is recorder
            return "ok"

        assert _guarded_fetch(fetch, attempt=0, deadline=5) == "ok"
        assert observed["resolver_is_default"] is True

    def test_retry_attempts_force_ipv4(self, monkeypatch):
        def recorder(host, port, family=0, type=0, proto=0, flags=0):
            return []

        monkeypatch.setattr(socket, "getaddrinfo", recorder)
        observed = {}

        def fetch():
            observed["resolver_is_default"] = socket.getaddrinfo is recorder
            return "ok"

        assert _guarded_fetch(fetch, attempt=1, deadline=5) == "ok"
        assert observed["resolver_is_default"] is False
        assert socket.getaddrinfo is recorder

    def test_hang_is_cut_by_deadline(self):
        release = threading.Event()
        try:
            with pytest.raises(TimeoutError):
                _guarded_fetch(release.wait, attempt=0, deadline=0.05)
        finally:
            release.set()


class TestDiscoverRetries:
    """discover() applies the retry to both sources, independently."""

    _TAGS = [
        {"name": "latest", "digest": "sha256:aaa"},
        {"name": "v0.22.2", "digest": "sha256:bbb"},
        {"name": "v0.21.5", "digest": "sha256:ccc"},
    ]

    def test_hermes_recovers_from_one_transient_failure(self):
        calls = {"n": 0}

        def hub():
            calls["n"] += 1
            if calls["n"] == 1:
                raise OSError("<urlopen error timed out>")
            return list(self._TAGS)

        found = discover(fetch_npm=lambda: ["2026.10.4"], fetch_hub=hub, sleep=lambda _s: None)
        assert found["hermes"]["latest"] == "v0.22.2"
        assert found["hermes"]["digest"] == "sha256:bbb"
        assert found["hermes"]["error"] is None
        assert found["openclaw"]["latest"] == "2026.10.4"
        assert calls["n"] == 2

    def test_hermes_failure_is_reported_as_unknown_after_exhaustion(self):
        def hub():
            raise OSError("SSL: UNEXPECTED_EOF_WHILE_READING")

        found = discover(fetch_npm=lambda: ["2026.10.4"], fetch_hub=hub, sleep=lambda _s: None)
        assert found["hermes"]["latest"] is None
        assert found["hermes"]["digest"] is None
        assert "UNEXPECTED_EOF" in found["hermes"]["error"]
        # One source failing must never mask the other.
        assert found["openclaw"]["latest"] == "2026.10.4"
        assert found["openclaw"]["error"] is None

    def test_openclaw_recovers_from_one_transient_failure(self):
        calls = {"n": 0}

        def npm():
            calls["n"] += 1
            if calls["n"] == 1:
                raise RuntimeError("npm view openclaw failed: ETIMEDOUT")
            return ["2026.10.2", "2026.10.4"]

        found = discover(fetch_npm=npm, fetch_hub=lambda: list(self._TAGS), sleep=lambda _s: None)
        assert found["openclaw"]["latest"] == "2026.10.4"
        assert found["openclaw"]["error"] is None
        assert calls["n"] == 2

    def test_hung_hub_fetch_is_cut_by_deadline_and_retried(self):
        """The 2026-10-16 CLOSE_WAIT hang: attempt 1 never returns; the hard
        deadline must cut it and attempt 2 (IPv4-forced) must succeed."""
        release = threading.Event()
        calls = {"n": 0}

        def hub():
            calls["n"] += 1
            if calls["n"] == 1:
                release.wait()  # hangs until the test releases it
                return []
            return list(self._TAGS)

        try:
            found = discover(
                fetch_npm=lambda: ["2026.10.4"],
                fetch_hub=hub,
                sleep=lambda _s: None,
                deadline=0.05,
            )
        finally:
            release.set()
        assert found["hermes"]["latest"] == "v0.22.2"
        assert found["hermes"]["error"] is None
        assert calls["n"] == 2

    def test_retry_attempt_runs_with_ipv4_forced(self, monkeypatch):
        def recorder(host, port, family=0, type=0, proto=0, flags=0):
            return []

        monkeypatch.setattr(socket, "getaddrinfo", recorder)
        resolver_default_per_call: list[bool] = []

        def hub():
            resolver_default_per_call.append(socket.getaddrinfo is recorder)
            if len(resolver_default_per_call) == 1:
                raise OSError("<urlopen error timed out>")
            return list(self._TAGS)

        found = discover(fetch_npm=lambda: ["2026.10.4"], fetch_hub=hub, sleep=lambda _s: None)
        assert found["hermes"]["latest"] == "v0.22.2"
        assert resolver_default_per_call == [True, False]
        assert socket.getaddrinfo is recorder


class TestFetchDockerhubTagsUsesCurl:
    """2026-10-23 on marvin: every Python HTTPS read to hub.docker.com hung
    (Homebrew 3.15 and /usr/bin/python3 alike) while `curl` fetched the same URL
    in 0.2s, so Hermes came back UNKNOWN after ~6.5 minutes of retries. curl is
    the one client that reliably gets through on this host."""

    def _fake_run(self, calls, *, returncode=0, stdout="", stderr=""):
        import subprocess

        def run(cmd, **kwargs):
            calls.append((cmd, kwargs))
            return subprocess.CompletedProcess(cmd, returncode, stdout=stdout, stderr=stderr)

        return run

    def test_fetches_through_curl_with_a_bounded_time(self, monkeypatch):
        import discover_upstream_versions as d

        calls: list = []
        payload = '{"results": [{"name": "v2026.10.20", "digest": "sha256:ab"}]}'
        monkeypatch.setattr(d.subprocess, "run", self._fake_run(calls, stdout=payload))
        tags = d.fetch_dockerhub_tags("nousresearch/hermes-agent")
        assert tags == [{"name": "v2026.10.20", "digest": "sha256:ab"}]
        cmd = calls[0][0]
        assert cmd[0] == "curl"
        assert "--fail" in cmd and "--max-time" in cmd
        assert cmd[-1].startswith(
            "https://hub.docker.com/v2/repositories/nousresearch/hermes-agent/tags"
        )
        assert calls[0][1].get("timeout")

    def test_curl_failure_raises_instead_of_returning_no_tags(self, monkeypatch):
        import discover_upstream_versions as d

        calls: list = []
        monkeypatch.setattr(
            d.subprocess,
            "run",
            self._fake_run(calls, returncode=28, stderr="Operation timed out"),
        )
        with pytest.raises(RuntimeError, match="Operation timed out"):
            d.fetch_dockerhub_tags("nousresearch/hermes-agent")

    def test_ipv4_retry_attempts_pass_dash_4_to_curl(self, monkeypatch):
        import discover_upstream_versions as d

        calls: list = []
        monkeypatch.setattr(d.subprocess, "run", self._fake_run(calls, stdout='{"results": []}'))
        with d._ipv4_only():
            d.fetch_dockerhub_tags("nousresearch/hermes-agent")
        d.fetch_dockerhub_tags("nousresearch/hermes-agent")
        assert "-4" in calls[0][0]
        assert "-4" not in calls[1][0]


# ── full inventory (everything means everything) ─────────────────────────────
# Owner escalation 2026-12-15: "the unattended upgrade has not completed once".
# Every dev report since 11-22 was PARTIAL with the same tail — Fluent Bit,
# Wazuh, ClamAV, Conduit, base digests "NOT INVENTORIED this run" — because only
# the two wrapped agents had mechanical discovery; the rest was left to an LLM
# session that spent its 90-minute budget on builds first. These tests pin the
# mechanical replacement: every pin in the repo gets a row, and every bump that
# needs no judgement is written without one.


class FakeSources:
    def __init__(self, **kw):
        self.gh = kw.get("gh", {})
        self.hub = kw.get("hub", {})
        self.urls = kw.get("urls", {})
        self.conduit = kw.get("conduit", {})
        self.debian = kw.get("debian", {})
        self.prs = kw.get("prs", [])

    def github_versions(self, repo, kind):
        val = self.gh[(repo, kind)]
        if isinstance(val, Exception):
            raise val
        return val

    def hub_tags(self, repo, name_filter):
        return [t for t in self.hub.get(repo, []) if name_filter in t["name"]]

    def url_ok(self, url):
        return self.urls.get(url, False)

    def conduit_plugin_yaml(self, repo, ref):
        return self.conduit[ref]

    def conduit_head(self, repo):
        return self.conduit["HEAD"]

    def debian_version(self, package, suite):
        return self.debian.get((package, suite))

    def dependabot_prs(self):
        return self.prs


D1, D2, D3, D4 = ("1" * 64, "2" * 64, "3" * 64, "4" * 64)

_GW_DOCKERFILE = f"""\
FROM golang:1.26-trixie@sha256:{D1} AS cli
ARG DOCKER_CLI_VERSION=29.10.2
FROM python:3.13-slim@sha256:{D2}
ARG FLUENT_BIT_VERSION=5.2.1
ARG TRIVY_VERSION=0.77.0  # SCRUM-100: patched Go
ARG COSIGN_BOOTSTRAP_VERSION=2.6.6  # stays on 2.x
ARG OP_CLI_MIN_VERSION=2.43.0
ARG AGENTSHROUD_VERSION=dev
ARG AGENTSHROUD_GIT_SHA=unknown
"""
_WAZUH_DOCKERFILE = """\
ARG WAZUH_VERSION=4.14.11
RUN echo "deb https://packages.wazuh.com/4.x/apt/ stable main"
"""
_COMPOSE = f"""\
services:
  wazuh:
    image: wazuh/wazuh-manager:4.14.11
  proxy:
    image: tecnativa/docker-socket-proxy@sha256:{D3}
  edge:
    image: tailscale/tailscale:v1.106.4@sha256:{D4}
  gw:
    image: agentshroud-gateway:${{AGENTSHROUD_VERSION:-latest}}
"""
_VERSIONS_ENV = """\
OPENCLAW_VERSION=2026.12.10
HERMES_IMAGE=nousresearch/hermes-agent@sha256:aaaa
HERMES_VERSION=1.0.3
CONDUIT_PUSH_REPO=kaishi00/hermes-conduit-notifier
CONDUIT_PUSH_REF=oldsha
CONDUIT_PUSH_VERSION=0.58.0
"""
_PLUGIN_OLD = (
    "version: 0.58.0\nprovides_hooks:\n  - pre_tool_call\nprovides_tools:\n  - conduit_show\n"
)


def _repo(tmp_path):
    (tmp_path / "gateway").mkdir()
    (tmp_path / "gateway" / "Dockerfile").write_text(_GW_DOCKERFILE)
    (tmp_path / "docker" / "wazuh-agent").mkdir(parents=True)
    (tmp_path / "docker" / "wazuh-agent" / "Dockerfile").write_text(_WAZUH_DOCKERFILE)
    (tmp_path / "docker" / "docker-compose.yml").write_text(_COMPOSE)
    (tmp_path / "docker" / "versions.env").write_text(_VERSIONS_ENV)
    # Documentation copies of a Dockerfile are not pins.
    (tmp_path / "docs").mkdir()
    (tmp_path / "docs" / "Dockerfile.gateway.md").write_text("ARG FLUENT_BIT_VERSION=1.0.0\n")
    return tmp_path


def _wazuh_deb(v):
    major = v.split(".")[0]
    return f"https://packages.wazuh.com/{major}.x/apt/pool/main/w/wazuh-agent/wazuh-agent_{v}-1_arm64.deb"


def _sources(**over):
    base = dict(
        gh={
            ("docker/cli", "tags"): ["v29.10.2", "v29.11.0-rc.1"],
            ("fluent/fluent-bit", "releases"): ["v5.2.2", "v5.2.1"],
            ("aquasecurity/trivy", "releases"): ["v0.77.0"],
            ("sigstore/cosign", "releases"): ["v3.1.6", "v2.6.7", "v2.6.6"],
            ("wazuh/wazuh", "releases"): ["v4.14.11"],
            ("Cisco-Talos/clamav", "releases"): ["clamav-1.5.5"],
        },
        hub={
            "library/golang": [
                {"name": "1.26-trixie", "digest": "sha256:" + D1},
                {"name": "1.27-trixie", "digest": "sha256:" + "9" * 64},
            ],
            "library/python": [
                {"name": "3.13-slim", "digest": "sha256:" + "8" * 64},
                {"name": "3.14-slim", "digest": "sha256:" + "7" * 64},
            ],
            "tecnativa/docker-socket-proxy": [{"name": "v0.5.0", "digest": "sha256:" + D3}],
            "tailscale/tailscale": [
                {"name": "v1.106.4", "digest": "sha256:" + D4},
                {"name": "v1.108.1", "digest": "sha256:" + "6" * 64},
            ],
        },
        conduit={
            "oldsha": _PLUGIN_OLD,
            "HEAD": ("newsha", _PLUGIN_OLD.replace("0.58.0", "0.60.0")),
        },
        debian={("clamav", "forky"): "1.4.7+dfsg-1"},
        prs=[],
    )
    base.update(over)
    return FakeSources(**base)


_AGENTS_CURRENT = {
    "openclaw": {"latest": "2026.12.10", "source": "npm:openclaw", "error": None},
    "hermes": {
        "latest": "v1.0.3",
        "digest": "sha256:aaaa",
        "source": "hub",
        "error": None,
    },
}


def _rows(tmp_path, sources=None, agents=None):
    import discover_upstream_versions as d

    return {
        r["component"]: r
        for r in d.build_inventory(
            _repo(tmp_path), sources or _sources(), agents or _AGENTS_CURRENT
        )
    }


class TestInventoryRows:
    def test_github_arg_pin_behind_is_bumped_in_every_dockerfile(self, tmp_path):
        import discover_upstream_versions as d

        rows = _rows(tmp_path)
        fb = rows["FLUENT_BIT_VERSION"]
        assert (fb["status"], fb["current"], fb["latest"]) == (
            "BEHIND",
            "5.2.1",
            "5.2.2",
        )
        d.apply_inventory(tmp_path, list(rows.values()))
        text = (tmp_path / "gateway" / "Dockerfile").read_text()
        assert "ARG FLUENT_BIT_VERSION=5.2.2" in text
        # documentation copies are never treated as pins
        assert "1.0.0" in (tmp_path / "docs" / "Dockerfile.gateway.md").read_text()
        assert rows["FLUENT_BIT_VERSION"]["status"] == "UPDATED"

    def test_current_pin_still_gets_a_row(self, tmp_path):
        rows = _rows(tmp_path)
        assert rows["TRIVY_VERSION"]["status"] == "CURRENT"
        assert rows["TRIVY_VERSION"]["source"].startswith("github:aquasecurity/trivy")

    def test_prerelease_tags_never_win(self, tmp_path):
        assert _rows(tmp_path)["DOCKER_CLI_VERSION"]["status"] == "CURRENT"

    def test_major_constrained_pin_stays_on_its_major(self, tmp_path):
        row = _rows(tmp_path)["COSIGN_BOOTSTRAP_VERSION"]
        assert (row["status"], row["latest"]) == ("BEHIND", "2.6.7")

    def test_trailing_comment_survives_the_bump(self, tmp_path):
        import discover_upstream_versions as d

        src = _sources()
        src.gh[("aquasecurity/trivy", "releases")] = ["v0.78.0"]
        rows = d.build_inventory(_repo(tmp_path), src, _AGENTS_CURRENT)
        d.apply_inventory(tmp_path, rows)
        assert (
            "ARG TRIVY_VERSION=0.78.0  # SCRUM-100: patched Go"
            in (tmp_path / "gateway" / "Dockerfile").read_text()
        )

    def test_unreachable_source_is_unknown_never_current(self, tmp_path):
        src = _sources()
        src.gh[("fluent/fluent-bit", "releases")] = RuntimeError("HTTP 502")
        row = _rows(tmp_path, src)["FLUENT_BIT_VERSION"]
        assert row["status"] == "UNKNOWN" and "502" in row["error"] and not row["edits"]

    def test_unregistered_version_pin_is_reported_not_skipped(self, tmp_path):
        import discover_upstream_versions as d

        root = _repo(tmp_path)
        p = root / "gateway" / "Dockerfile"
        p.write_text(p.read_text() + "ARG NEWTOOL_VERSION=1.0\n")
        rows = {r["component"]: r for r in d.build_inventory(root, _sources(), _AGENTS_CURRENT)}
        assert rows["NEWTOOL_VERSION"]["status"] == "UNKNOWN"
        assert "no upstream source" in rows["NEWTOOL_VERSION"]["error"]

    def test_own_build_args_are_not_upstream_pins(self, tmp_path):
        rows = _rows(tmp_path)
        assert "AGENTSHROUD_VERSION" not in rows and "AGENTSHROUD_GIT_SHA" not in rows

    def test_floor_pin_is_report_only(self, tmp_path):
        assert _rows(tmp_path)["OP_CLI_MIN_VERSION"]["status"] == "REPORT_ONLY"


class TestInventoryImages:
    def test_digest_refreshed_within_the_same_tag(self, tmp_path):
        import discover_upstream_versions as d

        rows = _rows(tmp_path)
        py = rows["image:python:3.13-slim"]
        assert py["status"] == "BEHIND"
        assert "3.14-slim" in py["note"]  # newer line reported, not applied
        d.apply_inventory(tmp_path, list(rows.values()))
        text = (tmp_path / "gateway" / "Dockerfile").read_text()
        assert f"python:3.13-slim@sha256:{'8' * 64}" in text

    def test_build_stage_golang_moves_to_the_newest_line(self, tmp_path):
        import discover_upstream_versions as d

        rows = _rows(tmp_path)
        d.apply_inventory(tmp_path, list(rows.values()))
        assert (
            f"golang:1.27-trixie@sha256:{'9' * 64}"
            in (tmp_path / "gateway" / "Dockerfile").read_text()
        )

    def test_tailscale_moves_to_newest_stable_tag(self, tmp_path):
        import discover_upstream_versions as d

        rows = _rows(tmp_path)
        d.apply_inventory(tmp_path, list(rows.values()))
        assert (
            f"tailscale/tailscale:v1.108.1@sha256:{'6' * 64}"
            in (tmp_path / "docker" / "docker-compose.yml").read_text()
        )

    def test_untagged_digest_follows_its_tracked_tag(self, tmp_path):
        import discover_upstream_versions as d

        src = _sources()
        src.hub["tecnativa/docker-socket-proxy"] = [
            {"name": "v0.5.0", "digest": "sha256:" + "a" * 64},
            {"name": "latest", "digest": "sha256:" + "b" * 64},
        ]
        rows = d.build_inventory(_repo(tmp_path), src, _AGENTS_CURRENT)
        row = next(r for r in rows if r["component"] == "image:tecnativa/docker-socket-proxy")
        assert (row["status"], row["latest"]) == ("BEHIND", "latest")
        d.apply_inventory(tmp_path, rows)
        assert (
            f"tecnativa/docker-socket-proxy@sha256:{'b' * 64}"
            in (tmp_path / "docker" / "docker-compose.yml").read_text()
        )

    def test_untagged_digest_without_a_track_uses_newest_semver(self, tmp_path):
        import discover_upstream_versions as d

        root = _repo(tmp_path)
        c = root / "docker" / "docker-compose.yml"
        c.write_text(c.read_text() + f"  x:\n    image: acme/thing@sha256:{D3}\n")
        src = _sources()
        src.hub["acme/thing"] = [
            {"name": "v1.2.0", "digest": "sha256:" + D3},
            {"name": "v1.1.0", "digest": "sha256:z"},
        ]
        rows = {r["component"]: r for r in d.build_inventory(root, src, _AGENTS_CURRENT)}
        assert rows["image:acme/thing"]["status"] == "CURRENT"
        assert rows["image:acme/thing"]["latest"] == "v1.2.0"

    def test_unpinned_local_images_are_ignored(self, tmp_path):
        assert not any("agentshroud-gateway" in k for k in _rows(tmp_path))


class TestInventoryWazuh:
    def test_release_without_published_agent_package_is_not_applied(self, tmp_path):
        src = _sources()
        src.gh[("wazuh/wazuh", "releases")] = ["v5.0.0", "v4.14.11"]
        row = _rows(tmp_path, src)["WAZUH_VERSION"]
        assert row["status"] == "UPSTREAM_UNPUBLISHED" and not row["edits"]

    def test_published_major_moves_arg_manager_image_and_apt_path(self, tmp_path):
        import discover_upstream_versions as d

        src = _sources(urls={_wazuh_deb("5.0.0"): True})
        src.gh[("wazuh/wazuh", "releases")] = ["v5.0.0"]
        src.hub["wazuh/wazuh-manager"] = [{"name": "5.0.0", "digest": "sha256:x"}]
        rows = d.build_inventory(_repo(tmp_path), src, _AGENTS_CURRENT)
        d.apply_inventory(tmp_path, rows)
        df = (tmp_path / "docker" / "wazuh-agent" / "Dockerfile").read_text()
        assert "ARG WAZUH_VERSION=5.0.0" in df and "packages.wazuh.com/5.x/apt/" in df
        assert (
            "wazuh/wazuh-manager:5.0.0" in (tmp_path / "docker" / "docker-compose.yml").read_text()
        )


class TestInventoryConduitAndAgents:
    def test_conduit_with_no_new_hooks_is_bumped(self, tmp_path):
        import discover_upstream_versions as d

        rows = d.build_inventory(_repo(tmp_path), _sources(), _AGENTS_CURRENT)
        d.apply_inventory(tmp_path, rows)
        env = (tmp_path / "docker" / "versions.env").read_text()
        assert "CONDUIT_PUSH_REF=newsha" in env and "CONDUIT_PUSH_VERSION=0.60.0" in env

    def test_conduit_new_hooks_are_held_with_the_diff(self, tmp_path):
        newer = _PLUGIN_OLD.replace("0.58.0", "0.281.0").replace(
            "  - pre_tool_call\n", "  - pre_tool_call\n  - transform_llm_output\n"
        )
        row = _rows(
            tmp_path,
            _sources(conduit={"oldsha": _PLUGIN_OLD, "HEAD": ("newsha", newer)}),
        )["conduit_push"]
        assert row["status"] == "HELD" and "transform_llm_output" in row["note"]
        assert not row["edits"]

    def test_agents_behind_are_written_to_versions_env(self, tmp_path):
        import discover_upstream_versions as d

        agents = {
            "openclaw": {
                "latest": "2026.12.12",
                "source": "npm:openclaw",
                "error": None,
            },
            "hermes": {
                "latest": "v1.0.4",
                "digest": "sha256:bbbb",
                "source": "hub",
                "error": None,
            },
        }
        rows = d.build_inventory(_repo(tmp_path), _sources(), agents)
        d.apply_inventory(tmp_path, rows)
        env = (tmp_path / "docker" / "versions.env").read_text()
        assert "OPENCLAW_VERSION=2026.12.12" in env
        assert "HERMES_VERSION=1.0.4" in env
        assert "HERMES_IMAGE=nousresearch/hermes-agent@sha256:bbbb" in env

    def test_agent_lookup_failure_is_unknown(self, tmp_path):
        agents = dict(_AGENTS_CURRENT)
        agents["openclaw"] = {
            "latest": None,
            "source": "npm:openclaw",
            "error": "timeout",
        }
        assert _rows(tmp_path, agents=agents)["openclaw"]["status"] == "UNKNOWN"


class TestInventoryReportOnlyRows:
    def test_clamav_row_names_debian_and_upstream(self, tmp_path):
        row = _rows(tmp_path)["clamav"]
        assert row["status"] == "REPORT_ONLY"
        assert "1.4.7+dfsg-1" in row["current"] and row["latest"] == "1.5.5"

    def test_dependabot_prs_are_listed(self, tmp_path):
        prs = [
            {
                "number": 648,
                "title": "bump idna",
                "headRefName": "dependabot/pip/idna",
                "green": True,
            }
        ]
        row = _rows(tmp_path, _sources(prs=prs))["dependabot"]
        assert "#648" in row["note"]


class TestCommitRows:
    def test_one_pathspec_commit_per_updated_component(self, tmp_path):
        import subprocess

        import discover_upstream_versions as d

        root = _repo(tmp_path)
        subprocess.run(["git", "init", "-q"], cwd=root, check=True)
        subprocess.run(["git", "add", "-A"], cwd=root, check=True)
        subprocess.run(
            [
                "git",
                "-c",
                "user.email=t@t",
                "-c",
                "user.name=t",
                "commit",
                "-qm",
                "base",
            ],
            cwd=root,
            check=True,
        )
        rows = d.build_inventory(root, _sources(), _AGENTS_CURRENT)
        made = d.apply_and_commit(
            root, rows, git=["git", "-c", "user.email=t@t", "-c", "user.name=t"]
        )
        log = subprocess.run(
            ["git", "log", "--format=%s"],
            cwd=root,
            capture_output=True,
            text=True,
            check=True,
        ).stdout
        updated = [r for r in rows if r["status"] == "UPDATED"]
        assert made == len(updated) >= 3
        assert "FLUENT_BIT_VERSION 5.2.1 -> 5.2.2" in log
        status = subprocess.run(
            ["git", "status", "--porcelain"],
            cwd=root,
            capture_output=True,
            text=True,
            check=True,
        ).stdout
        assert status == ""


class TestRenderMarkdown:
    def test_every_row_appears_in_the_report_table(self, tmp_path):
        import discover_upstream_versions as d

        rows = d.build_inventory(_repo(tmp_path), _sources(), _AGENTS_CURRENT)
        table = d.render_markdown(rows)
        for r in rows:
            assert f"| {r['component']} |" in table
        assert table.count("\n") == len(rows) + 2


def _git(root, *args):
    import subprocess

    return subprocess.run(
        ["git", "-c", "user.email=t@t", "-c", "user.name=t", *args],
        cwd=root,
        capture_output=True,
        text=True,
        check=True,
    ).stdout


def _committed_repo(tmp_path):
    (tmp_path / "work").mkdir()
    root = _repo(tmp_path / "work")
    _git(root, "init", "-q", "-b", "main")
    _git(root, "add", "-A")
    _git(root, "commit", "-qm", "base")
    return root


class TestCommitFailures:
    def test_a_rejected_commit_reverts_that_component_and_continues(self, tmp_path):
        import discover_upstream_versions as d

        root = _committed_repo(tmp_path)
        hook = root / ".git" / "hooks" / "pre-commit"
        # Reject only commits touching versions.env (the agent rows).
        hook.write_text(
            "#!/bin/sh\ngit diff --cached --name-only | grep -q versions.env && exit 1\nexit 0\n"
        )
        hook.chmod(0o755)
        agents = {
            "openclaw": {
                "latest": "2026.12.12",
                "source": "npm:openclaw",
                "error": None,
            },
            "hermes": {
                "latest": "v1.0.3",
                "digest": "sha256:aaaa",
                "source": "hub",
                "error": None,
            },
        }
        src = _sources(conduit={"oldsha": _PLUGIN_OLD, "HEAD": ("oldsha", _PLUGIN_OLD)})
        rows = d.build_inventory(root, src, agents)
        d.apply_and_commit(root, rows, git=["git", "-c", "user.email=t@t", "-c", "user.name=t"])
        by = {r["component"]: r for r in rows}
        assert by["openclaw"]["status"] == "UNKNOWN" and "commit failed" in by["openclaw"]["error"]
        assert by["FLUENT_BIT_VERSION"]["status"] == "UPDATED"
        assert _git(root, "status", "--porcelain") == ""
        assert "OPENCLAW_VERSION=2026.12.10" in (root / "docker" / "versions.env").read_text()


class TestMergeGreenDependabot:
    def _origin_with_branches(self, tmp_path):
        root = _committed_repo(tmp_path)
        origin = tmp_path / "origin.git"
        _git(tmp_path, "clone", "-q", "--bare", str(root), str(origin))
        _git(root, "remote", "add", "origin", str(origin))
        for branch, content in (
            ("dependabot/pip/idna", "idna>=3.22\n"),
            ("dependabot/pip/red", "red\n"),
        ):
            _git(root, "checkout", "-q", "-b", branch, "main")
            (root / "gateway" / f"{branch.rsplit('/', 1)[1]}.txt").write_text(content)
            _git(root, "add", "-A")
            _git(root, "commit", "-qm", branch)
            _git(root, "push", "-q", "origin", branch)
        _git(root, "checkout", "-q", "main")
        _git(root, "checkout", "-q", "-b", "chore/upgrade-x")
        return root

    def test_merges_green_prs_only(self, tmp_path):
        import discover_upstream_versions as d

        root = self._origin_with_branches(tmp_path)
        prs = [
            {
                "number": 648,
                "title": "bump idna",
                "headRefName": "dependabot/pip/idna",
                "green": True,
            },
            {
                "number": 647,
                "title": "bump red",
                "headRefName": "dependabot/pip/red",
                "green": False,
            },
        ]
        res = d.merge_green_dependabot(
            root, prs, git=["git", "-c", "user.email=t@t", "-c", "user.name=t"]
        )
        assert res == {648: "merged", 647: "skipped: CI not green"}
        assert (root / "gateway" / "idna.txt").exists()
        assert not (root / "gateway" / "red.txt").exists()
        assert "Dependabot #648" in _git(root, "log", "-1", "--format=%s")

    def test_a_conflicting_pr_is_aborted_and_reported(self, tmp_path):
        import discover_upstream_versions as d

        root = self._origin_with_branches(tmp_path)
        (root / "gateway" / "idna.txt").write_text("conflict\n")
        _git(root, "add", "-A")
        _git(root, "commit", "-qm", "local conflicting change")
        prs = [
            {
                "number": 648,
                "title": "bump idna",
                "headRefName": "dependabot/pip/idna",
                "green": True,
            }
        ]
        res = d.merge_green_dependabot(
            root, prs, git=["git", "-c", "user.email=t@t", "-c", "user.name=t"]
        )
        assert res[648].startswith("conflict")
        assert _git(root, "status", "--porcelain") == ""


class TestRepeatedRefs:
    def test_same_ref_twice_in_one_file_is_one_edit(self, tmp_path):
        """gateway/Dockerfile has two `FROM golang:1.26-trixie@...` stages; the
        2026-12-15 live run marked them UNKNOWN because the second identical
        edit found nothing left to replace."""
        import discover_upstream_versions as d

        root = _repo(tmp_path)
        p = root / "gateway" / "Dockerfile"
        p.write_text(p.read_text() + f"FROM golang:1.26-trixie@sha256:{D1} AS other\n")
        rows = d.build_inventory(root, _sources(), _AGENTS_CURRENT)
        d.apply_inventory(root, rows)
        row = next(r for r in rows if r["component"] == "image:golang:1.26-trixie")
        assert row["status"] == "UPDATED", row["error"]
        assert p.read_text().count(f"golang:1.27-trixie@sha256:{'9' * 64}") == 2
