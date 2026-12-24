# Copyright © 2026 Isaiah Dallas Jefferson, Jr. AgentShroud™. All rights reserved.
# AgentShroud™ is a trademark of Isaiah Dallas Jefferson, Jr. (USPTO Serial No. 99728633)
# Patent Pending — U.S. Provisional Application No. 64/018,744
# Unauthorized reproduction, distribution, or use of the AgentShroud name or brand is strictly prohibited.
"""scripts/asb must never leave ~/.agentshroud/.asb-secrets readable by other accounts.

2026-12-22: all 32 secret files there were found mode 644 (owner chmod'ed them to 600
and added an agentshroud-bot read ACL by hand). setup_ephemeral_secrets recreates the
dir with ``mkdir -p`` and pre-creates every file with ``touch`` under the default umask
022, so each ``asb``/update/Sunday run silently re-opened them and dropped the ACL.
"""

import os
import shutil
import stat
import subprocess
import sys
from pathlib import Path

REPO = Path(__file__).resolve().parents[2]
ASB = REPO / "scripts" / "asb"


def _function(name: str) -> str:
    text = ASB.read_text(encoding="utf-8")
    start = text.index(f"{name}() {{")
    return text[start : text.index("\n}\n", start) + 3]


def _run_lock(
    tmp_path: Path, acl_user: str, readers: str | None = None
) -> subprocess.CompletedProcess:
    # A private HOME, so the owner's real ~/.agentshroud/secrets-readers is never read.
    home = tmp_path.parent / f"{tmp_path.name}-home"
    (home / ".agentshroud").mkdir(parents=True, exist_ok=True)
    if readers is not None:
        (home / ".agentshroud" / "secrets-readers").write_text(readers, encoding="utf-8")
    script = f'{_function("_lock_ephemeral_secrets")}\n_lock_ephemeral_secrets "{tmp_path}"'
    return subprocess.run(
        ["bash", "-c", script],
        capture_output=True,
        text=True,
        env={"PATH": "/usr/bin:/bin", "HOME": str(home), "ASB_SECRETS_READ_ACL_USER": acl_user},
        check=True,
    )


def _me() -> str:
    return subprocess.run(["id", "-un"], capture_output=True, text=True, check=True).stdout.strip()


def _assert_reader_granted(tmp_path: Path, files: list[Path], user: str) -> None:
    if sys.platform == "darwin":
        listing = subprocess.run(
            ["ls", "-le", str(tmp_path)], capture_output=True, text=True
        ).stdout
        assert listing.count(f"user:{user} allow read") == len(files)
        assert _mode(tmp_path) == 0o700
        assert all(_mode(f) == 0o600 for f in files)
    elif shutil.which("getfacl"):
        # Linux setfacl: the ACL mask shows in the group bits (dir 750, files 640),
        # so check the entries — group and other must still get nothing.
        for path, perm in [(tmp_path, "r-x"), *[(f, "r--") for f in files]]:
            acl = subprocess.run(
                ["getfacl", "-p", str(path)], capture_output=True, text=True
            ).stdout
            assert f"user:{user}:{perm}" in acl, acl
            assert "group::---" in acl and "other::---" in acl, acl
    else:
        assert _mode(tmp_path) == 0o700
        assert all(_mode(f) == 0o600 for f in files)


def _mode(p: Path) -> int:
    return stat.S_IMODE(p.stat().st_mode)


def _seed(tmp_path: Path) -> list[Path]:
    os.chmod(tmp_path, 0o755)
    files = [tmp_path / "gateway_password.txt", tmp_path / "docker-compose.secrets-override.yml"]
    for f in files:
        f.write_text("x", encoding="utf-8")
        os.chmod(f, 0o644)
    return files


def test_lock_makes_dir_owner_only_and_files_0600(tmp_path):
    files = _seed(tmp_path)
    _run_lock(tmp_path, acl_user="")
    assert _mode(tmp_path) == 0o700
    for f in files:
        assert _mode(f) == 0o600, f.name


def test_lock_ignores_a_reader_account_that_does_not_exist(tmp_path):
    files = _seed(tmp_path)
    out = _run_lock(tmp_path, acl_user="no-such-account-asb-test")
    assert _mode(tmp_path) == 0o700
    assert all(_mode(f) == 0o600 for f in files)
    assert "no-such-account-asb-test" in out.stderr  # says why it skipped, never silent


def test_lock_grants_the_reader_account_read_only(tmp_path):
    files = _seed(tmp_path)
    _run_lock(tmp_path, acl_user=_me())
    _assert_reader_granted(tmp_path, files, _me())


def test_readers_file_takes_precedence_and_skips_bad_names(tmp_path):
    files = _seed(tmp_path)
    out = _run_lock(
        tmp_path,
        acl_user="no-such-account-from-env",
        readers=f"# comment\n\n{_me()}\nnot a valid name!\nno-such-user-asb\n",
    )
    _assert_reader_granted(tmp_path, files, _me())
    assert "skipped invalid reader name" in out.stderr
    assert "no-such-user-asb" in out.stderr
    assert "no-such-account-from-env" not in out.stderr  # env ignored when the file exists


def test_setup_ephemeral_secrets_creates_under_umask_077_and_locks_after_extract():
    body = _function("setup_ephemeral_secrets")
    umask_at = body.index("umask 077")
    assert umask_at < body.index('mkdir -p "$tmpdir"'), "umask must precede the first mkdir"
    assert umask_at < body.index('touch "$tmpdir/${name}.txt"')
    lock_at = body.rindex('_lock_ephemeral_secrets "$tmpdir"')
    assert lock_at > body.index('setup-secrets.sh" extract'), "lock must run after extract"
    assert 'umask "$_asb_old_umask"' in body, "caller's umask must be restored"
