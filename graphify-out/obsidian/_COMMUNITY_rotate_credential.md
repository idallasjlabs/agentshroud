---
type: community
members: 3
---

# rotate_credential

**Members:** 3 nodes

## Members
- [[Trigger manual rotation for a specific credential (owner only).]] - rationale - gateway/web/management.py
- [[post_4]] - code
- [[rotate_credential()]] - code - gateway/web/management.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/rotate_credential
SORT file.name ASC
```

## Connections to other communities
- 1 edge to [[_COMMUNITY_KeyRotationConfig]]
- 1 edge to [[_COMMUNITY_KeyRotationManager]]
- 1 edge to [[_COMMUNITY_ingest_apimain.py]]

## Top bridge nodes
- [[rotate_credential()]] - degree 5, connects to 3 communities
