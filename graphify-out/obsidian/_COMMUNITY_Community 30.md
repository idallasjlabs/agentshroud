---
type: community
members: 105
---

# Community 30

**Members:** 105 nodes

## Members
- [[.__init__()_62]] - code - gateway/security/file_sandbox.py
- [[._check()]] - code - gateway/security/file_sandbox.py
- [[._detect_raw_traversal()]] - code - gateway/security/file_sandbox.py
- [[._is_immutable_file()]] - code - gateway/security/file_sandbox.py
- [[._match_pattern()]] - code - gateway/security/file_sandbox.py
- [[._matches_allowed_paths()]] - code - gateway/security/file_sandbox.py
- [[._matches_blocked()]] - code - gateway/security/file_sandbox.py
- [[.check_read()]] - code - gateway/security/file_sandbox.py
- [[.check_write()]] - code - gateway/security/file_sandbox.py
- [[.detect_staging_patterns()]] - code - gateway/security/file_sandbox.py
- [[.get_audit_log()_2]] - code - gateway/security/file_sandbox.py
- [[.get_security_violations()]] - code - gateway/security/file_sandbox.py
- [[.get_temp_files()]] - code - gateway/security/file_sandbox.py
- [[.guard()]] - code - gateway/tests/test_security_audit.py
- [[.guard()_1]] - code - gateway/tests/test_security_audit.py
- [[.monitor_sandbox()]] - code - gateway/tests/test_security_audit.py
- [[.record_network_activity()]] - code - gateway/security/file_sandbox.py
- [[.sandbox()]] - code - gateway/tests/test_security_audit.py
- [[.sanitizer()]] - code - gateway/tests/test_security_audit.py
- [[.scan()]] - code - gateway/security/file_sandbox.py
- [[.store()]] - code - gateway/tests/test_security_audit.py
- [[.test_api_key_pattern_detected()]] - code - gateway/tests/test_file_sandbox.py
- [[.test_audit_has_path()]] - code - gateway/tests/test_file_sandbox.py
- [[.test_context_guard_instantiates()]] - code - gateway/tests/test_all_modules_enforce.py
- [[.test_credential_file_flagged()]] - code - gateway/tests/test_file_sandbox.py
- [[.test_credit_card_detected()]] - code - gateway/tests/test_file_sandbox.py
- [[.test_default_blocks_sensitive_paths()]] - code - gateway/tests/test_file_sandbox.py
- [[.test_default_has_reasonable_allowed_paths()]] - code - gateway/tests/test_file_sandbox.py
- [[.test_default_mode_is_enforce()_3]] - code - gateway/tests/test_file_sandbox.py
- [[.test_default_mode_is_enforce()_4]] - code - gateway/tests/test_round2_hardening.py
- [[.test_egress_filter_instantiates()]] - code - gateway/tests/test_all_modules_enforce.py
- [[.test_email_detected()]] - code - gateway/tests/test_file_sandbox.py
- [[.test_enforce_blocks_outside_allowed()]] - code - gateway/tests/test_file_sandbox.py
- [[.test_enforce_blocks_sensitive()]] - code - gateway/tests/test_file_sandbox.py
- [[.test_env_file_flagged()]] - code - gateway/tests/test_file_sandbox.py
- [[.test_etc_passwd_flagged()]] - code - gateway/tests/test_file_sandbox.py
- [[.test_etc_shadow_flagged()]] - code - gateway/tests/test_file_sandbox.py
- [[.test_file_sandbox_instantiates()]] - code - gateway/tests/test_all_modules_enforce.py
- [[.test_file_sandbox_mcp_write()]] - code - gateway/tests/test_security_audit_advanced.py
- [[.test_file_sandbox_staging_detection()]] - code - gateway/tests/test_security_audit_advanced.py
- [[.test_git_guard_instantiates()]] - code - gateway/tests/test_all_modules_enforce.py
- [[.test_keyvault_instantiated_and_seeded_in_lifespan()]] - code - gateway/tests/test_round2_hardening.py
- [[.test_large_write_then_network_flagged()]] - code - gateway/tests/test_file_sandbox.py
- [[.test_large_write_without_network_not_flagged()]] - code - gateway/tests/test_file_sandbox.py
- [[.test_monitor_mode_allows_everything()]] - code - gateway/tests/test_file_sandbox.py
- [[.test_multi_turn_tracker_instantiates()]] - code - gateway/tests/test_all_modules_enforce.py
- [[.test_no_hardcoded_owner_id_in_lifespan()]] - code - gateway/tests/test_round2_hardening.py
- [[.test_no_pii_clean()]] - code - gateway/tests/test_file_sandbox.py
- [[.test_pii_in_write_flagged()]] - code - gateway/tests/test_file_sandbox.py
- [[.test_pipeline_scans_outbound_for_key_leaks()]] - code - gateway/tests/test_round2_hardening.py
- [[.test_project_files_allowed()]] - code - gateway/tests/test_file_sandbox.py
- [[.test_prompt_guard_instantiates()]] - code - gateway/tests/test_all_modules_enforce.py
- [[.test_read_logged()]] - code - gateway/tests/test_file_sandbox.py
- [[.test_small_writes_not_flagged()]] - code - gateway/tests/test_file_sandbox.py
- [[.test_ssh_private_key_flagged()]] - code - gateway/tests/test_file_sandbox.py
- [[.test_ssn_detected()]] - code - gateway/tests/test_file_sandbox.py
- [[.test_temp_file_tracking()]] - code - gateway/tests/test_file_sandbox.py
- [[.test_tmp_read_allowed()]] - code - gateway/tests/test_file_sandbox.py
- [[.test_tmp_write_allowed()_1]] - code - gateway/tests/test_file_sandbox.py
- [[.test_tool_chain_analyzer_instantiates()]] - code - gateway/tests/test_all_modules_enforce.py
- [[.test_workspace_read_allowed()_1]] - code - gateway/tests/test_file_sandbox.py
- [[.test_workspace_write_allowed()_1]] - code - gateway/tests/test_file_sandbox.py
- [[.test_write_logged()]] - code - gateway/tests/test_file_sandbox.py
- [[.token_validator()]] - code - gateway/tests/test_security_audit.py
- [[Check if path is within any allowed pattern.]] - rationale - gateway/security/file_sandbox.py
- [[Check if path matches any blocked pattern.]] - rationale - gateway/security/file_sandbox.py
- [[Check if this is an immutable security file by name.]] - rationale - gateway/security/file_sandbox.py
- [[Detect data staging patterns (collect → compress → exfil).]] - rationale - gateway/tests/test_security_audit_advanced.py
- [[Detect path traversal attempts in raw input before normalization.]] - rationale - gateway/security/file_sandbox.py
- [[Enhanced pattern matching for file paths.]] - rationale - gateway/security/file_sandbox.py
- [[Even blocked paths are allowed in monitor mode (just flagged).]] - rationale - gateway/tests/test_file_sandbox.py
- [[FileOperation]] - code - gateway/security/file_sandbox.py
- [[FileSandbox]] - code - gateway/security/file_sandbox.py
- [[FileSandboxConfig]] - code - gateway/security/file_sandbox.py
- [[FileVerdict]] - code - gateway/security/file_sandbox.py
- [[Get all flagged operations that indicate security violations.]] - rationale - gateway/security/file_sandbox.py
- [[MCP file writes should go through sandbox.]] - rationale - gateway/tests/test_security_audit_advanced.py
- [[Monitor-mode sandbox for comparison testing.]] - rationale - gateway/tests/test_security_audit.py
- [[PIIFinding]] - code - gateway/security/file_sandbox.py
- [[PIIScanResult]] - code - gateway/security/file_sandbox.py
- [[PIIScanner]] - code - gateway/security/file_sandbox.py
- [[StagingPattern]] - code - gateway/security/file_sandbox.py
- [[TestDRYOwnerChatID]] - code - gateway/tests/test_round2_hardening.py
- [[TestFileAudit]] - code - gateway/tests/test_file_sandbox.py
- [[TestFileSandboxConfig]] - code - gateway/tests/test_file_sandbox.py
- [[TestFileSandboxDefaultEnforce]] - code - gateway/tests/test_round2_hardening.py
- [[TestKeyVaultWired]] - code - gateway/tests/test_round2_hardening.py
- [[TestModuleInstantiationInEnforceMode]] - code - gateway/tests/test_all_modules_enforce.py
- [[TestNormalFileOperations]] - code - gateway/tests/test_file_sandbox.py
- [[TestPIIScanning]] - code - gateway/tests/test_file_sandbox.py
- [[TestSensitivePathBlocking]] - code - gateway/tests/test_file_sandbox.py
- [[TestStagingPatternDetection]] - code - gateway/tests/test_file_sandbox.py
- [[Tests for Round 2 hardening — 9 fixes.]] - rationale - gateway/tests/test_round2_hardening.py
- [[Tests for file IO sandboxing.]] - rationale - gateway/tests/test_file_sandbox.py
- [[Verify modules can instantiate and operate in enforce mode.]] - rationale - gateway/tests/test_all_modules_enforce.py
- [[default_config()_3]] - code - gateway/tests/test_file_sandbox.py
- [[file_sandbox.py]] - code - gateway/security/file_sandbox.py
- [[fixture_44]] - code
- [[fixture_46]] - code
- [[sandbox()]] - code - gateway/tests/test_file_sandbox.py
- [[strict_config()_1]] - code - gateway/tests/test_file_sandbox.py
- [[strict_sandbox()]] - code - gateway/tests/test_file_sandbox.py
- [[t_sandbox()]] - code - gateway/ingest_api/main.py
- [[test_file_sandbox.py]] - code - gateway/tests/test_file_sandbox.py
- [[test_round2_hardening.py]] - code - gateway/tests/test_round2_hardening.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Community_30
SORT file.name ASC
```

## Connections to other communities
- 9 edges to [[_COMMUNITY_Community 6]]
- 8 edges to [[_COMMUNITY_Community 25]]
- 6 edges to [[_COMMUNITY_Community 67]]
- 5 edges to [[_COMMUNITY_Community 41]]
- 5 edges to [[_COMMUNITY_Community 111]]
- 4 edges to [[_COMMUNITY_Community 54]]
- 4 edges to [[_COMMUNITY_Community 78]]
- 4 edges to [[_COMMUNITY_Community 279]]
- 3 edges to [[_COMMUNITY_Community 135]]
- 3 edges to [[_COMMUNITY_Community 34]]
- 3 edges to [[_COMMUNITY_Community 39]]
- 2 edges to [[_COMMUNITY_Community 71]]
- 2 edges to [[_COMMUNITY_Community 85]]
- 2 edges to [[_COMMUNITY_Community 1]]
- 2 edges to [[_COMMUNITY_Community 105]]
- 2 edges to [[_COMMUNITY_Community 544]]
- 2 edges to [[_COMMUNITY_Community 490]]
- 2 edges to [[_COMMUNITY_Community 147]]
- 1 edge to [[_COMMUNITY_Community 100]]
- 1 edge to [[_COMMUNITY_Community 1175]]
- 1 edge to [[_COMMUNITY_Community 16]]
- 1 edge to [[_COMMUNITY_Community 1574]]
- 1 edge to [[_COMMUNITY_Community 1503]]
- 1 edge to [[_COMMUNITY_Community 619]]
- 1 edge to [[_COMMUNITY_Community 463]]
- 1 edge to [[_COMMUNITY_Community 485]]
- 1 edge to [[_COMMUNITY_Community 881]]
- 1 edge to [[_COMMUNITY_Community 0]]

## Top bridge nodes
- [[FileSandbox]] - degree 41, connects to 11 communities
- [[FileSandboxConfig]] - degree 31, connects to 11 communities
- [[TestModuleInstantiationInEnforceMode]] - degree 24, connects to 8 communities
- [[test_round2_hardening.py]] - degree 17, connects to 8 communities
- [[file_sandbox.py]] - degree 12, connects to 3 communities