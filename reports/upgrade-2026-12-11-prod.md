# Sunday Upgrade 2026-12-11 (catch-up for dev PASS 2026-12-06) — PROD (ijefferson.admin)

## 1. Summary
**BLOCKED (dev handoff pin != prod versions.env: HERMES_IMAGE).** Nothing applied to prod. Sixth blocked run on the same handoff (12-06 → 12-11). No `dev-result-*.json` newer than 2026-12-06 exists (newest mtime Dec 6 03:35).

| Key | dev-result-2026-12-06.json | prod `docker/versions.env` (HEAD = origin/main 4832c42a6b) |
|---|---|---|
| HERMES_IMAGE | sha256:bc79a80fc9cb…206854 | sha256:0baca7f8fc79…fa579b |
| AGENTSHROUD_VERSION 1.7.0, OPENCLAW_VERSION 2026.12.3, HERMES_VERSION 0.23.6, CONDUIT_PUSH_* (f56bbb96…, 0.58.0) | equal | equal |

Dev merge commit 1031c63afe (dev-merge-commit-2026-12-06.txt exists) is an ancestor of main. No `prod-promoted-2026-12-06.json` exists. Promoting would ship a Hermes digest dev never tested, which the handoff contract forbids.

## 2. Environment mapping
Prod = account `ijefferson.admin`, this checkout, compose `docker/docker-compose.yml -p agentshroud --profile full`. Dev = `agentshroud-bot`, separate Colima VM (not touched).

## 3. Upgrade table
| Component | Env | Before | After | Status |
|---|---|---|---|---|
| All (OpenClaw, Hermes, sidecars, images, lockfiles) | prod | unchanged | unchanged | BLOCKED-awaiting-dev |

Discovery/inventory not re-run this run: the gate is unreachable and nothing could be applied; see the 12-08 report for the last inventory. This is an incomplete inventory, not proof of currency.

## 3a. Per-component change report
None. Nothing changed.

## 3b. Not updated this run — plan for the week
#### All components — stay on current prod, wanted the dev-passed set
- Why: handoff pin mismatch on HERMES_IMAGE. Catch-up fires cannot resolve it.
- Exposure left open: CVEs on the running OpenClaw/Hermes versions; not re-scanned this run.
- Plan: dev must publish a fresh PASS from current main (Hermes digest 0baca7f8…). Check the dev launcher log for why no dev-result has appeared since 12-06.
- Owner: dev session / owner action · Target: Fri 2026-12-11 / Sat 12-12 · Tracking: none opened (Jira not used this run).

## 4. Security findings
Not collected this run. OPEN, unreviewed.

## 5. Verification evidence
`docker ps` (this run): gateway, hermes-v2, openclaw, wazuh-agent, wazuh-manager, voice-gateway, mcp-edge, docker-socket-proxy, edge-funnel all Up 28 hours (healthy); librechat-mongodb/meilisearch, searxng, homeassistant Up. `git rev-parse HEAD origin/main` both 4832c42a6b.

## 6. Needs human
- Dev has produced no PASS since 2026-12-06; the Hermes digest on main moved afterwards.
- Jira not updated (Atlassian tools not loaded in this session).

## 7. Rollback
Nothing was changed, so there is nothing to roll back.

## 8. Time
About 5 minutes. Under budget. I ran one `cd` by mistake, which the prompt forbids. It had no effect on the result.
