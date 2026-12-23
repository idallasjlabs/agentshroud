# Sunday Upgrade 2026-12-10 — dev (on-demand)

## 1. Summary line
ABORTED (owner's no-bump request conflicts with the no-op gate; no full run executed, no PASS handoff written)

## 2. Environment mapping
- `whoami` = agentshroud-bot → DEV run. Compose: `docker/docker-compose.yml` + `docker-compose.agentshroud-bot.marvin.yml`, project `agentshroud-bot`, profile `full`.
- Branch main @ ea6e07f83e; no chore branch created (no commits).

## 3. Upgrade table
| Component | env | before | after | status | notes |
|---|---|---|---|---|---|
| OpenClaw | dev | 2026.12.3 | 2026.12.3 | NOT BUMPED (owner instruction) | npm latest 2026.12.7 (discover_upstream_versions.py, 04:34 ET) |
| Hermes | dev | 0.23.6 | 0.23.6 | NOT BUMPED (owner instruction) | Docker Hub latest v1.0.0 sha256:0e964bd7…392a8; owner: own run next |

Other inventory items (sidecars, base images, lockfiles, Actions, ClamAV, conduit_push): not reached — run stopped before inventory.

3a. No components changed.
3b. OpenClaw (2026.12.3 → 2026.12.7) and Hermes (0.23.6 → v1.0.0) stay put by owner direction; remaining inventory not assessed this run. Target: owner decides today (see §6).

## 4. Security findings
Not collected (stopped before scan phase).

## 5. Verification evidence
- `scripts/sunday-upgrade-apply.sh --env dev --phase preflight` → "preflight: PASS" (docker reachable, compose valid, 74GiB docker storage free). Partial run; wrote no handoff ("NOT writing a PASS handoff").
- Why no full run: `check_noop_gate` (scripts/sunday-upgrade-apply.sh:826-858) returns 25 when no pin changes and a newer release exists (discovery shows both newer). `--phase all` would therefore rebuild dev, then write `NOTHING_UPGRADED` and exit 25 — not PASS. Writing PASS by hand or bypassing the gate is forbidden (CLAUDE.md §0.0), so I did not.

## 6. Needs human
- Owner request "fresh dev PASS for pins already on main, no bump" cannot be satisfied by the current gate. Choose one:
  1. Bump OpenClaw to 2026.12.7 (Hermes held at 0.23.6 for its own run) and run the normal flow — the gate then sees a changed pin and can PASS; or
  2. Add an explicit, reviewed re-attest mode to the gate (code change via PR, owner-approved) — I did not loosen it unilaterally.
  Note: with Hermes still behind, UPGRADE_AVAILABLE stays 1 even after an OpenClaw bump; a changed pin is what passes the gate.
- Atlassian/GitHub MCP servers failed to connect this session: no Jira ticket created/commented (§6 of prompt skipped).

## 7. Rollback
Nothing changed on dev or prod. No rollback needed.

## 8. Time spent
~5 minutes; 90-minute budget not hit.
