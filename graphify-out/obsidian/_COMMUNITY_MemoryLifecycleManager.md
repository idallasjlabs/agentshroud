---
type: community
members: 36
---

# MemoryLifecycleManager

**Members:** 36 nodes

## Members
- [[dot-__init__()_16]] - code - gateway/security/memory_lifecycle.py
- [[dot-__post_init__()_1]] - code - gateway/security/memory_lifecycle.py
- [[dot-__post_init__()_2]] - code - gateway/security/memory_lifecycle.py
- [[dot-_cleanup_old_actions()]] - code - gateway/security/memory_lifecycle.py
- [[dot-_cleanup_old_threats()]] - code - gateway/security/memory_lifecycle.py
- [[dot-archive_file()]] - code - gateway/security/memory_lifecycle.py
- [[dot-enforce_daily_notes_retention()]] - code - gateway/security/memory_lifecycle.py
- [[dot-enforce_memory_md_size_limit()]] - code - gateway/security/memory_lifecycle.py
- [[dot-get_lifecycle_status()]] - code - gateway/security/memory_lifecycle.py
- [[dot-get_recent_actions()]] - code - gateway/security/memory_lifecycle.py
- [[dot-get_recent_threats()]] - code - gateway/security/memory_lifecycle.py
- [[dot-run_lifecycle_maintenance()]] - code - gateway/security/memory_lifecycle.py
- [[dot-sanitize_content()]] - code - gateway/security/memory_lifecycle.py
- [[dot-scan_content_for_threats()]] - code - gateway/security/memory_lifecycle.py
- [[dot-validate_memory_write()]] - code - gateway/security/memory_lifecycle.py
- [[Action taken during retention policy enforcement.]] - rationale - gateway/security/memory_lifecycle.py
- [[Any_5]] - code
- [[Archive a file to the archive directory.]] - rationale - gateway/security/memory_lifecycle.py
- [[Clean up old retention action records.]] - rationale - gateway/security/memory_lifecycle.py
- [[Clean up old threat records.]] - rationale - gateway/security/memory_lifecycle.py
- [[ContentThreat]] - code - gateway/security/memory_lifecycle.py
- [[Detected threat in memory file content.]] - rationale - gateway/security/memory_lifecycle.py
- [[Enforce retention policy for daily notes.]] - rationale - gateway/security/memory_lifecycle.py
- [[Enforce size limit for MEMORY.md file.]] - rationale - gateway/security/memory_lifecycle.py
- [[Get current lifecycle management status.]] - rationale - gateway/security/memory_lifecycle.py
- [[Get retention actions taken in the last N hours.]] - rationale - gateway/security/memory_lifecycle.py
- [[Get threats detected in the last N hours.]] - rationale - gateway/security/memory_lifecycle.py
- [[Manages memory file lifecycle and content security.]] - rationale - gateway/security/memory_lifecycle.py
- [[MemoryLifecycleManager]] - code - gateway/security/memory_lifecycle.py
- [[Path_7]] - code
- [[RetentionAction]] - code - gateway/security/memory_lifecycle.py
- [[Run all lifecycle maintenance tasks.]] - rationale - gateway/security/memory_lifecycle.py
- [[Sanitize content by removingredacting threats.]] - rationale - gateway/security/memory_lifecycle.py
- [[Scan memory file content for security threats.]] - rationale - gateway/security/memory_lifecycle.py
- [[Test Memory Lifecycle and Integrity]] - code - gateway/tests/test_memory_lifecycle.py
- [[Validate content before writing to memory file.]] - rationale - gateway/security/memory_lifecycle.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/MemoryLifecycleManager
SORT file.name ASC
```

## Connections to other communities
- 9 edges to [[_COMMUNITY_test_memory_lifecycle.py]]
- 4 edges to [[_COMMUNITY_TestMemoryLifecycleManager]]
- 2 edges to [[_COMMUNITY_lifespan.py]]
- 2 edges to [[_COMMUNITY_MemoryIntegrityMonitor]]
- 1 edge to [[_COMMUNITY_deep_security_test]]
- 1 edge to [[_COMMUNITY_PIIConfig]]
- 1 edge to [[_COMMUNITY_MiddlewareManager]]

## Top bridge nodes
- [[MemoryLifecycleManager]] - degree 28, connects to 7 communities
- [[ContentThreat]] - degree 10, connects to 2 communities
- [[RetentionAction]] - degree 6, connects to 1 community
- [[dot-__init__()_16]] - degree 3, connects to 1 community
- [[Test Memory Lifecycle and Integrity]] - degree 2, connects to 1 community
