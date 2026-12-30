---
name: i-sre
description: "Apply SRE practices: define SLOs, SLIs, and error budgets; reduce operational toil; write runbooks; and facilitate blameless post-mortems. Use when establishing reliability targets for a service, quantifying toil, or running a structured post-mortem after a production incident."
---

> **[Copilot Standalone Mode]** Complete this task using direct MCP tool calls.
> Do **not** invoke or reference other agents by name — all capabilities are
> available through the MCP tools configured in `.github/mcp.json`.


# Skill: Site Reliability Engineering (SRE)

Use this skill to set and defend reliability targets for one named service. During a live incident use `/i-production` first (rollback before analysis); come back here for the post-mortem and the follow-up targets.

## Inputs to collect first
- Service name, owner, users, and the user journeys that matter (for example "operator loads site dashboard", "nightly ETL lands partitions by 06:00 UTC").
- Where the signals already live (CloudWatch, Grafana, Zabbix, Athena logs). If there are none, stop and run `/i-observability` first: an SLO without a measured SLI is a guess.
- The last 30 to 90 days of incidents and pages for the service.

## Steps
1. **SLIs.** For each journey pick one ratio SLI: good events / valid events (availability, latency under a threshold, freshness, correctness). Write the exact query and its data source. No averages: use percentiles or ratios.
2. **SLOs.** Set a target and window per SLI (for example 99.5% over 28 days). Base it on measured history, not aspiration; state what users notice below it.
3. **Error budget.** Budget = 1 − SLO over the window. Write the policy: at 50% burned, review risky changes; at 100%, freeze feature releases for that service until the budget recovers; exceptions only by the owner, written down.
4. **Burn-rate alerts.** Page on fast burn (for example 2% of budget in 1 hour), ticket on slow burn (for example 10% in 3 days). Every alert links a runbook. Delete alerts nobody acts on.
5. **Toil.** List manual, repetitive, automatable work with hours per month. Target under 50% of the team's time; rank automation by hours saved per hour spent.
6. **Runbooks.** One per paging alert: symptom, first three checks (commands), mitigation (rollback first), escalation, how to confirm recovery. Test each runbook once by following it literally.
7. **Post-mortem (blameless).** Timeline in UTC, impact in user terms and budget consumed, contributing causes (systems and process, never people), what went well, action items with owner, Jira key and due date. Use 8D for recurring problems (`/eightd-root-cause-analysis`).

## Evidence to show
- The SLI queries and one current measured value each.
- The alert definitions (rule text) and the runbook links they carry.
- For a post-mortem: the timeline source (logs, chat, deploy history) and the ticket keys created.

## Output
An SLO document per service (journeys, SLIs with queries, SLO targets, error-budget policy, alert rules, runbook index, toil list), or a post-mortem with tracked action items.

## Guardrails
- Read-only against production while measuring; changes to alerting go through a PR.
- Never set a target the current system cannot meet without saying so and planning the work.
- Never move a post-mortem action's due date to hide lateness; re-plan it openly.
