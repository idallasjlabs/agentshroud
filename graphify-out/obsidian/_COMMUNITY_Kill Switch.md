---
type: community
members: 10
---

# Kill Switch

**Members:** 10 nodes

## Members
- [[._hash_content()]] - code - gateway/ingest_api/ledger.py
- [[.get_entry()]] - code - gateway/ingest_api/ledger.py
- [[.query()]] - code - gateway/ingest_api/ledger.py
- [[.record()]] - code - gateway/ingest_api/ledger.py
- [[Create a new ledger entry          Args             source Source identifier (]] - rationale - gateway/ingest_api/ledger.py
- [[Fetch a single ledger entry by ID          Args             entry_id Entry UUI]] - rationale - gateway/ingest_api/ledger.py
- [[LedgerEntry]] - code - gateway/ingest_api/ledger.py
- [[LedgerQueryResponse]] - code - gateway/ingest_api/ledger.py
- [[Query ledger entries with pagination and filters          Args             page]] - rationale - gateway/ingest_api/ledger.py
- [[SHA-256 hash of content string          Args             content Text to hash]] - rationale - gateway/ingest_api/ledger.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Kill_Switch
SORT file.name ASC
```

## Connections to other communities
- 6 edges to [[_COMMUNITY_KillSwitchMonitor]]
- 4 edges to [[_COMMUNITY_TrustManager]]

## Top bridge nodes
- [[LedgerEntry]] - degree 6, connects to 2 communities
- [[LedgerQueryResponse]] - degree 4, connects to 2 communities
- [[.record()]] - degree 4, connects to 1 community
- [[.query()]] - degree 4, connects to 1 community
- [[.get_entry()]] - degree 3, connects to 1 community