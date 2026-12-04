---
type: community
members: 16
---

# ADR-005: SHA-256 Hash Chain Audit Integrity

**Members:** 16 nodes

## Members
- [[ADR-005-sha256-hash-chain-audit-integrity]] - document - docs/architecture/adr/ADR-005-sha256-hash-chain-audit-integrity.md
- [[ADR-005 SHA-256 Hash Chain Audit Integrity]] - concept - docs/architecture/adr/ADR-005-sha256-hash-chain-audit-integrity.md
- [[ADR-005 SHA-256 Hash Chain for Audit Integrity]] - document - docs/architecture/adr/ADR-005-sha256-hash-chain-audit-integrity.md
- [[AuditEntry (data entity)]] - concept - docs/data/data-dictionary.md
- [[Consequences_7]] - document - docs/architecture/adr/ADR-005-sha256-hash-chain-audit-integrity.md
- [[Context_11]] - document - docs/architecture/adr/ADR-005-sha256-hash-chain-audit-integrity.md
- [[Decision_10]] - document - docs/architecture/adr/ADR-005-sha256-hash-chain-audit-integrity.md
- [[Hash Chain Structure_1]] - document - docs/architecture/adr/ADR-005-sha256-hash-chain-audit-integrity.md
- [[Implementation Details]] - document - docs/architecture/adr/ADR-005-sha256-hash-chain-audit-integrity.md
- [[Ledger DB (SQLiteaiosqlite)]] - image - docs/diagrams/images/diagram-02-c4-container.svg
- [[Negative Consequences_6]] - document - docs/architecture/adr/ADR-005-sha256-hash-chain-audit-integrity.md
- [[Positive Consequences_6]] - document - docs/architecture/adr/ADR-005-sha256-hash-chain-audit-integrity.md
- [[Status_9]] - document - docs/architecture/adr/ADR-005-sha256-hash-chain-audit-integrity.md
- [[audit_entries SQLite table]] - code - docs/data/schema-documentation.md
- [[ledger.py (audit trail, SHA-256 hashing)]] - image - docs/diagrams/images/diagram-03-gateway-components.svg
- [[mcp_audit_entries SQLite table]] - code - docs/data/schema-documentation.md

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/ADR-005_SHA-256_Hash_Chain_Audit_Integrity
SORT file.name ASC
```

## Connections to other communities
- 1 edge to [[_COMMUNITY_Audit Ledger (SHA-256 hash only)]]
- 1 edge to [[_COMMUNITY_Gateway ManagementControl-Plane API (v1.3.0)]]
- 1 edge to [[_COMMUNITY_AgentShroud (system, C4 context)]]

## Top bridge nodes
- [[ADR-005 SHA-256 Hash Chain Audit Integrity]] - degree 10, connects to 2 communities
- [[Ledger DB (SQLiteaiosqlite)]] - degree 2, connects to 1 community
