---
name: i-agile
description: "Apply Agile principles to iterative planning, backlog refinement, sprint ceremonies, and velocity tracking. Use when structuring delivery for a feature team, running sprint planning, or coaching on Agile practices. Produces sprint plans, refined backlogs, and delivery forecasts."
---

> **[Copilot Standalone Mode]** Complete this task using direct MCP tool calls.
> Do **not** invoke or reference other agents by name — all capabilities are
> available through the MCP tools configured in `.github/mcp.json`.


# Skill: Agile delivery (backlog, refinement, forecasting)

Use to shape work so it can be delivered in small, testable slices and to forecast honestly. Ceremony mechanics are in `/i-scrum`; flow work is in `/i-kanban`.

## Steps
1. **Outcome first.** Write the goal as a measurable outcome (who benefits, what changes, how it is measured). Work that serves no stated outcome goes to the bottom of the backlog.
2. **Slice vertically.** Break epics into stories that each deliver something usable end to end (thin path through UI/API/data), not by layer. Target: each story done in 1 to 3 days.
3. **Refine to "ready".** A ready item has: a user-facing description, acceptance criteria in Given/When/Then (`/i-test-architect`), dependencies named, size estimated by the team, and no open questions blocking start.
4. **Order the backlog.** By value, risk reduction and dependency, with cost of delay as the tiebreaker. Keep only the next 2 sprints refined; older detail goes stale.
5. **Estimate relatively.** Story points or T-shirt sizes agreed by the people doing the work. Re-estimate only when scope changes, not to fit a date.
6. **Forecast with ranges.** Remaining points ÷ velocity range (low and high of the last 6 sprints) gives a date range, not a date. Update it every sprint and say what changed.
7. **Inspect and adapt.** Each sprint: did the outcome move? Feed what was learned back into the backlog order.

## Output
A refined, ordered backlog (top items ready), a sprint plan or release plan with a forecast range, and the assumptions behind it.

## Guardrails
- Fixed date and fixed scope together is a risk to state, not a plan; offer which one flexes.
- Never inflate or deflate estimates to hit a target; report the honest range.
- Quality is not negotiable to fit scope: the Definition of Done (tests, review, docs) applies to every item.
