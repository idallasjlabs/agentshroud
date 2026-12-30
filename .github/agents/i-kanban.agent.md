---
name: i-kanban
description: "Visualize workflow, limit WIP, and optimize cycle time using Kanban boards and flow metrics. Use when managing ongoing operational work (bugs, incidents, support) that does not fit a sprint model — produces board design, WIP limits, and cycle-time analysis."
---

> **[Copilot Standalone Mode]** Complete this task using direct MCP tool calls.
> Do **not** invoke or reference other agents by name — all capabilities are
> available through the MCP tools configured in `.github/mcp.json`.


# Skill: Kanban (flow for operational work)

Use for continuous, interrupt-driven work: bugs, incidents follow-up, support, operations requests. Time-boxed feature delivery belongs in `/i-scrum`.

## Steps
1. **Map the real workflow.** List the states work actually passes through (for example Triage → Ready → In progress → Review → Deploy → Done). Columns mirror reality, not the ideal; add a "Blocked" marker, not a column.
2. **Define entry and exit rules** for each column (for example "Ready: reproducible, priority set, owner named"; "Done: deployed and verified"). Write them on the board.
3. **Set WIP limits.** Start at about the number of people in that state, then lower until work flows without idle time. When a column is full, help finish work downstream instead of starting new work.
4. **Classes of service.** Expedite (incidents, at most 1 at a time, may break WIP), fixed date, standard, intangible (maintenance). Each has an expected handling time.
5. **Measure flow** from the tracker's history, weekly:
   - Cycle time (start → done): 50th and 85th percentile, by class of service.
   - Throughput: items done per week.
   - WIP and work-item age; anything older than the 85th percentile cycle time is a stuck item to discuss.
   - Flow efficiency: active time ÷ total time (see `/i-value-stream-mapping`).
6. **Forecast** with throughput history (for example "85% of weeks we finish at least N items"), not with estimates.
7. **Replenish and review.** Short replenishment meeting to fill Ready; monthly review of metrics and one policy change at a time (`/i-kaizen`).

## Output
Board design (columns, entry/exit rules, WIP limits, classes of service) and a flow report (cycle-time percentiles, throughput, aged items, one recommended change).

## Guardrails
- Do not raise a WIP limit to make the board look healthy; find the bottleneck.
- Metrics describe the system, never individual performance.
- Every expedite item gets a short review afterwards: why it could not wait.
