# Sunday Upgrade 2026-12-08 (catch-up for dev PASS 2026-12-06) — PROD (ijefferson.admin)

## 1. Summary
**BLOCKED (dev handoff pins ≠ prod versions.env: HERMES_IMAGE).** Nothing was applied. Prod stays on OpenClaw 2026.11.13 / Hermes 0.23.5. This is the third blocked run on the same handoff.

**The catch-up fires cannot clear this. Dev has to publish a new PASS from current `main`.**

The 12-06 PASS is also unreliable for Hermes: PR #631 says the 0.23.6 image never built, and dev was still running v0.23.5 while the dev report said PASS. #631 (merged today 05:34 ET) fixes the build. Its comment shows a manual dev check at v0.23.6, but no new handoff file exists.

## 2. Environment mapping
- Prod: account `ijefferson.admin`, this checkout, `docker/docker-compose.yml -p agentshroud --profile full`, deployment mode `hybrid`.
- Dev: account `agentshroud-bot`, separate Colima VM, not accessed.
- Prod checkout = origin/main 85ae78ecba.

## 3. Upgrade table
"Latest" was looked up 2026-12-08 about 06:41 ET (`discover_upstream_versions.py`, `gh api repos/<repo>/releases/latest`).

| Component | Running on prod (unchanged by this run) | Latest | Status |
|---|---|---|---|
| OpenClaw | 2026.11.13 | 2026.12.5 (npm); main pins 2026.12.3 | BLOCKED |
| Hermes | 0.23.5 | v0.23.6 (Docker Hub), pinned in main | BLOCKED |
| ClamAV (gateway) | 1.4.6 | 1.5.5; main has 1.4.7 (#627) | BLOCKED |
| Tailscale (edge funnel) | v1.104.7 | v1.106.4, merged in #628 | BLOCKED |
| docker-socket-proxy | 1f5038b54f06 | 2f1c79c16e1f per #628 | BLOCKED |
| conduit_push | 0.58.0, enabled | 0.243.4 (upstream HEAD f4196f07fc) | HELD BACK (needs reviewed pin PR) |
| Meilisearch | v1.59.0 | v1.60.0 | SKIPPED |
| github-mcp-server | floating `:latest` | v2.3.0 | NEEDS PINNING |
| Home Assistant | floating `:stable` | 2026.12.1 | NEEDS PINNING |
| Wazuh manager | 4.14.11 | 4.14.11 | ALREADY CURRENT |
| Colima | 0.10.3 | 0.10.3 | ALREADY CURRENT |
| Compose | 5.8.1 | 5.8.1 | ALREADY CURRENT |
| Docker CLI / engine | 29.10.1 / 29.5.2 | not determined (`docker/cli` has no GitHub release) | NOT CHECKED |
| LibreChat datastores / SearXNG | Mongo 8.0.38, SearXNG 2026.12.6 | not determined | NOT CHECKED |

Upstream latest for in-image tools, with the prod in-image versions not read: Trivy 0.77.0, Falco 0.45.2, Fluent Bit 5.2.1, Syft 1.57.2, Semgrep 1.188.0, OpenSCAP 1.4.6, Cosign 3.1.6.

**Inventory is incomplete:** base image digests, language lockfiles, GitHub Actions, AI model IDs and SDKs, and skills/MCP servers were not inventoried. Dependabot PRs #629 (cryptography) and #630 (idna) are open.

Meilisearch and SearXNG differ from yesterday's report (v1.53.2 → v1.59.0, 2026.9.22 → 2026.12.6). This job did not change them, and I did not find out what did.

## 3a. Per-component change report
None. This run changed no component on prod.

## 3b. Not updated this run — plan for the week
#### OpenClaw and Hermes — stay on 2026.11.13 / 0.23.5, wanted 2026.12.5 / 0.23.6
- Why: `sunday_dev_handoff_gate` rc=1, `pins differ from what dev passed: HERMES_IMAGE (dev=…bc79a80f prod=…0baca7f8)`.
- Exposure left open: advisories between these versions were not reviewed.
- Plan: on the **dev** account run `bash scripts/sunday-upgrade.sh --force --reason "re-test Hermes 0.23.6, ClamAV 1.4.7, #628 from main"`. The run must end with a PASS, a merged PR and a `dev-merge-commit` file, or prod's catch-up stays silent.
- Owner: owner action (start the dev run) · Target: Wednesday 2026-12-09. The 12-06 handoff leaves the 6-day window after Saturday 12-12.
- Tracking: #626, #631

#### ClamAV, Tailscale, docker-socket-proxy — stay on 1.4.6 / v1.104.7 / 1f5038b5
- Why: same gate. #627 and #628 are in main without a dev soak.
- Exposure left open: the CVE-2026-76xxx ClamAV parser batch named in #627. Severity and gateway coverage not assessed.
- Plan: covered by the dev re-run above.
- Owner: dev session · Target: Wednesday 2026-12-09 · Tracking: #627, #628

#### conduit_push — stays on 0.58.0, upstream 0.243.4
- Why: owner policy requires a reviewed commit SHA and a hook diff.
- Exposure left open: not assessed.
- Plan: review the diff from f56bbb963f to f4196f07fc, then open a pin PR.
- Owner: dev session · Target: Friday 2026-12-11 · Tracking: none yet

## 4. Security findings
Trivy scan of the four built prod images (`reports/sunday/2026-12-08/scan.json`), accepted-risk register applied, 0 scan failures. Counts match 12-07.

| Image | CRITICAL | HIGH |
|---|---|---|
| gateway | 0 | 131 |
| openclaw | 0 | 252 |
| hermes | 0 | 349 |
| mcp-edge | 0 | 53 |

- HIGH findings are OPEN and not triaged individually. Voice gateway, Wazuh and third-party images were not scanned.
- **CVE-2026-6653 accepted risk expires Thursday 2026-12-10.** Re-review it before then. Others expire 12-20 (five) and 12-24 (one).
- Dependabot open alerts: the query returned no rows.
- CVE triage dry run (`reports/sunday/2026-12-08/triage-dry-run.txt`): 0 partial and 0 not_mitigated among triaged entries, but **124 advisories are UNTRIAGED** (Wazuh 96, Cosign 10, Falco 8, Trivy 5, Syft 3, OpenSCAP 2). This is not full coverage.
- Wazuh manager: today's `alerts.json` is empty (0 bytes at 06:42). I did not verify that alerts are flowing, so this is not a clean result. Earlier days were not reviewed. The gateway SOC alerts were not reviewed.

## 5. Verification evidence
- `whoami` → `ijefferson.admin`. Start 06:40 ET.
- `dev-merge-commit-2026-12-06.txt` = 1031c63afe, ancestor of HEAD → `ANCESTOR_OK`.
- `check-version-pins-parity.sh` → PASS (prod side only).
- Handoff gate → rc=1 (section 3b).
- Prod `--phase preflight` → PASS (80GiB docker free). `--phase scan` → PASS. Both also bounded the build cache (free space unchanged).
- `post-deploy-check.sh --functional` → `27 checks, 27 passed, 0 failed`. No agent chat request was exercised end to end.
- Gateway `/status` → `{"status":"healthy","version":"1.7.0"}`.
- Live versions: Hermes v0.23.5, OpenClaw 2026.11.13, ClamAV 1.4.6.

## 6. Breaking changes / needs human
- **Start the dev re-run** (section 3b).
- **`main` carries untested changes.** #628 says "Do not merge to prod before" a dev soak, and it merged today. A manual `asb up` or compose up on prod could now pull Tailscale v1.106.4 and the new socket proxy.
- **Dev gate gaps:** require running `hermes --version` to equal `HERMES_VERSION` (#631 follow-up), and require the handoff's `versions` to equal the merged `docker/versions.env`.
- **Prod gate gap:** it compares `docker/versions.env` only, so Dockerfile and compose changes can ride along with a matching handoff.
- **Prod OpenClaw has 28 scheduled jobs and 0 enabled.** Confirm this is intended. The soak check cannot pass from a scheduled run while it holds.
- **Possible container leak:** about 30 `openclaw-mcp-github-*` containers are running, up 1–2 hours. Cause not investigated; nothing was removed.
- `hermes plugins show` warns `install out of sync (pnpm: not installed or outdated) — this docker-managed install must rebuild the artifact to fix`.
- Jira: no comment posted. The handoff has no ticket key, a SCRUM search returned no run ticket, and prod does not create one.

## 7. Rollback
Nothing was applied on prod, so none is needed. To back out dev's merged change: `bash scripts/sunday-rollback.sh 2026-12-06`.

## 8. Time spent
About 5 minutes. The 90-minute budget and the 08:00 window were not hit.
