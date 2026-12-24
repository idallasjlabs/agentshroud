# Sunday Upgrade 2026-12-10 (catch-up for dev PASS 2026-12-06) — PROD (ijefferson.admin)

## 1. Summary
**BLOCKED (dev handoff pin != prod versions.env: HERMES_IMAGE).** Nothing applied to prod. Fifth blocked run on the same handoff (12-06 through 12-10). No dev-result newer than 2026-12-06 exists.

| Key | dev-result-2026-12-06.json | prod `docker/versions.env` (HEAD ea6e07f83e) |
|---|---|---|
| HERMES_IMAGE | sha256:bc79a80fc9cb...206854 | sha256:0baca7f8fc79...fa579b |
| AGENTSHROUD_VERSION, OPENCLAW_VERSION (2026.12.3), HERMES_VERSION (0.23.6), CONDUIT_PUSH_* | equal | equal |

Dev merge commit 1031c63afe is an ancestor of HEAD (ok). Promoting would ship a Hermes digest dev never tested.

## 2. Environment mapping
Prod = account ijefferson.admin, this checkout, compose `docker/docker-compose.yml -p agentshroud --profile full`. Dev = agentshroud-bot, separate Colima VM (not touched).

## 3. Upgrade table (discovery 2026-12-10 06:40 ET, `scripts/discover_upstream_versions.py`)
| Component | Env | Pin on main | Latest | Status |
|---|---|---|---|---|
| OpenClaw | prod | 2026.12.3 | 2026.12.7 (npm) | BLOCKED-awaiting-dev |
| Hermes | prod | 0.23.6 | v1.0.0 (Docker Hub, major) | BLOCKED-awaiting-dev |
| All other components | prod | not re-inventoried | not checked | NOT CHECKED (gate unreachable; see 12-08 report) |

Preflight phase ran: PASS (80GiB docker storage free). Baseline/scan/apply not run.

## 3a. Per-component change report
None. Nothing changed.

## 3b. Not updated this run
#### All components: stay on current prod, wanted the dev-passed set
- Why: handoff gate pin mismatch on HERMES_IMAGE; catch-up fires cannot resolve it.
- Exposure left open: CVEs on current prod OpenClaw/Hermes; not re-scanned this run.
- Plan: dev must publish a fresh PASS from current main (digest 0baca7f8...), then prod promotes. Dev's 12-10 01:00 fire produced no new dev-result; check the dev launcher log.
- Owner: dev session / owner action. Target: Thu 2026-12-10 or Fri 2026-12-11. Tracking: none opened (Jira not used this run).

## 4. Security findings
Not collected this run. OPEN, unreviewed.

## 5. Verification evidence
Core containers healthy (docker ps, 4h uptime): gateway, hermes-v2, openclaw, wazuh-agent, wazuh-manager, voice-gateway, mcp-edge, docker-socket-proxy, edge-funnel. Preflight: `sunday-upgrade-apply COMPLETE: all requested phases passed`.

## 6. Needs human
- Dev has not produced a PASS since 2026-12-06; the Hermes digest on main moved afterwards. Investigate dev's missing 12-10 result.
- Hermes v1.0.0 major bump needs a dev attempt or HELD BACK record.

## 7. Rollback
No change made; none needed.

## 8. Time
About 5 minutes; 90-minute budget not hit.
