---
name: i-value-stream-mapping
description: "Map end-to-end value delivery to surface bottlenecks, handoff waste, and improvement opportunities. Use during retrospectives or when a delivery process feels slow — identifies where time is lost between ticket creation and production deployment."
---

> **[Copilot Standalone Mode]** Complete this task using direct MCP tool calls.
> Do **not** invoke or reference other agents by name — all capabilities are
> available through the MCP tools configured in `.github/mcp.json`.


# Skill: Value stream mapping (ticket → production)

Measure where elapsed time goes between a request being raised and it running in production, then pick the bottleneck to fix.

## Steps
1. **Scope one stream** with a clear start and end (for example "Jira ticket created → change deployed and verified in production") and one type of work (features, bugs or data fixes; do not mix).
2. **List the steps** in order: triage, refinement, wait for capacity, development, code review, CI, test/QA, approval/change record, deploy, verification. Note who does each and the handoffs between people or teams.
3. **Measure each step** from tool history for a sample of recent items (at least 10): Jira status changes, PR opened → first review → merged, CI durations, deploy logs. Record:
   - Process time (someone actively working)
   - Wait time (queued before the step)
   - %C&A: share of items that arrive complete and accurate (no rework sent back)
4. **Compute totals.** Lead time = sum of process + wait; flow efficiency = process ÷ lead time. Under 15% is common; the wait times are the opportunity.
5. **Draw the map** (Mermaid flowchart via `/i-ti`, or a table): steps left to right, process/wait under each, rework loops as back-arrows.
6. **Find the constraint:** the step with the longest wait or the lowest %C&A. Improving anything else first does not shorten lead time.
7. **Design the future state** for that constraint (smaller batches, automate a handoff, remove an approval that adds no risk control, WIP limits via `/i-kanban`) and turn it into experiments (`/i-kaizen`).

## Output
Current-state map with timings and sample size, the constraint with evidence, future-state proposal, and the tickets for each experiment.

## Guardrails
- Use measured timestamps, not estimates; say how many items were sampled and from what dates.
- Approvals required by governance (ITIL change records, ISO evidence) can be streamlined but not dropped; see `/i-sdlc`.
- Compare the same stream before and after; do not claim improvement from a different sample.
