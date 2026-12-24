# Sunday Upgrade — PROD catch-up promotion — 2026-12-02

## 1. Summary line
PARTIAL (0 failed; 1 component promoted, newer upstream OpenClaw 2026.12.1 / Hermes v0.23.6 not yet dev-tested)

## 2. Environment mapping
- whoami=ijefferson.admin → PROD run. Prod checkout ~/Development/agentshroud @ ac93da2dd4 == origin/main (parity PASS).
- Dev handoff: /Users/Shared/agentshroud-sunday/dev-result-2026-12-01.json status=PASS, scan 4 images / 0 failed, dev-merge-commit-2026-12-01.txt = 52762dc6ff (ancestor of HEAD: yes).

## Gates (§4 0b)
- dev handoff PASS, date matches filename, pins equal prod versions.env: yes (diff vs 11-30 handoff: only OPENCLAW_VERSION)
- check-version-pins-parity.sh: PASS (prod); dev-side parity not verifiable from prod account (cross-account) — dev pins in handoff equal prod's.

## 3. Upgrade table (planned = exactly dev's passed set)
| component | before (prod live, prod-promoted 11-30) | after | status |
|---|---|---|---|
| OpenClaw | 2026.11.12 | 2026.11.13 | UPGRADED — `docker exec agentshroud-openclaw cat /app/.openclaw-image-version` = 2026.11.13 |
| Hermes | 0.23.5 (digest bc79a80f…) | unchanged | ALREADY CURRENT (== dev-passed pin) |
| AgentShroud | 1.7.0 | 1.7.0 | ALREADY CURRENT |
| Conduit push | 0.58.0 f56bbb96 | unchanged | ALREADY CURRENT |

## 3b. Not updated this run
- OpenClaw 2026.12.1 and Hermes v0.23.6 exist upstream now (discover_upstream_versions.py, 2026-12-02 06:41 ET) but were NOT tested on dev; prod promotes only dev's set. Plan: dev run Sunday 2026-12-06 (or on-demand dev --force) → prod catch-up. Owner: dev session.

## 3a. OpenClaw 2026.11.12 → 2026.11.13 (prod)
- Security fixes / bug fixes / features: not read this run (no release notes fetched; unattended catch-up) — NOT VERIFIED, check npm/changelog.
- Breaking: none observed; verify + 120s soak PASS.

## 4/5. Evidence
- scan: 4 images scanned, 0 failed, total CRITICAL across images: 2 (scan.json; CRITICAL triage not done this run — OPEN).
- apply log: reports/sunday/2026-12-02/apply-prod.log — `verify: PASS — all containers running, healthy, and stable for 120s`; `prod gate: PROMOTED`; prod-promoted-2026-12-01.json written.
- post-deploy-check.sh: 15 checks, 15 passed, 0 failed.
- Not performed (unattended prod, no dev-side access): soak-status script, Jira ticket comments (not attempted), Arm-2 triage-cve-mitigations, Conduit plugin check.

## 6. Needs human
- 2 CRITICAL image findings unresolved/untriaged; Jira tracking skipped.

## 7. Rollback
bash reports/sunday/2026-12-02/rollback.sh   (prod image rollback)

## 8. Time
Started 06:40, finished ~07:10 ET; within window.
