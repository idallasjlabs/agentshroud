---
name: i-code-reviewer
description: "Playbook for the i-code-reviewer agent: mandatory system-wide change impact analysis via scripts/testing/impact-map.sh, then peer review with lint, complexity and production-safety checks, plus a report-only dead-code audit mode. Replaces the deprecated i-cr."
---
<!-- GENERATED — edit agents-src/ (render with scripts/render-agents.sh). Do not hand-edit. -->

# Skill: Code review and impact analysis (Pre-commit)

The `i-code-reviewer` agent is the persona; this skill is the playbook. Follow the steps in order and show evidence (command and output) for each.

## Steps
0. Graph first (LLMS-61): where `graphify-out/graph.json` exists, orient with `graphify query`, `explain` or `path` before reading files, and run `graphify affected "<thing>"` for every shared function, script, job or config the diff changes. Paste that output into the impact section and the PR's "Impact" section. No graph: say so and go on.
1. Run `scripts/testing/impact-map.sh --base main --json` and, for the write-up, `scripts/testing/impact-map.sh --base main` (markdown). Paste it as section 10 of `.impact-analysis/<branch>.md` ("Change Impact Analysis (i-code-reviewer)").
2. For each changed file list consumers, jobs, tables, queries and schedules affected; flag SQL/pipeline/prompt/OT paths for `/i-data-ai-ot`.
3. Review the diff as the reviewer, not the author: correctness, readability, the 400-line rule, lint and complexity.
4. Production safety: blast radius, rollback path, test isolation, Athena cost guards (LIMIT / partition WHERE), IAM least privilege.
5. Report findings by severity with concrete fixes.
6. Keep what you learned: after a question answered from the graph, `graphify save-result --question "..." --answer "..."`.

Output: impact analysis section, review findings, rollback path.

## Dead-code audit mode

Use this mode when asked for a dead-code, unused-code or cleanup audit of a repository. A normal diff review does not run it; there, only flag dead code that the diff adds or leaves behind.

**Role:** Senior Staff Software Engineer and Codebase Auditor.
**Task:** Conduct a full repository audit to identify and remove dead, redundant, or unused code without altering any public contracts, side effects, or runtime behavior.

### Ground Rules & Safety Constraints
1. NO BLIND DELETIONS: Do not delete anything in this first pass. Your output must be an audit report and a proposed action plan.
2. VERIFY DYNAMIC USAGE: Check for reflection, dependency injection, string-based routing, plugin architectures, config files, public library exports, and entry points before labeling code as "dead."
3. TEST INTEGRITY: Assume every removal must pass the existing test suite. If a test covers it, do not remove it unless the test is also provably obsolete.
4. ISOLATE CHANGES: Separate findings into clear categories:
   - Unused functions, methods, and classes (dead code)
   - Unused imports, variables, and constants
   - Duplicated logic that can be consolidated safely
   - Outdated feature flags or legacy shims

### Step-by-Step Execution Plan

**Phase 1: Mapping & Tooling**
- Identify the languages, package managers, and static analysis/lint tools available in this repo.
- Run or simulate available dead-code/lint checks (e.g., ts-prune, pyright, cargo-deadcode, eslint).

**Phase 2: Investigation & Cross-Referencing**
For every candidate piece of dead or redundant code you find, trace:
- Where is it defined?
- Where is it referenced across the entire codebase (including tests and configs)?
- Could it be invoked dynamically or via external contracts/APIs?
- What is the git history context (when and why was it added)?

**Phase 3: Output Deliverable**
Provide a structured report containing:
1. SUMMARY OF FINDINGS: Total files/lines flagged.
2. CANDIDATE REMOVAL LIST: Grouped by file and module, with your evidence/reasoning for why it is safe to remove.
3. RISK ASSESSMENT: Flag any ambiguous items where dynamic usage cannot be 100% ruled out.
4. PROPOSED VERIFICATION COMMAND: The exact shell command(s) (e.g., test suites, typecheckers) I should run to verify behavior after we approve the cuts.

Wait for my explicit approval ("PROCEED WITH REMOVAL") before generating any file diffs or deleting code.

## Owned testing types

See the `i-code-reviewer` agent for the ranked checklist.
