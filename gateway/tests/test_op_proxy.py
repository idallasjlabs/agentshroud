# Copyright © 2026 Isaiah Dallas Jefferson, Jr. AgentShroud™. All rights reserved.
# AgentShroud™ is a trademark of Isaiah Dallas Jefferson, Jr. (USPTO Serial No. 99728633)
# Patent Pending — U.S. Provisional Application No. 64/018,744
# Unauthorized reproduction, distribution, or use of the AgentShroud name or brand is strictly prohibited.
"""Tests for POST /credentials/op-proxy endpoint (P2: credential isolation)."""

from __future__ import annotations

import subprocess
from pathlib import Path
from unittest.mock import MagicMock, patch

import pytest
from fastapi.testclient import TestClient

from gateway.ingest_api.main import _is_op_reference_allowed
from gateway.ingest_api.main import app as gateway_app
from gateway.ingest_api.main import auth_dep

_REPO_ROOT = Path(__file__).parent.parent.parent
_SETUP_SECRETS = _REPO_ROOT / "docker" / "setup-secrets.sh"


class TestOpRefAllowlistCoverage:
    """Real functional check, not a boot-time smoke test: every op:// reference
    docker/setup-secrets.sh's op_ref_for() can actually produce must pass the
    gateway's own allowlist, or every real op-proxy call for that secret 403s
    at runtime with no earlier signal. This is exactly the class of bug that
    shipped to prod on 2026-09-18 (brave_api_key's dedicated ref never matched
    any allowlist pattern) — post-deploy-check.sh only checks that the stack
    booted, which this bug did not affect at all. Runs offline: dump-op-refs
    is pure string construction, no `op` binary or 1Password session needed,
    so this runs in CI on every PR — the earliest possible point to catch it."""

    def test_every_dedicated_op_ref_is_allowlisted(self):
        result = subprocess.run(
            ["bash", str(_SETUP_SECRETS), "dump-op-refs"],
            capture_output=True,
            text=True,
            timeout=10,
            check=True,
        )
        lines = [line for line in result.stdout.splitlines() if line.strip()]
        assert lines, "dump-op-refs produced no output — op_ref_for() may have regressed"

        unmatched = []
        for line in lines:
            name, _, ref = line.partition("=")
            if not _is_op_reference_allowed(ref):
                unmatched.append((name, ref))

        assert not unmatched, (
            "op_ref_for() produced references with no matching gateway allowlist "
            f"entry — every real op-proxy call for these will 403: {unmatched}"
        )


# ============================================================
# Unit tests for reference validation helpers
# ============================================================


class TestIsOpReferenceAllowed:

    def test_allowed_path_passes(self):
        assert (
            _is_op_reference_allowed("op://Agent Shroud Bot Credentials/OpenAI API Key/credential")
            is True
        )

    def test_allowed_path_different_item(self):
        assert (
            _is_op_reference_allowed(
                "op://Agent Shroud Bot Credentials/Telegram Bot Token/credential"
            )
            is True
        )

    def test_brave_api_key_reference_allowed(self):
        """The vault has no item literally titled "Brave Search API Key" —
        the real item is addressed by ID. This is the exact op:// path
        docker/scripts/start-agentshroud.sh and docker/setup-secrets.sh's
        op_ref_for() both already use; the allowlist must match it or every
        op-proxy call for brave_api_key 403s (observed 2026-09-18)."""
        assert (
            _is_op_reference_allowed(
                "op://Agent Shroud Bot Credentials/6j6ij5tzld6kobvit5tk6ufrhq/brave search api key"
            )
            is True
        )

    def test_atlassian_token_allowed(self):
        """SCRUM-81: Hermes weekly Jira review needs token/email/domain fields."""
        base = "op://Agent Shroud Bot Credentials/AgentShroud -Atlassian API Token"
        assert _is_op_reference_allowed(f"{base}/token") is True
        assert _is_op_reference_allowed(f"{base}/email") is True
        assert _is_op_reference_allowed(f"{base}/domain") is True

    def test_disallowed_vault_blocked(self):
        assert _is_op_reference_allowed("op://Personal/Logins/bank") is False

    def test_path_traversal_blocked(self):
        assert (
            _is_op_reference_allowed("op://Agent Shroud Bot Credentials/../../../etc/passwd")
            is False
        )

    def test_missing_op_prefix_blocked(self):
        assert _is_op_reference_allowed("http://evil.com") is False

    def test_empty_reference_blocked(self):
        assert _is_op_reference_allowed("") is False


# ============================================================
# Endpoint integration tests
# ============================================================


@pytest.fixture
def client():
    gateway_app.dependency_overrides[auth_dep] = lambda: None
    yield TestClient(gateway_app)
    gateway_app.dependency_overrides.pop(auth_dep, None)


class TestOpProxyEndpoint:

    def test_malformed_reference_returns_422(self, client):
        resp = client.post(
            "/credentials/op-proxy",
            json={"reference": "not-an-op-reference"},
        )
        assert resp.status_code == 422

    def test_disallowed_vault_returns_403(self, client):
        resp = client.post(
            "/credentials/op-proxy",
            json={"reference": "op://Personal/Logins/bank"},
        )
        assert resp.status_code == 403

    def test_path_traversal_returns_403(self, client):
        resp = client.post(
            "/credentials/op-proxy",
            json={"reference": "op://Agent Shroud Bot Credentials/../../../etc/passwd"},
        )
        assert resp.status_code == 403

    def test_valid_reference_returns_value(self, client):
        mock_result = MagicMock()
        mock_result.returncode = 0
        mock_result.stdout = "sk-secret-key-abc123\n"

        with patch.dict("os.environ", {"OP_SESSION": "test-session-token"}):
            with patch("gateway.ingest_api.main.subprocess.run", return_value=mock_result):
                resp = client.post(
                    "/credentials/op-proxy",
                    json={
                        "reference": "op://Agent Shroud Bot Credentials/OpenAI API Key/credential"
                    },
                )

        assert resp.status_code == 200
        data = resp.json()
        assert data["value"] == "sk-secret-key-abc123"

    def test_op_subprocess_failure_returns_502(self, client):
        mock_result = MagicMock()
        mock_result.returncode = 1
        mock_result.stderr = "no such item"

        with patch.dict("os.environ", {"OP_SESSION": "test-session-token"}):
            with patch("gateway.ingest_api.main.subprocess.run", return_value=mock_result):
                resp = client.post(
                    "/credentials/op-proxy",
                    json={
                        "reference": "op://Agent Shroud Bot Credentials/OpenAI API Key/credential"
                    },
                )

        assert resp.status_code == 502

    def test_requires_auth(self):
        """Endpoint returns 401 without auth override."""
        from gateway.ingest_api.main import app as real_app

        saved = real_app.dependency_overrides.pop(auth_dep, None)
        try:
            tc = TestClient(real_app, raise_server_exceptions=False)
            resp = tc.post(
                "/credentials/op-proxy",
                json={"reference": "op://Agent Shroud Bot Credentials/OpenAI API Key/credential"},
            )
            assert resp.status_code in (401, 403)
        finally:
            if saved is not None:
                real_app.dependency_overrides[auth_dep] = saved


def test_podcastindex_allowlist_is_exact_fields_only():
    """The Podcastindex item also holds the account's login; only its two API
    fields may pass the op-proxy."""
    from fnmatch import fnmatch

    from gateway.ingest_api.main import _ALLOWED_OP_PATHS

    item = "op://Agent Shroud Bot Credentials/j3rv3dwwbtro7zsov4wplipe7a"
    for field in ("api key", "api secret"):
        assert any(fnmatch(f"{item}/{field}", p) for p in _ALLOWED_OP_PATHS)
    for field in ("username", "password", "notesPlain"):
        assert not any(fnmatch(f"{item}/{field}", p) for p in _ALLOWED_OP_PATHS)
