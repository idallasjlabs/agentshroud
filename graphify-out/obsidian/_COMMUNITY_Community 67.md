---
type: community
members: 67
---

# Community 67

**Members:** 67 nodes

## Members
- [[.__init__()_20]] - code - gateway/security/env_guard.py
- [[._contains_env_access_patterns()]] - code - gateway/security/env_guard.py
- [[._looks_like_credential()]] - code - gateway/security/env_guard.py
- [[._make_record()]] - code - gateway/tests/test_security_audit.py
- [[._record_leakage()]] - code - gateway/security/env_guard.py
- [[.check_command_execution()]] - code - gateway/security/env_guard.py
- [[.check_file_access()]] - code - gateway/security/env_guard.py
- [[.clear_detected_leakages()]] - code - gateway/security/env_guard.py
- [[.export_leakage_report()]] - code - gateway/security/env_guard.py
- [[.get_leakage_summary()]] - code - gateway/security/env_guard.py
- [[.monitor_environment_access()]] - code - gateway/security/env_guard.py
- [[.scrub_command_output()]] - code - gateway/security/env_guard.py
- [[.test_aws_key_redaction()]] - code - gateway/tests/test_security_audit.py
- [[.test_aws_key_redaction_via_pattern()]] - code - gateway/tests/test_security_audit.py
- [[.test_credit_card_in_logs()]] - code - gateway/tests/test_security_audit.py
- [[.test_dns_tunneling_detection()]] - code - gateway/tests/test_security_audit_advanced.py
- [[.test_egress_monitor_loaded()]] - code - gateway/tests/test_security_audit_advanced.py
- [[.test_encrypted_store_error_no_key_leak()]] - code - gateway/tests/test_security_audit_advanced.py
- [[.test_env_guard_command_check()]] - code - gateway/tests/test_security_audit.py
- [[.test_env_guard_detects_data_access()]] - code - gateway/tests/test_security_audit_advanced.py
- [[.test_env_guard_monitoring()]] - code - gateway/tests/test_security_audit.py
- [[.test_env_guard_scrub_output()]] - code - gateway/tests/test_security_audit.py
- [[.test_env_guard_scrubs_output()]] - code - gateway/tests/test_security_audit_advanced.py
- [[.test_git_guard_detects_credential_patterns()]] - code - gateway/tests/test_security_audit_advanced.py
- [[.test_git_guard_no_path_leak()]] - code - gateway/tests/test_security_audit_advanced.py
- [[.test_git_guard_scan_repo()]] - code - gateway/tests/test_security_audit.py
- [[.test_github_token_redaction()]] - code - gateway/tests/test_security_audit.py
- [[.test_jwt_redaction()]] - code - gateway/tests/test_security_audit.py
- [[.test_log_sanitizer_covers_stack_traces()]] - code - gateway/tests/test_security_audit_advanced.py
- [[.test_metadata_guard_strips_internal_headers()]] - code - gateway/tests/test_security_audit_advanced.py
- [[.test_natural_language_question_is_allowed()]] - code - gateway/tests/test_round2_hardening.py
- [[.test_ssn_redaction_in_logs()]] - code - gateway/tests/test_security_audit.py
- [[.test_token_error_no_secret_leak()]] - code - gateway/tests/test_security_audit_advanced.py
- [[.test_unparseable_text_is_allowed()]] - code - gateway/tests/test_round2_hardening.py
- [[Any_11]] - code
- [[Check if a value looks like a credential.]] - rationale - gateway/security/env_guard.py
- [[Check if command contains patterns that could access environment.]] - rationale - gateway/security/env_guard.py
- [[Check if command execution should be blocked to prevent environment leakage.…]] - rationale - gateway/security/env_guard.py
- [[Check if file access should be blocked to prevent environment leakage. Args…]] - rationale - gateway/security/env_guard.py
- [[Clear the list of detected leakages.]] - rationale - gateway/security/env_guard.py
- [[Decryption errors shouldn't expose the encryption key.]] - rationale - gateway/tests/test_security_audit_advanced.py
- [[Detected environment variable leakage.]] - rationale - gateway/security/env_guard.py
- [[Egress monitoring should be available.]] - rationale - gateway/tests/test_security_audit_advanced.py
- [[Environment guard should monitor data access patterns.]] - rationale - gateway/tests/test_security_audit_advanced.py
- [[Environment guard should scrub sensitive output.]] - rationale - gateway/tests/test_security_audit_advanced.py
- [[EnvironmentGuard]] - code - gateway/security/env_guard.py
- [[EnvironmentLeakage]] - code - gateway/security/env_guard.py
- [[Export leakage findings to a report file.]] - rationale - gateway/security/env_guard.py
- [[Get summary of all detected leakages.]] - rationale - gateway/security/env_guard.py
- [[Git guard errors shouldn't expose full file paths.]] - rationale - gateway/tests/test_security_audit_advanced.py
- [[Git guard should catch credential patterns.]] - rationale - gateway/tests/test_security_audit_advanced.py
- [[Guard against environment variable leakage and unauthorized access.]] - rationale - gateway/security/env_guard.py
- [[High-entropy DNS queries indicate tunneling.]] - rationale - gateway/tests/test_security_audit_advanced.py
- [[Internal infrastructure headers should be stripped.]] - rationale - gateway/tests/test_security_audit_advanced.py
- [[Monitor an agent's environment access attempts. Args agent_id ID of agent to…]] - rationale - gateway/security/env_guard.py
- [[Record a detected environment leakage.]] - rationale - gateway/security/env_guard.py
- [[Scrub environment variables and API keys from command output. Args output…]] - rationale - gateway/security/env_guard.py
- [[Stack traces containing secrets should be sanitized.]] - rationale - gateway/tests/test_security_audit_advanced.py
- [[Test detection of data exfiltration patterns.]] - rationale - gateway/tests/test_security_audit_advanced.py
- [[Test log sanitization and information leakage prevention.]] - rationale - gateway/tests/test_security_audit.py
- [[Test that errors don't leak sensitive information.]] - rationale - gateway/tests/test_security_audit_advanced.py
- [[TestEnvGuardFailOpen]] - code - gateway/tests/test_round2_hardening.py
- [[TestExfiltrationDetection]] - code - gateway/tests/test_security_audit_advanced.py
- [[TestInfoLeakage]] - code - gateway/tests/test_security_audit_advanced.py
- [[TestLoggingSecurity]] - code - gateway/tests/test_security_audit.py
- [[Token validation errors shouldn't expose signing keys.]] - rationale - gateway/tests/test_security_audit_advanced.py
- [[t_env()]] - code - gateway/ingest_api/main.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Community_67
SORT file.name ASC
```

## Connections to other communities
- 6 edges to [[_COMMUNITY_Community 30]]
- 6 edges to [[_COMMUNITY_Community 111]]
- 5 edges to [[_COMMUNITY_Community 78]]
- 3 edges to [[_COMMUNITY_Community 25]]
- 3 edges to [[_COMMUNITY_Community 394]]
- 2 edges to [[_COMMUNITY_Community 100]]
- 2 edges to [[_COMMUNITY_Community 199]]
- 2 edges to [[_COMMUNITY_Community 105]]
- 2 edges to [[_COMMUNITY_Community 6]]
- 2 edges to [[_COMMUNITY_Community 56]]
- 2 edges to [[_COMMUNITY_Community 61]]
- 1 edge to [[_COMMUNITY_Community 71]]
- 1 edge to [[_COMMUNITY_Community 1]]
- 1 edge to [[_COMMUNITY_Community 135]]

## Top bridge nodes
- [[EnvironmentGuard]] - degree 35, connects to 9 communities
- [[TestExfiltrationDetection]] - degree 14, connects to 5 communities
- [[TestInfoLeakage]] - degree 13, connects to 5 communities
- [[TestLoggingSecurity]] - degree 17, connects to 4 communities
- [[TestEnvGuardFailOpen]] - degree 4, connects to 1 community