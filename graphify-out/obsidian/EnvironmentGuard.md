---
source_file: "gateway/security/env_guard.py"
type: "code"
community: "Community 67"
location: "L33"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/Community_67
---

# EnvironmentGuard

## Connections
- [[.__init__()_39]] - `calls` [EXTRACTED]
- [[.__init__()_20]] - `method` [EXTRACTED]
- [[._contains_env_access_patterns()]] - `method` [EXTRACTED]
- [[._looks_like_credential()]] - `method` [EXTRACTED]
- [[._record_leakage()]] - `method` [EXTRACTED]
- [[.check_command_execution()]] - `method` [EXTRACTED]
- [[.check_file_access()]] - `method` [EXTRACTED]
- [[.clear_detected_leakages()]] - `method` [EXTRACTED]
- [[.export_leakage_report()]] - `method` [EXTRACTED]
- [[.get_leakage_summary()]] - `method` [EXTRACTED]
- [[.monitor_environment_access()]] - `method` [EXTRACTED]
- [[.scrub_command_output()]] - `method` [EXTRACTED]
- [[.test_env_guard_command_check()]] - `calls` [EXTRACTED]
- [[.test_env_guard_detects_data_access()]] - `calls` [INFERRED]
- [[.test_env_guard_monitoring()]] - `calls` [EXTRACTED]
- [[.test_env_guard_scrub_output()]] - `calls` [EXTRACTED]
- [[.test_env_guard_scrubs_output()]] - `calls` [INFERRED]
- [[.test_natural_language_question_is_allowed()]] - `calls` [EXTRACTED]
- [[.test_unparseable_text_is_allowed()]] - `calls` [EXTRACTED]
- [[Guard against environment variable leakage and unauthorized access.]] - `rationale_for` [EXTRACTED]
- [[MiddlewareManager]] - `uses` [INFERRED]
- [[TestEnvGuardFailOpen]] - `uses` [INFERRED]
- [[TestExfiltrationDetection]] - `uses` [INFERRED]
- [[TestInfoLeakage]] - `uses` [INFERRED]
- [[TestLoggingSecurity]] - `uses` [INFERRED]
- [[deep_security_test()]] - `uses` [INFERRED]
- [[env_guard.py]] - `contains` [EXTRACTED]
- [[get_env_guard()]] - `references` [EXTRACTED]
- [[guard()_3]] - `uses` [INFERRED]
- [[ingest_apimain.py]] - `imports` [EXTRACTED]
- [[middleware.py_2]] - `imports` [EXTRACTED]
- [[t_env()]] - `calls` [EXTRACTED]
- [[test_env_guard_class.py]] - `imports` [EXTRACTED]
- [[test_round2_hardening.py]] - `imports` [EXTRACTED]
- [[test_security_audit.py]] - `imports` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/Community_67