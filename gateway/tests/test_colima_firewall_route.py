# Copyright © 2026 Isaiah Dallas Jefferson, Jr. AgentShroud™. All rights reserved.
# AgentShroud™ is a trademark of Isaiah Dallas Jefferson, Jr. (USPTO Serial No. 99728633)
# Patent Pending — U.S. Provisional Application No. 64/018,744
# Unauthorized reproduction, distribution, or use of the AgentShroud name or brand is strictly prohibited.
"""Route repair in docker/scripts/colima-firewall.sh.

The script used to delete the VM's eth0 default route and add one on col0 after a
single failed request, without checking that col0 worked. On 2026-12-10 col0 was
dead on both marvin VMs, so that "repair" would have cut a healthy VM off.

These tests run the real script with stub colima/curl/ip/iptables commands. The
stubs hold the routing table in a file, so the assertions are about the route the
VM ends up with, not about which commands were called.
"""

import os
import shutil
import subprocess
from pathlib import Path

import pytest

SCRIPT = Path(__file__).resolve().parents[2] / "docker" / "scripts" / "colima-firewall.sh"
ETH0_DHCP = "default via 192.168.5.2 dev eth0 metric 200"
COL0_DHCP = "default via 192.168.64.1 dev col0 metric 300"
COL0_STRAY = "default via 192.168.64.1 dev col0 metric 0"

STUBS = {
    # colima ssh -- CMD... runs CMD locally, against the other stubs.
    "colima": 'shift 2\nexec "$@"\n',
    "sudo": 'exec "$@"\n',
    "sleep": "exit 0\n",
    "iptables": 'echo "$*" >> "$STATE/iptables"\n',
    # A request leaves by --interface if given (which needs a default route on that
    # interface), else by the lowest-metric default route.
    "curl": """
n=$(cat "$STATE/curls" 2>/dev/null || echo 0); n=$((n + 1)); echo "$n" > "$STATE/curls"
[ "$n" -le "${FLAKY:-0}" ] && exit 28
want=""
while [ $# -gt 0 ]; do [ "$1" = "--interface" ] && want="$2"; shift; done
if [ -n "$want" ]; then
  grep -q " dev $want " "$STATE/routes" || exit 7
  dev="$want"
else
  dev=$(sort -n -k7 "$STATE/routes" | head -1 | cut -d" " -f5)
fi
case " $WORKING " in *" $dev "*) exit 0 ;; *) exit 28 ;; esac
""",
    # Supports the forms: ip route {show|add|replace|del} default [via G] [dev D] [metric M]
    "ip": """
shift; op="$1"; shift 2
via=""; dev=""; metric=""
while [ $# -gt 0 ]; do
  case "$1" in via) via="$2" ;; dev) dev="$2" ;; metric) metric="$2" ;; esac
  shift 2
done
R="$STATE/routes"
case "$op" in
  show) grep " dev $dev " "$R" ;;
  add|replace)
    case " $IFACES " in *" $dev "*) ;; *) echo "Cannot find device" >&2; exit 1 ;; esac
    m="${metric:-0}"
    if grep -q " metric $m\\$" "$R"; then
      [ "$op" = add ] && { echo "File exists" >&2; exit 2; }
      grep -v " metric $m\\$" "$R" > "$R.new"; mv "$R.new" "$R"
    fi
    echo "default via $via dev $dev metric $m" >> "$R" ;;
  del)
    line=$(grep " dev $dev " "$R" | grep " metric ${metric:-}" | head -1)
    [ -n "$line" ] || exit 2
    grep -vxF "$line" "$R" > "$R.new"; mv "$R.new" "$R" ;;
esac
""",
}


@pytest.fixture
def run(tmp_path):
    bindir = tmp_path / "bin"
    bindir.mkdir()
    for name, body in STUBS.items():
        stub = bindir / name
        stub.write_text("#!/bin/bash\n" + body)
        stub.chmod(0o755)

    def _run(routes, working, *, flaky=0, ifaces="eth0 col0"):
        state = tmp_path / "state"
        shutil.rmtree(state, ignore_errors=True)
        state.mkdir()
        (state / "routes").write_text("".join(r + "\n" for r in routes))
        env = {
            **os.environ,
            "PATH": f"{bindir}:{os.environ['PATH']}",
            "STATE": str(state),
            "WORKING": working,
            "FLAKY": str(flaky),
            "IFACES": ifaces,
        }
        proc = subprocess.run(
            ["bash", str(SCRIPT)], env=env, capture_output=True, text=True, timeout=30
        )
        assert proc.returncode == 0, proc.stdout + proc.stderr
        # Whatever the routing outcome, the five DROP rules must still go in.
        assert (state / "iptables").read_text().count("-j DROP") == 5
        table = (state / "routes").read_text().splitlines()
        return table, proc.stdout

    return _run


def _active(table):
    """Interface of the default route the kernel would use."""
    return min(table, key=lambda r: int(r.split()[6])).split()[4]


def test_healthy_vm_is_left_alone(run):
    table, out = run([ETH0_DHCP, COL0_DHCP], "eth0")
    assert table == [ETH0_DHCP, COL0_DHCP]
    assert "Internet OK" in out


def test_one_failed_request_does_not_move_the_route(run):
    table, out = run([ETH0_DHCP, COL0_DHCP], "eth0", flaky=2)
    assert table == [ETH0_DHCP, COL0_DHCP]
    assert "Internet OK" in out


def test_total_outage_changes_nothing_and_says_so(run):
    table, out = run([ETH0_DHCP, COL0_DHCP], "")
    assert table == [ETH0_DHCP, COL0_DHCP]
    assert "no working route" in out
    assert "Route fixed" not in out


def test_switches_to_col0_when_only_col0_works(run):
    table, out = run([ETH0_DHCP, COL0_DHCP], "col0")
    assert _active(table) == "col0"
    assert "Route fixed" in out


def test_recovers_from_stray_col0_route(run):
    """Dev on 2026-12-10: a metric-less route on a dead col0 was beating eth0."""
    table, out = run([COL0_STRAY, ETH0_DHCP, COL0_DHCP], "eth0")
    assert _active(table) == "eth0"
    assert "Route fixed" in out


def test_probes_col0_even_without_a_default_route_on_it(run):
    table, _ = run([ETH0_DHCP], "col0")
    assert _active(table) == "col0"


def test_probe_route_is_removed_when_col0_does_not_work(run):
    table, _ = run([ETH0_DHCP], "")
    assert table == [ETH0_DHCP]


def test_vm_without_col0_keeps_its_route(run):
    table, _ = run([ETH0_DHCP], "", ifaces="eth0")
    assert table == [ETH0_DHCP]
