---
source_file: "gateway/security/memory_integrity.py"
type: "code"
community: "MemoryIntegrityMonitor"
location: "L62"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/MemoryIntegrityMonitor
---

# MemoryIntegrityMonitor

## Connections
- [[dot-__init__()_212]] - `calls` [EXTRACTED]
- [[dot-__init__()_194]] - `method` [EXTRACTED]
- [[dot-_compute_file_hash()]] - `method` [EXTRACTED]
- [[dot-_detect_modification_source()]] - `method` [EXTRACTED]
- [[dot-_is_in_write_window()]] - `method` [EXTRACTED]
- [[dot-_load_integrity_database()]] - `method` [EXTRACTED]
- [[dot-_load_write_windows()]] - `method` [EXTRACTED]
- [[dot-_save_integrity_database()]] - `method` [EXTRACTED]
- [[dot-_save_write_windows()]] - `method` [EXTRACTED]
- [[dot-get_integrity_status()]] - `method` [EXTRACTED]
- [[dot-get_recent_alerts()]] - `method` [EXTRACTED]
- [[dot-register_expected_write()]] - `method` [EXTRACTED]
- [[dot-scan_all_monitored_files()]] - `method` [EXTRACTED]
- [[dot-scan_file()_1]] - `method` [EXTRACTED]
- [[dot-setup_method()_1]] - `calls` [EXTRACTED]
- [[dot-setup_method()_19]] - `calls` [EXTRACTED]
- [[dot-test_integrity_database_persistence()]] - `calls` [EXTRACTED]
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

#graphify/code #graphify/EXTRACTED #community/MemoryIntegrityMonitor
