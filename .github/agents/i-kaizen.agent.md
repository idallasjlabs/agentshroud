---
name: i-kaizen
description: "Drive continuous improvement by mapping waste, measuring flow efficiency, and proposing incremental process changes. Use in sprint retrospectives or after a production incident to identify systemic friction and prevent recurrence. Produces a prioritized improvement backlog."
---

> **[Copilot Standalone Mode]** Complete this task using direct MCP tool calls.
> Do **not** invoke or reference other agents by name — all capabilities are
> available through the MCP tools configured in `.github/mcp.json`.


# Skill: Kaizen (small, measured improvements)

One problem, one measured change, one check. Large redesigns are not kaizen; take them to `/i-architecture-review` or a project.

## Steps
1. **Pick one problem** from evidence: a retro theme, a repeated incident, an aged ticket, a metric trend. State it with a number ("PR review waits a median 2.5 days").
2. **Go and see.** Look at the actual tickets, PRs, logs or runbook steps involved; do not rely on opinion.
3. **Name the waste** (lean categories): waiting, handoffs, rework/defects, over-processing, unused work in progress, task switching, unused skills, manual repetition.
4. **Find the root cause** with 5 Whys or a fishbone; for incidents use 8D (`/eightd-root-cause-analysis`). Stop at a cause the team can change.
5. **Propose the smallest change** that tests a hypothesis: "If we X, then metric Y moves from A to B within N weeks." Prefer automation and standard work over reminders.
6. **Run it as an experiment** for a fixed period with a named owner and a ticket.
7. **Check the metric.** Keep the change and make it standard work (doc, template, check), adjust it, or drop it. Record the result either way.

## Prioritising the improvement backlog
Score each candidate on impact (time or incidents saved per month) against effort, and pull the top one or two per cycle. Recurring incident causes come first.

## Output
An improvement backlog (problem, evidence, waste type, root cause, hypothesis, owner, ticket, result) and, for completed experiments, the before/after metric.

## Guardrails
- Blameless: causes are systems and process, never people.
- One change at a time per process, or the effect cannot be measured.
- An improvement without a measured result is not finished.
