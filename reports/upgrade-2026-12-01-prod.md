# AgentShroud Upgrade — PROD — 2026-12-01 (PROMOTED, attempt 5)

Run: on-demand trigger "scheduled weekly run", started 04:22 ET, account `ijefferson.admin` (PROD), hard 08:00 window applies. Attempts 4–5 were owner-approved detached re-runs in the afternoon.

## 1. Summary line
PROMOTED (attempt 5, 16:30–16:53 ET). The apply ended with `COMPLETE: all requested phases passed` and the prod gate reported `ALREADY_LIVE`, because attempt 3 had already deployed the same pins. It wrote `/Users/Shared/agentshroud-sunday/prod-promoted-2026-11-30.json` (promoted_on 2026-12-01). Pins are unchanged (OpenClaw 2026.11.12, Hermes 0.23.5 @ bc79a80f). Every AgentShroud image was rebuilt from `437a825375` and recreated. Verify soaked for 120s; post-deploy-check --functional passed 27/27. OpenClaw 2026.11.13 (latest) has NOT been taken; it is not dev-tested.

## 2. Environment mapping
- PROD = account `ijefferson.admin`, checkout `~/Development/agentshroud` on `main` (HEAD 437a825375 == origin/main), own Colima VM.
- DEV = account `agentshroud-bot` (not reachable from here); handoff dir `/Users/Shared/agentshroud-sunday`.

## Cutover gates (0b)
- dev-result-2026-11-30.json: date 2026-11-30, status PASS, upgraded true, images_scanned=4, scans_failed=0.
- dev-merge-commit-2026-11-30.txt = 0d22964c99173b2fcda6b0b66fbc81b05f99a20f; ancestor of HEAD and origin/main (merge-base --is-ancestor true for both).
- check-version-pins-parity.sh: PASS (checkout exactly origin/main 437a825375).
- Dev handoff versions == prod docker/versions.env for all 7 keys (AGENTSHROUD 1.7.0, OPENCLAW 2026.11.12, HERMES 0.23.5 digest sha256:bc79a80f…, CONDUIT 0.58.0 @ f56bbb96…).
- No prod-promoted-2026-11-30.json yet (latest: 2026-11-22).

## Discovery (scripts/discover_upstream_versions.py --json, 2026-12-01)
- openclaw latest 2026.11.13 (npm:openclaw); dev-tested pin 2026.11.12. Prod promotes 2026.11.12 only. 2026.11.13 goes to section 3b.
- hermes latest v0.23.5 == pin (digest sha256:bc79a80f…): already latest.

## Attempt 1 (05:35–05:59 ET) — apply exit 30, ROLLED BACK
- baseline OK (6 images retagged, rollback.sh written); scan OK: 4 images scanned, 0 failed, total CRITICAL=1 (reports/sunday/2026-12-01/scan.json).
- gateway built OK, then `apply: still only 24GiB free after bounding the build cache — refusing to start 'hermes'` (guard wants >=25GiB) → exit 30, rollback.sh ran automatically.
- After rollback: gateway, hermes-v2, openclaw, wazuh, voice, mcp-edge, socket-proxy all (healthy); `curl :8642/health` = 200. Post-deploy-check inside the failed apply reported `FAIL: Hermes API :8642 reachable` (14/15) at that moment; it answers now.
- Disk now: `/var/lib/docker` 33G free (after fstrim). Cause is disk headroom, not a code/policy problem. Full log: reports/upgrade-apply-2026-12-01-prod.log.
- Observation: ~40 `openclaw-mcp-github-*` containers are running (14–32 min old), accumulating — likely a leak; needs human/dev follow-up.
- Decision: one retry at ~06:00 (before the 07:00 cutover limit) now that headroom is 33G.

## Attempt 2 (05:59–06:16 ET) — apply exit 30, ROLLED BACK (same cause)
- preflight PASS (33GiB free), baseline PASS, scan PASS (gateway 0C/150H, openclaw 1C/155H, hermes 0C/185H, mcp-edge 0C/53H; 4 scanned, 0 failed).
- mcp-edge and gateway built OK; free docker storage fell 33GiB → 14GiB during the gateway build, build cache bounding only recovered to 18GiB → `refusing to start 'hermes'` (guard 25GiB) → rollback.sh ran.
- Not retried a third time: it would repeat the same failure. 06:16 ET, inside the 07:00 limit, but a third ~17 min build needs the disk problem solved first.

## Attempt 3 (06:40–07:21 ET) — deployed, then killed before verify
- Freed disk first: `docker builder prune -af` reclaimed 37.86GB; `/var/lib/docker` 33G → 57G free. Log: reports/upgrade-apply-2026-12-01-prod-attempt3.log.
- Built and deployed every image, and post-deploy passed 15/15. The launcher's 07:20 deadline (exit 6) killed it before soak and the prod gate, so it was unsoaked and unpromoted.

## Attempt 4 (10:49–13:35 ET) — FAILED, nothing changed
- Ran detached (pid 70006). The host was starved by dev's lazydocker socket leak (load ~114), so the gateway build took 70 minutes.
- At 13:08 it refused to build OpenClaw (24GiB free, below the 25GiB guard). Its rollback.sh then failed with a docker.sock `_ping` EOF. Prod stayed on attempt 3's images.
- Scan said `PASS (3 image(s) scanned)` while the hermes Trivy scan had FAILED. This is a §0.0 defect; the dev follow-up PR covers it.
- A duplicate apply started at 10:51 was refused by the lock, but its `>` redirect truncated the attempt-4 log (10:49–10:51 lost).
- Recovery: the owner restarted Colima (~16:12). The owner then approved a prune of superseded images (`/var/lib/docker` 24G → 80G free), and the 2026-11-24 rollback set was dropped on the owner's decision.

## Attempt 5 (16:30–16:53 ET) — PROMOTED
- Detached, pid 41166. Log: reports/upgrade-apply-2026-12-01-prod-attempt5.log. The host disk watch (TERM below 15GiB) never fired; the lowest reading was 32GiB at 16:45.
- Phase lines: baseline PASS (6 retagged) → scan PASS (4 scanned, 0 FAILED) → all images built → recreate → `verify: PASS — all containers running, healthy, and stable for 120s` → `prod gate: ALREADY_LIVE` → `promoted: dev handoff 2026-11-30 verified live on prod`.
- Independent check after exit: post-deploy-check --functional "Stack is healthy." (27/27), Hermes :8642/health 200, and `descriptors verify: OK` in both mcp-edge and gateway.
- Scan gap (§0.0): the scan phase ran at 16:31, BEFORE the rebuild, against the previous `1.7.0` tags. The images now running are new builds: gateway 77670d3c, hermes bb9ec806, openclaw e23d2b67, mcp-edge f4b666fe. I re-scanned those four by ID with trivy 0.76.2, with no ignore file:

| Image (running) | CRITICAL | HIGH | CRITICAL ids |
|---|---|---|---|
| gateway 77670d3c | 2 | 86 | CVE-2026-6653 libxml2, CVE-2026-60002 openssh-client (both accepted in .trivyignore.yaml, no fix upstream) |
| hermes bb9ec806 | 2 | 184 | same two |
| openclaw e23d2b67 | 2 | 149 | same two |
| mcp-edge f4b666fe | 0 | 53 | — |

Net of accepted risks: 0 CRITICAL. The accepted risks expire on 2026-12-10 (6653) and 2026-12-24 (60002).

## 3. Upgrade table (prod)
| Component | before | after | status | notes |
|---|---|---|---|---|
| gateway image | 30931d42 (attempt 3) | 77670d3c | REBUILT + DEPLOYED | from 437a825375 |
| hermes image | 834e9ee2 (attempt 3) | bb9ec806 | REBUILT + DEPLOYED | deployed via `asb up hermes` |
| openclaw image | 7c2e59b7 (attempt 3) | e23d2b67 | REBUILT + DEPLOYED | |
| mcp-edge image | 4d52f4bc (attempt 3) | f4b666fe | REBUILT + DEPLOYED | descriptors verify OK |
| voice-gateway, wazuh-agent | attempt 3 builds | rebuilt | REBUILT + DEPLOYED | |
| OPENCLAW_VERSION | 2026.11.12 | 2026.11.12 | BEHIND latest | npm latest 2026.11.13, not dev-tested (discover WARN) |
| HERMES_VERSION | 0.23.5 | 0.23.5 | ALREADY CURRENT | discover_upstream_versions.py 2026-12-01: v0.23.5, digest sha256:bc79a80f… |
| wazuh-manager | 4.14.11 | 4.14.11 | no change | not recreated by apply |
| CONDUIT_PUSH | 0.58.0 @ f56bbb96 | same | no change | |
versions.env is unchanged by this run: AGENTSHROUD 1.7.0, OPENCLAW 2026.11.12, HERMES 0.23.5 (== dev handoff). Other components (falco, clamav, fluent-bit, searxng, librechat etc.) had no pin deltas in this run.
Note: the pins already equalled dev's before this run, so the dev merge brought no new prod pin delta; the only thing the cutover would have done is rebuild images from merged code.

## 3b. Not updated this run
#### OpenClaw 2026.11.13
- Why: it was released after dev's 2026-11-30 handoff, and prod promotes only dev-tested pins.
- Plan: dev PR bumps the pin and tests it, and it lands through the next handoff.
- Owner: dev.

#### HIGH findings (53–184 per image) and the two accepted CRITICALs
- The accepted risks CVE-2026-6653 (libxml2) and CVE-2026-60002 (openssh-client) expire on 12-10 and 12-24. No upstream fix exists yet.
- Owner: dev, driven by reports/sunday/2026-12-01/scan.json. Wazuh findings have not been collected yet.

## 6. Needs human / dev follow-ups
- Dev PR fixes:
  - (a) The scan phase must scan the images it deploys. Today it scans the pre-rebuild tags.
  - (b) A scan error must never print PASS (attempt 4).
  - (c) Baseline must not overwrite a rollback anchor with unpromoted images, and should prune old anchors.
- Rotate the credentials seen in MCP process argv: GitHub PATs, the Jira token and the OAuth client secret. Also fix the `openclaw-mcp-github-*` container leak; 41 had accumulated and they cleared on the Colima restart.
- The host Mac disk is tight (~51–56GiB free). A Carbon Copy Cloner transient snapshot pins deleted blocks.

## 7. Rollback
The only rollback set is `agentshroud-rollback/*:2026-12-01`. Attempt 5's baseline re-tagged it to attempt 3's images (the pre-attempt-5 state). The owner dropped the 2026-11-24 set. Manual: `bash reports/sunday/2026-12-01/rollback.sh`, which returns prod to attempt 3's images.

## 8. Time
04:22–07:21 ET (attempts 1–3), 10:49–13:35 (attempt 4), 16:30–16:53 (attempt 5).
