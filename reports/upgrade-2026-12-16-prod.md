# Sunday Upgrade — PROD catch-up promotion of dev PASS 2026-12-15 (run 2026-12-16)

## 1. Summary line
PARTIAL (0 components failed; 1 component not promoted by design: OpenClaw 2026.12.13 was never tested on dev). Prod promoted exactly dev's 2026-12-15 PASS set.

## 2. Environment mapping
- `whoami` = `ijefferson.admin` = PROD. Repo `~/Development/agentshroud`, checkout == origin/main `5e8f9052547747a107d61eaf128a15a47feccbdf`.
- Dev = `agentshroud-bot` account (separate Colima VM); not touched.

## Gates (§4 0b)
- dev-result-2026-12-15.json: PASS, upgraded true, images_scanned=6, scans_failed=0.
- dev-merge-commit-2026-12-15.txt = 5e8f9052…; ancestor of HEAD: OK.
- `check-version-pins-parity.sh`: PASS. versions.env equals dev handoff versions block.

## 3. Upgrade table (from → to, from the script's `prod gate` line)
| Component | Env | Before | After | Status |
|---|---|---|---|---|
| Hermes | prod | 1.0.3 (sha256:a573bcc2…) | 1.0.4 (sha256:d4d5a7cc…) | UPGRADED; selfcheck: running 1.0.4 matches pin, `hermes doctor` clean |
| OpenClaw | prod | 2026.12.10 | 2026.12.12 | UPGRADED; selfcheck: running 2026.12.12 matches pin, config valid, health ok |
| AgentShroud gateway/images | prod | rebuilt at 1.7.0 | 1.7.0 | rebuilt from merged main (gateway, hermes, openclaw, voice-gateway, mcp-edge, wazuh-agent) |
| Conduit push plugin | prod | not separately reported by apply script | pin 0.58.0 @ f56bbb96 | NOT VERIFIED this run (see 6) |
| OpenClaw newer release | — | — | 2026.12.13 available upstream | HELD: not tested on dev; promote only dev's set. Dev's next run picks it up |

Delta proof: `prod gate: PROMOTED — before … running now … handoff …` matched on all three pins (log `reports/sunday-apply-prod-2026-12-16.log`).

## 3a. Per-component change report
Release notes were NOT read in this prod catch-up session (prod only promotes dev's tested set). Per-version notes belong in dev's report `reports/upgrade-2026-12-15*.md`; no upstream notes were summarised here.

## 3b. Not updated this run
#### OpenClaw — stays on 2026.12.12, wanted 2026.12.13
- Why: released after dev's PASS; prod never promotes untested versions.
- Exposure left open: not assessed this run.
- Plan: dev's next scheduled run tests it, prod promotes after.
- Owner: dev session · Target: next dev run.

## 4. Security findings
Pre-deploy scan gate passed (script phase `scan`, 6 images by ID; artifacts `reports/sunday/2026-12-16/scan.json`, `scan-before.json`). Per-finding triage and the Hermes CRITICAL list were not done by this session: OPEN/UNREVIEWED.

## 5. Verification evidence
- verify: all 6 containers running, healthy after 120s soak (06:35:55).
- selfchecks passed (Hermes 1.0.4, OpenClaw 2026.12.12, doctor/config/health).
- `scripts/post-deploy-check.sh`: 15 checks, 15 passed, 0 failed.
- `docker ps`: gateway, hermes-v2, openclaw, voice-gateway, mcp-edge, docker-socket-proxy, wazuh-agent, edge-funnel all healthy.
- Handoff written: /Users/Shared/agentshroud-sunday/prod-promoted-2026-12-15.json (promoted_on 2026-12-16).

## 6. Needs human / not done
- Not done this session: Jira comments (the run ticket from dev was not looked up), CVE arm-2 triage (`triage-cve-mitigations.py`), Conduit plugin version check, soak-status check for OpenClaw cron, PushNotification not confirmed. Untracked `reports/` files are pre-existing and untouched.
- Pushing the report/commit was not done; the report is local only.

## 7. Rollback
`bash reports/sunday/2026-12-16/rollback.sh` (anchors `agentshroud-rollback/<container>:2026-12-16`).

## 8. Time
06:00 → ~06:40 ET, within the 08:00 window, under the 90-minute budget.
