---
type: community
members: 24
---

# Community 489

**Members:** 24 nodes

## Members
- [[.__init__()_40]] - code - gateway/security/memory_integrity.py
- [[._compute_file_hash()]] - code - gateway/security/memory_integrity.py
- [[._detect_modification_source()]] - code - gateway/security/memory_integrity.py
- [[._is_in_write_window()]] - code - gateway/security/memory_integrity.py
- [[._load_integrity_database()]] - code - gateway/security/memory_integrity.py
- [[._load_write_windows()]] - code - gateway/security/memory_integrity.py
- [[._save_integrity_database()]] - code - gateway/security/memory_integrity.py
- [[._save_write_windows()]] - code - gateway/security/memory_integrity.py
- [[.register_expected_write()]] - code - gateway/security/memory_integrity.py
- [[.scan_all_monitored_files()]] - code - gateway/security/memory_integrity.py
- [[.scan_file()]] - code - gateway/security/memory_integrity.py
- [[Attempt to detect the source of a file modification. Detection strategy (in…]] - rationale - gateway/security/memory_integrity.py
- [[Check if a file is currently in a write grace window.]] - rationale - gateway/security/memory_integrity.py
- [[Compute SHA-256 hash of a file.]] - rationale - gateway/security/memory_integrity.py
- [[Load active write windows from disk.]] - rationale - gateway/security/memory_integrity.py
- [[Load integrity database from disk.]] - rationale - gateway/security/memory_integrity.py
- [[MemoryIntegrityMonitor]] - code - gateway/security/memory_integrity.py
- [[Monitors integrity of critical memory files.]] - rationale - gateway/security/memory_integrity.py
- [[Path_14]] - code
- [[Register an expected write to a file to prevent false alerts.]] - rationale - gateway/security/memory_integrity.py
- [[Save active write windows to disk.]] - rationale - gateway/security/memory_integrity.py
- [[Save integrity database to disk.]] - rationale - gateway/security/memory_integrity.py
- [[Scan a single file for integrity changes.]] - rationale - gateway/security/memory_integrity.py
- [[Scan all configured monitored files and directories.]] - rationale - gateway/security/memory_integrity.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Community_489
SORT file.name ASC
```

## Connections to other communities
- 8 edges to [[_COMMUNITY_Community 343]]
- 4 edges to [[_COMMUNITY_Community 1160]]
- 3 edges to [[_COMMUNITY_Community 806]]
- 2 edges to [[_COMMUNITY_Community 396]]
- 1 edge to [[_COMMUNITY_Community 71]]
- 1 edge to [[_COMMUNITY_Community 0]]
- 1 edge to [[_COMMUNITY_Community 18]]
- 1 edge to [[_COMMUNITY_Community 135]]
- 1 edge to [[_COMMUNITY_Community 25]]

## Top bridge nodes
- [[MemoryIntegrityMonitor]] - degree 29, connects to 9 communities
- [[.scan_file()]] - degree 9, connects to 1 community
- [[._detect_modification_source()]] - degree 6, connects to 1 community
- [[.__init__()_40]] - degree 5, connects to 1 community
- [[._load_integrity_database()]] - degree 4, connects to 1 community