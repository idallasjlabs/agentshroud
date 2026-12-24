# Sunday Upgrade 2026-12-20 — PROD (ijefferson.admin)

## 1. Summary
**BLOCKED (dev handoff: dev-result-2026-12-20.json status=FAIL, no dev-merge-commit-2026-12-20.txt)**
Nothing was applied to prod. Prod remains on its baseline and is healthy.

## 2. Environment mapping
- `whoami` = `ijefferson.admin` → PROD run (06:40 ET start, scheduled, window 08:00 applies).
- Dev = `agentshroud-bot` account (own Colima VM); prod = this checkout, `main` @ 3cd4bd35cf (Fri 2026-12-18), `git fetch` shows only 2 new Dependabot branches (pyyaml, urllib3), no new commits on main.
- Prod stack at 06:4x (`docker ps`, all Up 14h): agentshroud-gateway, -openclaw, -hermes-v2, -edge-funnel, -wazuh-agent, -wazuh-manager, -voice-gateway, -mcp-edge, -docker-socket-proxy (all healthy); librechat-mongodb, librechat-meilisearch, searxng-local, github-mcp-labs (running, no healthcheck).

## 3. Upgrade table
| Component | Env | Before (prod `docker/versions.env`) | Latest seen | Status |
|---|---|---|---|---|
| OpenClaw | prod | 2026.12.12 | 2026.12.16 (npm:openclaw, discover_upstream_versions.py, 2026-12-20) | BLOCKED-awaiting-dev |
| Hermes (HERMES_VERSION) | prod | 1.0.4 (image sha256:d4d5a7cc…) | v1.0.8 (dockerhub:nousresearch/hermes-agent); dev tried 1.0.7 sha256:23c880e7… | BLOCKED-awaiting-dev |
| Conduit push | prod | not read this run | dev pin 0.58.0 @ f56bbb96 | BLOCKED-awaiting-dev |
| All other components | prod | not inventoried this run | — | NOT REACHED (blocked before inventory/scan) |

Dev's pins (dev-result-2026-12-20.json `versions`): OPENCLAW 2026.12.16, HERMES 1.0.7, CONDUIT 0.58.0. Note dev's Hermes pin (1.0.7) is already behind upstream v1.0.8.

No `from → to` delta exists for prod, and no already-latest proof exists for any component: this is a blocked run, not a pass.

## 3a. Per-component change report
None — nothing changed on prod.

## 3b. Not updated this run — plan for the week
#### OpenClaw — stays on 2026.12.12, wanted 2026.12.16
- Why: dev gate not met. `dev-result-2026-12-20.json`: `"status":"FAIL"`, `"upgraded":false`, `scan.images_scanned:null`, `scans_failed:null`. No `dev-merge-commit-2026-12-20.txt` in `/Users/Shared/agentshroud-sunday`. The newest dev PASS is 2026-12-15 (pins OpenClaw 2026.12.12), which already equals prod's pin, so there is nothing newer that dev passed.
- Exposure left open: not assessed (scan phase not run). Gateway-side control coverage not re-triaged this run.
- Plan: dev session to find the real failure (read dev's `reports/upgrade-2026-12-20-dev.md` and the apply log under dev's checkout; I cannot read dev's account), fix, re-run dev. Prod's launchd catch-up job will then promote on a following day.
- Owner: dev session → prod catch-up · Target: Mon 2026-12-21
- Tracking: no Jira key available in dev handoff (field absent); Jira not updated by this session.

#### Hermes — stays on 1.0.4, wanted 1.0.8 (dev tested 1.0.7)
- Why: same gate. Also dev's 1.0.7 is not the latest (v1.0.8 exists).
- Plan: dev bumps to 1.0.8 in the next dev run; pin parity then promotes.
- Owner: dev session · Target: Mon 2026-12-21

#### Conduit push — stays on prod's current pin, wanted 0.58.0 @ f56bbb963f
- Why: same gate. Review the diff for new hooks before moving the pin (owner policy 2026-10-22).
- Owner: dev session · Target: Mon 2026-12-21

## 4. Security findings
Not collected: scan phase not run because the dev gate failed. Findings status: UNKNOWN this week, not "clean". Open Dependabot branches on origin: `dependabot/pip/gateway/pyyaml-gte-6.0.5-and-lt-7.0.0`, `dependabot/pip/gateway/urllib3-gte-2.8.1` (not merged — they belong in dev's branch).

## 5. Verification evidence
- Identity: `whoami` → `ijefferson.admin`; `TZ=America/New_York date` → `Sun Dec 20 06:40:24 EST 2026`.
- Dev gate: `/Users/Shared/agentshroud-sunday/dev-result-2026-12-20.json` → `"status": "FAIL"`, `"upgraded": false`, `"latest_openclaw_seen": "2026.12.16"`; `ls dev-merge-commit-2026-12-20.txt` → No such file.
- Discovery: `python3 scripts/discover_upstream_versions.py` → `openclaw latest=2026.12.16 (npm:openclaw)`, `hermes latest=v1.0.8 (dockerhub:nousresearch/hermes-agent)`.
- Prod health: `docker ps` shows all 9 agentshroud-* containers Up 14 hours, healthy (listed in §2).
- Not run: `sunday-upgrade-apply.sh` (no phase), `check-version-pins-parity.sh`, `post-deploy-check.sh`. Running apply would have exited 15 per the gate.

## 6. Breaking changes / needs human
- Dev run FAILED on 2026-12-20 for an unknown reason (status written by `sunday-upgrade-apply.sh`; cause lives in dev's account). A dev session must read it and fix it.
- Dev `HERMES_VERSION=1.0.7` lags upstream v1.0.8 — bump on dev.
- Git status carries many untracked `reports/` files from past runs (left untouched).

## 7. Rollback instructions
Nothing was changed on prod, so no rollback is needed. For reference, the previous prod rollback anchor is `bash reports/sunday/2026-12-20/rollback.sh` — NOT generated this run (baseline phase not run).

## 8. Time spent
About 10 minutes. 90-minute budget not hit. No Jira comment was posted (no ticket key in dev's handoff; the Atlassian tools were not used) — manual follow-up: add a note to the Sunday Upgrade 2026-12-20 ticket and label it `needs-attention`.
