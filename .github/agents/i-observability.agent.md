---
name: i-observability
description: "Instrument systems with metrics, logs, and distributed traces; build Grafana and CloudWatch dashboards and alert rules. Use when deploying new code paths that have no monitoring coverage, or when diagnosing a system that lacks visibility into failures and latency."
---

> **[Copilot Standalone Mode]** Complete this task using direct MCP tool calls.
> Do **not** invoke or reference other agents by name — all capabilities are
> available through the MCP tools configured in `.github/mcp.json`.


# Skill: Observability (metrics, logs, traces, dashboards, alerts)

Goal: anyone on call can answer "is it broken, for whom, since when, and where" from the telemetry alone, without reading code.

## Steps
1. **Inventory the path.** List the components a request or job passes through (for example EventBridge → Step Functions → Glue → S3 → Athena, or DAS → Central DAS → lakehouse). Mark which ones already emit metrics, logs and traces.
2. **Golden signals per component.** Rate, errors, duration (p50/p95/p99), saturation. For batch jobs add: last success time, rows/partitions written, lag behind schedule. For BESS telemetry add: points received vs expected per site, stale-data age.
3. **Metrics.** Name with a stable prefix and units in the name (`etl_rows_written_total`, `job_duration_seconds`). Keep label cardinality bounded: site ID yes, request ID never. Emit counters and histograms, not pre-averaged values.
4. **Logs.** Structured JSON, one event per line, with timestamp (UTC, ISO-8601), level, component, correlation/trace ID, and outcome. Never log secrets, tokens, or personal data; redact at the source.
5. **Traces.** Propagate one trace or correlation ID across every hop (HTTP headers, Step Functions input, Glue job arguments). Sample errors at 100%.
6. **Dashboards.** One overview per service (golden signals, top errors, freshness) and one per component. Every panel has a title that states the question it answers and a unit. Put the SLO line on the relevant panel (`/i-sre`).
7. **Alerts.** Alert on symptoms users feel (error ratio, freshness, SLO burn), not on every cause. Each alert has severity, a runbook link, and an owner. Test it: force the condition in a non-production environment and confirm it fires and resolves.
8. **Cost check.** Estimate log ingestion and metric series volume (CloudWatch charges per GB ingested and per custom metric). Set retention explicitly; no "never expire" log groups.

## Evidence to show
- Before/after coverage table: component × (metrics, logs, traces, alert).
- A screenshot or export of the dashboard, and the alert rule definitions.
- The test that made each new alert fire.

## Output
Instrumentation changes (code and IaC in a PR), dashboard JSON or definitions under version control, alert rules with runbook links, and the coverage table.

## Guardrails
- Dashboards and alert rules live in Git, not only in a console.
- No high-cardinality labels; no secrets in logs, metric labels, or trace attributes.
- Read-only queries against production; new alerts start as "ticket" severity until they have proved they do not flap.
