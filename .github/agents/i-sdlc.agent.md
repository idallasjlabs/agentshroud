---
name: i-sdlc
description: "Enforce SDLC governance: stage gates, artifact tracking, compliance checkpoints (ITIL v4, ISO 20000), and change management records. Use for high-impact changes requiring audit trails, or when preparing for a governance or compliance review. Mandatory for changes touching production data or IAM."
---

> **[Copilot Standalone Mode]** Complete this task using direct MCP tool calls.
> Do **not** invoke or reference other agents by name — all capabilities are
> available through the MCP tools configured in `.github/mcp.json`.


# Skill: SDLC governance (stage gates and audit trail)

Make every high-impact change traceable from request to verified production state. The gate checks themselves are run by the testing agents; this skill makes sure each gate happened and left evidence.

## Stage gates and required evidence
| Stage | Gate owner | Evidence that must exist |
|---|---|---|
| Request | Requester | Jira ticket: problem, outcome, due date, priority |
| Plan | `/i-test-architect`, `/i-pca` or `/i-architecture-review` | Change proposal or ADR: scope, blast radius, rollback, test plan, threat model for security-relevant changes |
| Build | `/i-unit-tdd` | Tests written first; coverage ≥ 80% on changed code |
| Review | `/i-code-reviewer`, `/i-security-scanner` | Impact analysis section, review approval, scan results; ticket key in branch, commits and PR title |
| Verify | `/i-integration-qa`, `/i-system-nfr` | CI green on the head commit; integration/NFR results where applicable |
| Change record | Change owner | ITIL change: type (standard, normal, emergency), risk, schedule, approver, rollback plan, communication |
| Release | `/i-release-gate`, `/i-ps` | Release checklist, backup or snapshot taken, smoke test after deploy |
| Review after | Owner | Post-implementation review for normal/emergency changes; incidents linked |

## Steps
1. Classify the change: standard (pre-approved, repeatable), normal (assessed and approved) or emergency (fix first, record within one working day).
2. Mark it high-impact if it touches production data, IAM/permissions, security controls, customer-facing behaviour or cost over $100/month; high-impact changes need every gate above.
3. Walk the table and link each piece of evidence in the ticket. A missing item is a finding, not a formality.
4. For audits (ISO 20000, ISO 9001), produce a trace for a sample of changes: ticket → PR → CI run → change record → deploy log → verification.

## Output
A gate checklist with links per change (in the ticket or PR), and for reviews an audit trace table with gaps and owners.

## Guardrails
- No production change without a ticket and a rollback plan; emergency changes are recorded afterwards, never skipped.
- Never edit dates or evidence after the fact to make a gate look met; record the exception and who accepted it.
- Least privilege: approvers and deployers are named people or roles, not shared accounts.
