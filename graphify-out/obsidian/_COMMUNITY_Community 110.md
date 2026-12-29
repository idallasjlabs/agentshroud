---
type: community
members: 26
---

# Community 110

**Members:** 26 nodes

## Members
- [[.__init__()_111]] - code - gateway/security/memory_integrity.py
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
- [[.setup_method()_11]] - code - gateway/tests/test_memory_lifecycle.py
- [[Attempt to detect the source of a file modification.          Detection strategy]] - rationale - gateway/security/memory_integrity.py
- [[Check if a file is currently in a write grace window.]] - rationale - gateway/security/memory_integrity.py
- [[Compute SHA-256 hash of a file.]] - rationale - gateway/security/memory_integrity.py
- [[Load active write windows from disk.]] - rationale - gateway/security/memory_integrity.py
- [[Load integrity database from disk.]] - rationale - gateway/security/memory_integrity.py
- [[MemoryIntegrityMonitor]] - code - gateway/security/memory_integrity.py
- [[Monitors integrity of critical memory files.]] - rationale - gateway/security/memory_integrity.py
- [[Path_18]] - code - gateway/security/memory_integrity.py
- [[Register an expected write to a file to prevent false alerts.]] - rationale - gateway/security/memory_integrity.py
- [[Save active write windows to disk.]] - rationale - gateway/security/memory_integrity.py
- [[Save integrity database to disk.]] - rationale - gateway/security/memory_integrity.py
- [[Scan a single file for integrity changes.]] - rationale - gateway/security/memory_integrity.py
- [[Scan all configured monitored files and directories.]] - rationale - gateway/security/memory_integrity.py
- [[Set up integration test environment.]] - rationale - gateway/tests/test_memory_lifecycle.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Community_110
SORT file.name ASC
```

## Connections to other communities
- 13 edges to [[_COMMUNITY_Community 0]]
- 10 edges to [[_COMMUNITY_Community 450]]
- 7 edges to [[_COMMUNITY_Community 344]]
- 2 edges to [[_COMMUNITY_Community 57]]
- 2 edges to [[_COMMUNITY_Community 626]]

## Top bridge nodes
- [[MemoryIntegrityMonitor]] - degree 37, connects to 5 communities
- [[.setup_method()_11]] - degree 5, connects to 2 communities
- [[.scan_file()]] - degree 9, connects to 1 community
- [[._detect_modification_source()]] - degree 6, connects to 1 community
- [[.__init__()_111]] - degree 5, connects to 1 community