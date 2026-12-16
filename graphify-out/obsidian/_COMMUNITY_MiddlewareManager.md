---
type: community
members: 101
---

# MiddlewareManager

**Members:** 101 nodes

## Members
- [[dot-_check_cross_session_access()]] - code - gateway/ingest_api/middleware.py
- [[dot-_check_rbac_permissions()]] - code - gateway/ingest_api/middleware.py
- [[dot-_critical_guard_failure()]] - code - gateway/ingest_api/middleware.py
- [[dot-_enforce_session_isolation()]] - code - gateway/ingest_api/middleware.py
- [[dot-_extract_file_paths()]] - code - gateway/ingest_api/middleware.py
- [[dot-_extract_user_id()]] - code - gateway/ingest_api/middleware.py
- [[dot-_is_owner()]] - code - gateway/ingest_api/middleware.py
- [[dot-_is_path_allowed_for_user()]] - code - gateway/ingest_api/middleware.py
- [[dot-_is_tool_call_request()]] - code - gateway/ingest_api/middleware.py
- [[dot-_record_guard_init_failure()]] - code - gateway/ingest_api/middleware.py
- [[dot-close()_10]] - code - gateway/ingest_api/middleware.py
- [[dot-contributing()]] - code - gateway/tests/test_docs_accuracy.py
- [[dot-filter_outbound_response()]] - code - gateway/ingest_api/middleware.py
- [[dot-get_alert_dispatcher()]] - code - gateway/ingest_api/middleware.py
- [[dot-get_dns_filter()]] - code - gateway/ingest_api/middleware.py
- [[dot-get_drift_detector()]] - code - gateway/ingest_api/middleware.py
- [[dot-get_enhanced_tool_sanitizer()]] - code - gateway/ingest_api/middleware.py
- [[dot-get_killswitch_monitor()]] - code - gateway/ingest_api/middleware.py
- [[dot-get_multi_turn_tracker()]] - code - gateway/ingest_api/middleware.py
- [[dot-get_network_validator()]] - code - gateway/ingest_api/middleware.py
- [[dot-get_output_canary()]] - code - gateway/ingest_api/middleware.py
- [[dot-get_tool_chain_analyzer()]] - code - gateway/ingest_api/middleware.py
- [[dot-process_request()]] - code - gateway/ingest_api/middleware.py
- [[dot-process_tool_result()_1]] - code - gateway/ingest_api/middleware.py
- [[dot-readme()]] - code - gateway/tests/test_docs_accuracy.py
- [[dot-scan_tool_result()]] - code - gateway/ingest_api/middleware.py
- [[dot-security_md()]] - code - gateway/tests/test_docs_accuracy.py
- [[dot-test_actual_test_count_meets_minimum()]] - code - gateway/tests/test_docs_accuracy.py
- [[dot-test_all_module_attrs_exist_after_init()]] - code - gateway/tests/test_docs_accuracy.py
- [[dot-test_architecture_diagram_present()]] - code - gateway/tests/test_docs_accuracy.py
- [[dot-test_branch_naming_convention()]] - code - gateway/tests/test_docs_accuracy.py
- [[dot-test_claims_75_security_modules()]] - code - gateway/tests/test_docs_accuracy.py
- [[dot-test_endpoint_reports_no_key_collisions_and_high_total()]] - code - gateway/tests/test_docs_accuracy.py
- [[dot-test_every_pipeline_module_attr_is_a_lifespan_kwarg()]] - code - gateway/tests/test_docs_accuracy.py
- [[dot-test_full_init_success_and_getters()]] - code - gateway/tests/test_middleware_coverage.py
- [[dot-test_has_disclosure_policy()]] - code - gateway/tests/test_docs_accuracy.py
- [[dot-test_has_security_contact()]] - code - gateway/tests/test_docs_accuracy.py
- [[dot-test_has_supported_versions()]] - code - gateway/tests/test_docs_accuracy.py
- [[dot-test_init_all_modules_fail_falls_back_to_none()]] - code - gateway/tests/test_middleware_coverage.py
- [[dot-test_lists_security_features()]] - code - gateway/tests/test_docs_accuracy.py
- [[dot-test_manage_modules_endpoint_uses_the_same_registry()]] - code - gateway/tests/test_docs_accuracy.py
- [[dot-test_mentions_coverage_requirement()]] - code - gateway/tests/test_docs_accuracy.py
- [[dot-test_mentions_mit_license()]] - code - gateway/tests/test_docs_accuracy.py
- [[dot-test_mentions_pytest()]] - code - gateway/tests/test_docs_accuracy.py
- [[dot-test_mentions_python_311()]] - code - gateway/tests/test_docs_accuracy.py
- [[dot-test_mentions_test_directory()]] - code - gateway/tests/test_docs_accuracy.py
- [[dot-test_middleware_set_config()]] - code - gateway/tests/test_tool_result_pii.py
- [[dot-test_module_has_implementation()]] - code - gateway/tests/test_docs_accuracy.py
- [[dot-test_pytest_command_syntax()]] - code - gateway/tests/test_docs_accuracy.py
- [[dot-test_python_version_claim()]] - code - gateway/tests/test_docs_accuracy.py
- [[dot-test_quickstart_section_present()]] - code - gateway/tests/test_docs_accuracy.py
- [[dot-test_readme_p1_count_matches_middleware_manager()]] - code - gateway/tests/test_docs_accuracy.py
- [[dot-test_security_modules_listed()]] - code - gateway/tests/test_docs_accuracy.py
- [[dot-test_version_table_present()]] - code - gateway/tests/test_docs_accuracy.py
- [[Any_37]] - code
- [[Check RBAC permissions for the request.]] - rationale - gateway/ingest_api/middleware.py
- [[Check for unauthorized cross-session access attempts. Implementation note…]] - rationale - gateway/ingest_api/middleware.py
- [[Check if a file path is allowed for a user to access.]] - rationale - gateway/ingest_api/middleware.py
- [[Check if user_id is the system owner via RBAC config (single source of truth).]] - rationale - gateway/ingest_api/middleware.py
- [[Documentation Verification Tests — ensure docs match reality.]] - rationale - gateway/tests/test_docs_accuracy.py
- [[Enforce per-user, per-bot session isolation rules. Each (user_id, bot_id) pair…]] - rationale - gateway/ingest_api/middleware.py
- [[Every SecurityPipeline.ALL_MODULE_ATTRS name must be passed as a kwarg in…]] - rationale - gateway/tests/test_docs_accuracy.py
- [[Exception_12]] - code
- [[Execute the real endpoint against a fully-populated app_state and verify it…]] - rationale - gateway/tests/test_docs_accuracy.py
- [[Extract potential file paths from message content.]] - rationale - gateway/ingest_api/middleware.py
- [[Extract user ID from request data.]] - rationale - gateway/ingest_api/middleware.py
- [[Filter outbound response to remove sensitive XML and path information. Args…]] - rationale - gateway/ingest_api/middleware.py
- [[Manages the P1 security middleware modules.]] - rationale - gateway/ingest_api/middleware.py
- [[MiddlewareManager]] - code - gateway/ingest_api/middleware.py
- [[Process request through all middleware modules.]] - rationale - gateway/ingest_api/middleware.py
- [[Process tool result through PII sanitization before it reaches agent Args…]] - rationale - gateway/ingest_api/middleware.py
- [[README claims Python 3.9+.]] - rationale - gateway/tests/test_docs_accuracy.py
- [[Record a guard __init__ exception so the request path can fail closed. For…]] - rationale - gateway/ingest_api/middleware.py
- [[Return True only when the request contains actual tool calls or tool results.…]] - rationale - gateway/ingest_api/middleware.py
- [[Return the name of a failed critical guard, or None if all healthy. Uses…]] - rationale - gateway/ingest_api/middleware.py
- [[Scan tool result for injection attempts and return sanitized content. Args…]] - rationale - gateway/ingest_api/middleware.py
- [[Shutdown middleware background tasks cleanly.]] - rationale - gateway/ingest_api/middleware.py
- [[Test middleware configuration setup]] - rationale - gateway/tests/test_tool_result_pii.py
- [[TestContributingMdAccuracy]] - code - gateway/tests/test_docs_accuracy.py
- [[TestInit]] - code - gateway/tests/test_middleware_coverage.py
- [[TestLifespanWiresEveryPipelineModule]] - code - gateway/tests/test_docs_accuracy.py
- [[TestManageModulesEndpointAccuracy]] - code - gateway/tests/test_docs_accuracy.py
- [[TestReadmeAccuracy]] - code - gateway/tests/test_docs_accuracy.py
- [[TestReadmeModulesMatchCode]] - code - gateway/tests/test_docs_accuracy.py
- [[TestSecurityMdAccuracy]] - code - gateway/tests/test_docs_accuracy.py
- [[TestTestCountAccuracy]] - code - gateway/tests/test_docs_accuracy.py
- [[The endpoint's P1 section must be generated from ALL_MODULE_ATTRS, not a…]] - rationale - gateway/tests/test_docs_accuracy.py
- [[The test command in CONTRIBUTING.md should be valid.]] - rationale - gateway/tests/test_docs_accuracy.py
- [[This representative sample of modules mentioned in README should exist as code.]] - rationale - gateway/tests/test_docs_accuracy.py
- [[Verify managemodules enumerates every module MiddlewareManager wires.…]] - rationale - gateway/tests/test_docs_accuracy.py
- [[Verify CONTRIBUTING.md references are correct.]] - rationale - gateway/tests/test_docs_accuracy.py
- [[Verify README.md claims match actual implementation.]] - rationale - gateway/tests/test_docs_accuracy.py
- [[Verify SECURITY.md content.]] - rationale - gateway/tests/test_docs_accuracy.py
- [[Verify each module listed in README has actual implementation.]] - rationale - gateway/tests/test_docs_accuracy.py
- [[Verify test count claims in READMEdocs are reasonable.]] - rationale - gateway/tests/test_docs_accuracy.py
- [[We should have at least 350 tests (README says 351+).]] - rationale - gateway/tests/test_docs_accuracy.py
- [[_read_file()]] - code - gateway/tests/test_docs_accuracy.py
- [[asyncio_42]] - code
- [[fixture_66]] - code
- [[parametrize_17]] - code
- [[test_docs_accuracy.py]] - code - gateway/tests/test_docs_accuracy.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/MiddlewareManager
SORT file.name ASC
```

## Connections to other communities
- 13 edges to [[_COMMUNITY_PIIConfig]]
- 6 edges to [[_COMMUNITY_deep_security_test]]
- 5 edges to [[_COMMUNITY_Role]]
- 5 edges to [[_COMMUNITY_socrouter.py]]
- 4 edges to [[_COMMUNITY_UserSessionManager]]
- 4 edges to [[_COMMUNITY_run]]
- 4 edges to [[_COMMUNITY_FileSandbox]]
- 4 edges to [[_COMMUNITY_MiddlewareResult]]
- 3 edges to [[_COMMUNITY_SecurityPipeline]]
- 3 edges to [[_COMMUNITY__FakeRBAC_1]]
- 3 edges to [[_COMMUNITY_ingest_apimain.py]]
- 3 edges to [[_COMMUNITY_test_middleware_coverage.py]]
- 3 edges to [[_COMMUNITY_RBACConfig]]
- 2 edges to [[_COMMUNITY_ContainerSnapshot]]
- 2 edges to [[_COMMUNITY_EgressEvent]]
- 2 edges to [[_COMMUNITY_lifespan.py]]
- 2 edges to [[_COMMUNITY_test_file_sandbox_message_gate.py]]
- 2 edges to [[_COMMUNITY_LogSanitizer]]
- 2 edges to [[_COMMUNITY_SubagentMonitor]]
- 1 edge to [[_COMMUNITY_ApprovalHardeningConfig]]
- 1 edge to [[_COMMUNITY_OAuthSecurityValidator]]
- 1 edge to [[_COMMUNITY_MultiTurnTracker]]
- 1 edge to [[_COMMUNITY_MemoryLifecycleManager]]
- 1 edge to [[_COMMUNITY_GitGuard]]
- 1 edge to [[_COMMUNITY_KeyRotationManager]]
- 1 edge to [[_COMMUNITY_ApprovalHardening]]
- 1 edge to [[_COMMUNITY_ContextGuard]]
- 1 edge to [[_COMMUNITY_EnvironmentGuard]]
- 1 edge to [[_COMMUNITY_ResourceGuard]]
- 1 edge to [[_COMMUNITY_SessionManager]]
- 1 edge to [[_COMMUNITY_ServerConfig]]
- 1 edge to [[_COMMUNITY_AgentRegistry]]
- 1 edge to [[_COMMUNITY_test_memory_lifecycle.py]]
- 1 edge to [[_COMMUNITY_MemoryIntegrityMonitor]]
- 1 edge to [[_COMMUNITY_test_ws_e_rt2_inbound_encoding.py]]
- 1 edge to [[_COMMUNITY_XMLLeakFilter]]
- 1 edge to [[_COMMUNITY_BrowserSecurityGuard]]
- 1 edge to [[_COMMUNITY_CredentialInjector]]
- 1 edge to [[_COMMUNITY_KillSwitchMonitor]]
- 1 edge to [[_COMMUNITY_NetworkValidator]]
- 1 edge to [[_COMMUNITY_OutputCanary]]
- 1 edge to [[_COMMUNITY_ToolChainAnalyzer]]
- 1 edge to [[_COMMUNITY_ToolResultSanitizer]]
- 1 edge to [[_COMMUNITY_ToolResultSanitizerConfig]]
- 1 edge to [[_COMMUNITY_TestCollaboratorPromptClassifiers]]

## Top bridge nodes
- [[MiddlewareManager]] - degree 115, connects to 42 communities
- [[dot-process_request()]] - degree 15, connects to 3 communities
- [[test_docs_accuracy.py]] - degree 12, connects to 2 communities
- [[dot-_check_rbac_permissions()]] - degree 6, connects to 2 communities
- [[TestManageModulesEndpointAccuracy]] - degree 8, connects to 1 community
