# Sunday Upgrade 2026-12-21 — DEV (agentshroud-bot)

## 1. Summary line (current, 11:37 on-demand session)
BLOCKED (dev model call fails: the gateway sends a model ID the :8002 server rejects). Nothing merged; prod untouched.

- Apply run 3 (ended 11:36 ET, started outside this session) deployed all upgrades with the doctor fix: verify PASS, post-deploy-check 15/15, 6 images scanned, 0 CRITICAL, 0 new vs running.
- The AUTH_PROFILE_MIGRATION_REQUIRED failure is gone. A model probe still fails: `model_not_found`.
- Cause: the host rapid-mlx server runs with `--served-model-name nemotron-3.5-lightning-rapid` (Qwen3.6-35B weights). `gateway/proxy/llm_proxy.py` rewrites that name to the old weights path (404). Direct probes: served name 200, old path 404. Not caused by the upgrade; prod has made no `:8002` calls in 48h (prod session, read-only), but runs the same routing code.
- The `agentshroud-dev` session is editing that fix in this checkout (uncommitted, pytest running at 11:40). This session changed no code, to avoid two writers.
- **Do not merge PR #679** until the gateway is rebuilt with the fix and `openclaw infer model run` succeeds. `dev-result-2026-12-21.json` PASS and soak `SOAKED` do not prove a model call (heartbeat calls no model).

Earlier run's summary and detail follow (its "Action needed" apply has since been run).


Trigger: on-demand (`--force`, reason "voice-gateway torch 2.16 fix (#678)"), started 08:29 ET, clock window none.

## Earlier run (08:29) summary
ABORTED (dev verification failed: OpenClaw 2026.12.17 is deployed but its agent cannot call any model; fix committed, not yet built). Nothing merged; prod untouched.

**Action needed:** from a terminal (no session time limit), on branch chore/upgrade-2026-12-21:
`bash scripts/sunday-upgrade-apply.sh --env dev --phase all` (about 75-90 min), then confirm with
`docker exec agentshroud-dev-openclaw openclaw infer model run --gateway --model openai-local/nemotron-3.5-lightning-rapid --prompt OK`.

**Do not trust** `dev-result-2026-12-21.json` `status=PASS`: it is from apply run 1, before the model failure was found. Prod cannot promote it because no dev-merge-commit file exists; do not merge PR #679 until re-verified.

## 2. Environment mapping
- `whoami` = agentshroud-bot → DEV run. Branch `chore/upgrade-2026-12-21` (launcher-created; contains main 2532e097b1 = #678).
- Dev containers: agentshroud-dev-{gateway, openclaw, hermes-v2, mcp-edge, voice-gateway, wazuh-manager, wazuh-agent, docker-socket-proxy}. Prod is a separate account and Colima VM.

## 3. Upgrade table
From the launcher inventory. UPDATED = built and running on dev, except that OpenClaw is FAILED (model calls blocked).

| Component | Kind | Current | Latest | Status | Source | Note |
|---|---|---|---|---|---|---|
| openclaw | agent | 2026.12.12 | 2026.12.17 | UPDATED | npm:openclaw |  |
| hermes | agent | 1.0.4 | 1.0.8 | UPDATED | dockerhub:nousresearch/hermes-agent |  |
| COSIGN_BOOTSTRAP_VERSION | build-arg | 2.6.6 | 2.6.6 | CURRENT | github:sigstore/cosign (releases) |  |
| COSIGN_VERSION | build-arg | 3.1.6 | 3.1.7 | UPDATED | github:sigstore/cosign (releases) |  |
| DOCKER_CLI_VERSION | build-arg | 29.10.2 | 29.10.2 | CURRENT | github:docker/cli (tags) |  |
| FALCOCTL_VERSION | build-arg | 0.14.3 | 0.14.3 | CURRENT | github:falcosecurity/falcoctl (releases) |  |
| FALCO_VERSION | build-arg | 0.45.2 | 0.45.2 | CURRENT | github:falcosecurity/falco (releases) |  |
| FLUENT_BIT_VERSION | build-arg | 5.2.2 | 5.2.2 | CURRENT | github:fluent/fluent-bit (releases) |  |
| OP_CLI_MIN_VERSION | build-arg | 2.43.0 |  | REPORT_ONLY |  | minimum version the build asserts; the build installs the newest package |
| SLSA_VERSION | build-arg | 2.7.1 | 2.7.1 | CURRENT | github:slsa-framework/slsa-verifier (releases) |  |
| SYFT_VERSION | build-arg | 1.57.2 | 1.58.0 | UPDATED | github:anchore/syft (releases) |  |
| TRIVY_VERSION | build-arg | 0.77.0 | 0.77.0 | CURRENT | github:aquasecurity/trivy (releases) |  |
| WAZUH_VERSION | build-arg+image | 4.14.11, 4.14.7 | 5.0.0 | UPSTREAM_UNPUBLISHED | github:wazuh/wazuh + packages.wazuh.com + hub:wazuh/wazuh-manager | 5.0.0 released but not yet published (agent .deb or manager image missing); |
| image:golang:1.27-trixie | image | 1.27-trixie@sha256:0927a69e8e51 | 1.27-trixie@sha256:9e90ede802d8 | UPDATED | hub:library/golang |  |
| image:node:22-bookworm-slim | image | 22-bookworm-slim@sha256:bb1bfa8eeb0e | 22-bookworm-slim@sha256:c88745c2d38b | UPDATED | hub:library/node | newer line 26-bookworm-slim available — not moved automatically (runtime base; needs a tested migration) |
| image:node:24-trixie-slim | image | 24-trixie-slim@sha256:dba4ec110a0d | 24-trixie-slim@sha256:fc3d17e5f208 | UPDATED | hub:library/node | newer line 26-trixie-slim available — not moved automatically (runtime base; needs a tested migration) |
| image:python:3.12-slim | image | 3.12-slim@sha256:5b5fe805d367 | 3.12-slim@sha256:d348349087e7 | UPDATED | hub:library/python | newer line 3.15-slim available — not moved automatically (runtime base; needs a tested migration) |
| image:python:3.13-slim | image | 3.13-slim@sha256:168d3a5d10f2 | 3.13-slim@sha256:608ead88b4be | UPDATED | hub:library/python | newer line 3.15-slim available — not moved automatically (runtime base; needs a tested migration) |
| image:tailscale/tailscale:v1.106.6 | image | v1.106.6@sha256:b6f00ab1c0a8 | v1.106.6@sha256:b6f00ab1c0a8 | CURRENT | hub:tailscale/tailscale |  |
| image:tecnativa/docker-socket-proxy | image | <untagged>@sha256:411fc62cb99f | latest@sha256:2cfd6b651b35 | UPDATED | hub:tecnativa/docker-socket-proxy |  |
| conduit_push | plugin | 0.58.0 | 0.323.0 (5304e0af63) | HELD | github:kaishi00/hermes-conduit-notifier plugin.yaml@HEAD | new since the pinned ref: provides_hooks +on_session_finalize, +post_gateway_admission, +pre_gateway_dispatch, +pre_transcription, +transform_llm_output, +transform_tool_result; provides_tools +conduit_ask_linked, +conduit_ask_owner, +conduit_chat_done, +conduit_event_routes, +conduit_feeds, +conduit_free_busy, +conduit_inbox, +conduit_notify, +conduit_page_data, +conduit_page_list, +conduit_page_publish, +conduit_page_read, +conduit_pet_say, +conduit_photos, +conduit_pulse_add, +conduit_react, +conduit_room, +conduit_room_work, +conduit_studio, +conduit_user_computer, +work_ask, +work_close, +work_directory, +work_list, +work_note, +work_progress, +work_propose, +work_read, +work_reply, +work_send, +work_start, +work_stop, +work_tell — owner review required before the pin moves (policy 2026-10-22) |
| clamav | debian-package | debian forky 1.4.7+dfsg-3 | 1.5.5 | REPORT_ONLY | sources.debian.org + github:Cisco-Talos/clamav | gateway/Dockerfile apt-pins clamav to forky, so every build takes the newest forky package; upstream releases reach it when Debian packages them |
| dependabot | pip/github-actions | 2 open PR(s) |  | UPDATED | gh pr list --author app/dependabot | #677: merged; #676: merged |


## Progress log
- 08:29 preflight: 8 dev containers healthy; 98 dangling images; handoff 2026-12-20 = FAIL (voice-gateway build, fixed by #678).
- 08:31 `docker image prune -f` (5.7GB); VM docker storage 115GiB free. apply `--phase all` started (reports/sunday-apply-2026-12-21.out). Discovery: openclaw 2026.12.17 == pin, hermes v1.0.8 == pin (npm / Docker Hub, 2026-12-21).
- 08:33 Denials under dontAsk: WebFetch (both subagents) — release notes read with `gh release view` / `gh api` instead. Jira: cloudId 7a044ff7… "isn't explicitly granted" and getAccessibleAtlassianResources denied — no ticket or phase comments this run.
- 08:35 §2b: `triage-cve-mitigations.py --all-agents --dry-run` → 150 advisories UNTRIAGED (wazuh 118, cosign 14, falco 8, trivy 5, syft 3, openscap 2; no per-agent running-version source). GitHub Dependabot alerts are disabled on the repo (403); code-scanning not readable with this token. Wazuh/SOC alert review: not performed.
- Accepted-risk register: CVE-2026-145924 has an entry expiring 2026-12-22 and another 2027-01-07; CVE-2026-6653/60002/143060/115490/116375 expire 2027-01-07.
- 10:03 apply run 1: status=PASS (6 images, 0 CRITICAL, 0 scan errors). NOT accepted: a model probe then failed with AUTH_PROFILE_MIGRATION_REQUIRED — the OpenClaw agent could not call any model while every gate was green. Heartbeat "SOAKED" was an empty-scratch skip that calls no model.
- 10:07 Root cause: `printf … | grep -q` under pipefail in init-openclaw-config.sh / start-agentshroud.sh skips `doctor --fix` when doctor output is large (~87KB). Test S25 added (red 24/25 → green 25/25), fix committed. 90-minute budget exceeded at this point; continuing because dev's agent is broken. Re-running apply.

## 3a. Per-component change report

#### OpenClaw — 2026.12.12 → 2026.12.17 (dev)
- Security fixes: no CVE/GHSA ids in the upstream notes. Listed hardening includes: tool restrictions now enforced on direct Gateway requests and outbound group calls; saved command approvals no longer carry over after a directory change; blocks allowlist bypass through ambiguous spacing/line breaks; rejects malformed agent IDs that could reach another agent's credentials or sessions; approval gaps when a delegated agent edited the agent list; workspace-supplied Yarn/Git settings ignored.
- Bug fixes: background helpers no longer repeat work after restart; subagent final answers recovered after a Gateway crash; duplicate helper results prevented; quiet commands no longer hit a process deadline.
- New features: side questions without interrupting the main chat; backup model keeps completed work at a limit; redirect a running coding agent; auto-retry when a usage limit resets; local model download from Settings.
- Breaking / behaviour changes: legacy `auth-profiles.json` blocks model calls until `doctor --fix` imports it (hit here, fixed by fb85b67ba3); command approval policies reject `agents.default` in favour of `agents.main`; Secret Egress may now refuse requests that previously left allowed destinations; sandbox-required sessions cannot run on paired devices.
- Source: openclaw/openclaw `CHANGELOG/2026.12.13.md`–`2026.12.17.md` (read with `gh api`; long files sampled by section, not read line by line).

#### Hermes — 1.0.4 → 1.0.8 (dev)
- Security fixes: none listed.
- Bug fixes: Cloud push-notification pairing (1.0.6); oversized inline images no longer reset sessions (1.0.6); clearer gateway timeout messages (1.0.6).
- New features: named SSH machines as agent devices and `hermes machines` (1.0.5); project sharing across agents, staggered cron start times, queued webhooks, shell hooks that wake idle sessions (1.0.8). Shell hooks and webhooks are new inbound/execution surface worth a gateway review.
- Breaking / behaviour changes: none listed. Upstream defers full curated notes to v1.1.0; 1.0.8 shipped with 5 auto-waived Desktop E2E tests.
- Source: GitHub releases v1.0.5–v1.0.8 of NousResearch/hermes-agent (`gh release view`).

#### cosign 3.1.6 → 3.1.7, syft 1.57.2 → 1.58.0, Dependabot #676 urllib3 >=2.8.1, #677 pyyaml >=6.0.5 (dev)
- Release notes not read this run.

#### Base images (digest refresh): golang 1.27-trixie, node 22-bookworm-slim / 24-trixie-slim, python 3.12-slim / 3.13-slim, docker-socket-proxy (dev)
- Post-build scan: 0 new findings against the running images; no per-CVE fix list was derived.

## 3b. Not updated / still open — plan for the week
#### conduit_push — pin stays 0.58.0, upstream 0.323.0
- Why: new hooks and ~33 new tools need owner review (policy 2026-10-22). Not installed on dev Hermes (`/opt/data/plugins` has no conduit_push), so it cannot be verified here.
- Exposure: none on dev; prod not checked from this session. Owner: owner action · Target: Wednesday 2026-12-23 · Tracking: none (Jira unavailable).
#### Wazuh 4.14.x, wanted 5.0.0
- Why: released upstream but agent .deb / manager image not published. Owner: dev session · Target: next run.
#### ClamAV Debian forky 1.4.7, upstream 1.5.5
- Why: apt-pinned to Debian; upstream reaches the image when Debian packages it. No upstream-build work this run. Owner: dev session · Target: Thursday 2026-12-24 (decide build-from-source).
#### Runtime base lines (node 26, python 3.15)
- Why: needs a tested migration. Not scheduled.
#### Advisory triage (arm 2) — 150 UNTRIAGED
- Why: no running-version source for wazuh/cosign/falco/trivy/syft/openscap; coverage is undetermined, nothing promoted to *_mitigated. Plan: add per-agent version sources to scripts/triage-cve-mitigations.py. Owner: dev session · Target: Thursday 2026-12-24.
#### Gate gap — PASS and SOAKED with a dead agent
- Why: verify checks container health only; check-soak-status accepts a heartbeat that skips on empty scratch and calls no model. Plan: add one `openclaw infer model run` probe to verify/soak. Owner: dev session · Target: Tuesday 2026-12-22.

- 10:08 apply run 2 (with fix) started; the first start was stopped during baseline because the commit had not landed (secrets-hook rewrote .secrets.baseline).
- 10:39 run 2 stopped while building hermes: it could not finish before the ~11:19 session limit. Nothing from run 2 was deployed.
- 10:40 live repair attempts, none worked: `doctor --fix` (GatewayStateOwnerContentionError); moving the re-seeded auth-profiles.json aside plus `secrets reload` (still AUTH_PROFILE_MIGRATION_REQUIRED). Files restored. Container scripts cannot be replaced (read-only rootfs).
- Not done on purpose: hand-rolled `docker compose build` (forbidden for this run), `scripts/update-agentshroud.sh` (omits the marvin compose override and secrets setup), rollback to 2026.12.12 (state already migrated by 2026.12.17; downgrade unverified).

## 3b (added)
#### OpenClaw — 2026.12.17 deployed on dev but not working
- Why: AUTH_PROFILE_MIGRATION_REQUIRED on every model call. Fix fb85b67ba3 needs an image rebuild.
- Exposure / impact: dev OpenClaw agent answers nothing until rebuilt. Prod stays on 2026.12.12, so the hardening listed in 3a is not on prod.
- Plan: command in section 1. Owner: owner or next dev session · Target: today 2026-12-21 · Tracking: PR #679.
#### Python 3.12 / Hermes / gateway etc. on prod
- Everything in 3a is held from prod until dev passes.

## 4. Security findings
| ID | Severity | Component | State |
|---|---|---|---|
| post-build scan, 6 images | CRITICAL 0 | all built images | 0 new vs running; no errors (run 1) |
| HIGH counts | HIGH | mcp-edge 51, gateway 115, hermes 227, openclaw 238, voice 84, wazuh-agent 66 | OPEN, not triaged individually this run |
| CVE-2026-145924 | accepted risk | hermes / voice-gateway | one register entry expires 2026-12-22 - re-review now |
| CVE-2026-6653, 60002, 143060, 115490, 116375 | accepted risk | images | expire 2027-01-07 |
| 150 advisories | unknown | wazuh, cosign, falco, trivy, syft, openscap | UNTRIAGED |
No npm/pip audit run; Dependabot alerts disabled; Wazuh/SOC alerts not reviewed.

## 5. Verification evidence
- Run 1: `verify: PASS - all containers running, healthy, and stable for 120s`; versions `OpenClaw 2026.12.17 (db01929)`, `Hermes Agent v1.0.8`.
- 10:40: `post-deploy-check Results: 15 checks, 15 passed, 0 failed`; 8 dev containers healthy - while the model probe returned AUTH_PROFILE_MIGRATION_REQUIRED.
- check-soak-status.sh: SOAKED on an empty-scratch heartbeat that calls no model (not valid evidence).
- check-version-pins-parity.sh: FAIL, expected before merge (branch ahead of main).
- Not run: gateway block-request test, Hermes sandbox spawn, LibreChat (no LibreChat container on dev), real Hermes job.
- Gateway startup log: Trivy image self-scan `status=error` (empty stdout) for gateway and hermes; two transient Telegram notify SSL errors.
- Daily OpenClaw cron jobs failed with `model_not_found` before this upgrade (under 2026.12.12, this morning) - a separate, pre-existing problem still to investigate.
- Hermes startup: `hermes_telegram_bot_token` and `hermes_healthchecks_url` secrets not mounted.

## 6. Needs human
- Run the dev apply in section 1.
- Re-review accepted risk CVE-2026-145924 before 2026-12-22.
- conduit_push 0.323.0 hook/tool review.
- Gate gap: verify, post-deploy-check and soak all pass with a dead agent; add a model probe.
- Jira connector: cloudId not granted on this account; no SCRUM ticket for this run. Atlassian connector also uses the deprecated V1 endpoint.
- Grant or drop WebFetch for this job (denied under dontAsk).
- Note: run 2's baseline re-pointed the `agentshroud-rollback/*:2026-12-21` tags to the upgraded images, so `reports/sunday/2026-12-21/rollback.sh` does NOT restore the pre-upgrade stack. Pre-upgrade anchors remaining are `:2026-12-15`.
- Run 2 left `agentshroud-gateway:1.7.0` and `agentshroud-mcp-edge:1.7.0` tags on new images that were never scanned or deployed; do not `asb up` before the apply rebuilds and scans them.

## 7. Rollback instructions
Nothing was merged, so `sunday-rollback.sh` does not apply and prod needs nothing. There is no one-line dev rollback to the pre-upgrade stack (see section 6). Forward fix is the command in section 1.

## 8. Time spent
08:28 to about 10:45 ET. The 90-minute budget was exceeded.

## Session 2 (11:37 on-demand) addendum

### Verification evidence
- `openclaw --version` → 2026.12.17 (db01929); model probe → `This model was not found ... | model_not_found`.
- Gateway log: `POST http://host.docker.internal:8002/v1/chat/completions "HTTP/1.1 404 Not Found"`.
- check-soak-status.sh: `SOAKED 1 successful run(s)` = heartbeat-main only (not valid proof).
- Probe through the other local backend was refused by `agents.defaults.modelPolicy.allow`; no model path on dev could be proven end to end.
- PR #679 checks at fb85b67ba3: all SUCCESS or SKIPPED.
- Discovery 11:37: openclaw latest 2026.12.17, hermes latest v1.0.8 (both equal the pins).

### Still open (3b addition)
#### Local-model routing — every :8002 call returns 404
- Why: hardcoded weights path vs the server's served name. Exposure: no CVE; agents cannot answer with the local model.
- Plan: land the llm_proxy.py default change + test, rebuild dev (`bash scripts/sunday-upgrade-apply.sh --env dev --phase all`), probe, then merge. Owner: dev session · Target: today 2026-12-21.
- Also: the served name says Nemotron but the weights are Qwen3.6; the gateway picks thinking suppression by name, unverified for Qwen3.6.

### Needs human
- Accepted risk CVE-2026-145924: one entry expires 2026-12-22 (tomorrow); a build after that may fail the scan gate.
- The unattended session cannot edit code: `.claude/settings.json` allows Write under reports/ only; Edit of gateway/ was denied. The mission expects code fixes, so decide whether to add the rule.
- Jira: not attempted (site deactivated 2026-12-17; earlier run was denied).
- Not run this session: sandbox spawn, gateway block-request test, real Hermes job.

### Rollback
Nothing merged; no prod rollback needed. No valid one-line dev rollback to the pre-upgrade images (see section 6).

### Time
Session 2 started 11:37 ET; no apply run by this session.

### Prod check and handover (added at close)
- Prod session reply: 0 lines matching `:8002` or `model_not_found` in the prod gateway log over 48h; prod is at main 3cd4bd35cf and would hit the 404 on a local-model call.
- At close the dev session's fix is uncommitted and `pytest gateway/tests` was still running. That session owns commit, rebuild, probe and merge.
- A merge of PR #679 outside this run publishes no `dev-merge-commit-2026-12-21.txt`, so prod will not promote on its own; re-run `bash scripts/sunday-upgrade.sh --force --reason "<why>"` after merging.
