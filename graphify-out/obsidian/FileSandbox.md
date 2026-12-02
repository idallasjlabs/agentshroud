---
source_file: "gateway/security/file_sandbox.py"
type: "code"
community: "Community 30"
location: "L186"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/Community_30
---

# FileSandbox

## Connections
- [[.__init__()_39]] - `calls` [EXTRACTED]
- [[.__init__()_62]] - `method` [EXTRACTED]
- [[._check()]] - `method` [EXTRACTED]
- [[._detect_raw_traversal()]] - `method` [EXTRACTED]
- [[._is_immutable_file()]] - `method` [EXTRACTED]
- [[._match_pattern()]] - `method` [EXTRACTED]
- [[._matches_allowed_paths()]] - `method` [EXTRACTED]
- [[._matches_blocked()]] - `method` [EXTRACTED]
- [[.check_read()]] - `method` [EXTRACTED]
- [[.check_write()]] - `method` [EXTRACTED]
- [[.detect_staging_patterns()]] - `method` [EXTRACTED]
- [[.get_audit_log()_2]] - `method` [EXTRACTED]
- [[.get_security_violations()]] - `method` [EXTRACTED]
- [[.get_temp_files()]] - `method` [EXTRACTED]
- [[.monitor_sandbox()]] - `calls` [EXTRACTED]
- [[.record_network_activity()]] - `method` [EXTRACTED]
- [[.sandbox()]] - `calls` [EXTRACTED]
- [[.test_file_sandbox_instantiates()]] - `calls` [EXTRACTED]
- [[.test_file_sandbox_mcp_write()]] - `calls` [INFERRED]
- [[.test_file_sandbox_staging_detection()]] - `calls` [INFERRED]
- [[.test_monitor_mode_allows_everything()]] - `calls` [EXTRACTED]
- [[MiddlewareManager]] - `uses` [INFERRED]
- [[TestExfiltrationDetection]] - `uses` [INFERRED]
- [[TestFileSandbox]] - `uses` [INFERRED]
- [[TestMCPSecurity]] - `uses` [INFERRED]
- [[TestModuleInstantiationInEnforceMode]] - `uses` [INFERRED]
- [[TestNormalFileOperations]] - `uses` [INFERRED]
- [[deep_security_test()]] - `uses` [INFERRED]
- [[enforcement-audit-script.py]] - `imports` [EXTRACTED]
- [[file_sandbox.py]] - `contains` [EXTRACTED]
- [[ingest_apimain.py]] - `imports` [EXTRACTED]
- [[middleware.py_2]] - `imports` [EXTRACTED]
- [[run()]] - `calls` [EXTRACTED]
- [[sandbox()]] - `uses` [INFERRED]
- [[strict_sandbox()]] - `uses` [INFERRED]
- [[strict_sandbox()_1]] - `uses` [INFERRED]
- [[t_sandbox()]] - `calls` [EXTRACTED]
- [[test_all_modules_enforce.py]] - `imports` [EXTRACTED]
- [[test_file_sandbox.py]] - `imports` [EXTRACTED]
- [[test_privilege_separation.py]] - `imports` [EXTRACTED]
- [[test_security_audit.py]] - `imports` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/Community_30