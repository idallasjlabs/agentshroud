# Upgrade 2026-12-22 — PROD (catch-up promotion of dev PASS 2026-12-21)

Started 06:00 ET (account `ijefferson.admin` = PROD, verified with `whoami`).

## 1. Summary line
PARTIAL — prod promoted to exactly dev's PASS set (all 6 containers healthy, post-deploy 15/15). Not done this run: per-component release-note summaries (3a), AgentShroud-side CVE arm triage, Jira comments (see 3b/6).

## 2. Environment mapping
- prod = account `ijefferson.admin`, own Colima VM, checkout `~/Development/agentshroud` on `main`.
- dev = account `agentshroud-bot` (ran 2026-12-21, PASS).

## Gate evidence (§4 0b)
- dev-result-2026-12-21.json: status PASS, upgraded true, scan images_scanned 6 / scans_failed 0.
- dev-merge-commit-2026-12-21.txt = 8cc7c3ee96db112a63c894c7dd84cc03058abced; `git merge-base --is-ancestor` → ANCESTOR_OK against prod HEAD 755341aa02.
- check-version-pins-parity.sh (prod): PASS — checkout == origin/main 755341aa02, versions.env matches.
- Dev handoff versions == prod docker/versions.env: AGENTSHROUD 1.7.0, OPENCLAW 2026.12.17, HERMES_VERSION 1.0.8 (digest 9e2becbb…), CONDUIT 0.58.0 @ f56bbb96.
- No prod-promoted-2026-12-21.json yet (latest 2026-12-15).
- Disk: Colima /var/lib/docker 33G free (script guard 25GiB).

## 3. Upgrade table (from the script's own "prod gate: PROMOTED" line; re-read of versions.env matches dev handoff)
| Component | Env | Before | After | Status |
|---|---|---|---|---|
| Hermes (HERMES_VERSION) | prod | 1.0.4 | 1.0.8 (digest 9e2becbb…) | UPGRADED — selfcheck: running 1.0.8, `hermes doctor` clean |
| OpenClaw | prod | 2026.12.12 | 2026.12.17 | UPGRADED — selfcheck: running 2026.12.17, config valid, health ok |
| AgentShroud gateway | prod | 1.7.0 | 1.7.0 | image rebuilt from main 755341aa02 |
| Conduit push plugin | prod | not re-read this run | 0.58.0 @ f56bbb96 (pin) | pin matches dev; load check (`hermes plugins show conduit_push`) NOT run by this session |
Other inventory rows (sidecars, base images, GH Actions, deps) were handled on dev's branch/PR #679; I did not independently re-verify them on prod.

## 3a. Per-component change report
Not written: release notes for Hermes 1.0.4→1.0.8 and OpenClaw 2026.12.12→2026.12.17 were not read in this run. See dev report / PR #679.

## 3b. Not updated / not done this run
- Per-component release-note summaries — Owner: prod session · Target: Tue 2026-12-22 (follow-up).
- Conduit plugin load proof — same.
- `scripts/triage-cve-mitigations.py` (CVE arm 2) not run on prod session.
- Accepted-risk `CVE-2026-145924` in `.trivyignore.yaml` EXPIRES TODAY 2026-12-22; six others expire 2027-01-07. Needs re-review/renewal via PR today.

## 4. Security findings
Scan phase ran on prod (`scan` passed, enforced per script); full findings in reports/sunday/2026-12-22/scan.json — not triaged here.

## 5. Verification evidence
- apply: PASS; verify: 6/6 containers running then healthy after 120s soak (gateway, openclaw, hermes-v2, voice-gateway, docker-socket-proxy, mcp-edge); wazuh-agent healthy in `docker ps`.
- `prod gate: PROMOTED` — pins proven live; wrote /Users/Shared/agentshroud-sunday/prod-promoted-2026-12-21.json.
- scripts/post-deploy-check.sh: 15 checks, 15 passed, 0 failed.
- Soak check (check-soak-status.sh) and a manual Hermes job were not run by this session.

## 6. Needs human
- Renew or remove accepted risk CVE-2026-145924 (expires 2026-12-22).
- Jira: Atlassian MCP comment on the Sunday ticket not posted by this session.

## 7. Rollback
`bash reports/sunday/2026-12-22/rollback.sh` (prod image rollback). Merge-commit rollback: `bash scripts/sunday-rollback.sh 2026-12-21`.

## 8. Time
Started 06:00 ET, apply finished 06:58 ET; well inside the 08:00 window and 90-minute budget (~1h).
