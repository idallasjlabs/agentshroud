# Copyright © 2026 Isaiah Dallas Jefferson, Jr. AgentShroud™. All rights reserved.
# AgentShroud™ is a trademark of Isaiah Dallas Jefferson, Jr. (USPTO Serial No. 99728633)
# Patent Pending — U.S. Provisional Application No. 64/018,744
# Unauthorized reproduction, distribution, or use of the AgentShroud name or brand is strictly prohibited.
"""docker/setup-secrets.sh store-one: store exactly one named secret.

`store` regenerates gateway_password and prompts for every secret, so adding one
new credential (edge_funnel_authkey) through it would rotate the gateway password
as a side effect. `store-one` must touch only the secret it is given.
"""

from __future__ import annotations

import subprocess
from pathlib import Path

REPO = Path(__file__).resolve().parents[2]
SETUP = REPO / "docker" / "setup-secrets.sh"


def _run(
    tmp_path: Path, snippet: str, typed: str = "tskey-auth-TEST"
) -> subprocess.CompletedProcess:
    home = tmp_path / "home-secrets"
    script = (
        f'. "{SETUP}"; BACKEND=homedir; SECRETS_HOME_DIR="{home}"; '
        # The masked prompt reads /dev/tty; the double returns what the owner typed.
        f"read_secret_masked() {{ printf '%s' '{typed}'; }}; "
        f"{snippet}"
    )
    return subprocess.run(
        ["bash", "-c", script],
        capture_output=True,
        text=True,
        env={"PATH": "/usr/bin:/bin:/opt/homebrew/bin", "HOME": str(tmp_path)},
        check=False,
    )


def test_stores_only_the_named_secret(tmp_path):
    out = _run(tmp_path, "cmd_store_one edge_funnel_authkey")
    assert out.returncode == 0, out.stderr
    stored = sorted(p.name for p in (tmp_path / "home-secrets").iterdir())
    assert stored == ["edge_funnel_authkey.txt"]
    assert (tmp_path / "home-secrets" / "edge_funnel_authkey.txt").read_text() == "tskey-auth-TEST"


def test_never_prints_the_value(tmp_path):
    out = _run(tmp_path, "cmd_store_one edge_funnel_authkey")
    assert "tskey-auth-TEST" not in out.stdout + out.stderr


def test_unknown_name_refuses_and_stores_nothing(tmp_path):
    out = _run(tmp_path, "cmd_store_one edge_funnel_authky")
    assert out.returncode == 2
    assert not (tmp_path / "home-secrets").exists()


def test_empty_value_refuses_and_stores_nothing(tmp_path):
    out = _run(tmp_path, "cmd_store_one edge_funnel_authkey", typed="")
    assert out.returncode == 1
    assert not (tmp_path / "home-secrets").exists()


def test_missing_name_is_a_usage_error(tmp_path):
    out = _run(tmp_path, "cmd_store_one")
    assert out.returncode == 2


def test_dispatch_accepts_the_name_argument(tmp_path):
    """The CLI's flag parser rejects unknown arguments, so the name must be taken
    before it runs; an unknown name still fails with the store-one usage error."""
    out = subprocess.run(
        ["bash", str(SETUP), "store-one", "no_such_secret"],
        capture_output=True,
        text=True,
        env={
            "PATH": "/usr/bin:/bin",
            "HOME": str(tmp_path),
            "AGENTSHROUD_SECRET_BACKEND": "homedir",  # pragma: allowlist secret
        },
        check=False,
    )
    assert out.returncode == 2
    assert "Unknown argument" not in out.stderr
    assert "no_such_secret" in out.stderr


# ---------------------------------------------------------------------------
# get_secret: an exact 1Password mapping beats a stale Keychain copy
# ---------------------------------------------------------------------------
# Found 2026-12-15 (the PodcastIndex key): the owner replaced a key in
# 1Password, but get_secret() checks the Keychain first, so extract kept
# writing the old copy. For a secret with an exact op_ref_for() mapping,
# 1Password is the source of truth whenever it is reachable, and the Keychain
# copy is refreshed. With 1Password unreachable (headless, not signed in)
# the Keychain still answers, so unattended runs keep working.


def _cascade(tmp_path: Path, name: str, *, keychain: str, op_up: bool, op_value: str = ""):
    stored = tmp_path / "kc-stores.log"
    script = (
        f'. "{SETUP}"; '
        "uname() { echo Darwin; }; "
        "ensure_keychain() { :; }; "
        f"keychain_get() {{ printf '%s' '{keychain}'; }}; "
        f"keychain_store() {{ printf '%s=%s\\n' \"$1\" \"$2\" >> '{stored}'; }}; "
        "op() { :; }; "
        'op_bounded() { case "$1" in '
        f"account) {'return 0' if op_up else 'return 1'} ;; "
        f"read) printf '%s' '{op_value}' ;; "
        "item) printf '%s' 'FUZZY-ITEM-VALUE' ;; "
        "esac; }; "
        f"get_secret {name}"
    )
    out = subprocess.run(
        ["bash", "-c", script],
        capture_output=True,
        text=True,
        env={"PATH": "/usr/bin:/bin:/opt/homebrew/bin", "HOME": str(tmp_path)},
        check=False,
    )
    stores = stored.read_text().splitlines() if stored.exists() else []
    out.stdout = out.stdout.rstrip("\n")  # get_secret echoes the value with a newline
    return out, stores


def test_mapped_secret_prefers_1password_over_stale_keychain(tmp_path):
    out, stores = _cascade(
        tmp_path, "feedbin_password", keychain="OLD-KC", op_up=True, op_value="NEW-OP"
    )
    assert out.returncode == 0, out.stderr
    assert out.stdout == "NEW-OP"
    assert stores == ["feedbin_password=NEW-OP"], "the stale Keychain copy must be refreshed"


def test_refresh_never_prints_either_value(tmp_path):
    out, _ = _cascade(
        tmp_path, "feedbin_password", keychain="OLD-KC", op_up=True, op_value="NEW-OP"
    )
    assert "OLD-KC" not in out.stderr and "NEW-OP" not in out.stderr
    assert "feedbin_password" in out.stderr, "the refresh must be reported by name"


def test_matching_keychain_copy_is_not_rewritten(tmp_path):
    out, stores = _cascade(
        tmp_path, "feedbin_password", keychain="SAME", op_up=True, op_value="SAME"
    )
    assert out.stdout == "SAME"
    assert stores == []


def test_mapped_secret_falls_back_to_keychain_when_1password_unreachable(tmp_path):
    out, stores = _cascade(
        tmp_path, "feedbin_password", keychain="OLD-KC", op_up=False, op_value="NEW-OP"
    )
    assert out.stdout == "OLD-KC"
    assert stores == []


def test_mapped_secret_keeps_keychain_when_1password_read_is_empty(tmp_path):
    out, stores = _cascade(tmp_path, "feedbin_password", keychain="OLD-KC", op_up=True, op_value="")
    assert out.stdout == "OLD-KC"
    assert stores == []


def test_unmapped_secret_still_reads_keychain_first(tmp_path):
    """Only an EXACT ref may override the Keychain. The fuzzy per-host item
    lookup once returned a masked-field placeholder (2026-09-16), so it must
    never replace a Keychain value."""
    out, stores = _cascade(tmp_path, "openai_api_key", keychain="KC-VALUE", op_up=True)
    assert out.stdout == "KC-VALUE"
    assert stores == []


# PodcastIndex refs, verified by the owner on 2026-12-17 (names only):
# vault "Agent Shroud Bot Credentials", item "Podcastindex"
# (j3rv3dwwbtro7zsov4wplipe7a), fields "api key" and "api secret".
def _ref(tmp_path: Path, name: str) -> subprocess.CompletedProcess:
    return subprocess.run(
        ["bash", "-c", f'. "{SETUP}"; op_ref_for {name}'],
        capture_output=True,
        text=True,
        env={"PATH": "/usr/bin:/bin", "HOME": str(tmp_path)},
        check=False,
    )


def test_podcastindex_key_maps_to_its_exact_item(tmp_path):
    out = _ref(tmp_path, "podcastindex_api_key")
    assert out.returncode == 0
    assert out.stdout == "op://Agent Shroud Bot Credentials/j3rv3dwwbtro7zsov4wplipe7a/api key"


def test_podcastindex_secret_maps_to_its_exact_item(tmp_path):
    out = _ref(tmp_path, "podcastindex_api_secret")
    assert out.returncode == 0
    assert out.stdout == "op://Agent Shroud Bot Credentials/j3rv3dwwbtro7zsov4wplipe7a/api secret"
