# Copyright © 2026 Isaiah Dallas Jefferson, Jr. AgentShroud™. All rights reserved.
# AgentShroud™ is a trademark of Isaiah Dallas Jefferson, Jr. (USPTO Serial No. 99728633)
# Patent Pending — U.S. Provisional Application No. 64/018,744
# Unauthorized reproduction, distribution, or use of the AgentShroud name or brand is strictly prohibited.
"""Every /run/secrets/<name> a service or its cron jobs point at is actually mounted.

2026-12-18 (project map review): the gateway and OpenClaw were both given
OP_SERVICE_ACCOUNT_TOKEN_FILE=/run/secrets/1password_service_account, a secret
docker/docker-compose.yml never declares, and the seeded OpenClaw competitive
email jobs told the agent to `cat` that same missing file. A reference to an
unmounted secret is dead config at best and a silently failing job at worst.
"""

from __future__ import annotations

import json
import re
from pathlib import Path

import yaml

REPO_ROOT = Path(__file__).resolve().parents[2]
COMPOSE = REPO_ROOT / "docker" / "docker-compose.yml"
OPENCLAW_JOBS = [
    REPO_ROOT / "docker" / "config" / "openclaw" / "cron" / "jobs.json",
    REPO_ROOT / "docker" / "bots" / "openclaw" / "config" / "cron" / "jobs.json",
]
_SECRET_REF = re.compile(r"/run/secrets/([A-Za-z0-9_.-]+)")


def _services() -> dict:
    return yaml.safe_load(COMPOSE.read_text(encoding="utf-8"))["services"]


def _mounted(service: dict) -> set[str]:
    names = set()
    for entry in service.get("secrets") or []:
        names.add(
            entry["target"]
            if isinstance(entry, dict) and "target" in entry
            else entry["source"] if isinstance(entry, dict) else entry
        )
    return names


def _env_lines(service: dict) -> list[str]:
    env = service.get("environment") or []
    if isinstance(env, dict):
        return [f"{k}={v}" for k, v in env.items()]
    return [str(e) for e in env]


def test_every_env_secret_path_is_mounted_in_its_service():
    missing = []
    for name, service in _services().items():
        mounted = _mounted(service)
        for line in _env_lines(service):
            for ref in _SECRET_REF.findall(line):
                if ref not in mounted:
                    missing.append(f"{name}: {line}")
    assert not missing, "env points at secrets the service does not mount:\n" + "\n".join(missing)


def test_openclaw_cron_jobs_only_read_secrets_openclaw_mounts():
    mounted = _mounted(_services()["openclaw"])
    missing = []
    for path in OPENCLAW_JOBS:
        for job in json.loads(path.read_text(encoding="utf-8"))["jobs"]:
            for ref in _SECRET_REF.findall(json.dumps(job)):
                if ref not in mounted:
                    missing.append(f"{path.relative_to(REPO_ROOT)}: {job.get('name')} reads {ref}")
    assert not missing, "cron jobs read secrets OpenClaw does not mount:\n" + "\n".join(missing)


def test_openclaw_cron_jobs_send_email_only_through_the_gateway():
    """Email goes through the gateway (/email/send-owner or /email/send), never SMTP from the agent."""
    offenders = []
    for path in OPENCLAW_JOBS:
        for job in json.loads(path.read_text(encoding="utf-8"))["jobs"]:
            text = json.dumps(job).lower()
            if "nodemailer" in text or "smtp.gmail.com" in text:
                offenders.append(f"{path.relative_to(REPO_ROOT)}: {job.get('name')}")
    assert not offenders, "cron jobs send mail directly:\n" + "\n".join(offenders)
