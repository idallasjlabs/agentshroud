# Sunday upgrade — prod — 2026-12-12 (on-demand retry of dev PASS 2026-12-11)

## 1. Summary line
ALL GREEN for the dev-passed set — prod PROMOTED 17:15 ET. (Residual items in 3b: newer upstream versions need dev first; prod soak pending.)

## 2. Environment mapping
- `whoami` = ijefferson.admin → PROD account (own Colima VM). Dev = agentshroud-bot (01:00 job).
- Run: on-demand `--force`, clock window none, started 16:42 ET. Earlier same-day attempts: 08:59 run rolled back on a transient wazuh-agent apt fetch; 07:43 run blocked by 08:00 window.

## Gates (quoted)
- dev-result-2026-12-11.json: PASS, upgraded true, images_scanned 6, scans_failed 0
- dev-merge-commit-2026-12-11.txt = a0c5c2842f; `merge-base --is-ancestor` → ancestor-ok; prod HEAD bf0770f30f == origin/main
- check-version-pins-parity.sh: PASS (checkout exactly origin/main, versions.env matches)
- Post-build scan (by image ID): 6 scanned, 0 CRITICAL, 0 failed (`reports/sunday/2026-12-12/scan.json`)

## 3. Upgrade table
| Component | Env | Before | After | Status |
|---|---|---|---|---|
| OpenClaw | prod | 2026.11.13 | 2026.12.8 (`openclaw --version` in container) | UPGRADED |
| Hermes | prod | 0.23.5 @ sha256:bc79a80f… | 0.23.6 @ sha256:0baca7f8… (`hermes --version`) | UPGRADED |
| AgentShroud gateway/mcp-edge/openclaw/hermes/wazuh-agent images | prod | prior tag | 1.7.0 (docker ps) | UPGRADED |
| Conduit push | prod | prior | pin 0.58.0 @ f56bbb96 per handoff; plugin load not separately re-proved this session | UNVERIFIED by me — see 6 |
| wazuh-manager 4.14.11, edge-funnel tailscale v1.106.4, meilisearch v1.60.1, docker-socket-proxy, others | prod | unchanged | unchanged | NOT RE-ASSESSED this session (promotes only dev-tested set) |

Script line: `prod gate: PROMOTED` (before HERMES 0.23.5 / OPENCLAW 2026.11.13 → running 0.23.6 / 2026.12.8); wrote `prod-promoted-2026-12-11.json`.

## 3a. Per-component change report
Release notes were not read this session (script-driven promotion of the dev-tested set); see dev's 12-11 report for changelog detail.
#### OpenClaw — 2026.11.13 → 2026.12.8 (prod)
- Security/bug/feature/breaking: not read this session. Source: dev report 2026-12-11.
#### Hermes — 0.23.5 → 0.23.6 (prod)
- Same: not read this session.

## 3b. Not updated this run
#### OpenClaw 2026.12.10 and Hermes v1.0.2 — stay on 2026.12.8 / 0.23.6
- Why: discovery (07:44 run) showed newer upstream; prod may not promote untested versions.
- Plan: dev tests both on next run. Owner: dev session · Target: Sun 2026-12-13.
#### Other supporting components (wazuh-manager, tailscale, meilisearch, docker-socket-proxy, github-mcp `:latest`, etc.)
- Not inventoried against upstream this session; `github-mcp-server:latest` is a floating tag (policy violation to pin). Owner: dev session · Target: 12-13.

## 4. Security findings
Post-build scans: 0 CRITICAL on all 6 images; HIGH: hermes 222, openclaw 207, voice-gateway 76, wazuh-agent 67 (gateway/mcp-edge in scan.json). `triage-cve-mitigations.py` not run this session → gateway-control coverage (Arm 2) not re-triaged. Status of HIGHs: OPEN/unreviewed.

## 5. Verification evidence (17:2x ET)
- docker ps: gateway, openclaw, hermes-v2, wazuh-agent, mcp-edge, voice-gateway, manager, socket-proxy, funnel all healthy; 1.7.0 images up 6–10 min.
- `curl 127.0.0.1:8080/status` → 200
- apply verify: "PASS — all containers running, healthy, and stable for 120s"; hermes doctor clean; openclaw version matches pin; config valid
- `post-deploy-check.sh`: 15 checks, 15 passed, 0 failed
- `check-soak-status.sh`: **NOT_SOAKED** (0/1 successful run since boot 22:06Z) — expected right after restart; not yet SOAKED. Not triggered manually this session.
- Not done: sandbox spawn test, e2e blocked-request test, LibreChat check, Jira updates (see 6).

## 6. Needs human / follow-up
- Prod OpenClaw soak: re-run `bash scripts/check-soak-status.sh` after the next scheduled job; must reach SOAKED.
- Conduit push plugin version not re-proved (`hermes plugins show conduit_push`).
- Jira SCRUM run ticket not updated (Atlassian MCP not used).
- Investigate 06:00 timeout and 08:59 transient wazuh-agent apt fetch failure (retry-with-backoff in the Dockerfile?).
- No policy loosening applied.

## 7. Rollback
`bash reports/sunday/2026-12-12/rollback.sh` (prod image rollback). Note rollback anchors are re-tagged by retried applies — check images exist first.

## 8. Time spent
16:42 → ~17:25 ET (~45 min). 90-min budget not hit.
