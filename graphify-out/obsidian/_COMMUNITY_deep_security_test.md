---
type: community
members: 107
---

# deep_security_test

**Members:** 107 nodes

## Members
- [[dot-__init__()_211]] - code - gateway/security/log_sanitizer.py
- [[dot-__init__()_212]] - code - gateway/security/token_validation.py
- [[dot-_compile_patterns()_1]] - code - gateway/security/log_sanitizer.py
- [[dot-_filter_msg()]] - code - gateway/tests/test_log_sanitizer.py
- [[dot-_sanitize_text()]] - code - gateway/security/log_sanitizer.py
- [[dot-close()_22]] - code - gateway/security/token_validation.py
- [[dot-filter()_2]] - code - gateway/security/log_sanitizer.py
- [[dot-get_audit_log()_8]] - code - gateway/security/token_validation.py
- [[dot-get_log_sanitizer()]] - code - gateway/ingest_api/middleware.py
- [[dot-setup_method()_32]] - code - gateway/tests/test_log_sanitizer.py
- [[dot-test_agent_registry_module()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_aws_key_redacted()]] - code - gateway/tests/test_log_sanitizer.py
- [[dot-test_clean_message_unchanged()]] - code - gateway/tests/test_log_sanitizer.py
- [[dot-test_consent_framework_loads()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_credit_card_redacted()]] - code - gateway/tests/test_log_sanitizer.py
- [[dot-test_empty_inputs_everywhere()]] - code - gateway/tests/test_security_audit_advanced.py
- [[dot-test_filter_always_returns_true()]] - code - gateway/tests/test_log_sanitizer.py
- [[dot-test_hmac_comparison_for_secrets()]] - code - gateway/tests/test_security_audit_advanced.py
- [[dot-test_install_log_sanitizer_no_error()]] - code - gateway/tests/test_log_sanitizer.py
- [[dot-test_log_sanitizer_covers_stack_traces()]] - code - gateway/tests/test_security_audit_advanced.py
- [[dot-test_metadata_guard_strips_internal_headers()]] - code - gateway/tests/test_security_audit_advanced.py
- [[dot-test_oauth_confused_deputy()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_oauth_pkce_violation()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_openai_key_redacted()]] - code - gateway/tests/test_log_sanitizer.py
- [[dot-test_password_assignment_redacted()]] - code - gateway/tests/test_log_sanitizer.py
- [[dot-test_prompt_guard_no_early_exit_leak()]] - code - gateway/tests/test_security_audit_advanced.py
- [[dot-test_reject_empty_token()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_reject_garbage_token()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_reject_malformed_jwt()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_reject_none_algorithm()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_secret_assignment_redacted()]] - code - gateway/tests/test_log_sanitizer.py
- [[dot-test_session_binding()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_session_different_fingerprints()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_ssn_redacted()_1]] - code - gateway/tests/test_log_sanitizer.py
- [[dot-test_telegram_bot_token_in_url_redacted()]] - code - gateway/tests/test_log_sanitizer.py
- [[dot-test_telegram_bot_token_shorter_id_redacted()]] - code - gateway/tests/test_log_sanitizer.py
- [[dot-test_token_assignment_redacted()]] - code - gateway/tests/test_log_sanitizer.py
- [[dot-test_token_error_no_secret_leak()]] - code - gateway/tests/test_security_audit_advanced.py
- [[dot-test_token_validation_rejects_fast()]] - code - gateway/tests/test_security_audit_advanced.py
- [[dot-test_trust_level_enforcement()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_trust_recovery()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_user_path_redacted()]] - code - gateway/tests/test_log_sanitizer.py
- [[dot-token_validator()]] - code - gateway/tests/test_security_audit.py
- [[Agent registry should be importable.]] - rationale - gateway/tests/test_security_audit.py
- [[Close the audit-log database connection.]] - rationale - gateway/security/token_validation.py
- [[Compile regex patterns for sensitive data detection.]] - rationale - gateway/security/log_sanitizer.py
- [[Comprehensive security integration test — tests every module with real payloads.]] - rationale - gateway/ingest_api/main.py
- [[Custom logging filter that sanitizes sensitive data from log records.]] - rationale - gateway/security/log_sanitizer.py
- [[Different fingerprints should create different sessions.]] - rationale - gateway/tests/test_security_audit.py
- [[Empty strings shouldn't crash any module.]] - rationale - gateway/tests/test_security_audit_advanced.py
- [[Filter log record, sanitizing sensitive content.]] - rationale - gateway/security/log_sanitizer.py
- [[Get the log sanitizer for integration with logging system.]] - rationale - gateway/ingest_api/middleware.py
- [[Install the log sanitizer on all existing loggers.]] - rationale - gateway/security/log_sanitizer.py
- [[Internal infrastructure headers should be stripped.]] - rationale - gateway/tests/test_security_audit_advanced.py
- [[Invalid tokens should be rejected quickly (no expensive operations).]] - rationale - gateway/tests/test_security_audit_advanced.py
- [[Log Sanitizer - Security Hardening Module Scrubs PII, credentials, and…]] - rationale - gateway/security/log_sanitizer.py
- [[LogRecord_3]] - code
- [[LogSanitizer]] - code - gateway/security/log_sanitizer.py
- [[Low-trust agents should be blocked from high-risk actions.]] - rationale - gateway/tests/test_security_audit.py
- [[Pattern_2]] - code
- [[Prompt guard should scan full input, not short-circuit on first match.]] - rationale - gateway/tests/test_security_audit_advanced.py
- [[Reject JWTs with alg=none (classic attack).]] - rationale - gateway/tests/test_security_audit.py
- [[Sanitize sensitive data in text.]] - rationale - gateway/security/log_sanitizer.py
- [[Session]] - code - gateway/security/session_security.py
- [[Session must bind to user identity.]] - rationale - gateway/tests/test_security_audit.py
- [[Stack traces containing secrets should be sanitized.]] - rationale - gateway/tests/test_security_audit_advanced.py
- [[Test Log Sanitizer - verify PII and credential scrubbing from log output.]] - rationale - gateway/tests/test_log_sanitizer.py
- [[Test Log Sanitizer PII Scrubbing]] - code - gateway/tests/test_log_sanitizer.py
- [[Test authentication and authorization enforcement.]] - rationale - gateway/tests/test_security_audit.py
- [[Test for timing side-channels in security-critical comparisons.]] - rationale - gateway/tests/test_security_audit_advanced.py
- [[Test that errors don't leak sensitive information.]] - rationale - gateway/tests/test_security_audit_advanced.py
- [[TestAuth_1]] - code - gateway/tests/test_security_audit.py
- [[TestInfoLeakage]] - code - gateway/tests/test_security_audit_advanced.py
- [[TestLogSanitizer]] - code - gateway/tests/test_log_sanitizer.py
- [[TestTimingAttacks]] - code - gateway/tests/test_security_audit_advanced.py
- [[Token validation errors shouldn't expose signing keys.]] - rationale - gateway/tests/test_security_audit_advanced.py
- [[TokenValidator]] - code - gateway/security/token_validation.py
- [[Trust should recover after good behavior.]] - rationale - gateway/tests/test_security_audit.py
- [[Verify hmac.compare_digest is available for constant-time comparison.]] - rationale - gateway/tests/test_security_audit_advanced.py
- [[_check_mod()]] - code - gateway/ingest_api/main.py
- [[_pii()]] - code - gateway/ingest_api/main.py
- [[atest()]] - code - gateway/ingest_api/main.py
- [[deep_security_test()]] - code - gateway/ingest_api/main.py
- [[install_log_sanitizer()]] - code - gateway/security/log_sanitizer.py
- [[log_sanitizer.py]] - code - gateway/security/log_sanitizer.py
- [[sanitized_getLogger()]] - code - gateway/security/log_sanitizer.py
- [[t_alert()]] - code - gateway/ingest_api/main.py
- [[t_audit()]] - code - gateway/ingest_api/main.py
- [[t_auth()]] - code - gateway/ingest_api/main.py
- [[t_canary()]] - code - gateway/ingest_api/main.py
- [[t_clamav()]] - code - gateway/ingest_api/main.py
- [[t_dns()]] - code - gateway/ingest_api/main.py
- [[t_drift()]] - code - gateway/ingest_api/main.py
- [[t_encrypt()]] - code - gateway/ingest_api/main.py
- [[t_git()]] - code - gateway/ingest_api/main.py
- [[t_hardening()]] - code - gateway/ingest_api/main.py
- [[t_keyvault()]] - code - gateway/ingest_api/main.py
- [[t_log()]] - code - gateway/ingest_api/main.py
- [[t_op()]] - code - gateway/ingest_api/main.py
- [[t_prompt()]] - code - gateway/ingest_api/main.py
- [[t_session()]] - code - gateway/ingest_api/main.py
- [[t_token()]] - code - gateway/ingest_api/main.py
- [[t_trivy()]] - code - gateway/ingest_api/main.py
- [[t_trust()]] - code - gateway/ingest_api/main.py
- [[test()]] - code - gateway/ingest_api/main.py
- [[test_log_sanitizer.py]] - code - gateway/tests/test_log_sanitizer.py
- [[test_security_audit_advanced.py]] - code - gateway/tests/test_security_audit_advanced.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/deep_security_test
SORT file.name ASC
```

## Connections to other communities
- 9 edges to [[_COMMUNITY_ingest_apimain.py]]
- 8 edges to [[_COMMUNITY_TrustManager]]
- 8 edges to [[_COMMUNITY_test_security_audit.py]]
- 6 edges to [[_COMMUNITY_PromptGuard]]
- 6 edges to [[_COMMUNITY_test_all_modules_enforce.py]]
- 6 edges to [[_COMMUNITY_FileSandbox]]
- 5 edges to [[_COMMUNITY__make_token]]
- 4 edges to [[_COMMUNITY_EncryptedStore]]
- 4 edges to [[_COMMUNITY_GitGuard]]
- 4 edges to [[_COMMUNITY_ResourceLimits]]
- 4 edges to [[_COMMUNITY_EnvironmentGuard]]
- 4 edges to [[_COMMUNITY_lifespan.py]]
- 3 edges to [[_COMMUNITY_MiddlewareManager]]
- 3 edges to [[_COMMUNITY_EgressPolicy]]
- 3 edges to [[_COMMUNITY_SessionManager]]
- 3 edges to [[_COMMUNITY_ContextGuard]]
- 2 edges to [[_COMMUNITY_OAuthSecurityValidator]]
- 2 edges to [[_COMMUNITY_AuthRequired]]
- 1 edge to [[_COMMUNITY_TestLoggingSecurity]]
- 1 edge to [[_COMMUNITY_TestWebSecurity]]
- 1 edge to [[_COMMUNITY_TestDependencySecurity]]
- 1 edge to [[_COMMUNITY_ResourceGuard]]
- 1 edge to [[_COMMUNITY_ServerConfig]]
- 1 edge to [[_COMMUNITY_SubagentMonitor]]

## Top bridge nodes
- [[deep_security_test()]] - degree 48, connects to 13 communities
- [[test_security_audit_advanced.py]] - degree 10, connects to 8 communities
- [[LogSanitizer]] - degree 24, connects to 6 communities
- [[TestAuth_1]] - degree 22, connects to 5 communities
- [[TokenValidator]] - degree 21, connects to 5 communities
