---
type: community
members: 24
---

# hermes/workspace/jira_dev_ticket.py

**Members:** 24 nodes

## Members
- [[.__init__()_108]] - code - gateway/security/memory_integrity.py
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

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/hermes/workspace/jira_dev_ticketpy
SORT file.name ASC
```

## Connections to other communities
- 11 edges to [[_COMMUNITY_Canvas Skill]]
- 9 edges to [[_COMMUNITY_MCPAuditTrail]]
- 5 edges to [[_COMMUNITY_app_main.c]]
- 3 edges to [[_COMMUNITY_One Shroud Over Every Wire (founding mantra)]]
- 2 edges to [[_COMMUNITY_MiddlewareManager]]
- 1 edge to [[_COMMUNITY_WebhookReceiver]]
- 1 edge to [[_COMMUNITY_A2AMethod]]

## Top bridge nodes
- [[MemoryIntegrityMonitor]] - degree 37, connects to 7 communities
- [[.scan_file()]] - degree 9, connects to 1 community
- [[._detect_modification_source()]] - degree 6, connects to 1 community
- [[.__init__()_108]] - degree 5, connects to 1 community
- [[Path_18]] - degree 5, connects to 1 community