---
source_file: "gateway/security/memory_integrity.py"
type: "code"
community: "Community 489"
location: "L62"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/Community_489
---

# MemoryIntegrityMonitor

## Connections
- [[.__init__()_39]] - `calls` [EXTRACTED]
- [[.__init__()_40]] - `method` [EXTRACTED]
- [[._compute_file_hash()]] - `method` [EXTRACTED]
- [[._detect_modification_source()]] - `method` [EXTRACTED]
- [[._is_in_write_window()]] - `method` [EXTRACTED]
- [[._load_integrity_database()]] - `method` [EXTRACTED]
- [[._load_write_windows()]] - `method` [EXTRACTED]
- [[._save_integrity_database()]] - `method` [EXTRACTED]
- [[._save_write_windows()]] - `method` [EXTRACTED]
- [[.get_integrity_status()]] - `method` [EXTRACTED]
- [[.get_recent_alerts()]] - `method` [EXTRACTED]
- [[.register_expected_write()]] - `method` [EXTRACTED]
- [[.scan_all_monitored_files()]] - `method` [EXTRACTED]
- [[.scan_file()]] - `method` [EXTRACTED]
- [[.setup_method()_13]] - `calls` [EXTRACTED]
- [[.setup_method()_15]] - `calls` [EXTRACTED]
- [[.test_integrity_database_persistence()]] - `calls` [EXTRACTED]
- [[MemoryIntegrityConfig]] - `uses` [INFERRED]
- [[MemoryLifecycleManager]] - `shares_data_with` [EXTRACTED]
- [[MiddlewareManager]] - `uses` [INFERRED]
- [[Monitors integrity of critical memory files.]] - `rationale_for` [EXTRACTED]
- [[Test Memory Lifecycle and Integrity]] - `references` [EXTRACTED]
- [[TestMemoryIntegrityMonitor]] - `uses` [INFERRED]
- [[TestMemorySecurityIntegration]] - `uses` [INFERRED]
- [[lifespan()]] - `uses` [INFERRED]
- [[lifespan.py]] - `imports` [EXTRACTED]
- [[memory_integrity.py]] - `contains` [EXTRACTED]
- [[middleware.py_2]] - `imports` [EXTRACTED]
- [[test_memory_lifecycle.py]] - `imports` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/Community_489