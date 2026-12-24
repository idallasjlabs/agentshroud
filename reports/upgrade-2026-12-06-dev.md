# Sunday Upgrade 2026-12-06 — DEV (agentshroud-bot)

## 1. Summary line
PARTIAL (2 upgraded and merged; ClamAV, Conduit push and the remaining inventory not reviewed this run — see 3b). PR #626 merged to main as 1031c63afe. Jira: atlassian MCP servers failed to connect (CONNECTION_CLOSED); no ticket created — manual follow-up.

## 2. Environment mapping
- whoami=agentshroud-bot → DEV run. Started 2026-12-06 01:00 EST (second session 04:00). Branch `chore/upgrade-2026-12-06` (deleted on merge).
- Dev stack: `agentshroud-dev-*` containers (gateway, openclaw, hermes-v2, voice-gateway, mcp-edge, wazuh-agent, wazuh-manager, docker-socket-proxy).
- Pre-existing untracked: reports/.upgrade-*.done, reports/upgrade-2026-12-01-dev.md (left untouched).

## 3. Upgrade table
| Component | Env | Before | After | Status | Notes |
|---|---|---|---|---|---|
| OpenClaw | dev | 2026.11.13 | 2026.12.3 | UPGRADED | `discover_upstream_versions.py`: latest=2026.12.3 (npm). `openclaw --version` in dev container: 2026.12.3 (c690870) |
| Hermes | dev | 0.23.5 | 0.23.6 | UPGRADED | discovery: v0.23.6 (dockerhub). Image digest pin fixed in e9c0f47b9d (first bump left the old digest) |
| AgentShroud | dev | 1.7.0 | 1.7.0 | not checked | own version, no bump |
| Conduit push | dev | 0.58.0 @ f56bbb96 | — | NOT CHECKED | upstream not compared this run |
| ClamAV | dev | Debian pkg | upstream 1.5.5 / 1.4.7 exist (gh release list, noted 2026-11-18) | NOT UPDATED | see 3b |
| Everything else in the §1 inventory (sidecars, other images, lockfiles, GH Actions, model IDs) | dev | — | — | NOT REVIEWED | see 3b |

Machine record (not my narrative): origin/main `docker/versions.env` → OPENCLAW_VERSION=2026.12.3, HERMES_VERSION=0.23.6, CONDUIT_PUSH_VERSION=0.58.0. Handoff `dev-result-2026-12-06.json`: status PASS, upgraded=true, latest_openclaw_seen=2026.12.3, images_scanned=6, scans_failed=0.

## Run history
- Run 1 (01:00–02:13): exit 35, post-build scan gate. Nothing deployed, rollback ran, handoff was FAIL. Findings: hermes 3 CRITICAL (CVE-2026-139281/143060/143150, linux-libc-dev headers) and voice-gateway 2 CRITICAL (CVE-2026-115490/116375, mbedtls via librist4). All five have no fix in trixie, and the baseline images (hermes e6edc6a00ff5, voice-gateway a97912526043) carry the same ones, so this run introduced no new CVE.
- Fix: commit 00c7fdb452 adds 5 accepted-risk entries to `.trivyignore.yaml`, expiry 2026-12-20.
- Run 2/3: apply `--phase all` passed; handoff PASS.

## 3a. Per-component change report
#### OpenClaw — 2026.11.13 → 2026.12.3 (dev)
- Security fixes / Bug fixes / New features / Breaking changes: NOT READ this run. Upstream release notes for 2026.11.13 → 2026.12.3 were not reviewed; do not treat "none listed" as "none".
- Source: none read.
#### Hermes — 0.23.5 → 0.23.6 (dev)
- Same gap: release notes not read this run.
- Source: none read.

## 3b. Not updated this run — plan for the week
#### ClamAV — stays on the Debian package, wanted upstream 1.5.5 (or 1.4.7)
- Why: not attempted this run. Needs an upstream build or install in the gateway image.
- Exposure left open: Debian lags upstream with open DoS CVEs (per the 2026-10-20 finding). Not re-verified today.
- Plan: build or install the upstream release in the gateway Dockerfile, then run it through dev. Owner: dev session · Target: Monday 2026-12-07.
- Tracking: none (Jira unavailable).
#### Conduit push — pin 0.58.0, upstream version not checked
- Plan: compare `version:` in upstream `plugin.yaml`, review the diff for new hooks, and run `scripts/update-conduit-push.sh`. Owner: dev session · Target: Monday 2026-12-07.
#### Rest of the inventory (sidecar images, base images, lockfiles, GitHub Actions, model IDs/SDKs, MCP/skills)
- Why: no per-component discovery or audit output was captured this run. These are NOT shown as "already latest". Per CLAUDE.md §0.05 this is a gap.
- Plan: full inventory pass, citing a command and output for each. Owner: dev session · Target: Monday–Tuesday 2026-12-07/08.
#### Accepted CRITICALs (no upstream fix), expiry 2026-12-20
- CVE-2026-139281, CVE-2026-143060, CVE-2026-143150 (hermes, linux-libc-dev headers); CVE-2026-115490, CVE-2026-116375 (voice-gateway, mbedtls via librist4). Re-check Debian for fixes before expiry.
- Gateway-side control (second CVE arm): `triage-cve-mitigations.py` was NOT run this run, so there is no Coverage verdict. Open work.

## 4. Security findings
| ID | Severity | Component | Before | After |
|---|---|---|---|---|
| CVE-2026-139281/143060/143150 | CRITICAL | hermes | present in baseline | ACCEPTED (no fix in trixie, expiry 2026-12-20) |
| CVE-2026-115490/116375 | CRITICAL | voice-gateway | present in baseline | ACCEPTED (no fix in trixie, expiry 2026-12-20) |
| Wazuh/SOC alerts, npm/pip audits, Dependabot | — | — | — | NOT REVIEWED this run |

## 5. Verification evidence
- Apply: `--phase all` passed, handoff status PASS, 6 images scanned, 0 scan failures, includes the script's 120s stability soak.
- Containers: all 8 `agentshroud-dev-*` containers healthy at 04:12 EST (`docker ps`).
- Soak: `check-soak-status.sh --container agentshroud-dev-openclaw` → `SOAKED 1 successful run(s) since boot` (heartbeat-main status=ok).
- CI on PR #626: 19 checks, all pass (test matrix, Semgrep, Trivy, gitleaks, lint, etc.). DAST and cosign signing were skipped by the workflow.
- Merge: `gh pr merge 626 --squash`, merge commit 1031c63afe, confirmed ancestor of origin/main. Saved in `reports/sunday/2026-12-06/merge-commit.txt`.
- Not run: Hermes sandbox spawn check, LibreChat check, manual Hermes cron check (known gap), gateway block-request test beyond the script's verify phase.

## 6. Breaking changes / needs human
- Jira MCP servers (atlassian-agentshroud, atlassian-idallasj) failed to connect with CONNECTION_CLOSED, so no SCRUM ticket exists for this run. Create one and attach this report.
- The Monitor tool was denied under dontAsk; checks were polled with a background Bash loop instead.
- Review the OpenClaw 2026.12.3 and Hermes 0.23.6 release notes (3a gap).

## 7. Rollback
`bash scripts/sunday-rollback.sh 2026-12-06` (reverts merge commit 1031c63afe and redeploys the previous pinned images). Image-only: `bash reports/sunday/2026-12-06/rollback.sh`.

## 8. Time
Started 01:00 EST; this session 04:00 → about 04:20 EST. The 90-minute budget was exceeded across the two sessions (run 1 alone took 73 minutes). Prod is gated on dev's merge-commit file, which the launcher publishes at session end.

## 9. Addendum — follow-up session, 2026-12-06 (after the 04:20 close)
| Component | From → To | Status |
|---|---|---|
| ClamAV (gateway + openclaw images) | 1.4.6 (trixie) → 1.4.7 (forky pin) | PR #627 MERGED f9b0222f80 at owner's request. Both images built; `clamscan --version` = 1.4.7 in each. Dev rollout/soak NOT done; running dev gateway is still 1.4.6. |
| Tailscale | v1.104.7 → v1.106.4 | PR #628 open, not merged, not rolled to dev |
| docker-socket-proxy | 1f5038b54f06 → 2f1c79c16e1f | PR #628 (upstream `latest` rebuilt 2026-12-06) |
| cosign-installer | pinned SHA already v4.1.4 | comment-only fix in PR #628 |
| Conduit push | 0.58.0 held (upstream 0.239.1, 842 commits) | HELD: unconditional `transform_tool_result`/`transform_llm_output` hooks rewrite results inside the plugin, after the model; AgentShroud post-hook visibility unproven; third-party relays push.milim.dev / rooms.milim.dev. Accepted risk until reviewed. |
| Already latest (verified 2026-12-06 via gh releases / registry digests) | Wazuh 4.14.11, Trivy 0.77.0, Cosign 3.1.6, Falco 0.45.2, falcoctl 0.14.3, Fluent Bit 5.2.1, Syft 1.57.2, Docker CLI 29.10.1, slsa-verifier 2.7.1, python:3.13-slim, node:24-trixie-slim, golang 1.26/1.27-trixie digests, gateway pip-audit clean | |

**Open gaps (still not "done")**
- `triage-cve-mitigations.py --all-agents --dry-run`: 124 advisories UNTRIAGED (wazuh 96, cosign 10, falco 8, trivy 5, syft 3, openscap 2) — no per-agent running-version source for the sidecars. Needs a code change; tracked work, not a pass. OpenClaw and Hermes: 0 pending.
- Not checked: Hermes/OpenClaw release notes, OpenSCAP version, LibreChat/searxng/voice-gateway pins, `package.json` lockfiles, GitHub Actions beyond comment drift, MCP/skills/plugins.
- Dev Colima restarted 15:40 EST to fix lost VM egress; `colima.yaml` had been overwritten to 8 CPU/12 GiB and was restored to 4/9.

## 10. CORRECTION and dev rollout, 2026-12-07
- **Section 5 / the 04:20 PASS was wrong for Hermes.** Dev (and prod, per prod's read-only check) were still running Hermes v0.23.5. The 0.23.6 pin did not build (edge-tts patch anchor file moved). The apply gate passed an image not built from the new pin. Gate fix still OPEN: assert running `hermes --version` == HERMES_VERSION.
- Hermes 0.23.5 → 0.23.6 on dev: PR #631 (open). post-deploy-check 15/15 on re-run.
- ClamAV 1.4.6 → 1.4.7 running on dev gateway and openclaw. docker-socket-proxy digest running on dev (PR #628, open). Tailscale not exercised on dev.
- Also OPEN: `asb up` ignores post-deploy-check failure (`|| true`, scripts/asb:683) and exits 0 on DEPLOY FAILED; the :8642 probe has no wait.

## 11. 2026-12-08
- PRs #631 (6d3faff37a) and #628 (85ae78ecba) merged. Gate fixes: PR #632 (open, CI green). Graph refresh to 85ae78ec: branch chore/graphify-refresh-85ae78ec.
- Dev incident: stale dev lazydocker leaked 2047 docker.sock connections (killed; 0 after). Separately, the 4 CPU / 9 GiB dev VM keeps hitting kernel OOM (clamd and OpenClaw killed; OpenClaw restarts=12, 7 OOM kills in the last hour measured ~08:00). OPEN.
- 08:28: dev VM restarted at 4 CPU / 12 GiB (owner approved). 08:34: 8/8 healthy, 0 OOM kills since boot (short window). #632 (88dfacf63a) and #633 (2846cb0d9b) merged. A new dev lazydocker was running after the restart (194 docker.sock connections) — left running.
