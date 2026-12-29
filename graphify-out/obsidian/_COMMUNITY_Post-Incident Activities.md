---
type: community
members: 10
---

# Post-Incident Activities

**Members:** 10 nodes

## Members
- [[Data Flow Diagram]] - concept - docs/diagrams/03-data.md
- [[Data Lineage Diagram]] - concept - docs/diagrams/03-data.md
- [[Entity Relationship Diagram (ledger, approval_items)]] - concept - docs/diagrams/03-data.md
- [[FR2 Use Control]] - concept - docs/compliance/iec-62443-matrix.md
- [[Kill Switch (freeze  shutdown  disconnect)]] - concept - docs/architecture/PHASE_3A_3B_IMPLEMENTATION.md
- [[Logic Flow — Request Execution]] - concept - docs/diagrams/05-behavior.md
- [[Rendered Data Flow Diagram (PNG)]] - image - docs/diagrams/images/diagram-07-data-flow.png
- [[Rendered ERD Diagram (PNG)]] - image - docs/diagrams/images/diagram-08-erd.png
- [[Sequence Diagram — Telegram Message to Response]] - concept - docs/diagrams/05-behavior.md
- [[State Machine — Approval Queue Item Lifecycle]] - concept - docs/diagrams/05-behavior.md

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Post-Incident_Activities
SORT file.name ASC
```
