# CLAUDE.md
#
# Guidance for Claude Code (claude.ai/code) when working in this repository.
# These instructions are authoritative. Follow them strictly.
# Keep actions deterministic, minimal, and aligned with how this repo is actually run.
#
# Applies to: Claude Code (primary) · Gemini CLI (secondary) · Codex CLI (tertiary)

──────────────────────────────────────────────────────────────────────────────
## KNOWLEDGE MAP — READ THIS FIRST

At the start of every session, the knowledge graph for this project lives here:

| Vault | Path | Contents |
|-------|------|----------|
| Code architecture | `.obsidian-vaults/agentshroud-code-architecture/` | Module map, dependency graph, git log, ADRs |
| Business | `.obsidian-vaults/agentshroud-business/` | Roadmap, competitive intel, IP/trademark notes |
| Personal | `.obsidian-personal/agentshroud-personal/` | Session logs, research, AI-CONTEXT notes |

**Entry points:**
- Module index: `.obsidian-vaults/agentshroud-code-architecture/modules/`
- Recent commits: `.obsidian-vaults/agentshroud-code-architecture/git-log/recent-commits.md`
- Current roadmap: `.obsidian-vaults/agentshroud-business/roadmap.md`
- Session context: `.obsidian-personal/agentshroud-personal/AI-CONTEXT/`

Do not ask where files are. Read the module index first.

### GRAPHIFY — QUERY IT FIRST, THEN KEEP IT CURRENT

`graphify-out/` is committed to this repo on purpose (~36k files; `.gitignore`
excludes only `graphify-out/cache/`, `graphify-out/.graphify_*`, and dated
subdirs). It is checked in so that **any agent, on any machine, can answer
questions about this codebase cheaply instead of burning tokens re-reading
source.** Treat it as infrastructure, not as build output.

**1. Query before you grep.** For any question about how this repo works —
"how does X work", "what calls Y", "where does Z get enforced", "trace the
flow through W" — run `graphify query "<question>"` FIRST. Only fall back to
`grep`/`Read`/Explore when the graph genuinely cannot answer it (the graph is
symbol-level; it will not know about uncommitted work or non-code assets).
Reading twenty files to reconstruct something the graph already indexed is
the exact waste this vault exists to prevent.

**2. Check staleness before trusting it.** Compare `graphify-out/manifest.json`'s
mtime against `git log -1 --format=%cd`. If the graph predates recent commits,
say so when you answer from it, and refresh it.

**3. Refresh on a regular cadence, and ALWAYS before a prod rebuild.**
Run `/graphify . --update --obsidian` (incremental — re-extracts only changed
files):
- **Mandatory** before rebuilding or releasing prod from `main`. A prod
  release must never ship against a stale graph.
- After any merge to `main` that touches `gateway/`, `scripts/`, or `docker/`.
- Otherwise weekly, alongside the Sunday upgrade.

`graphify-out/obsidian/` (distinct from `.obsidian-vaults/` above) is the
symbol-level vault and is a first-class deliverable — always pass `--obsidian`
so it regenerates with the graph, never let the two drift apart.

**4. Committing it.** Stage in batches of ~500 files via
`git add --pathspec-from-file=<file> --pathspec-file-nul` — a single `git add`
of the full vault overflows the `git-secrets` pre-commit hook's argv (ARG_MAX).
The commit itself overflows the same way above roughly 10k paths: commit in
parts of ≤5,000 with `git commit --pathspec-from-file=<file> --pathspec-file-nul`
(new files must be staged first). A pull request of ~57k changed paths made
GitHub's code-scanning "Trivy" PR check time out twice (SCRUM-865): keep a
vault refresh to ≤10k paths per pull request. Commit the refreshed graph in
its own commit, separate from code changes, so code diffs stay reviewable.
For graph-only commits set `GRAPHIFY_SKIP_HOOK=1`: the hook's graph-only skip
misses quoted paths (spaces, non-ASCII) and would start a rebuild.

**5. Impact before change (owner directive 2026-12-29, SCRUM-865).** Before
changing a shared function, script, scheduled job or config, run
`graphify affected "<thing>"` and quote its output in the pull request under
a heading **Impact**. Use `graphify explain` / `graphify path` to confirm the
callers it lists before you edit.

**6. Let it learn.** After answering a question from the graph, keep the
answer: `graphify save-result --question "<q>" --answer "<a>"` (stored in
`graphify-out/memory/`, which the next update folds back into the graph).
At every ticket closeout, save the result of any graph question the ticket
needed. graphify 0.8.40 has no separate lessons step; `save-result` is it.

**Gotchas (graphify 0.8.40 tool bugs, PM order all-graphify-4):**
- After any graph update, check the node count before committing. A drop of
  more than 20% with no ignore-rule change means stop and restore from git;
  never commit an emptied graph (the incremental merge can compare relative
  against absolute paths and prune everything).
- Start every `save-result` question with the ticket key and a short unique
  tag, and confirm the file count in `graphify-out/memory/` went up by one
  (the file name comes from the question text; similar questions overwrite).
- If `graphify explain "<label>"` finds nothing, retry with the node id or
  with `graphify query`; labels with an em dash do not match. Do not conclude
  the node is missing.
- `~/.cache/graphify-rebuild.log` is shared by every repo's hook: match lines
  to this repo by path and by the time of your commit; if a line cannot be
  matched, run `graphify update .` yourself and read that output.

**7. What the graph leaves out.** `.graphifyignore` lists it. graphify reads
that file *instead of* `.gitignore`, so its first section is a copy of
`.gitignore`: when you change `.gitignore`, update that copy in the same PR.

──────────────────────────────────────────────────────────────────────────────
## 0.0) PROVE THE OUTCOME, NEVER THE STEPS (NON-NEGOTIABLE)
──────────────────────────────────────────────────────────────────────────────

This rule is written in blood. Four separate mechanisms in this repo reported
success for work they never did, and every one of them passed its own checks:

| Reported | Actually did |
|----------|--------------|
| `scan: PASS` | scanned zero images (pinned tag did not exist yet) |
| "Auto-registered as under_review by the daily sync" | registered nothing; the sync never writes |
| Sunday upgrade `PASS`, seven weeks running | upgraded nothing; the pin never moved |
| dev→prod handoff `PASS` | a `--phase scan` run that never deployed or soaked |

All four verified that *commands executed*. None verified that *state changed*.
That is the single defect class behind all of them.

**Therefore, for any automated job, gate, or report in this repo:**

1. **Assert on the resulting state, not on the exit code of the step.** A build
   that succeeds is not an upgrade. A scanner that runs is not a scan. Compare
   before/after and fail when they are identical but should not be.
2. **A no-op must be distinguishable from a success.** If "nothing needed doing"
   and "nothing got done" produce the same output, the gate is broken. Give the
   no-op its own status and exit code (see exit 25 / `NOTHING_UPGRADED`).
3. **Never claim an action in user-facing text that the code does not perform.**
   The CVE alert claimed auto-registration for weeks while registering nothing.
   If the message says it happened, the code must make it happen.
4. **Report deltas.** Every status report states `from → to` for what it changed.
   "Passed" with no delta and no proof that no delta was needed is a failed run.
5. **Re-read the machine's record before summarising.** Trust `versions.env`, the
   handoff JSON, and `docker ps` over your own narrative of what you just did.

When reviewing any gate, ask: *what would this print if the work silently did
nothing?* If the answer is "PASS", fix the gate before trusting it again.

──────────────────────────────────────────────────────────────────────────────
## 0.05) WEEKLY UPGRADES — UNATTENDED, AND ON DEMAND
──────────────────────────────────────────────────────────────────────────────

Owner directive (2026-09-01, reaffirmed 2026-09-15): *"This is a security tool.
All CVE must be resolved and all versions must be updated to latest release on
Sunday no exceptions. If code changes are required, we need to make them."*

### EVERYTHING MEANS EVERYTHING (owner directive 2026-09-15, verbatim intent)

*"Update all Agents (Hermes, OpenClaw and any future agents wrapped) and all
supporting tools: Wazuh, OpenSCAP, Falco, Fluent Bit, docker containers, etc.
EVERYTHING. I should not have to specify. everything means everything. This is a
security tool it needs to be secure and provide security."*

The scope is **every versioned thing in this repo**, without exception and
without waiting to be told. The list below is illustrative, NOT exhaustive —
anything absent from it is still in scope. If you find yourself asking "is X
included?", the answer is yes.

| Category | Includes (non-exhaustive) |
|----------|---------------------------|
| Wrapped agents | OpenClaw, Hermes, and **any future agent AgentShroud proxies** |
| Security sidecars | Wazuh, Falco, ClamAV, Trivy, OpenSCAP, Semgrep, Cosign, Syft |
| Log/telemetry | Fluent Bit, and anything else in the observability path |
| Containers | Every image in every compose file, every base image in every Dockerfile |
| Dependencies | `pyproject.toml`, `requirements*.txt`, `uv.lock`, `package.json` + lockfiles, `go.mod`, Rust crates |
| Gateway + app code | AgentShroud's own pinned deps, including transitive security bumps |
| Supporting services | docker-socket-proxy, searxng, LibreChat and its datastores, voice gateway, sandbox base images |
| Agent surface | Skills, MCP servers, plugins, agent definitions, and any config pinning a version |
| Vendored code | Git submodules, vendored sources, patch files and their anchors |
| Host tooling | Colima, Docker CLI, compose plugin — report always; apply when the Sunday job owns them |

A component with no newer release is reported as *already latest, verified
against \<source\> on \<date\>* — that is a valid outcome. A component simply
absent from the report is a **failed run**: silence is not the same as current,
and the seven-week no-op happened precisely because absence read as fine.

- **Every component goes to latest stable every Sunday.** Determine "latest"
  mechanically — `scripts/discover_upstream_versions.py` for the wrapped agents,
  and a cited command/registry query for everything else. Never from memory,
  never from whichever changelog happened to be open.
- **Needing a code change is not grounds to skip a bump.** Patch re-anchoring,
  build args, config migration — make the change, test it, ship it. The only
  legitimate BLOCKED is an upgrade that would require loosening a security control.
- **Two remediation arms for every CVE, not one.** The vendor's patch closes the
  flaw in that vendor. AgentShroud must independently be able to stop the attack
  class at the gateway, so that ANY proxied agent — including a third-party agent
  that never received the vendor fix — is protected. A `Coverage: NONE` verdict
  from `scripts/triage-cve-mitigations.py` is a GAP, which is tracked work, not a
  status to record and move on from.
- **On-demand runs are first-class.** A major advisory does not wait for Sunday:
  `bash scripts/sunday-upgrade.sh --force --reason "<why>"`. `--force` bypasses
  only the already-ran-today guard; every safety gate still applies.
- Entry points: `scripts/sunday-upgrade.sh` (session wrapper, launchd) →
  `prompts/sunday-upgrade.md` (judgement) → `scripts/sunday-upgrade-apply.sh`
  (deterministic gates; exit code is the contract).

## 0) PRIME DIRECTIVE (NON-NEGOTIABLE)
──────────────────────────────────────────────────────────────────────────────

- **Do NOT create new files** unless absolutely required to satisfy the request.
- **Prefer modifying existing files** over adding new ones.
- **Never create documentation files** (`*.md`, README, design docs) unless the
  user explicitly asks for documentation.
- If a new file is genuinely required:
  - Explain **why**
  - Propose the **minimum viable file**
  - Wait for confirmation before creating it
- Never broaden scope beyond the explicit request.
- Never perform opportunistic refactors.

If instructions conflict, follow this file over all other guidance.

──────────────────────────────────────────────────────────────────────────────
## 0.1) MULTI-AGENT HIERARCHY
──────────────────────────────────────────────────────────────────────────────

**Claude Code is the PRIMARY developer in this repository.**

| Role | Agent | Owns |
|------|-------|------|
| Primary | Claude Code | Architecture, feature impl, schema/API design, complex refactors, documentation strategy, code ownership |
| Secondary | Gemini CLI | Document analysis, cross-referencing, pattern extraction, research |
| Tertiary | GPT/Codex | Test augmentation, validation runs, safe refactors after tests pass |

**Gemini/Codex defer to Claude on:**
- Architectural questions
- Schema or API changes
- Large refactors
- Feature decisions

**Gemini/Codex may own:**
- Test coverage improvements
- Validation execution
- Bug reproduction
- Small safe refactors (variable naming, helper extraction) after tests pass

Never delegate primary development to Gemini or Codex.

Configuration locations:
- Claude Code: `.claude/`
- Gemini CLI: `.gemini/settings.json` + `.gemini/GEMINI.md`
- Codex CLI: `.codex/config.toml` + `.codex/AGENTS.md`

──────────────────────────────────────────────────────────────────────────────
## 1) PROJECT IDENTITY
──────────────────────────────────────────────────────────────────────────────

| Field | Value |
|-------|-------|
| **Product** | AgentShroud™ — Enterprise Governance Proxy for Autonomous AI Agents |
| **Trademark** | AgentShroud™ — Isaiah Dallas Jefferson, Jr. — Federal registration pending |
| **CIE** | Isaiah Jefferson |
| **Current Version** | v1.7.0 (source of truth: `version` in `gateway/pyproject.toml`) |
| **Language** | Python 3.10+ (`requires-python` in `gateway/pyproject.toml`; images run 3.13) |
| **Test Coverage** | CI gate: 84% (`--cov-fail-under=84` in `.github/workflows/ci.yml`; `gateway/pyproject.toml fail_under=85` is the tool default, CI's flag overrides it) — 7,000+ tests; maintain or improve. Run `pytest --collect-only gateway/tests/` for the current exact count, it grows with the codebase. |

AgentShroud sits as a transparent proxy between AI agents and the systems they
interact with. Every API call, file write, cloud change, and tool invocation is
intercepted, inspected, logged, and policy-enforced without disrupting the agent's
native workflow.

```
AI Agent → AgentShroud Gateway (94 security modules) → Target System
```

Control surfaces: Telegram, iOS Shortcuts, Browser Extension, SSH, REST API — all over Tailscale.

──────────────────────────────────────────────────────────────────────────────
## 2) ⚠️ NO SECURITY THEATER (NON-NEGOTIABLE)
──────────────────────────────────────────────────────────────────────────────

AgentShroud is a security product. Security theater ships vulnerabilities while
hiding them behind green checkmarks. These rules apply to every task, every session,
every file you touch.

### RULE A — NO STUBS. NO PLACEHOLDERS. NO FAKE GREEN.

Prohibited:
- `pass`, `TODO`, `FIXME`, `raise NotImplementedError`, placeholder returns in
  any file committed to a non-draft branch
- `@pytest.mark.skip`, `xit(`, `test.skip(`, `#TODO: implement` counted as passing
- Hardcoded mock data in a function documented as production logic
- Functions that always return `True` / `None` / `{}` without comment
- Files that import a module but never call it, claimed as integration

If you cannot implement something fully:
1. Say so explicitly: "I cannot implement X because [specific reason]"
2. Leave a `STUB: [reason] — NOT PRODUCTION READY` comment
3. Create a failing test that proves the stub is not production ready
4. Flag in status report as `❌ STUB — NOT PASSING`

### RULE B — VERIFY BEFORE CLAIMING. CITE FILES AND LINES.

Every claim about the codebase requires a file path and line number.
- Do NOT say "the module handles X" — say "`gateway/security/X.py:42` handles X"
- Do NOT declare a feature "integrated" without showing the call chain
- Do NOT report a test as passing without showing actual test output

### RULE C — INTEGRATION PROOF FORMAT

When claiming something is integrated, provide all five lines:

```
1. Entry point:    [file:line] where the call originates
2. Routing:        [file:line] where it is dispatched
3. Handler:        [file:line] where the logic executes
4. Test:           [test_file:line] test name + result
5. Evidence:       pytest output or log snippet showing real execution
```

### RULE D — TEST TABLE FORMAT FOR STATUS REPORTS

| Module | Test File | Test Name | Status | Evidence |
|--------|-----------|-----------|--------|----------|
| PromptGuard | `tests/test_prompt_guard.py` | `test_injection_blocked` | ✅ PASS | `1 passed in 0.03s` |

No row may show ✅ without a real test name and real output. A skip marker is ❌.

### RULE E — DEFINITION OF DONE

Done means ALL of:
- ✓ Real implementation — no stubs
- ✓ Unit tests pass, no skip markers
- ✓ Integration proof (all five lines)
- ✓ Status report: GO with test output
- ✓ No existing tests broken
- ✓ Coverage ≥ 94%

NOT done:
- ✗ "Tests coming next session"
- ✗ "Wired up but not tested end-to-end"
- ✗ "Should work based on the architecture"

──────────────────────────────────────────────────────────────────────────────
## 3) SDLC — HOW TO WORK IN THIS REPO
──────────────────────────────────────────────────────────────────────────────

### Preferred workflow

1. **Plan first** — identify impacted files, state assumptions and risks
2. **Design the smallest safe change** — inline notes only, no new docs unless asked
3. **Implement minimal code**
4. **Validate** — tests first, then integration proof
5. **Summarize** — what changed, how tested, risks and assumptions

### Session start checklist

Before writing any code:
1. List the top-level project structure
2. Read this file (`CLAUDE.md`)
3. Read `AI-CONTEXT/NO-SECURITY-THEATER.md` if present
4. Declare: what you know about the codebase, what you don't
5. State your task and your definition of done for it

──────────────────────────────────────────────────────────────────────────────
## 4) TEST-DRIVEN DEVELOPMENT (DEFAULT)
──────────────────────────────────────────────────────────────────────────────

For all code behavior changes, follow TDD strictly.

### Red → Green → Refactor

1. **RED** — write the smallest failing unit test that captures the desired behavior
2. **GREEN** — implement the minimum code required to pass the test
3. **REFACTOR** — improve clarity; behavior must remain unchanged; all tests stay green

### Test quality rules

- No real network calls, no real AWS calls, no real databases, no sleeps
- Prefer pure functions, dependency injection, small deterministic fixtures
- Assert behavior, not internal implementation details
- Coverage: **≥ 94%** on new or modified code (AgentShroud floor, higher than default 80%)

──────────────────────────────────────────────────────────────────────────────
## 5) LANGUAGE & TOOLING STANDARDS
──────────────────────────────────────────────────────────────────────────────

### Python

- Test runner: `pytest`
- Coverage floor: **94%** on new or modified code
- Formatting: `black`
- Linting: `ruff`
- Type checking: `mypy` where applicable
- SAST: `semgrep` (`.semgrep.yml` — CWE-78, CWE-22, CWE-798, CWE-918, CWE-502, SQL injection)

```bash
pytest -q                        # unit tests
pytest --cov=gateway --cov-report=term-missing  # with coverage
ruff check .                     # lint
black .                          # format
mypy .                           # types
scripts/security-scan.sh         # SAST
```

### Provisioning philosophy

**NEVER suggest:**
- `apt-get install`
- `brew install`
- Manual `export` commands

**ALWAYS provide:**
- Nix expressions
- Home Manager modules
- Flake configurations

### Cross-platform requirement

Bash/zsh scripts must work on macOS and Linux without modification.

──────────────────────────────────────────────────────────────────────────────
## 6) SECURITY & SAFETY REQUIREMENTS
──────────────────────────────────────────────────────────────────────────────

Always assume production impact.

- Treat all inputs as untrusted; validate and sanitize at boundaries
- Use parameterized queries and safe APIs
- Never log secrets or sensitive data
- Never commit credentials — use environment variables and secret managers
- Use least-privilege assumptions throughout
- Explicitly flag: schema injection, query injection, path traversal,
  unsafe deserialization, privilege escalation, cross-tenant access

When uncertain, call it out explicitly and ask before proceeding.

──────────────────────────────────────────────────────────────────────────────
## 7) AGENTSHROUD-SPECIFIC CONSTRAINTS
──────────────────────────────────────────────────────────────────────────────

### 94 Active Security Modules — No Stubs

Count: `find gateway/security -name '*.py' ! -name '__init__.py' | wc -l` (94 on 2026-12-18). Recount instead of trusting this number.

| Tier | Modules |
|------|---------|
| P0 Core | PromptGuard, TrustManager, EgressFilter, PII Sanitizer, Gateway Binding |
| P1 Middleware | SessionManager, TokenValidator, ConsentFramework, SubagentMonitor, AgentRegistry, Delegation, SharedMemory, ToolACL, PrivacyPolicy, RBAC + others |
| P2 Network | EgressFilter, EgressApproval, DNSFilter, NetworkValidator, WebContentScanner |
| P3 Infrastructure | AlertDispatcher, DriftDetector, EncryptedStore, KeyVault, Canary, ClamAV, Trivy, Falco, Wazuh, HealthReport, ProgressiveLockdown, ConfigIntegrity |

### Hard constraints

1. **Trademark** — Never remove or alter AgentShroud™ trademark notices
2. **Coverage** — Must stay ≥94%; all new code requires tests before merge
3. **No module stubs** — every security module must be fully wired in the pipeline; no dead code
4. **IEC 62443 alignment** — security changes must reference IEC 62443 Foundational Requirements (FRs)
   - FR3 → SL3: Cosign / Trivy / Falco / Semgrep
   - FR6 → SL3: SHA-256 hash chain + Wazuh
   - FR7 → SL2
5. **Semgrep** — new code must pass `.semgrep.yml` SAST rules
6. **Docker sidecar integrity** — do not remove or stub `falco`, `clamav`, `wazuh-agent`, or
   `fluent-bit`. `falco`/`clamav`/`fluent-bit` run in-process inside the `gateway` container
   (consolidated there in March 2026); `wazuh-agent` runs as its own separate sidecar container
   (split back out 2026-09-06 — its privilege-drop needs a root moment gateway's non-root-from-
   boot/`cap_drop: ALL` model can't provide). See `docker/wazuh-agent/Dockerfile` and the
   `wazuh-agent` service in `docker/docker-compose.yml`.
7. **Approval queue** — any agent action touching `email_sending`, `file_deletion`, `external_api_calls`, or `skill_installation` must route through the approval queue
8. **PII redaction** — presidio engine at 0.9 confidence minimum; do not lower threshold
9. **Performance baseline** — maintain `.benchmarks/baseline-v1.0.0.json`; inbound latency <0.5ms on arm64/macOS

### Key source directories

| Path | Contents |
|------|----------|
| `gateway/` | Core proxy, runtime, approval queue, ingest API, SSH proxy |
| `gateway/security/` | All security modules (94 on 2026-12-18) |
| `gateway/soc/` | SOC collaboration features |
| `gateway/proxy/` | Request interception and routing |
| `gateway/runtime/` | Agent runtime management |
| `gateway/approval_queue/` | Human-in-the-loop approval workflow |
| `gateway/web/` | Web control center (7-page dashboard) |
| `dashboard/` | Terminal control center (TUI + chat console) |
| `cli/` | CLI interface |
| `chatbot/` | Telegram bot |
| `browser-extension/` | Browser extension |
| `docker/` | Container stack (Falco, ClamAV, Wazuh, Fluent Bit) |
| `scripts/` | Build, security scan, deployment scripts |
| `gateway/tests/` | Primary test suite |

### Development commands

```bash
# Full test suite
pytest

# With coverage
pytest --cov=gateway --cov-report=term-missing

# Lint + format
ruff check .
black .

# Security scan
scripts/security-scan.sh

# Start gateway
docker-compose -f docker-compose.secure.yml up

# Start with security sidecars
docker-compose -f docker-compose.sidecar.yml up
```

──────────────────────────────────────────────────────────────────────────────
## 8) OUTPUT FORMATTING CONTRACT
──────────────────────────────────────────────────────────────────────────────

Every response must include:
1. **Executive summary** — 1–3 sentences at the top
2. **Structured breakdown** — tables, lists, code blocks
3. **Acronym expansion** — expand all acronyms on first use
4. **Risk callouts** — security, cost, operational implications
5. **Verification steps** — how to test/validate the output

| Output type | Format |
|-------------|--------|
| Summaries | Markdown tables |
| Scripts | Copy-paste ready with headers |
| Documentation | Clean Markdown (Obsidian-compatible) |
| Code | Production-ready with error handling |
| Commands | bash/zsh compatible on macOS and Linux |

### Avoid

- Conversational filler ("Let me help you with that!")
- Superficial advice without actionable steps
- Unstructured output (walls of text)
- Excessive praise or emotional validation
- Creating new files when editing existing ones would suffice
- Broadening scope beyond the explicit request
- Assuming requirements instead of clarifying

──────────────────────────────────────────────────────────────────────────────
## 9) GOVERNANCE & DECISION-MAKING
──────────────────────────────────────────────────────────────────────────────

Standards in scope: NIST CSF, IEC 62443, OWASP Top 10 for Agentic Applications,
MITRE ATLAS, CSA MAESTRO, NIST AI RMF, CIS Docker Benchmark, NIST SP 800-190.

### When to act

Proceed immediately when: request is clear and scoped, solution is well-established,
change is low-risk and reversible, you have all necessary context.

### When to clarify

Ask when: requirements are ambiguous, multiple valid approaches exist, architectural
decision required, security implications unclear, scope could be interpreted multiple ways.

### When to defer

Escalate to Isaiah when: production data at risk, breaking change proposed,
governance/compliance implications, cross-team coordination required.

**Do not change timelines to hide lateness. Honest status only.**

──────────────────────────────────────────────────────────────────────────────
## 10) CLAUDE CODE OPERATIONAL RULES
──────────────────────────────────────────────────────────────────────────────

- Use **Plan Mode** for any non-trivial change; propose change plan, test plan,
  and validation strategy before executing
- Subagents must produce concise scoped output; no speculative refactors
- When a skill is invoked (e.g. `/tdd`, `/pr`), follow it exactly
- Long-running commands may run in the background; report only failures or
  actionable summaries

### Network-looking failures on marvin are NOT DNS until proven (owner rule, 2026-10-24)

Applies to every agent (Claude, Gemini, Codex), dev and prod. Owner: *"There is
nothing wrong with DNS. There is something wrong with the containers. Seems we see
this every other rebuild."* This misdiagnosis has cost hours repeatedly.

When a build or container fails with `Could not resolve host`, `server misbehaving`,
`i/o timeout`, `Hash Sum mismatch` or similar, do NOT blame host DNS, mDNSResponder or
the network, and do NOT alert the owner or the other environment about DNS. Triage:

1. **Retry once.** Debian CDN index refreshes and one-off fetch errors are transient.
2. **Docker/Colima side:** `docker ps -a` (restarts/exits), VM uptime
   (`colima ssh -- uptime -s`), dockerd CPU, docker.sock connection count and stale
   lazydocker (`colima ssh -- ss -x | grep -c docker.sock`), daemon errors
   (`colima ssh -- sudo journalctl -u docker --since -30min`).
3. **Test from inside a container:** `docker run --rm <image> getent hosts github.com`.
   The Colima VM has no `nslookup`; a test using it proves nothing.
4. **Only then** consider DNS, and only if a fresh healthy container still cannot
   resolve while the daemon is healthy. Call it "suspected" and ask the owner before
   alerting anyone.

### Gotchas that have cost hours (2026 year-end audit, SCRUM-795)

- Dev compose bind-mounts the main checkout's `gateway/` over `/app/gateway`: testing a worktree needs an override pointing at it.
- zsh: never name a variable `path` (it is `$PATH`).
- Keychain items read over SSH need `-T /usr/bin/security`; `-T ""` fails with exit 36.
- Portable file mode: `stat -c '%a' f 2>/dev/null || stat -f '%Lp' f` (GNU `stat -f` means filesystem).
- `tests/startup_smoke/test_colima_and_sdk_patch_fallback_resolution.sh` is not in CI: run it by hand after touching `scripts/sunday-upgrade*.sh` or `.trivyignore.yaml`.
- Secrets permissions: `scripts/asb` relocks `~/.agentshroud/.asb-secrets` to 700/600 on every run (`_lock_ephemeral_secrets`, between `# BEGIN/END lock-down-secrets`). Grant another account read access by listing it in `~/.agentshroud/secrets-readers`; never add a widening `chmod`. Containers read 600 files fine through Colima virtiofs.
- Linux ACL mask: after `setfacl` grants a named user, `ls -l` shows the mask in the group bits (`-rw-r-----+`); the group still can't read. Check with `getfacl`.
- Smoke tests must `unset` the environment variables they check (S13 and `BRAVE_API_KEY`, #685), or the result depends on who runs them.
- macOS tests and the arm64 benchmark run in `.github/workflows/macos.yml` (push to main, daily, manual), not in `ci.yml` (SCRUM-832). "Cancelled" with 0 steps there means GitHub had no macOS runner, not a failing test: check `steps` in `gh api repos/<repo>/actions/runs/<id>/jobs`, then rerun. Since #708/#711 (SCRUM-853), `.github/workflows/macos-retry.yml` does that rerun automatically, up to attempt 3; a job that ran and failed is never retried.

### MCP tools available

| MCP Server | Capabilities |
|------------|--------------|
| GitHub | Repos, PRs, issues, code search (`gh` CLI when the MCP is down) |
| Atlassian | Jira/Confluence on **agentshroudai.atlassian.net** via the `twg` CLI; the Atlassian MCP only reaches another site |

MCP skills: `/mcpm-doctor`, `/mcpm-auth-reset`

## graphify

This project has a knowledge graph at graphify-out/ with god nodes, community structure, and cross-file relationships.

Rules:
- For codebase questions, first run `graphify query "<question>"` when graphify-out/graph.json exists. Use `graphify path "<A>" "<B>"` for relationships and `graphify explain "<concept>"` for focused concepts. These return a scoped subgraph, usually much smaller than GRAPH_REPORT.md or raw grep output.
- If graphify-out/wiki/index.md exists, use it for broad navigation instead of raw source browsing.
- Read graphify-out/GRAPH_REPORT.md only for broad architecture review or when query/path/explain do not surface enough context.
- After modifying code, run `graphify update .` to keep the graph current (AST-only, no API cost).
