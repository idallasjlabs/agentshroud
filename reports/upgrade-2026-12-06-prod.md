# Sunday Upgrade 2026-12-06 — PROD (ijefferson.admin)

## 1. Summary
**BLOCKED (dev handoff pins ≠ prod versions.env: HERMES_IMAGE digest)** — prod left untouched on baseline.

## 2. Environment mapping
Prod = account `ijefferson.admin`, checkout ~/Development/agentshroud, compose `docker/docker-compose.yml -p agentshroud --profile full`. Dev = `agentshroud-bot` (separate Colima VM). Checkout == origin/main 1031c63afe (version-parity PASS).

## 3. Upgrade table
| Component | Env | Before (live) | Wanted | Status | Notes |
|---|---|---|---|---|---|
| OpenClaw | prod | 2026.11.13 | 2026.12.3 | BLOCKED-awaiting-dev | latest==2026.12.3 (npm, discover_upstream_versions.py, 2026-12-06 06:0x) |
| Hermes | prod | 0.23.5 (sha256:bc79a80f…) | 0.23.6 (sha256:0baca7f8… in main) | BLOCKED-awaiting-dev | latest v0.23.6 (dockerhub) |
| Conduit push | prod | n/a (not checked) | 0.58.0 @ f56bbb96 | BLOCKED-awaiting-dev | |
| All other components | prod | unchanged | — | NOT REACHED | no apply phase run; inventory/scan not performed this run |

## 3a. Per-component change report
None — nothing changed on prod.

## 3b. Not updated this run — plan for the week
#### OpenClaw 2026.12.3 / Hermes 0.23.6 / Conduit 0.58.0 — stay on baseline
- Why: dev-result-2026-12-06.json (PASS, 6 images scanned, 0 failed) records `HERMES_IMAGE=…@sha256:bc79a80f…`, but merged main (PR #626, 1031c63afe) pins `…@sha256:0baca7f8…`. Dev tested a different Hermes digest than the one main now carries. Gate rule: promote only the exact set dev passed. The diff in docker/versions.env for PR #626 shows bc79→0baca changed within the PR after/independent of dev's handoff.
- Exposure left open: not assessed this run (scan phase not run); prod stays on OpenClaw 2026.11.13 / Hermes 0.23.5.
- Plan: dev session re-runs `sunday-upgrade-apply.sh --env dev` against main (so handoff pins == 0baca…) and publishes a fresh PASS + merge-commit file; prod's catch-up fire then promotes. Alternatively owner runs on-demand `bash scripts/sunday-upgrade.sh --force --reason "re-promote after dev digest mismatch"` on prod once dev PASS matches.
- Owner: dev session · Target: Monday 2026-12-07
- Tracking: PR #626; Jira not updated (see 6).

## 4. Security findings
Not collected this run (read-only scan phases skipped after the gate block). Gap, not a clean result.

## 5. Verification evidence
- whoami → `ijefferson.admin` (PROD); `TZ=America/New_York date` → Sun Dec 6 06:00 EST.
- dev-merge-commit-2026-12-06.txt = 1031c63afe…; `merge-base --is-ancestor` → ANCESTOR_OK.
- check-version-pins-parity.sh → PASS (checkout == origin/main).
- Handoff vs versions.env: AGENTSHROUD 1.7.0, OPENCLAW 2026.12.3, HERMES_VERSION 0.23.6, CONDUIT ref/version equal; **HERMES_IMAGE differs** (bc79a80f… vs 0baca7f8…).
- `sunday-upgrade-apply.sh --env prod --phase preflight` → PASS (83GiB docker free, compose valid); the script's own "prod gate" log shows running baseline OpenClaw 2026.11.13 / Hermes 0.23.5.
- `docker ps`: gateway, hermes-v2, openclaw, wazuh-agent/manager, voice-gateway, mcp-edge, socket-proxy, edge-funnel all healthy; prod-promoted-2026-12-06.json absent (correct).

## 6. Breaking changes / needs human
- Dev handoff digest mismatch (above) — needs dev re-run.
- Jira: no run ticket comments posted this run (blocked at gate before any phase work); note for follow-up.
- Uncommitted reports/ files in the prod checkout are pre-existing, untouched.

## 7. Rollback
Nothing applied; no rollback needed. (Dev-merge rollback if ever required: `bash scripts/sunday-rollback.sh 2026-12-06`.)

## 8. Time spent
~5 minutes; 90-minute budget not hit.
