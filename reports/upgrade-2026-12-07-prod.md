# Sunday Upgrade 2026-12-07 (catch-up for dev PASS 2026-12-06) — PROD (ijefferson.admin)

## 1. Summary
**BLOCKED (dev handoff pins ≠ prod versions.env: HERMES_IMAGE).** Nothing was applied. Prod stays on OpenClaw 2026.11.13 / Hermes 0.23.5.

**Daily catch-up fires cannot clear this.** Dev must publish a new PASS from current `main`.

Why the pins differ:
- `dev-result-2026-12-06.json` was written 03:35 ET with `HERMES_IMAGE=…bc79a80f` (the 0.23.5 image) and `HERMES_VERSION=0.23.6`.
- Commit e9c0f47b9d, 03:36 ET: "pin said 0.23.6 but image was still 0.23.5". It moved the digest to `…0baca7f8` after the PASS was written.
- PR #626 merged at 04:12 ET with the new digest. The handoff holds no PASS for that digest.

## 2. Environment mapping
- Prod: account `ijefferson.admin`, this checkout, `docker/docker-compose.yml -p agentshroud --profile full`.
- Dev: account `agentshroud-bot`, separate Colima VM, not accessed.
- Prod checkout = origin/main f9b0222f80.

## 3. Upgrade table
"Latest" was looked up 2026-12-07 about 06:45 ET.

| Component | Running on prod | Latest / pinned | Status |
|---|---|---|---|
| OpenClaw | 2026.11.13 | pin 2026.12.3; latest 2026.12.4 (npm, released after dev's run) | BLOCKED |
| Hermes | 0.23.5 | pin and latest 0.23.6 (Docker Hub) | BLOCKED |
| ClamAV (gateway) | 1.4.6 | main has 1.4.7 (#627); upstream 1.5.5 | BLOCKED |
| conduit_push | 0.58.0, enabled | pin 0.58.0 | ALREADY AT PIN (upstream head not checked) |
| Tailscale (edge funnel) | v1.104.7 | v1.106.4 (gh) | HELD: PR #628 open, no dev rollout |
| docker-socket-proxy | digest 1f5038b5 | 2f1c79c1 per #628 | HELD: same PR |
| Meilisearch | v1.53.2 | v1.60.0 (gh, released today) | SKIPPED |
| Colima | 0.10.3 | 0.10.3 (gh) | ALREADY CURRENT |
| Compose | 5.8.1 | 5.8.1 (gh) | ALREADY CURRENT |
| Docker CLI / engine | 29.10.1 / 29.5.2 | latest not looked up | NOT CHECKED |
| Wazuh manager | 4.14.11 | 4.14.11 (gh) | ALREADY CURRENT |
| LibreChat app | no container exists on prod (Mongo and Meilisearch only) | tag v0.8.9 | NOT CHECKED |
| MongoDB, SearXNG | 8.0.38, 2026.9.22 | latest not determined | NOT CHECKED |
| github-mcp-server, Home Assistant | floating `latest` / `stable` tags | unpinned | NEEDS PINNING |

Latest upstream for in-image tools: Trivy 0.77.0, Falco 0.45.2, Fluent Bit 5.2.1, Syft 1.57.2, Semgrep 1.188.0, OpenSCAP 1.4.6. Their versions inside the prod images were not read. PR #628 reports most of the pins as current on 12-06. For Cosign, `gh release list` returned v2.6.6 (newest by date); #628 states 3.1.6, which I did not re-check.

**Inventory is incomplete:** base image digests, language lockfiles, GitHub Actions, AI model IDs and SDKs, and skills/MCP/plugins were not inventoried in this run.

## 3a. Per-component change report
None. Nothing changed on prod.

## 3b. Not updated this run — plan for the week
#### OpenClaw and Hermes — stay on 2026.11.13 / 0.23.5, wanted 2026.12.3 / 0.23.6
- Why: handoff digest mismatch (section 1). Gate output: `pins differ from what dev passed: HERMES_IMAGE … refusing`, rc=1.
- Exposure left open: upstream advisories between these versions were not reviewed. Gateway coverage not assessed.
- Plan: on the dev account, run `bash scripts/sunday-upgrade.sh --force --reason "re-test Hermes 0baca7f8 and ClamAV 1.4.7 from main"`. Prod's next catch-up fire then promotes.
- Owner: dev session · Target: Tuesday 2026-12-08. The 12-06 handoff ages out of the 6-day window after Saturday 12-12.
- Tracking: PR #626

#### ClamAV — stays on 1.4.6, wanted 1.4.7
- Why: #627 merged 2026-12-06 evening at the owner's request, with "Dev rollout/soak NOT yet done". Prod is blocked as above.
- Exposure left open: the CVE-2026-76xxx parser batch (XAR/OLE2/UPX/CHM/InstallShield) named in #627. Severity and gateway coverage not assessed.
- Plan: same dev re-run, which must be from f9b0222f80 or later.
- Owner: dev session · Target: Tuesday 2026-12-08 · Tracking: PR #627

#### Tailscale and docker-socket-proxy
- Why: PR #628 open and not rolled out on dev. Exposure: not assessed.
- Plan: include in the dev re-run, then merge. Owner: dev session · Target: Wednesday 2026-12-09

## 4. Security findings
Read-only Trivy scan of the running images (`reports/sunday/2026-12-07/scan.json`), with the accepted-risk register applied, 0 scan failures:

| Image | CRITICAL | HIGH |
|---|---|---|
| gateway | 0 | 131 |
| openclaw | 0 | 252 |
| hermes | 0 | 349 |
| mcp-edge | 0 | 53 |

- HIGH findings are OPEN and were not triaged individually. Sidecar and third-party images were not scanned.
- **CVE-2026-6653 (libxml2) accepted risk expires 2026-12-10.** Re-review it before then.
- Further accepted-risk expiries: five on 12-20, one on 12-24.
- Dependabot: the open-alerts query returned no rows.
- Not done: `triage-cve-mitigations.py` (its `--apply` would dirty the live checkout), Wazuh/SOC alert review.

## 5. Verification evidence
- `whoami`: `ijefferson.admin`. Start 06:40 ET.
- `dev-merge-commit-2026-12-06.txt` = 1031c63afe, `merge-base --is-ancestor` → ANCESTOR_OK.
- `check-version-pins-parity.sh` → PASS (prod side only).
- `sunday_dev_handoff_gate` → rc=1.
- Prod preflight → PASS (81GiB docker free). Scan phase → PASS. Both also bounded the build cache (free space unchanged).
- Gateway `/status` → `{"status":"healthy","version":"1.7.0"}`. Gateway, Hermes, OpenClaw, mcp-edge, voice, socket proxy, funnel and Wazuh containers report healthy.
- No end-to-end agent request was exercised.

## 6. Breaking changes / needs human
- **Run the dev re-test** (section 3b).
- **Dev merge gate gap:** #626 merged a Hermes digest committed after the PASS it cited. The dev merge step should require the handoff's `versions` to equal the PR head's `docker/versions.env`.
- **Related gap:** the prod gate compares `docker/versions.env` only. A Dockerfile change such as #627 does not trip it, so an untested image change can ride along with a matching handoff.
- **Prod OpenClaw has 28 scheduled jobs and 0 enabled** (last updated 2026-12-01 16:49–16:50). `check-soak-status.sh` → `NOT_SOAKED 0/1`, and no scheduled job can satisfy it. Confirm the disable was intended.
- Containers show a restart about 2026-12-06 10:39 ET, after yesterday's blocked run. Cause not investigated.
- Several `openclaw-mcp-github-*` containers are running at once, some for 10 hours. Possible leak, not investigated.
- Jira: no comment posted. The dev handoff carries no ticket key and a SCRUM search for "Sunday Upgrade" returned no issues.

## 7. Rollback
Nothing was applied on prod, so none is needed. To back out dev's merged change: `bash scripts/sunday-rollback.sh 2026-12-06`.

## 8. Time spent
About 10 minutes. The 90-minute budget and the 08:00 window were not hit.
