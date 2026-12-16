---
type: community
members: 8
---

# Community 1398

**Members:** 8 nodes

## Members
- [[._append_contributor_log()]] - code - gateway/security/collaborator_tracker.py
- [[._normalize_preview()]] - code - gateway/security/collaborator_tracker.py
- [[._normalize_username()]] - code - gateway/security/collaborator_tracker.py
- [[.record_activity()]] - code - gateway/security/collaborator_tracker.py
- [[Append one activity entry for any tracked collaborator or the owner. Args…]] - rationale - gateway/security/collaborator_tracker.py
- [[Mirror activity into workspace contributor logs used by daily digests.]] - rationale - gateway/security/collaborator_tracker.py
- [[Normalize previews to single-line safe text for JSONL + markdown mirrors.]] - rationale - gateway/security/collaborator_tracker.py
- [[Normalize username for safe contributor-log tokenization.]] - rationale - gateway/security/collaborator_tracker.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Community_1398
SORT file.name ASC
```

## Connections to other communities
- 4 edges to [[_COMMUNITY_Community 455]]
- 1 edge to [[_COMMUNITY_Community 662]]

## Top bridge nodes
- [[.record_activity()]] - degree 6, connects to 2 communities
- [[._append_contributor_log()]] - degree 3, connects to 1 community
- [[._normalize_preview()]] - degree 3, connects to 1 community
- [[._normalize_username()]] - degree 3, connects to 1 community