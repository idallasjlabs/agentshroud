---
source_file: "gateway/security/context_guard.py"
type: "code"
community: "Community 6"
location: "L67"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/Community_6
---

# ContextGuard

## Connections
- [[.__init__()_39]] - `calls` [EXTRACTED]
- [[.__init__()_72]] - `method` [EXTRACTED]
- [[._detect_hidden_instructions()]] - `method` [EXTRACTED]
- [[._detect_instruction_injection()]] - `method` [EXTRACTED]
- [[._detect_rapid_context_growth()]] - `method` [EXTRACTED]
- [[._detect_repetition_attacks()]] - `method` [EXTRACTED]
- [[.analyze_message()]] - `method` [EXTRACTED]
- [[.get_segment_provenance()]] - `method` [EXTRACTED]
- [[.get_session_risk_level()]] - `method` [EXTRACTED]
- [[.guard()_2]] - `calls` [EXTRACTED]
- [[.guard()]] - `calls` [EXTRACTED]
- [[.record_segment()]] - `method` [EXTRACTED]
- [[.tag_segment()]] - `method` [EXTRACTED]
- [[.test_context_guard_instantiates()]] - `calls` [EXTRACTED]
- [[.test_context_guard_session_isolation_under_load()]] - `calls` [INFERRED]
- [[.test_context_guard_tool_manipulation()]] - `calls` [INFERRED]
- [[.test_deeply_nested_context_attacks()]] - `calls` [INFERRED]
- [[.test_empty_inputs_everywhere()]] - `calls` [INFERRED]
- [[.test_json_injection_in_context()]] - `calls` [INFERRED]
- [[.test_oversized_json_payload()]] - `calls` [INFERRED]
- [[Guard against context window poisoning attacks.]] - `rationale_for` [EXTRACTED]
- [[MiddlewareManager]] - `uses` [INFERRED]
- [[TestConcurrency_1]] - `uses` [INFERRED]
- [[TestContextGuard_1]] - `uses` [INFERRED]
- [[TestDoSPrevention]] - `uses` [INFERRED]
- [[TestHTTPSecurity]] - `uses` [INFERRED]
- [[TestMCPSecurity]] - `uses` [INFERRED]
- [[TestModuleInstantiationInEnforceMode]] - `uses` [INFERRED]
- [[TestSourceTagging]] - `uses` [INFERRED]
- [[_make_full_pipeline()]] - `calls` [EXTRACTED]
- [[context_guard.py]] - `contains` [EXTRACTED]
- [[deep_security_test()]] - `uses` [INFERRED]
- [[enforcement-audit-script.py]] - `imports` [EXTRACTED]
- [[get_context_guard()]] - `references` [EXTRACTED]
- [[ingest_apimain.py]] - `imports` [EXTRACTED]
- [[middleware.py_2]] - `imports` [EXTRACTED]
- [[pipeline()]] - `uses` [INFERRED]
- [[run()]] - `calls` [EXTRACTED]
- [[t_context()]] - `calls` [EXTRACTED]
- [[test_all_modules_enforce.py]] - `imports` [EXTRACTED]
- [[test_context_guard.py]] - `imports` [EXTRACTED]
- [[test_e2e_watchtower.py]] - `imports` [EXTRACTED]
- [[test_redteam_probes.py]] - `imports` [EXTRACTED]
- [[test_security_audit.py]] - `imports` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/Community_6