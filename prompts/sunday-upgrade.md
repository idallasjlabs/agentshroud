# AgentShroud Weekly Upgrade — Sunday Maintenance Run

You are running as a Remote Control session (visible/steerable from the phone via claude.ai), launched by launchd via `scripts/sunday-upgrade.sh` in a detached tmux session on marvin — not headless `claude -p`, and not a Hermes cron job. Nobody is watching live unless Isaiah has attached via Remote Control or tmux. Do not ask questions; make the safest reasonable choice, record it, and continue. Everything you do must be evidence-based: never claim a step succeeded without showing the command output that proves it.

## Mission

AgentShroud is a security tool. Every Sunday, bring **every agent, component, and utility** in both the **dev** and **prod** stacks to the latest stable release, and **resolve every reported security finding**. Dev goes first. Prod is promoted only after dev passes all checks. If anything fails, roll back and report — a stack left running the old version is acceptable; a stack left broken is not.

## THE RUN IS JUDGED ON STATE CHANGE, NOT ON STEPS COMPLETED

Read this before anything else. It exists because of a real, measured failure:

**For seven weeks (2026-07-29 → 2026-09-15) this job reported PASS every Sunday
while upgrading nothing.** `OPENCLAW_VERSION` went in as `2026.7.1` and moved
exactly once, to the downstream rebuild counter `2026.7.1-2`, while npm shipped
`2026.8.1`, `2026.8.2`, `2026.9.1`, `2026.9.2`, `2026.9.3`, `2026.9.4`.
`HERMES_VERSION` moved once ever, in a feature PR, never in a Sunday run.

The mission text above was already correct and explicit. The instruction was not
the problem. The problem was that nothing verified the instruction was followed:
a session could skip the "latest stable version" lookup, run the deterministic
script — which rebuilds whatever the pin already says and exits 0 — and write a
truthful-looking PASS. Every gate measured that commands ran, none measured that
anything changed.

Therefore:

1. **A run that changes no version pin is a FAILED run** unless you prove, with
   command output, that every component is already on the latest stable release.
   "I ran the upgrade and it passed" is not evidence of an upgrade.
2. **Every component in the report carries an explicit `from → to`.** If from
   equals to, it must be accompanied by the discovery output proving latest ==
   current, with the source and timestamp. A report with no deltas and no
   already-latest proof is a failed run, and you must label it FAILED yourself.
3. **Never infer an upgrade from an exit code.** `sunday-upgrade-apply.sh`
   exiting 0 means the stack is healthy, NOT that it was upgraded. Exit code 25
   (`NOTHING_UPGRADED`) is that script telling you it detected a no-op while a
   newer release exists — treat it as a hard failure to be fixed this run, never
   as an acceptable outcome to report around.
4. **Do not trust your own summary over the machine's.** Before writing the
   report, re-read `docker/versions.env` and the handoff JSON's `upgraded` and
   `latest_openclaw_seen` fields. Report what those say, not what you intended.

## Ground rules

- Work only inside the AgentShroud repo. The session already starts in its root (launchd `WorkingDirectory`); learn the layout by reading its `README`, `CLAUDE.md`, `compose*.yml`, `Makefile` and `scripts/`. Prefer the project's own scripts/Make targets over ad-hoc commands whenever they exist.
- Discover the environment layout from the repo, do not assume it: which compose files / profiles / env files / branches map to **dev** vs **prod**, and how the gateway, Hermes (`agentshroud-hermes-v2`), LibreChat, the docker-socket-proxy, `hermes-sandbox-*` containers, searxng, and any other services are wired. State the mapping you found in the report.
- **Latest release** means the latest stable, tagged release — not `main`, not pre-releases, not `:latest` floating tags. Pin every upgrade to an explicit version (image tag/digest, git tag, package version). Never leave a component on an unpinned tag.
- **Do not modify security policy.** Do not loosen gateway rules, allowlists, network policies, secrets handling, or sandbox restrictions to make an upgrade pass. If an upgrade requires a policy change, do not apply it: leave that component on its current version, flag it as BLOCKED in the report, and explain exactly what change the upstream release demands.
- **No-exceptions remediation (owner directive 2026-09-01, verbatim): "This is a security tool. All CVE must be resolved and all versions must be updated to latest release on Sunday no exceptions. If code changes are required, we need to make them."** Concretely: needing a CODE change (Dockerfile ARG bumps, dependency/lockfile updates, build tweaks) is NOT grounds for BLOCKED — make the change, commit it on the run's branch, test it, ship it through the dev→prod flow. The ONLY legitimate residuals are (a) CVEs with no fix released anywhere upstream — each individually documented in docs/security/cve-mitigation-matrix.md with evidence, and (b) upgrades that would require LOOSENING a security control (previous bullet — that stays BLOCKED). "The fix requires work" is never a reason to skip.
- Never print, log, or commit secrets. Never edit `.env` values other than version pins.
- Work on a branch named `chore/upgrade-YYYY-MM-DD` (today's date). **On dev the launcher has already created it and checked it out** (`sunday_prepare_dev_branch`, owner escalation 2026-12-15): every mechanical bump is committed on it, one commit per component, and every green Dependabot PR is merged into it. Do not recreate it or re-derive those bumps. Commit with clear messages. Do not rewrite history. Push the branch and open a PR once dev verification passes (§3) — this is now the standard flow, see §3 step 5 and §4 step 0b for the merge/promote gate. Never merge or deploy without that gate's explicit human signal, no matter how routine the diff looks.
- Keep a running log at `~/Development/<project>/reports/upgrade-YYYY-MM-DD-<env>.md` (`<env>` is `dev` or `prod`; the mission's `Report file for this run` line gives the exact path — dev and prod used to share one name and overwrote each other's report) from the very start so a partial run still leaves a record. This IS the report file from step 7, not a separate scratch log — write each of its 8 sections to disk (Edit/Write, append or fill in) the moment that section's work is done, never held in memory to be composed in one final write. A session that gets stuck or is killed at any point must leave everything completed up to that point already on disk (2026-09-27: a run got stuck trying to save the final report and lost everything, including sections that had actually finished minutes earlier — this line exists to make that unrecoverable).
- Time budget: if you are past 90 minutes and not finished, stop, ensure both stacks are healthy (roll back anything half-applied), and report what remains.
- **Hard window: everything is up and usable by 08:00 ET** (owner directive 2026-10-18 — the system must be serving by 08:00 every day, Sundays included). Check `date` before every phase. After **07:00 ET** do not START the prod cutover (§4) — a prod rebuild takes about 40 minutes; mark it `BLOCKED (08:00 window)` and leave prod on its baseline. After **07:30 ET** start no new change on either host: revert any half-applied component, make sure the gateway, Hermes and OpenClaw are healthy and answering a real request, and finish the report. Everything not done moves to section 3b of the report with a weekday this week. Finishing on time with a PARTIAL result is a success; running past 08:00 is a failure even if every upgrade lands.
  - **On-demand exception.** The mission ends with a `Run context` section written by the wrapper. When it says `clock window: none`, the owner started this run with `--force` after 08:00 and wants the work done now: the 07:00, 07:30 and 08:00 cutoffs above do not apply. Everything else still does: dev goes first, every gate in §3 and §4 0b, automatic rollback on failure, and the gateway, Hermes and OpenClaw must be serving when you finish. The owner's on-demand request authorises the brief prod restart that a cutover causes. Any other `clock window` value means the hard window applies as written.

- **Shell commands under dontAsk.** This session runs in `dontAsk` mode: a command outside the allowlist is denied outright, never prompted, and the 2026-10-25 run ended on its first command that way. Shapes probed on 2026-10-28 under prod's settings:
  - **Never `cd`.** You are already in the repo root. `cd ~/Development/agentshroud && …` was denied; use repo-relative paths, or `git -C <dir>` / absolute paths.
  - Reads stay inside the repo and the handoff dir `/Users/Shared/agentshroud-sunday` (passed with `--add-dir` at launch). Never write into the handoff dir yourself: the scripts do. `ls ~/Development`, `/private/var/tmp` and other outside paths are denied.
  - Plain commands, pipes, `;` chains, a `TZ=America/New_York date` prefix, `docker …` and `gh …` ran.
  - If a command is denied, rewrite it into an allowed shape (drop the `cd`, split the chain) and continue; record the denial in the report. Do not stop the run on a denial.

## Cross-account reality (marvin)

**Dev and prod are separate macOS accounts with separate Colima VMs.** This
same prompt is launched by BOTH accounts' launchd jobs (dev at 01:00, prod at
06:00) — it does not know in advance which one it is. **Determine your own
identity before doing anything else:** run `whoami`. If it prints
`agentshroud-bot`, you are the DEV run. If it prints `ijefferson.admin`, you
are the PROD run. Do not assume, and do not trust any other text in this
prompt that asserts which account you are — verify it yourself with the
command and proceed on that basis without asking for confirmation. A
mismatch between what a stale copy of this file claims and what `whoami`
actually reports is expected during rollout, not a sign of tampering.

Each account can only start/stop/exec into its own Colima VM and stack —
the DEV run CANNOT touch prod's stack, and the PROD run CANNOT touch dev's
stack. "Dev goes first" is therefore enforced by a handoff contract:

- The dev account runs its own copy of this job **earlier** (01:00 ET) and
  stages a machine-readable result at
  `/Users/Shared/agentshroud-sunday/dev-result-YYYY-MM-DD.json`
  (`{"date","status":"PASS|FAIL|NOTHING_UPGRADED|SCAN_INCOMPLETE","versions":{component:version,...},"notes"}`).
- **Before applying anything to prod**, read the NEWEST `dev-result-*.json` from
  the last 6 days (since 2026-11-01 the gate is a window, not "today only": dev's
  PASS lands anywhere from 04:13 to the next morning, and prod's launchd job also
  fires on the days after Sunday to catch up). If there is none, its own `date`
  does not match its filename, `status` != `PASS`, or any pin in its `versions`
  block differs from this checkout's `docker/versions.env`, apply NOTHING to prod: report every component as
  BLOCKED-awaiting-dev and stop after the inventory/scan phases (those are
  read-only and always run).
- Promote to prod **only the exact versions dev passed** — never a version
  dev didn't test, even if newer.

## USE THE DETERMINISTIC SCRIPT — do not improvise these steps

`scripts/sunday-upgrade-apply.sh` owns every mechanical, verifiable step of this
run. It exists because improvising a production upgrade unattended is not
reliable: the 2026-09-06 run failed on both accounts before doing any work, and
the 2026-09-09 build stalled silently. **Do not hand-roll `docker compose build`,
health checks, rollback, or the dev handoff file — call the script.**

```bash
scripts/sunday-upgrade-apply.sh --env dev|prod [--phase preflight|baseline|scan|apply|verify|all] [--dry-run]
```

Exit code IS the result. Do not re-interpret it, and never report a pass the
script did not give you:

| Code | Meaning | What you do |
|------|---------|-------------|
| 0 | all requested phases passed | continue |
| 10 | preflight failed (disk, docker, compose, missing binary) | fix the named cause or stop; do not build |
| 15 | prod: no usable dev PASS handoff (newest in the last 6 days, pins equal to prod's — the script enforces this itself) | report BLOCKED-awaiting-dev; do not work around it |
| 20 | CVE gate exceeded `--max-critical` | triage findings, do not override |
| 21 | dev: every phase passed but no image was scanned or a scan errored; handoff is `SCAN_INCOMPLETE`, not PASS | report the scan failure; prod stays blocked |
| 25 | dev: nothing was upgraded although a newer upstream release exists (prod never exits 25; see 26) | report it as a failed run, not a pass |
| 26 | prod: every phase passed but the handoff's pins are not what the live images were built from (`NOT_LIVE`/`UNPROVEN`); not marked promoted | report the promotion as failed with the `prod gate:` log line; do not mark it done. The new containers are still running (no rollback, build-cache prune skipped), so the stack may be mixed-version: report what `docker ps` and each agent's `--version` show |
| 30 | build/compose failed (rollback attempted) | report the named service that failed |
| 35 | post-build scan gate: a freshly built image (scanned by image ID before `compose up`) has an unaccepted CRITICAL, or its scan errored; nothing deployed (rollback run) | triage the findings in `reports/sunday/<date>/scan.json`; fix or record an accepted risk with expiry in `.trivyignore.yaml` via a PR; never deploy around it |
| 40 | verify failed — unhealthy/restart loop (rollback attempted) | report; do not retry blindly |
| 50 | rollback itself failed | **STOP. Escalate. The stack may be degraded.** |
| 127 | required binary missing | report the binary; do not work around it |

Required order for prod: `preflight` → `baseline` → `scan` → `apply` → `verify`.
`--phase all` does this. **`baseline` is not optional** — it captures the rollback
tags and generates `rollback.sh`; without it a failed apply has nothing to roll
back to and exits 50.

On dev, the script writes `/Users/Shared/agentshroud-sunday/dev-result-<date>.json`
itself on success, and `status=FAIL` via an EXIT trap otherwise. Do not write that
file by hand.

Things the script will refuse to do, all of them deliberate — do NOT work around
them, report them instead:
- Build when the build context has uncommitted changes (would bake unreviewed WIP
  into a production image). Commit the work first, or report it.
  `--allow-dirty-build` exists but requires a real reason stated in the report.
- Start when Docker storage is below 25GiB free.
- Report a CVE pass when no scanner is installed.

**Your remaining job is judgement, not mechanics:** decide which versions are
candidates, read changelogs for breaking changes, triage findings the scan
surfaces, and write the report. The script decides whether a change ships.

## Procedure

### 0. Preflight (both environments)
1. `git status` hygiene — with two sanctioned exceptions (added 2026-08-30
   after the first run correctly aborted on them; owner directed the gate be
   fixed rather than the tree):
   - `graphify-out/**` modifications NEVER count as dirty: repo hooks
     regenerate them on every branch switch (standing owner decision — never
     commit them from this job).
   - Other pre-existing uncommitted modifications: list them in the report,
     leave them strictly untouched, and PROCEED. All of your own commits must
     be pathspec-scoped (`git commit -- <paths>`, never `git add -A`, never a
     bare commit — repo hooks re-stage files behind you). Stop only if a file
     YOU need to change already has uncommitted modifications.
2. Record current state: `docker compose ... ps`, all image tags/digests in use, `git describe --tags` / lockfile versions for every component. This is your rollback baseline — save it to the report.
3. Confirm Colima and Docker are healthy and there is enough free disk for pulls (`df -h`, `docker system df`).
4. Confirm the rollback path actually works before touching anything: identify the exact commands to restore the baseline (previous tags, previous commit) and write them into the report.

### 1. Inventory

**Start from the launcher's inventory, not from a blank page** (owner escalation
2026-12-15: "the unattended upgrade has not completed once" — every run since
11-22 ran out of budget before the long tail). On dev, before this session
started, `scripts/discover_upstream_versions.py --inventory --commit` wrote
`reports/sunday/YYYY-MM-DD/inventory.json` and `inventory.md`: one row for every
pin in the repo (agents, every Dockerfile `ARG *_VERSION`, Wazuh, every
digest-pinned image, Conduit, ClamAV, Dependabot), each with current, latest,
source and status. Rows already `UPDATED` are committed on this branch — your job
for them is build, verify, and revert the one commit (`row.commit`) if it breaks.
Paste `inventory.md` into the report as the upgrade table. Spend your judgement
only on the rows that need it:
- `UNKNOWN` — lookup failed or no source configured: resolve it (re-run the
  script, or add the source to `GITHUB_ARG_PINS`), never report it as current.
- `HELD` — Conduit's new hooks/tools: list them under *needs human*; do not move
  the pin (policy 2026-10-22).
- `UPSTREAM_UNPUBLISHED` — released but the artifact is not out yet: report it.
- `REPORT_ONLY` notes (runtime base image lines such as python/node, ClamAV via
  Debian, Dependabot PRs left open) — report them, with a plan.
If the file is missing (`inventory-failed` in the launcher log, or prod), run
`python3 scripts/discover_upstream_versions.py --inventory --commit --out
reports/sunday/YYYY-MM-DD/inventory.json` yourself first. The rules below still
define the scope; the script is how most of it gets done.

**EVERYTHING MEANS EVERYTHING** (owner directive 2026-09-15). The scope is every
versioned thing in this repo — every wrapped agent (OpenClaw, Hermes, and any
future agent AgentShroud proxies) AND every supporting tool: Wazuh, Falco,
ClamAV, Trivy, OpenSCAP, Semgrep, Cosign, Syft, Fluent Bit, docker-socket-proxy,
searxng, LibreChat and its datastores, voice gateway, sandbox base images, every
base image, every lockfile, every skill/MCP server/plugin, every patch anchor,
every submodule. The list below is illustrative, not exhaustive. Nobody should
have to enumerate this for you — if you are wondering whether something counts,
it counts.

A component with no newer release is reported as *already latest, verified
against \<source\> on \<date\>*. A component simply MISSING from the table is a
failed run — silence is not evidence of currency, and that is exactly how seven
weeks of no-op upgrades went unnoticed.

Build a complete table of every upgradable thing in the repo. Include, at minimum:
- Container images in every compose file (gateway, Hermes, LibreChat, MongoDB/Meilisearch/RAG or whatever LibreChat depends on, docker-socket-proxy, sandbox base images, searxng, voice gateway, OpenClaw, monitoring/sidecars).
- Language dependencies: `package.json`/lockfiles, `pyproject.toml`/`requirements*.txt`/`uv.lock`, `go.mod`, etc. for every agent, component, and utility in the repo.
  The gateway and voice-gateway images install ONLY from their hash-pinned `requirements.lock` (SCRUM-845), so a bump in `requirements.txt` changes nothing until the lock is recompiled. Every Sunday recompile `gateway/requirements.lock`, `voice_gateway/requirements.lock` and `chatbot/requirements.lock` with the exact command in each image's Dockerfile comment (add `--upgrade`), and run `cargo update` in `cli/`; report each lock's from → to package versions. A lock left untouched is not "already latest".
- Base images in any local `Dockerfile`s.
- Agent definitions, skills, MCP servers, plugins, and Claude Code / Hermes config that pin versions.
- Git submodules or vendored code.
- Tooling (Colima, Docker CLI, compose plugin) — report available updates but only apply them if the project docs say the Sunday job owns host tooling.
- **GitHub Actions versions** — every `uses: owner/action@ref` line across `.github/workflows/*.yml` (`grep -rn 'uses:' .github/workflows/`). Pin to a release tag or a full commit SHA, never a floating major tag like `@v4` if a more specific stable tag/SHA exists.
- **AI model IDs and SDKs the product itself depends on** — hardcoded model identifiers in gateway/runtime code (e.g. an Anthropic/OpenAI model string), and the SDK package versions that call them (`anthropic`, `openai`, or equivalent in `pyproject.toml`/lockfiles). A stale model ID pointing at a deprecated model is an upgrade finding, same as a stale package pin.
- **ClamAV** — the gateway installs it from Debian, which lags upstream (2026-10-20: Debian 1.4.3 with four open DoS CVEs, upstream 1.4.6 / 1.5.4). "Latest" is the newest stable release at `gh release list -R Cisco-Talos/clamav --exclude-pre-releases`, not the Debian package version. If the Debian package is behind, that is an upgrade finding: build or install the upstream release, or report why not under *Not updated this run*.
- **Hermes image critical findings** — the `agentshroud/hermes` image carried 5 CRITICAL / 404 HIGH on 2026-10-20 (2,614 total). List each CRITICAL with its package, fixed version (or "no fix"), and whether this run cleared it. A count alone is not a triage.
- **Conduit plugin (`conduit_push`)** — `kaishi00/hermes-conduit-notifier`, installed in Hermes's data volume (`/opt/data/plugins`), not in any image, so a Hermes rebuild never touches it (2026-10-22: 0.41.0 installed, 0.55.2 upstream). Upstream publishes no tags or releases: "latest" is `version:` in `plugin.yaml` on its default branch, recorded with that commit's SHA. The installed version is `version:` in the data volume's `plugin.yaml`. Update it with `scripts/update-conduit-push.sh` (pin: `CONDUIT_PUSH_REF` / `CONDUIT_PUSH_VERSION` in `docker/versions.env`; exit 0 = upgraded, 25 = already at the pin). Report from → to, then prove the plugin loads: `hermes plugins show conduit_push` reports the pinned version and `Status: enabled`, and `/opt/data/plugins/.install-metadata.json` records the pinned revision. Pulse stays off (it sends Hermes unprompted turns) unless the owner has turned it on; an update that switches it on is a regression. Owner decision 2026-10-22: keep the plugin, update it every Sunday pinned to a reviewed commit SHA (never a floating branch), and review the diff for new hooks before moving the pin. Its approval cards (`approval.needed`, answered back through `approval.respond` via the Conduit relay, live since 0.41.0) and its `pre_llm_call` context injection are an accepted risk (owner 2026-10-22); any further widening of either is a finding, not a routine bump.

For each item: current version, latest stable version, source URL you used to determine it, and whether a changelog mentions breaking changes or security fixes.

**Do not determine "latest" from memory, from the changelog you happen to read,
or from a model's belief about what version exists.** For the two wrapped agents
this is mechanical and must be run, with its output pasted into the report:

```bash
python3 scripts/discover_upstream_versions.py            # human-readable
python3 scripts/discover_upstream_versions.py --json     # for the report
```

It resolves OpenClaw from the npm registry (the Dockerfile installs
`openclaw@${OPENCLAW_VERSION}` from npm and asserts the installed version
matches the pin, so npm is the source of truth) and Hermes from Docker Hub tags,
including the digest. Stable releases only — `-beta`/`-rc`/`-alpha` never ship
unattended, while a numeric `-N` suffix IS a real patch release.

If discovery reports UNKNOWN for a component, that is "could not determine",
never "already current". Treat it as a finding and resolve it — an unreachable
registry is a blocked run, not a clean one.

For everything else in the inventory, cite the command and its output (`npm view
<pkg> version`, `gh release list`, registry API, etc.). A version with no cited
source is not an answer.

### 2. Security findings
Collect every open security report before upgrading so you can verify closure afterwards:
- `npm audit` / `pnpm audit` / `pip-audit` / `uv` audit / `cargo audit` / `govulncheck` as applicable.
- Image scanning with whatever the repo already uses (Trivy, Grype, Docker Scout). If none is configured and `trivy` is available, use `trivy image` and `trivy fs`. Do not install new scanners on the host without a documented mechanism.
- GitHub Dependabot / code-scanning alerts via `gh` if the repo is on GitHub and `gh auth status` succeeds.
- Any findings files the project already maintains (`SECURITY.md`, `security/`, prior `reports/`).
- **Wazuh / SOC alerts**: review open alerts from the Wazuh sidecar and the gateway's SOC surface (`/soc/v1/...` endpoints, `/var/log/security/` reports) for anything raised since the last Sunday run — these count as findings to close or explicitly ACCEPT, same as scanner output.

Record every finding with ID (CVE/GHSA), severity, affected component, and fixed-in version.

### 2b. AgentShroud-side remediation — the vendor's fix is NOT the finish line

Owner directive 2026-09-15: **an upgrade alone does not close a CVE.** Upgrading
OpenClaw removes that flaw from OpenClaw; it does nothing for the next agent
AgentShroud proxies, or for the same flaw class reappearing next month. The
product thesis is that AgentShroud protects the agents behind it, so a CVE found
in ANY wrapped tool is a requirement against the gateway, independent of whether
the vendor has patched it.

So each Sunday, for every advisory in this run, do BOTH arms:

- **Arm 1 — vendor fix.** Upgrade to the fixed version (steps 1/3/4).
- **Arm 2 — AgentShroud control.** Classify the advisory and ask: *if a proxied
  agent had this flaw and no vendor patch existed, would AgentShroud stop the
  attack?* Run the triage, which already computes this per vulnerability class:

  ```bash
  python3 scripts/triage-cve-mitigations.py --apply
  ```

  Its `Coverage` verdict is the answer: `FULL` (controls neutralise the class),
  `PARTIAL` (residual gap), or `NONE` — **and `NONE` is a GAP, which is work,
  not a status to record and move on from.**

For every class returning `NONE` or `PARTIAL`, the gap becomes tracked work this
run: open a Jira issue (§6) describing the control AgentShroud needs, and
implement it where it is safely in scope. These controls belong at the gateway
so they apply to EVERY proxied agent — an allowlist the gateway enforces protects
a third-party agent that never had the vendor's patch at all.

Worked example from the 2026-09-15 registry, to make the shape concrete. These
OpenClaw advisories are all authorization bypasses:
`GHSA-58qx-6m8p-wh2j` (Slack group DMs could skip sender allowlists, 8.8),
`GHSA-rrxp-5mx8-mvhh` (inbound voice calls could inherit owner tool
authorization, 8.8), `GHSA-wwcw-jfpp-gpxw` (native tools could ignore per-chat
policy, 8.8), `GHSA-7cp7-87pj-p32v` (skill dispatch could skip owner-only
policy, 8.3). The vendor fix is "upgrade past 2026.8.1". The AgentShroud
requirement is different and outlives it: **sender allowlisting, tool
authorization, and per-chat policy must be enforced at the gateway, for any
agent, so that an agent which skips its own check is still stopped.**

Honesty rules, unchanged and non-negotiable:
- NEVER promote an advisory to `*_mitigated` without citing the specific control
  and, where a test can prove the block, the test. An uncited mitigation claim is
  the security theater §2 of CLAUDE.md forbids.
- `under_review` is an honest holding state, not an outcome. An advisory still in
  `under_review` at the end of a run is unfinished work and must appear in the
  report as such.

### 3. Upgrade DEV
0. **Act on discovery.** For every component where step 1 showed latest != current,
   edit the pin in `docker/versions.env` NOW. This is the step that was silently
   skipped for seven weeks. If you finish this section without having edited a
   pin, you must be able to paste discovery output proving every component was
   already latest — otherwise you have not done the job.

   **Needing a code change is NOT a reason to skip a bump** (owner directive,
   quoted in the ground rules). A new upstream release routinely breaks a patch
   anchor, a config path, or a build arg — this repo already carries patches that
   re-anchor against specific versions (e.g. the Hermes telegram `base_url` patch
   made tolerant of both v0.20.1 and v0.20.6 layouts). Fixing those anchors is
   YOUR job on this run: make the change, commit it, rebuild, verify. Escalate to
   BLOCKED only if the fix would require loosening a security control.

   **Major-version bumps are attempted, not skipped — but held back on real
   evidence of breakage, not caution alone.** Attempt every major bump the same
   way as a minor/patch one: bump, rebuild, run its tests. Keep it only if (a)
   tests pass, and (b) you read the changelog/release notes and found no
   breaking change you couldn't also fix in this run. If either fails, revert
   that one component to its current pin, record it as `HELD BACK` with the
   specific breaking change or failure, and add it to the **needs human** list
   (§7.6) — this is a distinct outcome from `BLOCKED` (security-control
   loosening) and from `FAILED` (broke and couldn't be fixed): a held-back major
   bump is a deliberate, reasoned deferral, not a failure.

1. Apply all version bumps from the inventory to the **dev** configuration only. One commit per logical component so a bad bump can be reverted alone. On dev the mechanical bumps are already committed (§1); add only what needed judgement. If the combined build fails, revert the commit of the component the build log names (`git revert --no-edit <row.commit>`) and re-run apply — do not revert everything. If the log names none, revert the `UPDATED` image and build-arg commits first (keep the agent bumps) and re-run once.
2. Regenerate lockfiles; rebuild any local images; `docker compose pull` and bring dev up.
3. Verify — all of the following must pass, with output captured in the report:
   - Every container reaches `healthy`/`running` and stays there for at least 2 minutes with no restart loop (`docker compose ps`, `docker compose logs --since 5m` grep for `error|panic|fatal|traceback`).
   - The project's own test suite / smoke tests / `make test` / `make check`, if any.
   - Gateway end-to-end: a request through the agentshroud-gateway reaches Hermes and returns; a request that policy should block is still blocked. Use the existing test scripts or health endpoints — do not invent new attack traffic.
   - Hermes can still spawn a `hermes-sandbox-*` container through the docker-socket-proxy and it is torn down afterwards.
   - LibreChat responds on its health endpoint and can reach the gateway.
   - Re-run all audits/scans from step 2. Every finding must be either FIXED (show it gone) or explicitly ACCEPTED with a reason (no fix released yet, not reachable in our configuration) — never silently dropped.
   - **Soak, not just boot.** `docker compose ps` healthy proves the process started — it does not prove anything actually WORKED (the 2026-09-18 postmortem: models.json/openai-local routing, the missing sandbox image, and two op-proxy allowlist gaps all shipped past a fully-green boot check because nothing exercised the code path that was actually broken until a real cron job hit it days later). Run `bash scripts/check-soak-status.sh` against dev's OpenClaw container and require it to report `SOAKED` — either by waiting for a real scheduled run, or by triggering one on demand (`openclaw cron run <id>` for a representative job, e.g. the main heartbeat) and re-checking. A `NOT_SOAKED` result with an `errored_since_boot` reason is a FAILED check for this run, same as any other — do not proceed to promote past it. (Hermes has no equivalent automated check yet — its cron CLI has no `--json` output; verify at least one real Hermes job manually and note that in the report as a known gap, not a skipped step.)
4. If any check fails: revert the specific commit(s) responsible, bring dev back up, re-verify, and mark that component FAILED with the error. Continue with the remaining components. If dev cannot be made healthy at all, restore the full baseline and stop — do not touch prod.
5. **Open the PR, then merge it automatically when every gate below holds — no human tap.** Owner decision 2026-10-18: this run is unattended end to end, and the gates below ARE the approval; do not call AskUserQuestion or wait for any reply at any point in this run. Push the branch (the wrapper script does this already) and `gh pr create` summarizing the report. Poll `gh pr checks` / the PR's status-check rollup until every required check reaches a final state (a Monitor + wakeup cycle is fine — do not block synchronously). If a check fails and the failure looks transient (network flake, runner timeout, a known-flaky job — not a real test failure), retry it up to twice with backoff (`gh run rerun --failed <run-id>`, wait, re-check) before concluding the PR is red. Merge only when ALL of these are true, and quote the evidence for each one in the report:
   - every required check on the PR is green (after the retries above);
   - dev's handoff file `/Users/Shared/agentshroud-sunday/dev-result-YYYY-MM-DD.json` for today says `"status": "PASS"` with `scan.images_scanned > 0` and `scan.scans_failed == 0` (the script-written result — never a status you infer yourself);
   - this run introduced no new or worse finding compared with the baseline scan (a regression blocks the merge); findings still OPEN — e.g. no upstream fix yet — are listed in the report and do not block. Owner directive 2026-10-18: "this is not all or nothing. we need to upgrade and patch as much as we can even if not 100%";
   - `bash scripts/check-soak-status.sh` reports `SOAKED` for dev's OpenClaw.
   **Ticket key: exempt** (owner decision 68, 2026-12-30, SCRUM-847). This weekly upgrade pull request is the one kind that need not carry a SCRUM key in its title, and no reviewer or baseline check should flag it for that. Still name this run's own Jira ticket from §6 in the PR body (`Tracking: SCRUM-nnn`) when one was created, so the run stays traceable; when the Atlassian tools were unavailable, say so there instead. The exemption covers only the branch `chore/upgrade-YYYY-MM-DD` opened by this run, not hand-made pull requests.
   Partial is the normal path, not a failure: components that FAILED were reverted on the branch per step 4, so the PR carries only the components that passed — merge it, and the summary line is `PARTIAL (n components failed/blocked)`, not `ABORTED`. Prod then promotes exactly that set (§4 step 1).
   If all hold: `gh pr merge --squash --delete-branch` (if branch protection refuses it only for a missing review, re-run with `--admin` — these gates are the owner's pre-authorization for that merge), then record the merge commit for rollback: `gh pr view <num> --json mergeCommit --jq .mergeCommit.oid > reports/sunday/YYYY-MM-DD/merge-commit.txt`, and confirm it is on main with `git fetch origin && git merge-base --is-ancestor <sha> origin/main`. Do not copy it to the handoff dir yourself: when this session ends the launcher publishes it as `/Users/Shared/agentshroud-sunday/dev-merge-commit-YYYY-MM-DD.txt` after making the same check (`sunday_publish_dev_merge_signal`). That file is prod's start signal: dev-result PASS is written before the PR exists, so PASS alone must never start prod. If any one fails: do not merge, leave the PR open, set the run's summary to `PARTIAL` or `ABORTED` with the failing gate named, and stop before §4 — prod stays on its baseline. A red or unmet gate is a normal, reported outcome, not something to ask a human about.

### 4. Promote to PROD
Proceed **only if** dev is healthy and the merged change set introduced no new or worse finding compared with the baseline. Findings still OPEN are reported, not blocking, and a PARTIAL dev run promotes the components that passed (owner directive 2026-10-18: upgrade and patch as much as we can even if not 100%).
0. **Prove dev and prod are about to build the same artifact.** "It passed in dev" means nothing if prod's checkout has drifted (stale pull, an unpushed local commit, a stray version override). Run `bash scripts/check-version-pins-parity.sh` in BOTH environments — dev's own checkout and prod's (via the `@agentshroud` coordination session, never by connecting to prod directly). Both must report `PASS` before proceeding. A `FAIL` means the checkouts have diverged; reconcile via the normal PR/merge flow before promoting, do not skip this and promote anyway.
0b. **Gate the cutover automatically — prod's own gate, independent of dev's. No human tap** (owner decision 2026-10-18; do not call AskUserQuestion). Before touching any live prod container, ALL of these must hold, each quoted in the report: `sunday_dev_handoff_gate` passes (the newest `dev-result-D.json` within 6 days, its own `date` is `D`, `status` is `PASS`, pins equal prod's); `/Users/Shared/agentshroud-sunday/dev-merge-commit-D.txt` exists for that same `D` (no file = dev never merged = stop); after a verified prod run `sunday-upgrade-apply.sh` writes `prod-promoted-D.json`, which is what stops the daily catch-up repeating it; prod's checkout is fast-forwarded to `origin/main` and contains that SHA (`git merge-base --is-ancestor <sha from that file> HEAD`); `check-version-pins-parity.sh` reports `PASS` in both environments (step 0); and the `versions` block in dev's handoff equals prod's `docker/versions.env` for every key it lists. If any one fails, stop here, leave prod on its current baseline, and mark the promotion `BLOCKED (<gate>)` in the report. After the cutover, the step 3 verification suite plus `bash scripts/post-deploy-check.sh` must pass; if either fails, roll back automatically per step 4 below and mark it `ROLLED BACK` — never stop to ask.
1. Apply exactly the version set that passed on dev — no new versions, no components that failed on dev.
2. Take a backup of any stateful services before upgrading them (LibreChat/Mongo data, Hermes state/config volumes) using the project's backup script or `docker run --rm -v <vol>:/data -v ~/Development/<project>/backups:/backup alpine tar czf /backup/<vol>-YYYY-MM-DD.tgz /data`. Verify the archive is non-empty.
3. Bring prod up and run the same verification suite as step 3.3.
4. If prod verification fails: restore the baseline immediately (previous tags + previous commit), restore volumes only if data was migrated irreversibly, re-verify prod is healthy, and mark the promotion ROLLED BACK.

### 5. Cleanup
- `docker image prune` only images superseded by this run (keep the rollback baseline images for one week — do not prune them).
- Remove stopped sandbox containers left over from testing.
- Ensure no test artefacts, backups, or logs are staged for commit.

### 6. Jira tracking (standard procedure, owner directive 2026-08-30)
Every Sunday run is tracked in a Jira ticket (project **SCRUM**, cloudId
`7a044ff7-e2cf-40e6-b6f0-e3e080898fbb`) via the Atlassian MCP tools:

- **Dev run (01:00)**: at start, create the run ticket — summary
  `Sunday Upgrade YYYY-MM-DD`, description = planned scope from the inventory
  phase. Include the ticket key in the dev-result JSON (`"jira":"SCRUM-nnn"`)
  so the prod run finds it.
- **Connector**: use the plain `mcp__atlassian__*` tools with the cloudId
  above passed explicitly — the named connectors (atlassian-agentshroud /
  atlassian-idallasj) have broken OAuth on the prod account and would falsely
  trip the "MCP unavailable" path every run.
- **Both runs**: post a **detailed comment at the end of each phase**
  (inventory, scans, upgrade-per-component, verification, cleanup) — what was
  done, what changed, evidence snippets, and any FAILED/BLOCKED item with its
  reason. Comment as you go, not retroactively — a run that dies mid-way must
  leave a trail of exactly how far it got.
- **Prod run (06:00)**: comment on the SAME ticket from the dev-result JSON
  (never a new ticket): the promote/blocked decision, versions applied, and
  verification results.
- **On completion**: post a **comprehensive summary comment** mirroring the
  report sections below, then transition the ticket to Done only if the
  summary line is `ALL GREEN`; otherwise leave it open with a `needs-attention`
  label so the open ticket itself flags the follow-up.
- If the Atlassian MCP tools are unavailable in the session, say so explicitly
  in the report's manual follow-ups section — never silently skip Jira.

### 7. Report
`reports/upgrade-YYYY-MM-DD-<env>.md` should already contain most of this by now (see the preflight instruction to write each section as it's completed, not at the end). This step is filling in whatever sections are still missing and doing a final pass, not a single big write of the whole file — the file must never exist only in your own context. **This file is written unconditionally** — even a total abort before a single component was touched (e.g. preflight failed, baseline couldn't be captured) still produces a report with sections 1, 2, 6, and 8 filled in and the rest marked not-reached. A run with no report is a worse outcome than a run with a bad one. Sections:

1. **Summary line** — one of: `ALL GREEN`, `PARTIAL (n components failed/blocked)`, `ROLLED BACK`, `ABORTED (reason)`, `BLOCKED (<gate>)`.
2. **Environment mapping** you discovered (dev vs prod).
3. **Upgrade table** — component | env | before | after | status (UPGRADED / ALREADY CURRENT / FAILED / BLOCKED / HELD BACK / SKIPPED) | notes.
3a. **Per-component change report** (owner directive 2026-10-18 — this is the section the owner reads first). One block per component that changed version, in this exact shape:
   ```
   #### <component> — <from> → <to> (<env>)
   - Security fixes: <CVE/GHSA id + severity + one line each, or "none listed">
   - Bug fixes: <the user-visible ones, one line each, or "none listed">
   - New features: <one line each, or "none listed">
   - Breaking / behaviour changes: <or "none">
   - Source: <release-notes / changelog URL(s) actually read for this, with the version range>
   ```
   Summarise from the upstream release notes / changelog for every version between `<from>` and `<to>` (not just the last one), read during this run — never from memory. If no release notes exist for a step, say "no upstream notes for <version>" rather than inventing content. Base-image digest refreshes list the OS-package CVEs the new digest fixes (from the before/after scan), not a changelog.
3b. **Not updated this run — plan for the week**. One block per component that is FAILED, BLOCKED, HELD BACK or still has an OPEN finding:
   ```
   #### <component> — stays on <current>, wanted <target>
   - Why: <the exact error / test that failed / breaking change / "no upstream fix released", with evidence>
   - Exposure left open: <the CVEs/GHSAs still present on the current version, with severity, and whether a gateway control covers the attack class (the second CVE arm, CLAUDE.md §0.05)>
   - Plan: <the concrete fix — code change, patch re-anchor, config migration, or which upstream release to wait for>
   - Owner: <dev session / prod session / owner action> · Target: <a weekday this week>
   - Tracking: <Jira key or PR link>
   ```
   An empty 3b must say so explicitly ("everything in scope was updated"). A component that is absent from both 3a and the upgrade table is a failed report (see "EVERYTHING MEANS EVERYTHING" in CLAUDE.md).
4. **Security findings** — ID | severity | component | before | after (FIXED / ACCEPTED-with-reason / OPEN).
5. **Verification evidence** — the actual command outputs for each check in 3.3 and 4.3, trimmed to the relevant lines.
6. **Breaking changes / needs human** — every BLOCKED, HELD BACK, or FAILED item as its own bullet: the specific policy change or breaking change it would require, so this list is a punch list a human can act on directly, not prose to reconstruct one from.
7. **Rollback instructions** — the exact one-line backout command, not prose steps: `bash scripts/sunday-rollback.sh YYYY-MM-DD` (reverts the merge commit on main and redeploys the previous pinned images — see §3.5) if dev merged; `bash reports/sunday/YYYY-MM-DD/rollback.sh` for prod-only image rollback (§4.4 uses this automatically on a failed health check).
8. **Time spent** and whether the 90-minute budget was hit.

As the actual last action of the run, `cat` the finished file to stdout (Hermes captures it for delivery) — a plain read of what's already safely on disk, not a re-composition of it.

### 8. Push notification
Send one `PushNotification` per run, regardless of outcome — a silent run is as bad as a silent report. Include, in this order: the summary line (§7.1), the upgraded/held-back/failed counts, the PR link (or "no PR — aborted before any commit" / "merged — PR #n"), the report path, and the one-line backout command from §7.7. Keep it to what fits a lock-screen notification; the report has the detail.

Never end the run with either stack in a non-healthy state.

### 9. Close the session — the very last action, on every path
The wrapper cannot tell a finished session from a working one: an interactive session never exits by itself, so until 2026-11-01 every run idled until it was killed at the 170-minute budget and was logged TIMED OUT. After the report is on disk and the push notification is sent, use the Write tool to create `reports/sunday/YYYY-MM-DD/session-finished` (today's date). Its first line is the summary status word from §7.1 (`ALL GREEN`, `PARTIAL …`, `ROLLED BACK`, `BLOCKED (<gate>)` or `ABORTED (<reason>)`); a second line may carry the report path. Do this on every path — a clean finish, a PARTIAL, a BLOCKED gate, an early stop after a denial, an abort. The wrapper closes the session within a minute of seeing the file. ABORTED and BLOCKED leave the day retryable for the next scheduled fire (a BLOCKED gate, such as dev's handoff not having landed yet, can open later the same day); ALL GREEN, PARTIAL and ROLLED BACK mark the day done. Write nothing after it.
