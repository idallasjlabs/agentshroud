# Copyright © 2026 Isaiah Dallas Jefferson, Jr. AgentShroud™. All rights reserved.
# AgentShroud™ is a trademark of Isaiah Dallas Jefferson, Jr. (USPTO Serial No. 99728633)
# Patent Pending — U.S. Provisional Application No. 64/018,744
# Unauthorized reproduction, distribution, or use of the AgentShroud name or brand is strictly prohibited.
"""Static contract for the gateway's tailnet-IP listener in scripts/tailscale-serve.sh.

Devices on networks that cannot use Tailscale DNS resolve ``<host>.ts.net``
publicly, to the Funnel ingress, which only carries :443, so ``https://<host>:8080``
hangs. They reach the gateway at ``http://<tailnet-ip>:8081`` instead. That must be
a raw TCP forward (a Serve ``--http`` handler matches the Host header and 404s an
IP), it must be removed by ``stop``, and it must never be put on Funnel: it carries
``/forward`` and is meant for tailnet peers only.
"""

import re
from pathlib import Path

SCRIPT = Path(__file__).resolve().parents[2] / "scripts" / "tailscale-serve.sh"


def _text() -> str:
    return SCRIPT.read_text(encoding="utf-8")


def _function_body(name: str) -> str:
    match = re.search(rf"^{name}\(\) \{{\n(.*?)^\}}", _text(), re.S | re.M)
    assert match, f"{name}() not found in {SCRIPT}"
    return match.group(1)


def _code_lines(body: str) -> list[str]:
    return [ln.strip() for ln in body.splitlines() if ln.strip() and not ln.strip().startswith("#")]


def test_tailnet_ip_port_is_8081():
    assert re.search(r"^GATEWAY_TAILNET_IP_PORT=8081$", _text(), re.M)


def test_start_forwards_tailnet_ip_port_as_raw_tcp_to_gateway():
    lines = _code_lines(_function_body("cmd_start"))
    assert (
        "tailscale serve --bg --tcp=${GATEWAY_TAILNET_IP_PORT} tcp://127.0.0.1:${GATEWAY_PORT}"
        in lines
    )
    # An --http handler matches the Host header and returns 404 for an IP URL.
    assert not any("--http=${GATEWAY_TAILNET_IP_PORT}" in ln for ln in lines)


def test_stop_removes_tailnet_ip_forward():
    lines = _code_lines(_function_body("cmd_stop"))
    assert any(
        ln.startswith("tailscale serve --tcp=${GATEWAY_TAILNET_IP_PORT} off") for ln in lines
    )


def test_tailnet_ip_port_is_never_funneled():
    for ln in _code_lines(_text()):
        if ln.startswith("tailscale funnel"):
            assert "GATEWAY_TAILNET_IP_PORT" not in ln and "8081" not in ln, ln
