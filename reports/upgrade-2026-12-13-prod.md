# Sunday Upgrade 2026-12-13 — PROD (ijefferson.admin)

## 1. Summary
ALL GREEN (prod promoted 06:35 ET; started 06:00, ~35 min, within budget and the 08:00 window)

## 2. Environment mapping
- Account `ijefferson.admin` = PROD (verified `whoami`). Dev = `agentshroud-bot` (separate Colima VM).
- Checkout: main @ d654964b79 == origin/main.

## Gates (§4 0b)
- dev-result-2026-12-13.json: status PASS, images_scanned 6, scans_failed 0, upgraded true
- dev-merge-commit-2026-12-13.txt = d654964b795f… ; `merge-base --is-ancestor` → ANCESTOR_OK
- check-version-pins-parity.sh: PASS (checkout exactly origin/main, versions.env matches)
- Discovery (scripts/discover_upstream_versions.py, 2026-12-13): openclaw latest=2026.12.10 (npm), hermes latest=v1.0.3 (dockerhub) — both equal pins.

## Pins (docker/versions.env)
AGENTSHROUD 1.7.0 · OPENCLAW 2026.12.10 · HERMES 1.0.3 (sha256:a573bcc2…) · CONDUIT_PUSH 0.58.0 @ f56bbb96…

## 3. Upgrade table
| Component | Env | Before | After | Status | Notes |
|---|---|---|---|---|---|
| Hermes | prod | 0.23.6 (sha256:0baca7f8…) | 1.0.3 (sha256:a573bcc2…) | UPGRADED | selfcheck: running 1.0.3 matches pin; `hermes doctor` clean |
| OpenClaw | prod | 2026.12.8 | 2026.12.10 | UPGRADED | selfcheck: version matches pin, config valid, health ok, no plugin errors |
| AgentShroud (gateway/sidecars) | prod | 1.7.0 | 1.7.0 | ALREADY CURRENT | images rebuilt from the same pin |
| Conduit push plugin | prod | 0.58.0 @ f56bbb96 | 0.58.0 | ALREADY CURRENT (pin equals dev's) | not independently re-verified against upstream this run |
Source for "latest": scripts/discover_upstream_versions.py 2026-12-13 (openclaw 2026.12.10 npm; hermes v1.0.3 dockerhub).
Other components (wazuh-manager 4.14.11, tailscale v1.106.4, meilisearch, mongo, searxng, HA, docker-socket-proxy): not changed by this run; prod session did not re-query upstream for them. Dev run's inventory (PR #646) owns that.

## 3a. Per-component change report
#### Hermes — 0.23.6 → 1.0.3 (prod)
- Release notes were NOT read in this prod session (promotion of the dev-tested set; dev run/PR #646 carries them). Security/bug/feature details: not summarised here.
- Breaking: none observed — doctor clean, healthy after 120s soak.
#### OpenClaw — 2026.12.8 → 2026.12.10 (prod)
- Same caveat: notes not read in this session.

## 3b. Not updated this run
Nothing blocked or failed on prod. Gaps: CVE scan/triage and Arm-2 (triage-cve-mitigations) were not run in this prod session beyond the apply script's gates; Jira run ticket not updated (MCP comment step not performed). Both tracked to dev's report/ticket.

## 4. Security findings
Apply script scan phase passed (see reports/sunday/2026-12-13/ artifacts); no per-CVE table produced in this session.

## 5. Verification evidence (apply-run.log)
- verify: all 6 services running, healthy after 120s soak
- selfcheck lines for Hermes 1.0.3 and OpenClaw 2026.12.10 passed
- post-deploy-check: PASS Gateway /status 200 within 60s
- prod gate: PROMOTED (before→running→handoff match)
- Handoff written: /Users/Shared/agentshroud-sunday/prod-promoted-2026-12-13.json
- Note: OpenClaw showed `unhealthy` mid-start (~6 min) then healthy; settled by soak.
- Warning seen: hermes-standalone could not connect to searxng-local (searxng may already be attached) — web_search path not exercised; follow-up.

## 6. Needs human
- searxng-local IS attached to agentshroud_agentshroud-isolated (checked post-run), so the connect warning was benign (already connected). Hermes web_search end-to-end still not exercised.

## 7. Rollback
`bash reports/sunday/2026-12-13/rollback.sh` (prod image rollback); `bash scripts/sunday-rollback.sh 2026-12-13` to revert the merge.

## 8. Time
06:00–06:36 ET, ~36 min; 90-minute budget not hit.
