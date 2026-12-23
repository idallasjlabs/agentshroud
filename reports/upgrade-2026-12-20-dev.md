# Sunday Upgrade 2026-12-20 — DEV (agentshroud-bot)

## 1. Summary line
ABORTED (voice-gateway image build fails on 4 attempts; nothing deployed; 08:00 window reached) — result: NOTHING UPGRADED ON DEV, stack restored to baseline and healthy

## 2. Environment mapping
- whoami = agentshroud-bot → DEV run. Branch `chore/upgrade-2026-12-20` (launcher-created, 14 commits ahead of main). Dev Colima VM separate from prod.

## 3. Upgrade table (from reports/sunday/2026-12-20/inventory.md)
See `reports/sunday/2026-12-20/inventory.md` — UPDATED rows committed by launcher: openclaw 2026.12.12→2026.12.16, hermes 1.0.4→1.0.7, COSIGN 3.1.6→3.1.7, SYFT 1.57.2→1.58.0, golang/node/python/docker-socket-proxy digests, Dependabot #676/#677 merged.
- CURRENT: cosign bootstrap, docker cli, falcoctl, falco, fluent-bit, slsa, trivy, tailscale.
- HELD: conduit_push 0.58.0 (upstream 0.313.0; many new hooks/tools — owner review).
- UPSTREAM_UNPUBLISHED: Wazuh 5.0.0.
- REPORT_ONLY: ClamAV (Debian forky 1.4.7 vs upstream 1.5.5), OP_CLI_MIN_VERSION, newer runtime base lines (node 26, python 3.15).

## Progress log
- 01:05 preflight/identity verified; running sunday-upgrade-apply.sh --env dev.
- 01:10 discovery: openclaw latest=2026.12.16 == pin; hermes latest=v1.0.7 == pin (npm / dockerhub, 2026-12-20). Pins already moved by launcher commits.
- 01:11 §2b triage: `triage-cve-mitigations.py --apply` is not a valid flag (CLAUDE.md/prompt drift) — ran `--all-agents --dry-run`: 150 advisories UNTRIAGED (wazuh 118, cosign 14, falco 8, trivy 5, syft 3, openscap 2) because those agents have no per-agent running-version source. Exit 1. OPEN gap, tracked in 3b/6; nothing promoted to *_mitigated.
- 01:11 sunday-upgrade-apply.sh --env dev --phase all running (log reports/sunday-apply-2026-12-20.out).
- 01:53 attempt 1 → handoff status=FAIL: apply built mcp-edge, gateway OK; refused to build hermes (14GiB free <25GiB after cache bound; 464 dangling images, known issue). Rollback ran, stack restored healthy (8 containers healthy). No state lost.
- 02:00 `docker image prune -f` reclaimed 25.84GB → 120GB free. Retrying apply once (attempt 2, log reports/sunday-apply-2026-12-20-attempt2.out).
- 03:04 attempt 2 → FAIL (handoff status=FAIL): mcp-edge, gateway, hermes, openclaw built OK; `voice-gateway` build failed at kokoro KPipeline load (`AttributeError: module 'torch.jit' has no attribute 'script'` in spacy_curated_transformers). Rollback ran, stack restored (post-deploy-check 15/15). Only voice_gateway/Dockerfile changed on branch = python:3.12-slim digest commit ff6afed5f7 → reverted it (HELD BACK) and retrying as attempt 3.
- 04:00 new session (launcher re-fire). Attempt 3 session died after builds (no apply process, handoff still FAIL from attempt 2). Started attempt 4 (log reports/sunday-apply-2026-12-20-attempt4.out); voice_gateway python:3.12-slim digest bump stays HELD BACK (kokoro/torch.jit failure).

- 04:20 attempt 4 → FAIL (handoff status=FAIL, upgraded=false). Same `voice-gateway` failure with the python:3.12-slim digest bump already reverted (HELD BACK commit d1f6fad4a0), so the digest was NOT the cause. mcp-edge, gateway, hermes, openclaw built; rollback ran; post-deploy-check 15/15 on restored stack.
- 08:00 window reached (>07:30): no new change started. Prod cutover not started (dev handoff is FAIL; prod gate would exit 15).

## 3a. Per-component change report
No component changed version on the running dev stack. Pin edits exist on the branch only (OpenClaw 2026.12.12→2026.12.16, Hermes 1.0.4→1.0.7, cosign 3.1.6→3.1.7, syft 1.57.2→1.58.0, base-image digests, Dependabot urllib3/pyyaml). Release notes were not read this run, so per-component notes are not filled in: no upstream notes were read for these versions.

## 3b. Not updated this run — plan for the week
#### Whole upgrade set (everything above) — stays on baseline, wanted branch pins
- Why: `docker compose build voice-gateway` fails at Dockerfile step "from kokoro import KPipeline ..." — `AttributeError: module 'torch.jit' has no attribute 'script'` raised from `curated_transformers/models/output.py:9` (via spacy_curated_transformers). Evidence: reports/sunday-apply-2026-12-20-attempt4.out lines ~2749-2831 (also attempt 2). `voice_gateway/Dockerfile` step 9 installs `torch` unpinned from download.pytorch.org/whl/cpu, so a newer torch wheel drifted; `voice_gateway/requirements.txt` has no torch pin (grep returned nothing). Because apply is all-or-nothing on build, this one failure rolled back OpenClaw/Hermes/gateway/mcp-edge builds that had succeeded.
- Exposure left open: dev still runs OpenClaw 2026.12.12 and Hermes baseline; advisories fixed in the newer pins are not closed on dev. Scan before: 0 CRITICAL across 4 images scanned (scan-before.json). AgentShroud-side arm: `triage-cve-mitigations.py --all-agents --dry-run` shows 150 advisories UNTRIAGED (wazuh 118, cosign 14, falco 8, trivy 5, syft 3, openscap 2) — Coverage not determined; nothing promoted to *_mitigated.
- Plan: (1) pin torch (and torchaudio if used) to the last version that imports with curated_transformers/spacy_curated_transformers, or drop/upgrade spacy_curated_transformers + curated_transformers to a torch-compatible release; verify with `docker build` of voice_gateway only; (2) then re-run `scripts/sunday-upgrade-apply.sh --env dev` with `--force --reason "voice-gateway torch pin fix"`; (3) consider letting apply build per-service so one failing service does not block the others (judgement/PR, not done now).
- Owner: dev session · Target: Monday 2026-12-21
- Tracking: branch chore/upgrade-2026-12-20 (not pushed/PR'd; no PR opened because dev verification never passed). Jira: not created (see section 6).

#### python:3.12-slim digest 5b5fe805d367 → d348349087e7 (voice_gateway) — HELD BACK
- Why: originally suspected for the kokoro failure; reverted at d1f6fad4a0. Attempt 4 shows the failure persists without it, so the digest is likely innocent. Plan: re-apply after the torch fix. Owner: dev session · Target: Monday.

#### conduit_push 0.58.0 → 0.313.0 — HELD (policy 2026-10-22: new hooks/tools need owner review). Owner action.
#### Wazuh 5.0.0 — UPSTREAM_UNPUBLISHED. ClamAV Debian 1.4.7 vs upstream 1.5.5 — REPORT_ONLY; no build/install plan this run.

## 4. Security findings
- Baseline scan: 0 CRITICAL, 4 images scanned, 0 scans failed (scan-before.json). No post-upgrade scan (nothing deployed). Findings fixed by newer pins: not verified, status OPEN-on-dev.
- Wazuh/SOC alert review: not performed this run.

## 5. Verification evidence
- Restored stack: 8 containers healthy (docker ps, 08:00); gateway /status 200; Hermes :8642 200; dashboard :9119 302; post-deploy-check 15/15 at 04:20.
- `openclaw --version` in agentshroud-dev-openclaw = 2026.12.12 vs pin 2026.12.16 → NOT upgraded.
- check-soak-status.sh, sandbox spawn, LibreChat, gateway block test: not run (no upgraded stack to verify).
- Handoff /Users/Shared/agentshroud-sunday/dev-result-2026-12-20.json: status=FAIL, upgraded=false, latest_openclaw_seen=2026.12.16.

## 6. Breaking changes / needs human
- voice-gateway torch/curated_transformers incompatibility (above) — code fix needed, no security loosening required.
- conduit_push 0.313.0 hooks review.
- triage-cve-mitigations.py: `--apply` flag in CLAUDE.md/prompt no longer exists; 150 advisories untriaged because non-agent components lack a running-version source. Needs tooling work.
- Jira: no run ticket created and no phase comments posted this run (not done; the Atlassian tools were not used). The ticket SCRUM-nnn follow-up is missing.
- Prod: BLOCKED-awaiting-dev (handoff FAIL; no merge, no PR).

## 7. Rollback instructions
Nothing deployed on dev; stack already at baseline. If needed: `bash reports/sunday/2026-12-20/rollback.sh`

## 8. Time spent
01:03 → 08:00 ET across several sessions (4 apply attempts, ~19 min each build + rollback). The 90-minute budget was exceeded; the hard 08:00 window was reached.

- 11:00 ET final re-launch (clock window 08:00 applies, past cutoff): no new change started. Verified `docker ps`: 8 dev containers healthy (up 7h). Handoff dev-result-2026-12-20.json re-read: status=FAIL, upgraded=false, latest_openclaw_seen=2026.12.16. Prod stays BLOCKED-awaiting-dev. Outstanding for next retryable run: voice-gateway kokoro/torch.jit build failure (code fix in voice_gateway deps, no security loosening needed), 3a release notes unread, Jira ticket not created.

- 14:00 ET re-launch (clock window 08:00 applies, past 07:30 cutoff): no new change started. Re-read at 14:00: `docker ps` = 8 dev containers healthy (up 10h); `openclaw --version` = 2026.12.12 vs pin 2026.12.16 (NOT upgraded); dev-result-2026-12-20.json status=FAIL, upgraded=false. Prod stays BLOCKED-awaiting-dev. Next retryable run must first fix the voice_gateway torch pin (see 3b).
