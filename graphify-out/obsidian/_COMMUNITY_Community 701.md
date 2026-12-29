---
type: community
members: 4
---

# Community 701

**Members:** 4 nodes

## Members
- [[.body_not_empty()]] - code - gateway/ingest_api/models.py
- [[.subject_not_empty()]] - code - gateway/ingest_api/models.py
- [[EmailSendRequest]] - code - gateway/ingest_api/models.py
- [[Request to send an email through the gateway (P3 channel ownership).      The b]] - rationale - gateway/ingest_api/models.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Community_701
SORT file.name ASC
```

## Connections to other communities
- 1 edge to [[_COMMUNITY_ingest_apimain.py]]
- 1 edge to [[_COMMUNITY_TrustManager]]

## Top bridge nodes
- [[EmailSendRequest]] - degree 5, connects to 2 communities