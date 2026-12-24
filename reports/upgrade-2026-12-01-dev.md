# Sunday Upgrade 2026-12-01 — DEV (on-demand, owner-started 17:11 ET, no clock window)

## 1. Summary line
PARTIAL (0 failed, 0 blocked; Jira + prod handoff caveats in §6) — dev verification PASS; OpenClaw 2026.11.12 → 2026.11.13 live on dev.

## 2. Environment mapping
- `whoami` = agentshroud-bot → DEV run, `agentshroud-dev-*` containers on dev Colima VM. Checkout `main` @ 52762dc6ff (PRs #621, #622 already merged by owner before this run, so no `chore/upgrade-2026-12-01` branch/PR was needed — pins were already on main).
- Prod = `ijefferson.admin`, separate VM; untouched by this run.

## 3. Upgrade table
| Component | Env | Before | After | Status | Notes |
|---|---|---|---|---|---|
| OpenClaw | dev | 2026.11.12 | 2026.11.13 | UPGRADED | `openclaw --version` in `agentshroud-dev-openclaw` → `OpenClaw 2026.11.13 (4325eea)` |
| Hermes | dev | v0.23.5 sha256:bc79a80f… | same | ALREADY CURRENT | discovery 17:11: latest v0.23.5 (dockerhub); `hermes --version` → v0.23.5 (image rebuilt from same digest) |
| Conduit push | dev | 0.58.0 @f56bbb96 | same | NOT RE-CHECKED | pin unchanged; `update-conduit-push.sh` not run this on-demand run — see 3b |
| ClamAV | dev/gateway | Debian pkg | — | NOT RE-CHECKED | upstream latest 1.5.5 (2026-11-18, `gh release list`); Debian lag finding stands — see 3b |
| Gateway, MCP edge, voice-gateway, wazuh-agent, docker-socket-proxy | dev | 1.7.0 / pins | rebuilt | REBUILT, no pin change | rebuilt from main; healthy |
| All other inventory (compose images, lockfiles, GH Actions, model IDs/SDKs, submodules) | dev | — | — | NOT INVENTORIED | on-demand scope = #622/#621 promotion; full inventory not performed, deferred to the Sunday 12-06 run |

#### OpenClaw — 2026.11.12 → 2026.11.13 (dev)
- Security fixes / bug fixes / features: per owner's #622 (CVE fixes + 1Password CLI ≥ 2.43.0 requirement, c326d5352d); upstream release notes NOT read this run.
- Breaking: none observed — config valid, health ok, no plugin errors (selfcheck).
- Source: npm registry via `scripts/discover_upstream_versions.py`.

## 3b. Not updated this run
- Full-inventory components not checked (see table): Owner: dev session · Target: Sun 12-06 scheduled run.
- ClamAV Debian lag vs upstream 1.5.5: Owner: dev session · Target: Sun 12-06.
- Conduit push update check: Target Sun 12-06.

## 4. Security findings
Scan ran at 17:11–17:12 (`reports/sunday/2026-12-01/scan.json`), i.e. on the images running BEFORE the rebuild — post-upgrade images were not re-scanned this run. Pre-rebuild: gateway 0 CRIT/87 HIGH; openclaw 0/150; hermes 0/184; mcp-edge 0/53; images scanned 4, failed 0. Accepted-risk entries expiring: CVE-2026-6653 (2026-12-10), CVE-2026-60002 (2026-12-24) — re-review. Arm 2 (`triage-cve-mitigations.py`) not run this run.

## 5. Verification evidence
- Preflight/baseline PASS; rollback tags `agentshroud-rollback/<container>:2026-12-01` for 6 images, `reports/sunday/2026-12-01/rollback.sh`.
- Builds OK: openclaw, voice-gateway, wazuh-agent, hermes (via `asb up hermes`).
- verify: 6 containers running, healthy after 120s soak; `post-deploy-check` Gateway /status 200.
- selfcheck: hermes doctor clean; openclaw config valid; openclaw health ok.
- `check-soak-status.sh`: `SOAKED 2 successful run(s) since boot` (heartbeat-main ok, Daily Check-in ok). Hermes real-job check: known gap, not done.
- Handoff `/Users/Shared/agentshroud-sunday/dev-result-2026-12-01.json`: status PASS, scan 4 images/0 failed, OPENCLAW_VERSION 2026.11.13. Script said `upgraded:false` / "NO-OP (honest)" because the pin already equalled latest at run start; the live version nonetheless moved 2026.11.12 → 2026.11.13 (dev-result-2026-11-30 vs now).
- Not exercised: gateway block-test, sandbox spawn, LibreChat check beyond the script's gates.

## 6. Needs human / caveats
- Atlassian MCP failed to connect (CONNECTION_CLOSED): no Jira ticket created or commented — manual follow-up.
- Merge signal: #622 merge commit 52762dc6ff verified on origin/main and written to `reports/sunday/2026-12-01/merge-commit.txt` for the launcher to publish. No PR of this run existed to merge (owner merged #621/#622 beforehand).
- Prod promotion is NOT performed by this dev session.

## 7. Rollback
`bash reports/sunday/2026-12-01/rollback.sh` (dev image rollback). Merge revert: `bash scripts/sunday-rollback.sh 2026-12-01`.

## 8. Time
17:11 → ~18:20 ET (~70 min), within 90-minute budget.
