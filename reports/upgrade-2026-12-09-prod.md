# Sunday Upgrade 2026-12-09 (catch-up for dev PASS 2026-12-06) — PROD (ijefferson.admin)

## 1. Summary
**BLOCKED (dev handoff pin ≠ prod versions.env: HERMES_IMAGE).** Nothing was applied to prod. This is the fourth blocked run on the same handoff (12-06, 12-07, 12-08, 12-09).

| Key | dev-result-2026-12-06.json | prod `docker/versions.env` (= origin/main 2846cb0d9b5) |
|---|---|---|
| HERMES_IMAGE | `sha256:bc79a80fc9cb…06854` | `sha256:0baca7f8fc79…fa579b` |
| AGENTSHROUD_VERSION, OPENCLAW_VERSION (2026.12.3), HERMES_VERSION (0.23.6), CONDUIT_PUSH_* | equal | equal |

Promoting would ship a Hermes digest dev never tested, which the handoff contract forbids. Catch-up fires cannot fix this: **dev must publish a new PASS from current `main`** (which has the post-#631 Hermes digest). No new `dev-result-*.json` exists after 12-06.

## 2. Environment mapping
- Prod: account `ijefferson.admin`, this checkout, compose `docker/docker-compose.yml -p agentshroud --profile full`.
- Dev: account `agentshroud-bot`, separate Colima VM, not accessed.
- Checkout: branch main, HEAD = origin/main = 2846cb0d9b5 (fetched this run).

## 3. Upgrade table
Discovery run 2026-12-09 ~06:45 ET (`python3 scripts/discover_upstream_versions.py`).

| Component | Prod running | Latest | Status |
|---|---|---|---|
| OpenClaw | 2026.11.13 (per 12-08 report; not re-read) | 2026.12.6 (npm); main pins 2026.12.3 | BLOCKED-awaiting-dev |
| Hermes | 0.23.5 (per 12-08 report) | v1.0.0 (Docker Hub, major); main pins 0.23.6 | BLOCKED-awaiting-dev; v1.0.0 major bump needs dev attempt |
| Everything else (ClamAV, Tailscale, socket-proxy, Trivy, Falco, Fluent Bit, Wazuh, etc.) | unchanged | not re-inventoried this run | NOT CHECKED — see 12-08 report for last inventory |

All containers on `docker ps` are up/healthy (gateway, hermes-v2, openclaw, wazuh-agent/manager, voice-gateway, mcp-edge, socket-proxy, edge-funnel).

## 3a. Per-component change report
None — nothing changed.

## 3b. Not updated this run
#### All components — stay on current prod, wanted dev-passed set
- Why: handoff gate pin mismatch on HERMES_IMAGE (above).
- Exposure left open: whatever CVEs the current OpenClaw 2026.11.13 / Hermes 0.23.5 carry; not re-scanned this run.
- Plan: dev run publishes a fresh PASS from main (including Hermes v1.0.0 attempt or HELD BACK record, OpenClaw 2026.12.6); prod catch-up then promotes.
- Owner: dev session · Target: next dev fire (Thu 2026-12-10 by 01:00 ET) · Tracking: none opened (Jira MCP not used this run)

## 4. Security findings
Not collected this run (read-only phases cut short because the gate is unreachable). OPEN, unreviewed.

## 5. Verification evidence
- `docker ps`: all agentshroud-* containers Up, healthy (see above).
- Gate diff: versions block of dev-result-2026-12-06.json vs `docker/versions.env` shows HERMES_IMAGE differs.

## 6. Needs human
- Dev job must re-run and write a new handoff; check why dev did not re-run after #631/#633 merged.
- Jira: no run ticket updated this run (explicit gap).

## 7. Rollback
Nothing applied; no rollback needed. (Dev merge-commit file exists for 12-06 but prod never promoted it.)

## 8. Time
Started 06:41 ET, finished ~06:50 ET; 90-minute budget not hit.
