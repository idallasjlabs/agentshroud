---
type: community
members: 17
---

# Community 110

**Members:** 17 nodes

## Members
- [[.__post_init__()_7]] - code - gateway/security/memory_lifecycle.py
- [[._cleanup_old_actions()]] - code - gateway/security/memory_lifecycle.py
- [[._cleanup_old_threats()]] - code - gateway/security/memory_lifecycle.py
- [[.archive_file()]] - code - gateway/security/memory_lifecycle.py
- [[.enforce_daily_notes_retention()]] - code - gateway/security/memory_lifecycle.py
- [[.enforce_memory_md_size_limit()]] - code - gateway/security/memory_lifecycle.py
- [[.get_recent_actions()]] - code - gateway/security/memory_lifecycle.py
- [[.run_lifecycle_maintenance()]] - code - gateway/security/memory_lifecycle.py
- [[Action taken during retention policy enforcement.]] - rationale - gateway/security/memory_lifecycle.py
- [[Archive a file to the archive directory.]] - rationale - gateway/security/memory_lifecycle.py
- [[Clean up old retention action records.]] - rationale - gateway/security/memory_lifecycle.py
- [[Clean up old threat records.]] - rationale - gateway/security/memory_lifecycle.py
- [[Enforce retention policy for daily notes.]] - rationale - gateway/security/memory_lifecycle.py
- [[Enforce size limit for MEMORY.md file.]] - rationale - gateway/security/memory_lifecycle.py
- [[Get retention actions taken in the last N hours.]] - rationale - gateway/security/memory_lifecycle.py
- [[RetentionAction]] - code - gateway/security/memory_lifecycle.py
- [[Run all lifecycle maintenance tasks.]] - rationale - gateway/security/memory_lifecycle.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Community_110
SORT file.name ASC
```

## Connections to other communities
- 11 edges to [[_COMMUNITY_Community 278]]

## Top bridge nodes
- [[RetentionAction]] - degree 7, connects to 1 community
- [[.archive_file()]] - degree 6, connects to 1 community
- [[.run_lifecycle_maintenance()]] - degree 6, connects to 1 community
- [[.enforce_memory_md_size_limit()]] - degree 5, connects to 1 community
- [[.enforce_daily_notes_retention()]] - degree 4, connects to 1 community