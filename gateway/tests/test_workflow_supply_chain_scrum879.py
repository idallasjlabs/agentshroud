# Copyright © 2026 Isaiah Dallas Jefferson, Jr. AgentShroud™. All rights reserved.
# AgentShroud™ is a trademark of Isaiah Dallas Jefferson, Jr. (USPTO Serial No. 99728633).
# Patent Pending — U.S. Provisional Application No. 64/018,744.
"""SCRUM-879 (code review SUP-S-001): the job that signs and pushes images must
not run unverified code.

`image-signing` in `.github/workflows/security-scan.yml` holds `id-token: write`
and `packages: write`. A `curl … | sh` of a moving installer, or an action
pinned by a mutable tag, would let whoever controls that script or tag push and
sign a tampered image. IEC 62443-4-1 SM-9 / FR3 (system integrity).
"""

from __future__ import annotations

import re
from pathlib import Path

import pytest
import yaml

REPO_ROOT = Path(__file__).resolve().parents[2]
WORKFLOW = REPO_ROOT / ".github" / "workflows" / "security-scan.yml"
SHA_PIN = re.compile(r"^[^@\s]+@[0-9a-f]{40}$")
PIPE_TO_SHELL = re.compile(r"\|\s*(sudo\s+)?(ba|z)?sh\b")


def _jobs() -> dict:
    return yaml.safe_load(WORKFLOW.read_text(encoding="utf-8"))["jobs"]


def _privileged_jobs() -> list[tuple[str, dict]]:
    """Jobs that can push packages or mint OIDC tokens."""
    out = []
    for name, job in _jobs().items():
        perms = job.get("permissions") or {}
        if isinstance(perms, dict) and (
            perms.get("id-token") == "write" or perms.get("packages") == "write"
        ):
            out.append((name, job))
    return out


def test_privileged_jobs_exist():
    names = [n for n, _ in _privileged_jobs()]
    assert "image-signing" in names


@pytest.mark.parametrize("job_name", ["image-signing", "edge-image"])
def test_every_action_in_privileged_job_is_sha_pinned(job_name):
    job = dict(_privileged_jobs())[job_name]
    unpinned = [
        step["uses"]
        for step in job.get("steps", [])
        if "uses" in step and not SHA_PIN.match(step["uses"].strip())
    ]
    assert unpinned == [], f"{job_name}: actions not pinned by a 40-hex SHA: {unpinned}"


def test_no_pipe_to_shell_in_privileged_jobs():
    offenders = []
    for name, job in _privileged_jobs():
        for step in job.get("steps", []):
            run = step.get("run") or ""
            if "curl" in run or "wget" in run:
                if PIPE_TO_SHELL.search(run):
                    offenders.append(f"{name}: {step.get('name')}")
    assert offenders == [], f"download piped into a shell: {offenders}"


def test_sbom_still_generated_and_attested():
    steps = dict(_privileged_jobs())["image-signing"]["steps"]
    sbom = [s for s in steps if str(s.get("uses", "")).startswith("anchore/sbom-action@")]
    assert len(sbom) == 1, "image-signing must generate the SBOM with the pinned sbom-action"
    assert sbom[0]["with"]["output-file"] == "sbom-gateway.json"
    assert sbom[0]["with"]["format"] == "spdx-json"
    attest = [s for s in steps if "cosign attest" in (s.get("run") or "")]
    assert attest and "sbom-gateway.json" in attest[0]["run"]
