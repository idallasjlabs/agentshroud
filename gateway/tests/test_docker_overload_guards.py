# Copyright © 2026 Isaiah Dallas Jefferson, Jr. AgentShroud™. All rights reserved.
"""Guards that keep an overloaded Docker from ruining an unattended run.

2026-12-11: a day-old lazydocker held about 3,200 Docker connections. The
gateway image took 1h52m to build instead of 21 minutes and the upgrade run
timed out. Meanwhile the 5-minute health check hung on `docker info`, and each
new copy deleted the lock of the hung one, so about 75 processes piled up.

These tests run the real shell code against fake lsof/pgrep/docker commands.
"""

from __future__ import annotations

import json
import os
import re
import subprocess
import time
from pathlib import Path

import pytest

REPO = Path(__file__).resolve().parents[2]
SCAN_LIB = REPO / "scripts" / "lib" / "sunday-scan.sh"
APPLY = REPO / "scripts" / "sunday-upgrade-apply.sh"
HEALTH = REPO / "docker" / "scripts" / "colima-health-check.sh"


def _tool(bindir: Path, name: str, body: str) -> None:
    path = bindir / name
    path.write_text("#!/bin/bash\n" + body)
    path.chmod(0o755)


def _block(path: Path, name: str) -> str:
    match = re.search(rf"^# BEGIN {name}$(.*?)^# END {name}$", path.read_text(), re.S | re.M)
    assert match, f"{path.name} has no '{name}' block"
    return match.group(1)


def _bash(script: str, bindir: Path, **env: str) -> subprocess.CompletedProcess:
    return subprocess.run(
        ["bash", "-c", script],
        env={**os.environ, "PATH": f"{bindir}:{os.environ['PATH']}", **env},
        capture_output=True,
        text=True,
        timeout=40,
    )


@pytest.fixture
def bindir(tmp_path):
    path = tmp_path / "bin"
    path.mkdir()
    return path


# ── Upgrade run: close a leaking lazydocker ──────────────────────────────────


@pytest.fixture
def viewer(bindir):
    """A live stand-in for lazydocker, with a chosen number of open sockets."""
    procs = []

    def _start(sockets: int, ignore_term: bool = False) -> subprocess.Popen:
        trap = "trap '' TERM; " if ignore_term else ""
        proc = subprocess.Popen(
            ["bash", "-c", f"{trap}echo up; while :; do sleep 0.2; done"],
            stdout=subprocess.PIPE,
        )
        proc.stdout.readline()
        procs.append(proc)
        _tool(
            bindir,
            "pgrep",
            f'echo "$*" >> {bindir}/pgrep.args\nkill -0 {proc.pid} 2>/dev/null && echo {proc.pid}\n',
        )
        _tool(
            bindir,
            "lsof",
            f"echo HEADER\nfor i in $(seq 1 {sockets}); do echo sock; done\n",
        )
        return proc

    yield _start
    for proc in procs:
        proc.kill()
        proc.wait()
        proc.stdout.close()


def _exited(proc: subprocess.Popen) -> bool:
    try:
        proc.wait(timeout=3)
        return True
    except subprocess.TimeoutExpired:
        return False


def test_leaking_lazydocker_is_closed(bindir, viewer):
    proc = viewer(sockets=3200)
    out = _bash(f'. "{SCAN_LIB}"; sunday_close_leaking_lazydocker 50', bindir).stdout
    assert out.split() == ["CLOSED", str(proc.pid), "3200"]
    assert _exited(proc)


def test_healthy_lazydocker_is_left_open(bindir, viewer):
    proc = viewer(sockets=6)
    out = _bash(f'. "{SCAN_LIB}"; sunday_close_leaking_lazydocker 50', bindir).stdout
    assert out == ""
    assert proc.poll() is None


def test_lazydocker_that_ignores_term_is_killed(bindir, viewer):
    proc = viewer(sockets=900, ignore_term=True)
    out = _bash(
        f'. "{SCAN_LIB}"; sunday_close_leaking_lazydocker 50',
        bindir,
        SUNDAY_LEAK_TERM_WAIT="1",
    ).stdout
    assert out.startswith("CLOSED")
    assert _exited(proc)


def test_dry_run_reports_without_closing(bindir, viewer):
    proc = viewer(sockets=900)
    out = _bash(f'. "{SCAN_LIB}"; sunday_close_leaking_lazydocker 50 report', bindir).stdout
    assert out.split()[0] == "LEAKING"
    assert proc.poll() is None


def test_only_this_accounts_lazydocker_is_considered(bindir, viewer):
    """prod's lazydocker runs on the same Mac under another account."""
    viewer(sockets=6)
    _bash(f'. "{SCAN_LIB}"; sunday_close_leaking_lazydocker 50', bindir)
    assert f"-u {os.getuid()} -x lazydocker" in (bindir / "pgrep.args").read_text()


def _run_apply_guard(bindir: Path, conns: str, mutating: bool = True):
    guard = _block(APPLY, "docker-connection-guard")
    script = f"""
. "{SCAN_LIB}"
log() {{ echo "LOG $*"; }}
warn() {{ echo "WARN $*"; }}
_mutating() {{ {"true" if mutating else "false"}; }}
sunday_close_leaking_lazydocker() {{ :; }}
sunday_docker_conns() {{ echo "{conns}"; }}
sunday_notify_direct() {{ echo "NOTIFY $3" >&2; echo NOTIFY_SENT; }}
sleep() {{ :; }}
REPO=/nonexistent
{guard}
_guard_docker_connections preflight; echo "rc=$?"
_guard_docker_connections gateway; echo "rc=$?"
"""
    return _bash(script, bindir)


def test_owner_is_alerted_once_when_connections_stay_high(bindir):
    proc = _run_apply_guard(bindir, "2047")
    assert proc.stderr.count("NOTIFY ") == 1
    assert "2047" in proc.stderr
    assert "WARN" in proc.stdout
    assert proc.stdout.count("rc=0") == 2


def test_normal_connections_raise_no_alert(bindir):
    proc = _run_apply_guard(bindir, "14")
    assert "NOTIFY" not in proc.stderr
    assert "WARN" not in proc.stdout


def test_unknown_connection_count_is_not_reported_as_fine(bindir):
    proc = _run_apply_guard(bindir, "")
    assert "could not count" in proc.stdout
    assert "NOTIFY" not in proc.stderr


def test_dry_run_sends_no_alert(bindir):
    assert "NOTIFY" not in _run_apply_guard(bindir, "2047", mutating=False).stderr


def test_guard_runs_before_docker_is_needed_and_before_each_build():
    text = APPLY.read_text()
    preflight = text[text.index("phase_preflight() {") :]
    assert preflight.index("_guard_docker_connections preflight") < preflight.index(
        "_wait_for_docker"
    )
    apply_phase = text[text.index("phase_apply() {") :]
    assert apply_phase.index('_guard_docker_connections "$svc"') < apply_phase.index(
        '_ensure_build_space "$svc"'
    )


# ── Health check: every Docker call has a time limit ─────────────────────────


def test_hung_docker_call_is_stopped(bindir):
    _tool(bindir, "docker", "exec sleep 30\n")
    start = time.monotonic()
    proc = _bash(
        _block(HEALTH, "bounded-docker")
        + '\ndocker info; rc=$?; _timed_out "$rc" && echo "timed out"',
        bindir,
        DOCKER_CALL_TIMEOUT="1",
    )
    assert time.monotonic() - start < 10
    assert "timed out" in proc.stdout


def test_docker_output_and_exit_code_pass_through(bindir):
    _tool(bindir, "docker", 'echo "args: $*"; exit 3\n')
    proc = _bash(
        _block(HEALTH, "bounded-docker")
        + '\ndocker inspect x; rc=$?; echo "rc=$rc"; _timed_out "$rc" || echo "not a timeout"',
        bindir,
    )
    assert proc.stdout.splitlines() == ["args: inspect x", "rc=3", "not a timeout"]


def test_time_limit_is_defined_before_the_first_docker_call():
    code = [ln for ln in HEALTH.read_text().splitlines() if not ln.lstrip().startswith("#")]
    wrapper = next(i for i, ln in enumerate(code) if ln.startswith("docker() {"))
    first = next(i for i, ln in enumerate(code) if re.search(r"\bdocker (info|exec|inspect)\b", ln))
    assert wrapper < first


def test_slow_docker_does_not_bounce_colima():
    """A timeout means overloaded, not a dead socket; a restart would not help."""
    text = HEALTH.read_text()
    condition = text[text.index("if ! $COLIMA_STARTED && [") :]
    assert '! _timed_out "$DOCKER_RC"' in condition[: condition.index("then")]


# ── Health check: one copy at a time ─────────────────────────────────────────


def _lock_script(tmp_path: Path, after: str = "echo RAN") -> str:
    return f'LOG_FILE="{tmp_path}/log"\n{_block(HEALTH, "run-lock")}\n{after}\n'


def _age(path: Path, seconds: int) -> None:
    stamp = time.time() - seconds
    os.utime(path, (stamp, stamp))


@pytest.fixture
def lock(tmp_path):
    return tmp_path / "health.lock"


def _run_lock(tmp_path, bindir, lock, after="echo RAN"):
    return _bash(_lock_script(tmp_path, after), bindir, AGENTSHROUD_HEALTH_LOCK_DIR=str(lock))


def test_lock_is_released_after_a_normal_run(tmp_path, bindir, lock):
    assert "RAN" in _run_lock(tmp_path, bindir, lock).stdout
    assert not lock.exists()


def test_old_lock_with_a_live_owner_is_respected(tmp_path, bindir, lock):
    script = tmp_path / "colima-health-check.sh"
    script.write_text("echo up\nwhile :; do sleep 0.2; done\n")
    owner = subprocess.Popen(["bash", str(script)], stdout=subprocess.PIPE)
    try:
        owner.stdout.readline()
        lock.mkdir()
        (lock / "pid").write_text(f"{owner.pid}\n")
        _age(lock, 4000)
        assert "RAN" not in _run_lock(tmp_path, bindir, lock).stdout
        assert (lock / "pid").read_text().strip() == str(owner.pid)
        assert "still running" in (tmp_path / "log").read_text()
    finally:
        owner.kill()
        owner.wait()
        owner.stdout.close()


def test_lock_of_a_dead_owner_is_taken_over_at_once(tmp_path, bindir, lock):
    dead = subprocess.Popen(["true"])
    dead.wait()
    lock.mkdir()
    (lock / "pid").write_text(f"{dead.pid}\n")
    assert "RAN" in _run_lock(tmp_path, bindir, lock).stdout


def test_lock_whose_pid_now_belongs_to_something_else_is_taken_over(tmp_path, bindir, lock):
    other = subprocess.Popen(["sleep", "30"])
    try:
        lock.mkdir()
        (lock / "pid").write_text(f"{other.pid}\n")
        assert "RAN" in _run_lock(tmp_path, bindir, lock).stdout
    finally:
        other.kill()
        other.wait()


@pytest.mark.parametrize("age, runs", [(10, False), (1000, True)])
def test_lock_without_an_owner_falls_back_to_its_age(tmp_path, bindir, lock, age, runs):
    lock.mkdir()
    _age(lock, age)
    assert ("RAN" in _run_lock(tmp_path, bindir, lock).stdout) is runs


def test_exit_never_removes_another_runs_lock(tmp_path, bindir, lock):
    _run_lock(tmp_path, bindir, lock, after='echo 999999 > "$LOCK_DIR/pid"')
    assert (lock / "pid").read_text().strip() == "999999"


# ── Prod launcher: don't wait for a dev run that isn't happening ─────────────
# 2026-12-12: the 06:00 prod catch-up waited 40 minutes for today's dev merge
# signal although dev had not run at all that day. It started at 06:40, was
# still building at the 07:20 cutoff, and the promotion was lost.

DEV = "agentshroud-bot"
TODAY = "2026-12-13"


def _dev_launcher(handoff: Path, final: bool, pid: int) -> None:
    (handoff / f"launcher-{DEV}-{TODAY}.json").write_text(
        "{\n"
        f'  "account": "{DEV}",\n'
        f'  "date": "{TODAY}",\n'
        '  "updated": "2026-12-13T01:00:00-0500",\n'
        '  "stage": "session",\n'
        '  "exit_code": 0,\n'
        f'  "pid": {pid},\n'
        f'  "final": {"true" if final else "false"},\n'
        '  "note": ""\n'
        "}\n"
    )


def _wait_dev(handoff: Path, deadline_in: int, after: str = "") -> tuple[str, float]:
    script = (
        f'. "{SCAN_LIB}"\n'
        f"{after}\n"
        f'sunday_wait_for_dev_signal "{handoff}" {TODAY} $(( $(date +%s) + {deadline_in} )) {DEV}\n'
    )
    start = time.monotonic()
    out = subprocess.run(
        ["bash", "-c", script],
        env={**os.environ, "SUNDAY_WAIT_POLL": "1"},
        capture_output=True,
        text=True,
        timeout=40,
    )
    return out.stdout.strip(), time.monotonic() - start


@pytest.fixture
def handoff(tmp_path):
    path = tmp_path / "handoff"
    path.mkdir()
    return path


def test_no_wait_when_dev_has_not_run_today(handoff):
    result, took = _wait_dev(handoff, deadline_in=30)
    assert result == "dev-not-running"
    assert took < 5


def test_no_wait_when_dev_finished_without_merging(handoff):
    _dev_launcher(handoff, final=True, pid=1)
    result, took = _wait_dev(handoff, deadline_in=30)
    assert result == "dev-finished"
    assert took < 5


def test_no_wait_when_dev_launcher_died(handoff):
    dead = subprocess.Popen(["true"])
    dead.wait()
    _dev_launcher(handoff, final=False, pid=dead.pid)
    result, took = _wait_dev(handoff, deadline_in=30)
    assert result == "dev-finished"
    assert took < 5


def test_signal_already_there_is_found_at_once(handoff):
    (handoff / f"dev-merge-commit-{TODAY}.txt").write_text("abc\n")
    result, took = _wait_dev(handoff, deadline_in=30)
    assert result == "found"
    assert took < 5


def test_waits_while_dev_runs_and_finds_its_signal(handoff):
    live = subprocess.Popen(["sleep", "30"])
    try:
        _dev_launcher(handoff, final=False, pid=live.pid)
        signal = handoff / f"dev-merge-commit-{TODAY}.txt"
        result, took = _wait_dev(
            handoff, deadline_in=30, after=f'( sleep 3; echo abc > "{signal}" ) &'
        )
        assert result == "found"
        assert 2 < took < 15
    finally:
        live.kill()
        live.wait()


def test_stops_waiting_when_dev_finishes_mid_wait(handoff):
    live = subprocess.Popen(["sleep", "30"])
    try:
        _dev_launcher(handoff, final=False, pid=live.pid)
        record = handoff / f"launcher-{DEV}-{TODAY}.json"
        result, took = _wait_dev(
            handoff,
            deadline_in=30,
            after=f'( sleep 3; sed -i.bak "s/\\"final\\": false/\\"final\\": true/" "{record}" ) &',
        )
        assert result == "dev-finished"
        assert 2 < took < 15
    finally:
        live.kill()
        live.wait()


def test_times_out_while_dev_still_runs(handoff):
    live = subprocess.Popen(["sleep", "30"])
    try:
        _dev_launcher(handoff, final=False, pid=live.pid)
        result, took = _wait_dev(handoff, deadline_in=3)
        assert result == "timeout"
        assert took < 10
    finally:
        live.kill()
        live.wait()


def test_launcher_uses_the_dev_aware_wait():
    launcher = (REPO / "scripts" / "sunday-upgrade.sh").read_text()
    assert 'sunday_wait_for_dev_signal "$HANDOFF_DIR" "$TODAY"' in launcher
    assert "sunday_wait_for_file" not in launcher


# ── Upgrade run: the branch is prepared before the session ───────────────────
# Owner escalation 2026-12-15: no Sunday run had completed. Every bump that
# needs no judgement is made by the launcher, not left to the session's budget.

WRAPPER = REPO / "scripts" / "sunday-upgrade.sh"


def _g(cwd, *args):
    return subprocess.run(
        ["git", "-c", "user.email=t@t", "-c", "user.name=t", *args],
        cwd=cwd,
        capture_output=True,
        text=True,
        check=True,
    ).stdout


@pytest.fixture
def checkout(tmp_path):
    origin = tmp_path / "origin.git"
    work = tmp_path / "work"
    _g(tmp_path, "init", "-q", "--bare", "-b", "main", str(origin))
    _g(tmp_path, "clone", "-q", str(origin), str(work))
    (work / "f").write_text("x\n")
    _g(work, "add", "f")
    _g(work, "commit", "-qm", "base")
    _g(work, "push", "-q", "origin", "main")
    (work / "scripts").mkdir()
    return work


def _prepare(work, bindir, py_body):
    _tool(bindir, "fakepy", py_body)
    return _bash(
        f'. "{SCAN_LIB}"; sunday_prepare_dev_branch "{work}" 2026-12-20 fakepy',
        bindir,
    )


def test_prepare_puts_the_run_on_its_branch_with_the_inventory(checkout, bindir):
    body = 'out="${@: -1}"; mkdir -p "$(dirname "$out")"; echo "{}" > "$out"; echo "$@" > "$out.args"\n'
    res = _prepare(checkout, bindir, body)
    assert res.stdout.strip() == "prepared", res.stderr
    assert _g(checkout, "rev-parse", "--abbrev-ref", "HEAD").strip() == "chore/upgrade-2026-12-20"
    args = (checkout / "reports/sunday/2026-12-20/inventory.json.args").read_text()
    assert "--inventory" in args and "--commit" in args


def test_prepare_on_a_retry_reuses_the_branch(checkout, bindir):
    body = 'out="${@: -1}"; mkdir -p "$(dirname "$out")"; echo "{}" > "$out"\n'
    _prepare(checkout, bindir, body)
    _g(checkout, "checkout", "-q", "main")
    res = _prepare(checkout, bindir, "echo SHOULD-NOT-RUN >&2; exit 9\n")
    assert res.stdout.strip() == "reused"
    assert _g(checkout, "rev-parse", "--abbrev-ref", "HEAD").strip() == "chore/upgrade-2026-12-20"


def test_prepare_with_failed_discovery_still_gives_the_session_its_branch(checkout, bindir):
    res = _prepare(checkout, bindir, "exit 1\n")
    assert res.stdout.strip() == "inventory-failed"
    assert _g(checkout, "rev-parse", "--abbrev-ref", "HEAD").strip() == "chore/upgrade-2026-12-20"


def test_prepare_without_origin_main_leaves_the_checkout_alone(checkout, bindir):
    _g(checkout, "remote", "remove", "origin")
    res = _prepare(checkout, bindir, "exit 0\n")
    assert res.stdout.strip() == "failed"
    assert _g(checkout, "rev-parse", "--abbrev-ref", "HEAD").strip() == "main"


def test_launcher_prepares_the_branch_on_dev_before_the_session():
    text = WRAPPER.read_text()
    prep = text.index('sunday_prepare_dev_branch "$REPO" "$TODAY"')
    assert prep < text.index("LAUNCHER_STAGE=session\n")
    guard = text.rindex('if [ "$(whoami)" = "agentshroud-bot" ]', 0, prep)
    assert "fi" not in text[guard:prep].split()


# ── Upgrade run: a VM that lost its network is restarted (dev) ───────────────
# 2026-12-13 01:12: attempt 1 died because the dev VM had no outbound network
# (curl from inside the VM = 000) — not DNS. A restart fixed it; the session
# found that by hand and lost 30 minutes. This makes it mechanical.


def _colima(bindir, codes):
    # Each `colima ssh` prints the next code from the list; stop/start are logged.
    (bindir / "codes").write_text("\n".join(codes) + "\n")
    _tool(
        bindir,
        "colima",
        f"""d="{bindir}"
if [ "$1" = ssh ]; then head -1 "$d/codes"; sed -i.bak 1d "$d/codes"; exit 0; fi
echo "$*" >> "$d/colima.log"
""",
    )


def _vmnet(bindir, restart):
    return _bash(f'. "{SCAN_LIB}"; sunday_ensure_vm_network {restart}', bindir)


def test_reachable_vm_is_left_alone(bindir):
    _colima(bindir, ["401"])
    assert _vmnet(bindir, 1).stdout.strip() == "ok"
    assert not (bindir / "colima.log").exists()


def test_vm_without_network_is_restarted_and_rechecked(bindir):
    _colima(bindir, ["000", "401"])
    assert _vmnet(bindir, 1).stdout.strip() == "restarted"
    log = (bindir / "colima.log").read_text()
    assert "stop" in log and "start --network-address" in log


def test_vm_still_down_after_restart_is_reported(bindir):
    _colima(bindir, ["000", "000"])
    assert _vmnet(bindir, 1).stdout.strip() == "down"


def test_vm_restart_not_allowed_only_reports(bindir):
    _colima(bindir, ["000"])
    assert _vmnet(bindir, 0).stdout.strip() == "down-not-restarted"
    assert not (bindir / "colima.log").exists()


def test_launcher_restarts_only_dev_vm():
    text = WRAPPER.read_text()
    assert 'sunday_ensure_vm_network "$_vm_restart"' in text
    assert (
        "_vm_restart=1" in text and '[ "$(whoami)" = "agentshroud-bot" ] && _vm_restart=1' in text
    )


# ── A time limit without coreutils ───────────────────────────────────────────
# GitHub's macOS runners have no `timeout`; the first CI run of the prepare /
# VM-network helpers failed there for exactly that reason.


_NO_COREUTILS = 'command(){ if [ "$2" = timeout ] || [ "$2" = gtimeout ]; then return 1; fi; builtin command "$@"; }; '


def test_time_limit_works_without_coreutils_timeout(tmp_path):
    lean = "/usr/bin:/bin"  # no Homebrew coreutils on macOS
    res = subprocess.run(
        [
            "/bin/bash",
            "-c",
            _NO_COREUTILS + f'. "{SCAN_LIB}"; sunday_timeout 1 sleep 5; echo "rc=$?"',
        ],
        env={"PATH": lean, "HOME": str(tmp_path)},
        capture_output=True,
        text=True,
        timeout=20,
    )
    assert res.stdout.strip() != "rc=0", res.stderr
    ok = subprocess.run(
        ["/bin/bash", "-c", _NO_COREUTILS + f'. "{SCAN_LIB}"; sunday_timeout 5 echo hi'],
        env={"PATH": lean, "HOME": str(tmp_path)},
        capture_output=True,
        text=True,
        timeout=20,
    )
    assert ok.stdout.strip() == "hi"


def test_new_helpers_use_the_portable_time_limit():
    text = SCAN_LIB.read_text()
    for fn in ("sunday_prepare_dev_branch", "sunday_vm_http_code", "sunday_ensure_vm_network"):
        body = text[text.index(f"{fn}() {{") :]
        body = body[: body.index("\n}\n")]
        assert "timeout " not in body.replace("sunday_timeout ", ""), fn


# ── Post-build gate: block only CRITICALs this build introduces ──────────────
# 2026-12-15: CVE-2026-145924 (linux-libc-dev, no fix in any Debian release)
# appeared in the RUNNING Hermes image, so the build of 11 other fixes was
# refused and rolled back — the old image kept the CVE and the fixes never
# shipped. Owner decision 2026-12-15: block only CRITICALs that are new against
# the image being replaced; report pre-existing ones and alert the owner.


def _gate_fakes(bindir, crits):
    """crits: {substring of image ref: [CVE ids]} for the fake trivy."""
    _tool(
        bindir,
        "docker",
        """case "$1" in
  image) ref="${*: -1}"; printf "sha256:id-%s\\n" "$(printf %s "$ref" | tr -c "a-z0-9" "-")" ;;
  *) exit 0 ;;
esac
""",
    )
    rules = "\n".join(
        f'  *"{k}"*) v=\'{",".join(json.dumps({"VulnerabilityID": c, "Severity": "CRITICAL"}) for c in ids)}\' ;;'
        for k, ids in crits.items()
    )
    _tool(
        bindir,
        "trivy",
        f"""case "$1" in
  --version) echo "Version: 0.0.0-fake" ;;
  image)
    t="${{*: -1}}"; v=""
    case "$t" in
{rules}
    esac
    printf '{{"ArtifactName": "%s", "Metadata": {{"ImageID": "%s"}}, "Results": [{{"Vulnerabilities": [%s]}}]}}\\n' "$t" "$t" "$v" ;;
esac
""",
    )


def _baseline(tmp_path, entries):
    path = tmp_path / "scan-before.json"
    path.write_text(
        json.dumps(
            {
                "scanner": "trivy",
                "images": {
                    tag: {
                        "critical": len(ids),
                        "high": 0,
                        "resolved_from": tag,
                        "critical_ids": ids,
                    }
                    for tag, ids in entries.items()
                },
            }
        )
    )
    return path


def _built_gate(tmp_path, bindir, images, baseline=None):
    env = {
        "SUNDAY_SCAN_RETRY_SLEEP": "0",
        "SUNDAY_TRIVY_CACHE": str(tmp_path / "cache"),
        "SUNDAY_IGNORE_FILE": str(tmp_path / "none.yaml"),
        "SUNDAY_SKIP_DB_REFRESH": "1",
    }
    if baseline is not None:
        env["SUNDAY_SCAN_BASELINE"] = str(baseline)
    out = tmp_path / "scan.json"
    res = _bash(
        f'. "{SCAN_LIB}"; sunday_run_built_image_gate "{out}" "" {" ".join(images)}', bindir, **env
    )
    return res, (json.loads(out.read_text()) if out.exists() else None)


def test_critical_already_in_the_running_image_does_not_block(tmp_path, bindir):
    _gate_fakes(bindir, {"hermes": ["CVE-2026-145924"]})
    base = _baseline(tmp_path, {"agentshroud/hermes:1.7.0": ["CVE-2026-145924"]})
    res, doc = _built_gate(tmp_path, bindir, ["agentshroud/hermes:1.7.0"], base)
    assert res.returncode == 0, res.stdout + res.stderr
    assert doc["images"]["agentshroud/hermes:1.7.0"]["preexisting_critical_ids"] == [
        "CVE-2026-145924"
    ]
    assert doc["new_critical"] == 0
    assert "CVE-2026-145924" in res.stdout + res.stderr


def test_critical_new_in_the_build_blocks(tmp_path, bindir):
    _gate_fakes(bindir, {"hermes": ["CVE-2026-145924", "CVE-2026-999999"]})
    base = _baseline(tmp_path, {"agentshroud/hermes:1.7.0": ["CVE-2026-145924"]})
    res, doc = _built_gate(tmp_path, bindir, ["agentshroud/hermes:1.7.0"], base)
    assert res.returncode != 0
    assert doc["images"]["agentshroud/hermes:1.7.0"]["new_critical_ids"] == ["CVE-2026-999999"]
    assert "CVE-2026-999999" in res.stdout + res.stderr


def test_without_a_baseline_every_critical_blocks(tmp_path, bindir):
    _gate_fakes(bindir, {"hermes": ["CVE-2026-145924"]})
    res, _ = _built_gate(tmp_path, bindir, ["agentshroud/hermes:1.7.0"], None)
    assert res.returncode != 0


def test_image_missing_from_the_baseline_is_judged_strictly(tmp_path, bindir):
    _gate_fakes(bindir, {"voice": ["CVE-2026-145924"]})
    base = _baseline(tmp_path, {"agentshroud/hermes:1.7.0": ["CVE-2026-145924"]})
    res, _ = _built_gate(tmp_path, bindir, ["agentshroud-voice-gateway:1.7.0"], base)
    assert res.returncode != 0


def test_baseline_without_ids_is_judged_strictly(tmp_path, bindir):
    """A scan-before.json from before this change has counts, not IDs."""
    _gate_fakes(bindir, {"hermes": ["CVE-2026-145924"]})
    base = tmp_path / "old.json"
    base.write_text(
        json.dumps({"images": {"agentshroud/hermes:1.7.0": {"critical": 1, "high": 0}}})
    )
    res, _ = _built_gate(tmp_path, bindir, ["agentshroud/hermes:1.7.0"], base)
    assert res.returncode != 0


def test_clean_build_still_passes(tmp_path, bindir):
    _gate_fakes(bindir, {})
    res, doc = _built_gate(tmp_path, bindir, ["agentshroud-gateway:1.7.0"], None)
    assert res.returncode == 0 and doc["new_critical"] == 0


def test_pre_build_scan_records_critical_ids(tmp_path, bindir):
    _gate_fakes(bindir, {"hermes": ["CVE-2026-145924"]})
    out = tmp_path / "before.json"
    res = _bash(
        f'. "{SCAN_LIB}"; log(){{ :; }}; warn(){{ :; }}; sunday_run_scan_gate "{out}" "" agentshroud/hermes:1.7.0',
        bindir,
        SUNDAY_SCAN_RETRY_SLEEP="0",
        SUNDAY_TRIVY_CACHE=str(tmp_path / "cache"),
        SUNDAY_IGNORE_FILE=str(tmp_path / "none.yaml"),
        SUNDAY_SKIP_DB_REFRESH="1",
    )
    doc = json.loads(out.read_text())
    assert doc["images"]["agentshroud/hermes:1.7.0"]["critical_ids"] == [
        "CVE-2026-145924"
    ], res.stderr


def test_apply_gives_the_gate_its_baseline():
    text = APPLY.read_text()
    call = text.index('sunday_run_built_image_gate "$SCAN_JSON"')
    assert 'SUNDAY_SCAN_BASELINE="$SCAN_BEFORE_JSON"' in text[call - 200 : call + 80]


def test_open_criticals_line_names_preexisting_findings(tmp_path):
    scan = tmp_path / "scan.json"
    scan.write_text(
        json.dumps(
            {
                "images": {
                    "agentshroud/hermes:1.7.0": {"preexisting_critical_ids": ["CVE-2026-145924"]},
                    "agentshroud-gateway:1.7.0": {"preexisting_critical_ids": []},
                }
            }
        )
    )
    res = subprocess.run(
        ["bash", "-c", f'. "{SCAN_LIB}"; sunday_open_criticals_line "{scan}"'],
        capture_output=True,
        text=True,
        timeout=20,
    )
    assert "CVE-2026-145924" in res.stdout and "hermes" in res.stdout
    empty = subprocess.run(
        ["bash", "-c", f'. "{SCAN_LIB}"; sunday_open_criticals_line "{tmp_path}/none.json"'],
        capture_output=True,
        text=True,
        timeout=20,
    )
    assert empty.stdout.strip() == ""


def test_launcher_notice_carries_open_criticals():
    text = WRAPPER.read_text()
    body = text[text.index("_notify_on_exit() {") :]
    body = body[: body.index("\n}\n")]
    assert "sunday_open_criticals_line" in body


# ── Same-day retry picks up main's fixes ─────────────────────────────────────


def test_prepare_reuse_merges_main_into_the_branch(checkout, bindir):
    body = 'out="${@: -1}"; mkdir -p "$(dirname "$out")"; echo "{}" > "$out"\n'
    _prepare(checkout, bindir, body)
    _g(checkout, "checkout", "-q", "main")
    (checkout / "fix.txt").write_text("fixed on main\n")
    _g(checkout, "add", "fix.txt")
    _g(checkout, "commit", "-qm", "fix on main")
    _g(checkout, "push", "-q", "origin", "main")
    res = _prepare(checkout, bindir, "exit 9\n")
    assert res.stdout.strip() == "reused"
    assert (checkout / "fix.txt").exists()
    assert _g(checkout, "rev-parse", "--abbrev-ref", "HEAD").strip() == "chore/upgrade-2026-12-20"


def test_lib_has_no_direct_coreutils_timeout_calls():
    """GitHub's macOS runners have no `timeout`: the 2026-12-15 CI run of the
    new gate tests failed on the trivy helpers' direct calls (exit 127)."""
    body = SCAN_LIB.read_text()
    helper = body[body.index("sunday_timeout() {") :]
    helper = helper[: helper.index("\n}\n")]
    rest = body.replace(helper, "")
    direct = [
        ln
        for ln in rest.splitlines()
        if re.search(r"(^|[^_a-z])timeout (-k |[0-9\"$])", ln) and not ln.lstrip().startswith("#")
    ]
    assert direct == []


def test_time_limit_accepts_a_kill_grace(tmp_path):
    lean = "/usr/bin:/bin"
    ok = subprocess.run(
        ["/bin/bash", "-c", _NO_COREUTILS + f'. "{SCAN_LIB}"; sunday_timeout -k 5 10 echo hi'],
        env={"PATH": lean, "HOME": str(tmp_path)},
        capture_output=True,
        text=True,
        timeout=20,
    )
    assert ok.stdout.strip() == "hi", ok.stderr
    slow = subprocess.run(
        [
            "/bin/bash",
            "-c",
            _NO_COREUTILS + f'. "{SCAN_LIB}"; sunday_timeout -k 1 1 sleep 5; echo "rc=$?"',
        ],
        env={"PATH": lean, "HOME": str(tmp_path)},
        capture_output=True,
        text=True,
        timeout=20,
    )
    assert slow.stdout.strip() != "rc=0"
