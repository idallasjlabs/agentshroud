---
name: i-architecture-review
description: "Review system architecture for scalability, coupling, failure modes, and alignment with design principles. Use before implementing changes that cross service boundaries, introduce new dependencies, or alter data flows — catches over-engineering, hidden coupling, and blast radius gaps before code is written. Produces an ADR with tradeoffs and risks."
---

> **[Copilot Standalone Mode]** Complete this task using direct MCP tool calls.
> Do **not** invoke or reference other agents by name — all capabilities are
> available through the MCP tools configured in `.github/mcp.json`.


# Skill: Architecture review (produces an ADR)

Run before code is written, when a change crosses a service boundary, adds a dependency, changes a data flow or schema, or changes who can access what. For a single-file change use `/i-pca` instead.

## Inputs
- The proposal in one paragraph: problem, intended outcome, constraints (cost, deadline, compliance).
- Current architecture: components, data stores, interfaces, owners. Draw it (`/i-ti` for a Mermaid diagram from the code) and mark what changes.

## Steps
1. **Restate the problem** and the non-goals. If the problem is unclear, stop and ask; do not review a solution to an unstated problem.
2. **Quality attributes.** Rank what matters for this change (correctness, latency, throughput, cost, operability, security, evolvability). The ranking decides tradeoffs later.
3. **Coupling.** For each new or changed interface: who calls whom, synchronous or async, shared database or contract, versioning plan, what happens when the other side changes. Flag shared mutable state and hidden temporal coupling (job B assumes job A finished).
4. **Failure modes.** For each dependency: what happens when it is slow, down, returns bad data, or returns duplicates. Required answers: timeout, retry with backoff and idempotency, fallback or fail-closed, and who gets alerted.
5. **Scale.** Behaviour at today's load, 10× and 100×. Name every hard limit (API rate limits, Athena query timeout and scan cost, Lambda duration and memory, S3 prefix request rates, partition counts).
6. **Data.** Schema and partition changes, backward compatibility for existing readers, migration and backfill plan, retention, time-zone handling.
7. **Security.** Trust boundaries, authentication between components, least-privilege IAM per role, secrets handling, input validation at each boundary.
8. **Operability and cost.** How it is deployed and rolled back in under 5 minutes, what is monitored (`/i-observability`), monthly cost estimate and the main cost driver.
9. **Alternatives.** At least two real alternatives, including "do nothing" or "simplest thing", each with its tradeoff against the ranked attributes. Call out over-engineering: components with no requirement behind them.

## Output: ADR (Architecture Decision Record)
Title, status (proposed/accepted/superseded), context, decision, alternatives considered, consequences (positive and negative), risks with mitigations, blast radius and rollback, open questions with owners. Store it with the code (for example `docs/adr/NNNN-title.md`) when the repo keeps ADRs; otherwise put it in the PR description.

## Guardrails
- A review finds problems; it does not silently redesign. Present findings and let the owner decide.
- Every claim about a limit or behaviour cites its source (doc link, code path, measurement); unverified assumptions are labelled as such.
- Escalate before acting when the change has cost over $100/month, breaks a public contract, or needs cross-team coordination.
