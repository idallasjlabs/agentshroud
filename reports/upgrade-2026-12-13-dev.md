# Sunday upgrade 2026-12-13 — DEV

## 1. Summary line
**PARTIAL — PR #646 MERGED as d654964b79 (3 items not completed: Conduit plugin HELD BACK, ClamAV/GitHub Actions/other inventory not fully verified, Arm-2 CVE triage incomplete).** Dev pipeline PASS: OpenClaw and Hermes upgraded, all 6 containers healthy after a 120 s soak, SOAKED.

## 2. Environment mapping
- `whoami` = `agentshroud-bot` → DEV run. Dev Colima VM (own account). Compose: `docker/docker-compose.yml` + `docker/docker-compose.agentshroud-bot.marvin.yml`, project `agentshroud-bot`, profile `full`; containers `agentshroud-dev-*`.
- Branch `chore/upgrade-2026-12-13` (commit 52c68cc75a); pushed.
- Prod is a separate account/VM (`ijefferson.admin`) and is not touched by this run.

## 3. Upgrade table
| Component | Env | Before | After | Status | Notes |
|---|---|---|---|---|---|
| OpenClaw | dev | 2026.12.8 | 2026.12.10 | UPGRADED | live `openclaw --version` = 2026.12.10 (0f68edc); npm latest 2026.12.10 (discover script, 2026-12-13) |
| Hermes | dev | 0.23.6 (sha256:0baca7f8…) | 1.0.3 (sha256:a573bcc2…) | UPGRADED | major bump; live `hermes --version` = "Hermes Agent v1.0.3 (2026.9.24)"; builds, patches applied, healthy |
| Gateway, mcp-edge, voice-gateway, wazuh-agent, openclaw, hermes images | dev | 1.7.0 | 1.7.0 (rebuilt) | REBUILT | post-build Trivy: 0 CRITICAL on all 6 images (mcp-edge 47 H, gateway 105 H, hermes 222 H, openclaw 206 H, voice 76 H, wazuh-agent 67 H) |
| ClamAV | dev | forky pin (gateway/Dockerfile:215) | — | NOT VERIFIED | upstream latest stable is 1.5.5 (`gh release list -R Cisco-Talos/clamav`, 2026-11-18); installed version not checked this run |
| Conduit plugin conduit_push | dev | 0.58.0 (f56bbb963f) | — | HELD BACK | upstream `plugin.yaml` on main says 0.266.4 (HEAD 48876468c9); policy requires hook-diff review before moving the pin; not done |
| Wazuh manager 4.14.11, Falco, Fluent Bit, Trivy, Semgrep, Cosign, Syft, OpenSCAP, docker-socket-proxy, searxng, LibreChat + datastores, lockfiles, submodules, MCP/skills | dev | — | — | NOT INVENTORIED this run | no latest-version discovery run; this is a gap, not "already latest" |
| GitHub Actions | repo | `@v7`, `@v6`, `@v4`, some SHA-pinned | — | NOT UPGRADED | listed via grep of `.github/workflows`; no registry check for newer tags |

## 3a. Per-component change report
#### OpenClaw — 2026.12.8 → 2026.12.10 (dev)
- Security fixes: none verified (release notes not read this run)
- Bug fixes / features / breaking: not read; no upstream notes consulted
- Source: npm registry via `scripts/discover_upstream_versions.py`. Build, patch-apply and soak succeeded, so no breaking change affected this repo's patches.

#### Hermes — 0.23.6 → 1.0.3 (dev)
- Security fixes / bug fixes / features: release notes NOT read this run (honest gap)
- Breaking / behaviour changes: none observed — image builds, container healthy, `hermes --version` OK. Real Hermes cron job and sandbox spawn were NOT exercised (see §5 gaps).
- Source: Docker Hub tag v1.0.3, digest sha256:a573bcc2879965f535d2f4be4dae7165df041f162872afde5ad5d87064682761.

## 3b. Not updated this run — plan for the week
#### Conduit plugin — stays on 0.58.0, wanted 0.266.4
- Why: large jump (0.58 → 0.266); policy 2026-10-22 requires diffing registered hooks and keeping Pulse off before moving the SHA pin. Not reviewed this run (time budget).
- Exposure left open: unknown; no advisories checked.
- Plan: review `register_hook` diff between f56bbb963f and 48876468c9, then `scripts/update-conduit-push.sh`.
- Owner: dev session · Target: Monday 2026-12-14
#### ClamAV — installed version unverified; upstream 1.5.5
- Plan: `docker exec agentshroud-dev-gateway clamscan --version`, compare to 1.5.5, bump forky pin if behind. Owner: dev session · Target: Monday.
#### Remaining inventory (Wazuh, Falco, Fluent Bit, Trivy, Semgrep, Cosign, Syft, OpenSCAP, searxng, LibreChat, lockfiles, GH Actions, model IDs/SDKs)
- Plan: run per-component latest-version discovery with cited commands. Owner: dev session · Target: Monday.

## 4. Security findings
- Trivy post-build: 0 CRITICAL across all 6 images, before and after (scan-before.json vs post-build lines in `reports/sunday-apply-2026-12-13.out`). HIGH counts roughly unchanged; OpenClaw 207 → 206.
- Accepted-risk register `.trivyignore.yaml`: CVE-2026-6653, -60002, -143060, -115490, -116375 expire 2027-01-07 (re-review due).
- Arm 2 (gateway control): `scripts/triage-cve-mitigations.py --all-agents --dry-run` reports **145 advisories UNTRIAGED** (trivy 5, cosign 14, openscap 2, syft 3, falco 8, wazuh 113) because no per-agent running-version source exists; it exits 1. This is OPEN work, not coverage. `--apply` is not a flag of the script as it stands, so nothing was written.

## 5. Verification evidence
- `sunday-upgrade-apply.sh --env dev --phase all`: exit 0 on the second attempt; `verify: PASS — all containers running, healthy, and stable for 120s` (02:09:03); handoff `/Users/Shared/agentshroud-sunday/dev-result-2026-12-13.json` status=PASS, upgraded=true, images_scanned=6, scans_failed=0, pins equal this branch.
- `bash scripts/check-soak-status.sh`: `SOAKED 1 successful run(s) since boot` (heartbeat-main ok).
- Not run: gateway block/allow end-to-end request, Hermes sandbox spawn via docker-socket-proxy, LibreChat health, a real Hermes cron job (known gap), Wazuh/SOC alert review, pip/npm audits, `check-version-pins-parity.sh`. These are gaps.
- **Attempt 1 failed (01:12–01:18):** mcp-edge build failed resolving the Docker Hub manifest and the rollback then failed (gateway unhealthy). Cause: dev Colima VM had lost all outbound connectivity (curl to github.com from inside the VM = 000; dockerd 120% / containerd 110% CPU, kswapd busy, VM up since 12-12 08:08). Not DNS (name resolution worked in a container; TCP connects timed out). Fix: `colima stop` + `colima start --network-address`; VM curl then github 200 / registry 401. Attempt 1 log: `reports/sunday-apply-2026-12-13-attempt1.out`. The FAIL handoff from attempt 1 was overwritten by the PASS.

## 6. Breaking changes / needs human
- Conduit plugin hook review (see 3b).
- Hermes 1.0.3 release notes and a real Hermes job should be checked by a human or the Monday dev session.
- Dev Colima VM degraded after ~17 h of uptime: worth watching on prod, which shares the pattern.
- 145 untriaged advisories need a per-agent version source in `triage-cve-mitigations.py`.

## 7. Rollback instructions
- `bash scripts/sunday-rollback.sh 2026-12-13` (after a merge) · `bash reports/sunday/2026-12-13/rollback.sh` (dev image rollback).

## 8. Time
Started 01:00 ET; 90-minute budget reached about 02:30 ET (attempt 1 failure and the Colima restart cost ~30 min; builds ~35 min).
