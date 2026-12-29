---
type: community
members: 10
---

# Community 78

**Members:** 10 nodes

## Members
- [[._get_latest_hash()]] - code - gateway/security/audit_store.py
- [[.compute_content_hash()]] - code - gateway/security/audit_store.py
- [[.compute_entry_hash()]] - code - gateway/security/audit_store.py
- [[.log_event()]] - code - gateway/security/audit_store.py
- [[.verify_hash_chain()]] - code - gateway/security/audit_store.py
- [[Compute SHA-256 hash of event content (excluding hashes).]] - rationale - gateway/security/audit_store.py
- [[Compute entry hash including previous hash (chain).]] - rationale - gateway/security/audit_store.py
- [[Get the entry_hash of the most recent event for chain continuation.]] - rationale - gateway/security/audit_store.py
- [[Log a new audit event with hash chain integrity.          Args             bot_]] - rationale - gateway/security/audit_store.py
- [[Verify the integrity of the hash chain.          The first examined row's prev_h]] - rationale - gateway/security/audit_store.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Community_78
SORT file.name ASC
```

## Connections to other communities
- 7 edges to [[_COMMUNITY_Community 436]]

## Top bridge nodes
- [[.compute_entry_hash()]] - degree 5, connects to 1 community
- [[.log_event()]] - degree 5, connects to 1 community
- [[.verify_hash_chain()]] - degree 4, connects to 1 community
- [[.compute_content_hash()]] - degree 3, connects to 1 community
- [[._get_latest_hash()]] - degree 3, connects to 1 community