# Sunday Upgrade 2026-12-11 — DEV (on-demand repeat run)

## 1. Summary line
PARTIAL (owner hold: Hermes 0.23.6 stays; inventory/Arm-2/release-notes gaps listed in §3, §4, §6) — dev apply PASS, PR #641 merged as a0c5c2842f27 (squash) at ~15:52 ET.

## 2. Environment mapping
- `whoami` = agentshroud-bot → DEV run. Started 13:24 ET, `clock window: none` (on-demand).
- Dev stack: `docker/docker-compose.yml`, containers `agentshroud-dev-*` (gateway, hermes-v2, openclaw, mcp-edge, docker-socket-proxy, voice-gateway, wazuh-agent, wazuh-manager). Branch `chore/upgrade-2026-12-11` (existing, reused). Prod = separate account/VM, promoted by its own run.
- Pre-existing untracked files (untouched): `reports/.upgrade-*.done`, `reports/upgrade-2026-12-0{1,6}-dev.md`, `reports/upgrade-2026-12-10-dev.md`, `reports/sunday-apply-2026-12-11.out`.
- Jira: atlassian-agentshroud and github-agentshroud MCP failed to connect (CONNECTION_CLOSED); plain `mcp__atlassian__` exposes only authenticate. No Jira ticket created/commented — manual follow-up.
- Denials: none this run.

## 3. Upgrade table
| component | env | before | after | status | notes |
|---|---|---|---|---|---|
| openclaw | dev | 2026.12.3 | 2026.12.8 | UPGRADED | discovery 2026-12-11: npm latest=2026.12.8; selfcheck "running version 2026.12.8 matches the pin" |
| hermes | dev | 0.23.6 (sha256:0baca7f8…) | 0.23.6 | HELD BY OWNER | discovery shows v1.0.2 available (earlier run saw v1.0.1); owner: 1.0.x gets its own later run. Image rebuilt on same pin and redeployed via `asb up hermes` |
| docker CLI (gateway + openclaw Dockerfiles) | dev | 29.10.1 | 29.10.2 | UPGRADED | in image builds |
| cosign bootstrap | dev | 2.6.5 | 2.6.6 | UPGRADED | gateway/Dockerfile |
| golang builder digests (1.26-trixie, 1.27-trixie) | dev | old digests | refreshed | UPGRADED | gateway/Dockerfile |
| node:24-trixie-slim base | dev | sha256:83079001… | sha256:dba4ec11… | UPGRADED | openclaw Dockerfile |
| docker-socket-proxy | dev | sha256:2f1c79c1… | sha256:fd2294f2… | UPGRADED | docker-compose.yml |
| conduit_push | dev | pin 0.58.0 @ f56bbb96… | unchanged | not re-checked this run | recorded in handoff; no update/diff review performed |

GAP (honest): the full EVERYTHING-MEANS-EVERYTHING inventory (Wazuh, Falco, ClamAV upstream vs Debian, Fluent Bit, searxng, LibreChat, lockfiles, GitHub Actions, model IDs/SDKs, conduit_push diff) was NOT re-verified in this run against cited sources. Only OpenClaw/Hermes discovery was run here; other bumps come from the earlier timed-out run's commits. Components not listed above are unverified, not "already latest".

Discovery (this run): `openclaw latest=2026.12.8 (npm:openclaw)`, `hermes latest=v1.0.2 (dockerhub:nousresearch/hermes-agent)`.

### 3a. Per-component change report
#### openclaw — 2026.12.3 → 2026.12.8 (dev)
- Security fixes / bug fixes / features / breaking: NOT READ this run — upstream release notes for 2026.12.4–2026.12.8 were not fetched. Gap, not "none".
- Source: none read.

(Other bumps are base-digest/tool patch refreshes; OS-package CVE delta below.)

### 3b. Not updated this run
#### hermes — stays on 0.23.6, wanted 1.0.2
- Why: owner decision for this run (1.0.x gets its own run).
- Exposure left open: not assessed this run. Hermes image scans 0 CRITICAL / 230 HIGH.
- Plan: dedicated Hermes 1.0.x run. Owner: owner/dev session · Target: owner to schedule.
- Tracking: none (Jira unavailable).

## 4. Security findings (Trivy, images scanned by ID)
| image | pre-build CRIT/HIGH | post-build CRIT/HIGH |
|---|---|---|
| gateway | 0/107 | 0/104 |
| mcp-edge | — | 0/47 |
| hermes | — | 0/230 |
| openclaw | — | 0/211 |
| voice-gateway | — | 0/76 |
| wazuh-agent | — | 0/67 |
No new CRITICAL; gateway HIGH decreased 107→104. Remaining HIGHs are OPEN (not triaged individually this run). Accepted-risk entries expiring soon in `.trivyignore.yaml`: CVE-2026-6653 and CVE-2026-60002 (2026-12-24); CVE-2026-139281, -143060, -143150, -115490, -116375 (2026-12-20) — need re-review before lapse. Arm-2 triage (`triage-cve-mitigations.py`) NOT run this run; GAP. Wazuh/SOC alerts NOT reviewed; GAP.

## 5. Verification evidence
- `sunday-upgrade-apply.sh --env dev --phase all` exit 0: preflight PASS, baseline PASS (kept existing anchors over unverified images), scan PASS (4 pre / 6 post-build, 0 CRITICAL, 0 failed), "no-op gate: PASS — upstream pins changed this run", "verify: PASS — all containers running, healthy, and stable for 120s".
- post-deploy-check: 15 checks, 15 passed, 0 failed (Hermes dashboard 9119 200, Hermes API 8642, MCP Edge healthy, network validator 0 critical).
- selfcheck: hermes doctor clean; OpenClaw 2026.12.8 matches pin; config valid; health ok.
- `check-soak-status.sh`: `SOAKED 1 successful run(s) since boot` (heartbeat-main ok).
- Handoff `/Users/Shared/agentshroud-sunday/dev-result-2026-12-11.json`: status=PASS, upgraded=true, images_scanned=6, scans_failed=0, latest_openclaw_seen=2026.12.8, HERMES_IMAGE=…@sha256:0baca7f8… (the digest pinned on main), HERMES_VERSION=0.23.6.
- Not done: dedicated gateway block-test and sandbox-spawn test beyond what post-deploy-check covers; Hermes real cron job manual check (known gap).

## 6. Needs human
- Hermes 1.0.x run (held by owner).
- Jira/GitHub MCP connections broken (atlassian-agentshroud, github-agentshroud): ticket not created.
- Re-review expiring accepted risks (above).
- Release notes for OpenClaw 2026.12.4–.8 and full inventory not captured this run.

## 5b. Merge gate (PR #641)
- Checks: all 17 non-skipped checks pass; DAST and cosign signing jobs skipped by the workflow. macOS 3.13 test was cancelled at ~15 min on attempts 1 and 2 (runner timeout, no failing step); re-run as attempt 3 passed (job 150274128622, 15:51 ET). macOS 3.11 passed on attempt 2.
- Handoff: status=PASS, images_scanned=6, scans_failed=0. No new/worse finding (gateway HIGH 107→104, 0 CRITICAL everywhere). Soak: SOAKED.
- Merge commit a0c5c2842f27ad5d6a6f22cd30d74e74946d6541 in `reports/sunday/2026-12-11/merge-commit.txt`; `git merge-base --is-ancestor` on origin/main: ON_MAIN. Launcher publishes the prod start signal.

## 7. Rollback
Dev image rollback: `bash reports/sunday/2026-12-11/rollback.sh`. After merge: `bash scripts/sunday-rollback.sh 2026-12-11`.

## 8. Time
Start 13:24 ET; apply finished 14:27 ET (~63 min). Apply+scan ~63 min; CI wait/merge to ~15:52 ET (total ~2h30 incl. CI queue and two macOS retries); no clock window (on-demand).
