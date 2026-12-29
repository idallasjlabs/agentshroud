---
type: community
members: 60
---

# xurl — Agent Skill Reference

**Members:** 60 nodes

## Members
- [[._make_hook()]] - code - gateway/tests/test_git_guard.py
- [[._make_record()]] - code - gateway/tests/test_security_audit.py
- [[.sanitizer()_2]] - code - gateway/tests/test_security_audit.py
- [[.test_aws_key_redaction()]] - code - gateway/tests/test_security_audit.py
- [[.test_aws_key_redaction_via_pattern()]] - code - gateway/tests/test_security_audit.py
- [[.test_clean_hook_passes()]] - code - gateway/tests/test_git_guard.py
- [[.test_clean_repo_no_findings()]] - code - gateway/tests/test_git_guard.py
- [[.test_credit_card_in_logs()]] - code - gateway/tests/test_security_audit.py
- [[.test_curl_in_hook_flagged()]] - code - gateway/tests/test_git_guard.py
- [[.test_default_mode_is_enforce()_5]] - code - gateway/tests/test_round2_hardening.py
- [[.test_default_mode_is_enforce()_6]] - code - gateway/tests/test_round2_hardening.py
- [[.test_env_guard_command_check()]] - code - gateway/tests/test_security_audit.py
- [[.test_env_guard_monitoring()]] - code - gateway/tests/test_security_audit.py
- [[.test_env_guard_scrub_output()]] - code - gateway/tests/test_security_audit.py
- [[.test_finding_has_file_path()]] - code - gateway/tests/test_git_guard.py
- [[.test_from_environment_defaults_to_enforce()]] - code - gateway/tests/test_round2_hardening.py
- [[.test_git_guard_detects_credential_patterns()]] - code - gateway/tests/test_security_audit_advanced.py
- [[.test_git_guard_instantiates()]] - code - gateway/tests/test_all_modules_enforce.py
- [[.test_git_guard_no_path_leak()]] - code - gateway/tests/test_security_audit_advanced.py
- [[.test_git_guard_scan_repo()]] - code - gateway/tests/test_security_audit.py
- [[.test_github_token_redaction()]] - code - gateway/tests/test_security_audit.py
- [[.test_jwt_redaction()]] - code - gateway/tests/test_security_audit.py
- [[.test_keyvault_instantiated_and_seeded_in_lifespan()]] - code - gateway/tests/test_round2_hardening.py
- [[.test_llm_stats_endpoint_is_defined()]] - code - gateway/tests/test_round2_hardening.py
- [[.test_natural_language_question_is_allowed()]] - code - gateway/tests/test_round2_hardening.py
- [[.test_nc_flagged()]] - code - gateway/tests/test_git_guard.py
- [[.test_no_git_dir_returns_empty()]] - code - gateway/tests/test_git_guard.py
- [[.test_no_hardcoded_owner_id_in_lifespan()]] - code - gateway/tests/test_round2_hardening.py
- [[.test_pipeline_scans_outbound_for_key_leaks()]] - code - gateway/tests/test_round2_hardening.py
- [[.test_reverse_shell_flagged()]] - code - gateway/tests/test_git_guard.py
- [[.test_sanitize_reason_preserves_simple_text()]] - code - gateway/tests/test_round2_hardening.py
- [[.test_sanitize_reason_strips_file_paths()]] - code - gateway/tests/test_round2_hardening.py
- [[.test_sanitize_reason_strips_module_paths()]] - code - gateway/tests/test_round2_hardening.py
- [[.test_scan_repository_default_enforce()]] - code - gateway/tests/test_round2_hardening.py
- [[.test_ssn_redaction_in_logs()]] - code - gateway/tests/test_security_audit.py
- [[.test_unparseable_text_is_allowed()_1]] - code - gateway/tests/test_round2_hardening.py
- [[.test_v1_endpoint_handles_non_json_upstream_bodies()]] - code - gateway/tests/test_round2_hardening.py
- [[.test_v1_endpoint_is_defined()]] - code - gateway/tests/test_round2_hardening.py
- [[.test_wget_flagged()]] - code - gateway/tests/test_git_guard.py
- [[Git guard errors shouldn't expose full file paths.]] - rationale - gateway/tests/test_security_audit_advanced.py
- [[Git guard should catch credential patterns.]] - rationale - gateway/tests/test_security_audit_advanced.py
- [[GitGuard]] - code - gateway/security/git_guard.py
- [[Monitor and analyze git hooks and package installation scripts.]] - rationale - gateway/security/git_guard.py
- [[Proxy endpoint must not crash if upstream returns non-JSON body.]] - rationale - gateway/tests/test_round2_hardening.py
- [[Test log sanitization and information leakage prevention.]] - rationale - gateway/tests/test_security_audit.py
- [[TestDRYOwnerChatID]] - code - gateway/tests/test_round2_hardening.py
- [[TestEgressConfigDefaultEnforce]] - code - gateway/tests/test_round2_hardening.py
- [[TestEnvGuardFailOpen]] - code - gateway/tests/test_round2_hardening.py
- [[TestFileSandboxDefaultEnforce]] - code - gateway/tests/test_round2_hardening.py
- [[TestGitGuard]] - code - gateway/tests/test_git_guard.py
- [[TestGitGuardDefaultEnforce]] - code - gateway/tests/test_round2_hardening.py
- [[TestKeyVaultWired]] - code - gateway/tests/test_round2_hardening.py
- [[TestLLMProxyEndpoints]] - code - gateway/tests/test_round2_hardening.py
- [[TestLoggingSecurity]] - code - gateway/tests/test_security_audit.py
- [[TestNotifyUserBlockedSanitization]] - code - gateway/tests/test_round2_hardening.py
- [[Tests for Round 2 hardening — 9 fixes.]] - rationale - gateway/tests/test_round2_hardening.py
- [[The llm-proxystats endpoint must exist.]] - rationale - gateway/tests/test_round2_hardening.py
- [[The v1{path} endpoint must exist (enabled in v0.9.0).]] - rationale - gateway/tests/test_round2_hardening.py
- [[test_git_guard.py]] - code - gateway/tests/test_git_guard.py
- [[test_round2_hardening.py]] - code - gateway/tests/test_round2_hardening.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/xurl__Agent_Skill_Reference
SORT file.name ASC
```

## Connections to other communities
- 61 edges to [[_COMMUNITY_Canvas Skill]]
- 13 edges to [[_COMMUNITY_ProxyDashboard]]
- 12 edges to [[_COMMUNITY_hermesworkspacejira_dev_ticket.py]]
- 9 edges to [[_COMMUNITY_ToolACLEnforcer]]
- 9 edges to [[_COMMUNITY_TestNewPatternsV080]]
- 8 edges to [[_COMMUNITY_DNSBlocklist]]
- 3 edges to [[_COMMUNITY_PWA Icon 192x192 (AgentShroud logo mark)]]
- 3 edges to [[_COMMUNITY__make_token()]]
- 2 edges to [[_COMMUNITY_TestEgressApprovalQueue]]
- 2 edges to [[_COMMUNITY_AgentShroud Phase 3 - Quick Start Guide]]
- 2 edges to [[_COMMUNITY_SecureBrowser - Enterprise Secure Browser Automa]]
- 2 edges to [[_COMMUNITY_AgentShroud Security Architecture]]
- 1 edge to [[_COMMUNITY_TrustManager]]
- 1 edge to [[_COMMUNITY_Quick Reference Commands]]
- 1 edge to [[_COMMUNITY_chatbotmain.py]]
- 1 edge to [[_COMMUNITY_archive_old_events()]]
- 1 edge to [[_COMMUNITY_ReportStore]]
- 1 edge to [[_COMMUNITY_TelegramAPIProxy]]
- 1 edge to [[_COMMUNITY_AlertTelegramRelay]]
- 1 edge to [[_COMMUNITY_Browser — Secure Browser Automation]]
- 1 edge to [[_COMMUNITY_test_soc_router_coverage.py]]

## Top bridge nodes
- [[TestLoggingSecurity]] - degree 47, connects to 17 communities
- [[GitGuard]] - degree 75, connects to 11 communities
- [[TestLLMProxyEndpoints]] - degree 10, connects to 4 communities
- [[TestNotifyUserBlockedSanitization]] - degree 10, connects to 4 communities
- [[TestGitGuardDefaultEnforce]] - degree 9, connects to 4 communities