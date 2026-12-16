---
type: community
members: 136
---

# run

**Members:** 136 nodes

## Members
- [[dot-__init__()_218]] - code - gateway/security/path_isolation.py
- [[dot-__init__()_219]] - code - gateway/security/prompt_protection.py
- [[dot-_apply_path_rewriting()]] - code - gateway/security/path_isolation.py
- [[dot-_calculate_similarity()]] - code - gateway/security/prompt_protection.py
- [[dot-_check_cross_user_access()]] - code - gateway/security/path_isolation.py
- [[dot-_cleanup_user_directory()]] - code - gateway/security/path_isolation.py
- [[dot-_compile_detection_patterns()_1]] - code - gateway/security/prompt_protection.py
- [[dot-_ensure_base_directory()]] - code - gateway/security/path_isolation.py
- [[dot-_ensure_user_directory()]] - code - gateway/security/path_isolation.py
- [[dot-_get_user_temp_dir()]] - code - gateway/security/path_isolation.py
- [[dot-_is_base_directory_access()]] - code - gateway/security/path_isolation.py
- [[dot-_load_protected_content()]] - code - gateway/security/prompt_protection.py
- [[dot-_redact_fuzzy_match()]] - code - gateway/security/prompt_protection.py
- [[dot-_sanitize_user_id()]] - code - gateway/security/path_isolation.py
- [[dot-add_protected_content()]] - code - gateway/security/prompt_protection.py
- [[dot-cleanup_abandoned_directories()]] - code - gateway/security/path_isolation.py
- [[dot-config()_4]] - code - gateway/tests/test_path_isolation.py
- [[dot-end_user_session()]] - code - gateway/security/path_isolation.py
- [[dot-get_active_users()]] - code - gateway/security/path_isolation.py
- [[dot-get_protection_stats()]] - code - gateway/security/prompt_protection.py
- [[dot-get_stats()_18]] - code - gateway/security/path_isolation.py
- [[dot-get_user_temp_path()]] - code - gateway/security/path_isolation.py
- [[dot-manager()_2]] - code - gateway/tests/test_path_isolation.py
- [[dot-register_bot_hostnames()]] - code - gateway/security/prompt_protection.py
- [[dot-register_user_session()]] - code - gateway/security/path_isolation.py
- [[dot-rewrite_path()]] - code - gateway/security/path_isolation.py
- [[dot-scan_response()_2]] - code - gateway/security/prompt_protection.py
- [[dot-temp_dir()]] - code - gateway/tests/test_path_isolation.py
- [[dot-test_allow_own_namespace_access()]] - code - gateway/tests/test_path_isolation.py
- [[dot-test_already_isolated_paths_not_rewritten()]] - code - gateway/tests/test_path_isolation.py
- [[dot-test_basic_result()]] - code - gateway/tests/test_path_isolation.py
- [[dot-test_block_base_directory_access()]] - code - gateway/tests/test_path_isolation.py
- [[dot-test_block_cross_user_access()]] - code - gateway/tests/test_path_isolation.py
- [[dot-test_blocked_result()]] - code - gateway/tests/test_path_isolation.py
- [[dot-test_cleanup_abandoned_directories()]] - code - gateway/tests/test_path_isolation.py
- [[dot-test_custom_config()_3]] - code - gateway/tests/test_path_isolation.py
- [[dot-test_default_config()_8]] - code - gateway/tests/test_path_isolation.py
- [[dot-test_dont_cleanup_active_user_directories()]] - code - gateway/tests/test_path_isolation.py
- [[dot-test_end_user_session()]] - code - gateway/tests/test_path_isolation.py
- [[dot-test_get_active_users()]] - code - gateway/tests/test_path_isolation.py
- [[dot-test_get_stats()_1]] - code - gateway/tests/test_path_isolation.py
- [[dot-test_get_user_temp_path()]] - code - gateway/tests/test_path_isolation.py
- [[dot-test_initialization()_5]] - code - gateway/tests/test_path_isolation.py
- [[dot-test_path_isolation_instantiates()]] - code - gateway/tests/test_all_modules_enforce.py
- [[dot-test_path_rewriting_nested_paths()]] - code - gateway/tests/test_path_isolation.py
- [[dot-test_path_rewriting_no_rewrite_needed()]] - code - gateway/tests/test_path_isolation.py
- [[dot-test_path_rewriting_temp_files()]] - code - gateway/tests/test_path_isolation.py
- [[dot-test_register_user_session()]] - code - gateway/tests/test_path_isolation.py
- [[dot-test_user_id_sanitization()]] - code - gateway/tests/test_path_isolation.py
- [[A piece of content that should be protected from disclosure.]] - rationale - gateway/security/prompt_protection.py
- [[Add bot container hostnames to the infrastructure detection patterns. Called at…]] - rationale - gateway/security/prompt_protection.py
- [[Add content to the protected registry. Args name Identifier for this content…]] - rationale - gateway/security/prompt_protection.py
- [[Any_86]] - code
- [[Apply path rewriting rules to isolate paths per user.]] - rationale - gateway/security/path_isolation.py
- [[Calculate similarity between text and protected content.]] - rationale - gateway/security/prompt_protection.py
- [[Check if path is trying to access another user's isolated namespace. Returns…]] - rationale - gateway/security/path_isolation.py
- [[Check if path is trying to access the base AgentShroud directory.]] - rationale - gateway/security/path_isolation.py
- [[Clean up a user's isolated directory.]] - rationale - gateway/security/path_isolation.py
- [[Clean up abandoned user directories based on max age.]] - rationale - gateway/security/path_isolation.py
- [[Compile regex patterns for detecting disclosure attempts.]] - rationale - gateway/security/prompt_protection.py
- [[Configuration for path isolation system.]] - rationale - gateway/security/path_isolation.py
- [[Create a PromptProtection instance for testing.]] - rationale - gateway/tests/test_prompt_protection.py
- [[Create base agentshroud temp directory if it doesn't exist.]] - rationale - gateway/security/path_isolation.py
- [[Create path isolation manager for testing.]] - rationale - gateway/tests/test_path_isolation.py
- [[Create temporary directory for testing.]] - rationale - gateway/tests/test_path_isolation.py
- [[Create test configuration._1]] - rationale - gateway/tests/test_path_isolation.py
- [[End a user session and optionally clean up their isolated directory.]] - rationale - gateway/security/path_isolation.py
- [[Ensure user's isolated directory exists.]] - rationale - gateway/security/path_isolation.py
- [[Get a path within the user's isolated temp directory.]] - rationale - gateway/security/path_isolation.py
- [[Get set of currently active users.]] - rationale - gateway/security/path_isolation.py
- [[Get statistics about path isolation manager.]] - rationale - gateway/security/path_isolation.py
- [[Get statistics about the protection system.]] - rationale - gateway/security/prompt_protection.py
- [[Get the isolated temp directory path for a user.]] - rationale - gateway/security/path_isolation.py
- [[Initialize prompt protection system. Args config Configuration dictionary…]] - rationale - gateway/security/prompt_protection.py
- [[List all security modules and their status.]] - rationale - gateway/ingest_api/main.py
- [[Load protected content from configured sources.]] - rationale - gateway/security/prompt_protection.py
- [[Main system prompt protection engine. Maintains fingerprints of sensitive…]] - rationale - gateway/security/prompt_protection.py
- [[Manages per-user path isolation for temporary files and directories.]] - rationale - gateway/security/path_isolation.py
- [[PathIsolationConfig]] - code - gateway/security/path_isolation.py
- [[PathIsolationManager]] - code - gateway/security/path_isolation.py
- [[PathRewriteResult]] - code - gateway/security/path_isolation.py
- [[PromptProtection]] - code - gateway/security/prompt_protection.py
- [[ProtectedContent]] - code - gateway/security/prompt_protection.py
- [[Redact text that fuzzy matches protected content.]] - rationale - gateway/security/prompt_protection.py
- [[RedactionResult_1]] - code - gateway/security/prompt_protection.py
- [[Register a new user session and create their isolated directory.]] - rationale - gateway/security/path_isolation.py
- [[Result of path rewriting operation.]] - rationale - gateway/security/path_isolation.py
- [[Result of scanning and redacting content.]] - rationale - gateway/security/prompt_protection.py
- [[Rewrite a path to isolate it to the user's namespace. Args path Original file…]] - rationale - gateway/security/path_isolation.py
- [[Sample protected content for testing.]] - rationale - gateway/tests/test_prompt_protection.py
- [[Sanitize user ID to prevent path traversal attacks.]] - rationale - gateway/security/path_isolation.py
- [[Scan text for protected content and return redacted version. Args text The…]] - rationale - gateway/security/prompt_protection.py
- [[System Prompt Protection for AgentShroud Gateway Prevents extraction of system…]] - rationale - gateway/security/prompt_protection.py
- [[Test PathRewriteResult dataclass.]] - rationale - gateway/tests/test_path_isolation.py
- [[Test allowing access to own namespace.]] - rationale - gateway/tests/test_path_isolation.py
- [[Test basic result creation.]] - rationale - gateway/tests/test_path_isolation.py
- [[Test blocked result creation.]] - rationale - gateway/tests/test_path_isolation.py
- [[Test blocking cross-user namespace access.]] - rationale - gateway/tests/test_path_isolation.py
- [[Test blocking direct access to base agentshroud directory.]] - rationale - gateway/tests/test_path_isolation.py
- [[Test cleanup of abandoned user directories.]] - rationale - gateway/tests/test_path_isolation.py
- [[Test custom configuration values._1]] - rationale - gateway/tests/test_path_isolation.py
- [[Test default configuration values._5]] - rationale - gateway/tests/test_path_isolation.py
- [[Test ending user session.]] - rationale - gateway/tests/test_path_isolation.py
- [[Test getting active users.]] - rationale - gateway/tests/test_path_isolation.py
- [[Test getting statistics.]] - rationale - gateway/tests/test_path_isolation.py
- [[Test getting user temp path.]] - rationale - gateway/tests/test_path_isolation.py
- [[Test manager initialization.]] - rationale - gateway/tests/test_path_isolation.py
- [[Test path isolation configuration.]] - rationale - gateway/tests/test_path_isolation.py
- [[Test path isolation manager.]] - rationale - gateway/tests/test_path_isolation.py
- [[Test path rewriting for tmp files.]] - rationale - gateway/tests/test_path_isolation.py
- [[Test path rewriting for nested tmp paths.]] - rationale - gateway/tests/test_path_isolation.py
- [[Test paths that don't need rewriting.]] - rationale - gateway/tests/test_path_isolation.py
- [[Test that active user directories are not cleaned up.]] - rationale - gateway/tests/test_path_isolation.py
- [[Test that already isolated paths are not double-rewritten.]] - rationale - gateway/tests/test_path_isolation.py
- [[Test user ID sanitization.]] - rationale - gateway/tests/test_path_isolation.py
- [[Test user session registration.]] - rationale - gateway/tests/test_path_isolation.py
- [[TestPathIsolationConfig]] - code - gateway/tests/test_path_isolation.py
- [[TestPathIsolationManager]] - code - gateway/tests/test_path_isolation.py
- [[TestPathRewriteResult]] - code - gateway/tests/test_path_isolation.py
- [[Tests for System Prompt Protection module.]] - rationale - gateway/tests/test_prompt_protection.py
- [[any_85]] - code
- [[enforcement-audit-script.py]] - code - docs/planning/reviews/enforcement-audit-script.py
- [[fail()]] - code - docs/planning/reviews/enforcement-audit-script.py
- [[fixture_124]] - code
- [[fixture_125]] - code
- [[list_security_modules()]] - code - gateway/ingest_api/main.py
- [[ok()]] - code - docs/planning/reviews/enforcement-audit-script.py
- [[patch_5]] - code
- [[path_isolation.py]] - code - gateway/security/path_isolation.py
- [[prompt_protection()]] - code - gateway/tests/test_prompt_protection.py
- [[prompt_protection.py]] - code - gateway/security/prompt_protection.py
- [[run()_6]] - code - docs/planning/reviews/enforcement-audit-script.py
- [[sample_protected_content()]] - code - gateway/tests/test_prompt_protection.py
- [[test_path_isolation.py]] - code - gateway/tests/test_path_isolation.py
- [[test_prompt_protection.py]] - code - gateway/tests/test_prompt_protection.py
- [[warn()]] - code - docs/planning/reviews/enforcement-audit-script.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/run
SORT file.name ASC
```

## Connections to other communities
- 13 edges to [[_COMMUNITY_lifespan.py]]
- 6 edges to [[_COMMUNITY_RBACConfig]]
- 6 edges to [[_COMMUNITY_test_all_modules_enforce.py]]
- 5 edges to [[_COMMUNITY_MiddlewareManager]]
- 4 edges to [[_COMMUNITY_TestPromptProtection]]
- 4 edges to [[_COMMUNITY_FileSandbox]]
- 4 edges to [[_COMMUNITY_socrouter.py]]
- 4 edges to [[_COMMUNITY_ingest_apimain.py]]
- 3 edges to [[_COMMUNITY_SecurityPipeline]]
- 2 edges to [[_COMMUNITY_TrustManager]]
- 2 edges to [[_COMMUNITY_ApprovalHardeningConfig]]
- 2 edges to [[_COMMUNITY_GitGuard]]
- 2 edges to [[_COMMUNITY_EgressFilter]]
- 2 edges to [[_COMMUNITY_test_e2e_proxy.py]]
- 2 edges to [[_COMMUNITY_ApprovalHardening]]
- 2 edges to [[_COMMUNITY_AuditStore]]
- 2 edges to [[_COMMUNITY_PromptGuard]]
- 2 edges to [[_COMMUNITY_CanaryTripwire]]
- 2 edges to [[_COMMUNITY_EgressAction]]
- 2 edges to [[_COMMUNITY_ContextGuard]]
- 2 edges to [[_COMMUNITY_AuthRequired]]
- 1 edge to [[_COMMUNITY_EgressFilterConfig]]
- 1 edge to [[_COMMUNITY_ApprovalRequest]]
- 1 edge to [[_COMMUNITY_KeyLeakDetector]]
- 1 edge to [[_COMMUNITY_MemoryLifecycleConfig]]
- 1 edge to [[_COMMUNITY_KeyRotationManager]]

## Top bridge nodes
- [[run()_6]] - degree 36, connects to 21 communities
- [[enforcement-audit-script.py]] - degree 33, connects to 20 communities
- [[list_security_modules()]] - degree 7, connects to 4 communities
- [[PathIsolationManager]] - degree 29, connects to 3 communities
- [[PathIsolationConfig]] - degree 17, connects to 3 communities
