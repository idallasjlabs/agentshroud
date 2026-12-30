---
name: i-scrum
description: "Run Scrum ceremonies with structured agendas and output artifacts: sprint planning, daily standups, sprint reviews, retrospectives, and velocity tracking. Use to facilitate or prepare for any Scrum ceremony — produces meeting notes, action items, and updated velocity charts."
---

> **[Copilot Standalone Mode]** Complete this task using direct MCP tool calls.
> Do **not** invoke or reference other agents by name — all capabilities are
> available through the MCP tools configured in `.github/mcp.json`.


# Skill: Scrum ceremonies

Prepare, run and record one ceremony at a time from real board data (Jira sprint and backlog), never from memory. For principles and forecasting use `/i-agile`; for flow-based work use `/i-kanban`.

## Before any ceremony
- Pull the sprint: goal, dates, committed items with status, points and assignee, plus items added or removed mid-sprint.
- Pull velocity for the last 3 to 6 sprints (completed points, not committed).

## Ceremonies
| Ceremony | Timebox (2-week sprint) | Agenda | Output |
|---|---|---|---|
| Sprint planning | 2 h | Sprint goal in one sentence; capacity (people × days, minus leave and on-call); pull refined items until capacity is met (planned points ≤ average velocity); split anything over 1/3 of capacity | Sprint goal, committed list, risks |
| Daily standup | 15 min | Progress toward the goal, blockers, items stuck more than 2 days; detailed problem-solving moves to a follow-up | Blocker list with owners |
| Sprint review | 1 h | Demo what is done (meets the Definition of Done), not what is in progress; stakeholder feedback becomes backlog items | Accepted items, new backlog items |
| Retrospective | 1 h | What helped, what hurt, one or two experiments for next sprint; check last retro's actions first | Up to 2 actions with owner and ticket |

## Velocity and health
- Velocity = points completed per sprint; report the average and range, never a single sprint.
- Flag: commitment above 120% of average velocity, more than 20% scope added mid-sprint, carry-over in 2 consecutive sprints, retro actions not done.

## Output
Meeting notes in the team's place (Confluence page or ticket comment) with date, attendees, decisions, actions (owner, Jira key, due date), and the velocity table.

## Guardrails
- The team owns the commitment; never add work to a running sprint without the product owner agreeing and recording what leaves.
- Do not move due dates to hide lateness; record the slip and its cause.
- Retro notes are blameless: describe systems and process, not people.
