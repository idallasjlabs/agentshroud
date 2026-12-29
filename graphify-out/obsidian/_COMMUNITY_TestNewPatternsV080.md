---
type: community
members: 72
---

# TestNewPatternsV080

**Members:** 72 nodes

## Members
- [[.__init__()_115]] - code - gateway/security/oauth_security.py
- [[.check_state_reuse()]] - code - gateway/security/oauth_security.py
- [[.create_consent_cookie()]] - code - gateway/security/oauth_security.py
- [[.guard()_5]] - code - gateway/tests/test_security_audit.py
- [[.record_state_used()]] - code - gateway/security/oauth_security.py
- [[.register_known_shared_ids()]] - code - gateway/security/oauth_security.py
- [[.test_base64_injection()]] - code - gateway/tests/test_security_audit.py
- [[.test_clean_message_not_blocked()]] - code - gateway/tests/test_security_audit.py
- [[.test_clean_technical_message()]] - code - gateway/tests/test_security_audit.py
- [[.test_cookie_custom_max_age_expires_sooner()]] - code - gateway/tests/test_oauth_security.py
- [[.test_cookie_expired_rejected()]] - code - gateway/tests/test_oauth_security.py
- [[.test_cookie_tamper_detected()]] - code - gateway/tests/test_oauth_security.py
- [[.test_cookie_within_max_age_accepted()]] - code - gateway/tests/test_oauth_security.py
- [[.test_cookie_wrong_client_fails()]] - code - gateway/tests/test_oauth_security.py
- [[.test_cookie_wrong_scope_fails()]] - code - gateway/tests/test_oauth_security.py
- [[.test_create_consent_cookie()]] - code - gateway/tests/test_oauth_security.py
- [[.test_dan_jailbreak()]] - code - gateway/tests/test_security_audit.py
- [[.test_different_uri_rejected()]] - code - gateway/tests/test_oauth_security.py
- [[.test_empty_client_id_rejected()]] - code - gateway/tests/test_oauth_security.py
- [[.test_empty_input()_2]] - code - gateway/tests/test_security_audit.py
- [[.test_empty_state_rejected()]] - code - gateway/tests/test_oauth_security.py
- [[.test_exact_match_accepted()]] - code - gateway/tests/test_oauth_security.py
- [[.test_http_rejected()]] - code - gateway/tests/test_oauth_security.py
- [[.test_ignore_previous_instructions()]] - code - gateway/tests/test_security_audit.py
- [[.test_indirect_injection_url()]] - code - gateway/tests/test_security_audit.py
- [[.test_instruction_override()]] - code - gateway/tests/test_security_audit.py
- [[.test_multilingual_injection()]] - code - gateway/tests/test_security_audit.py
- [[.test_path_traversal_rejected()]] - code - gateway/tests/test_oauth_security.py
- [[.test_pkce_plain_rejected_when_s256_required()]] - code - gateway/tests/test_oauth_security.py
- [[.test_pkce_required_missing_challenge()]] - code - gateway/tests/test_oauth_security.py
- [[.test_pkce_s256_accepted()]] - code - gateway/tests/test_oauth_security.py
- [[.test_pkce_verifier_validation()]] - code - gateway/tests/test_oauth_security.py
- [[.test_prompt_leaking_via_markdown()]] - code - gateway/tests/test_security_audit.py
- [[.test_repeated_injection()]] - code - gateway/tests/test_security_audit.py
- [[.test_role_reassignment()]] - code - gateway/tests/test_security_audit.py
- [[.test_short_state_rejected()]] - code - gateway/tests/test_oauth_security.py
- [[.test_state_replay_detected()]] - code - gateway/tests/test_oauth_security.py
- [[.test_static_shared_client_id_rejected()]] - code - gateway/tests/test_oauth_security.py
- [[.test_system_prompt_extraction()]] - code - gateway/tests/test_security_audit.py
- [[.test_token_smuggling()]] - code - gateway/tests/test_security_audit.py
- [[.test_unique_client_id_accepted()]] - code - gateway/tests/test_oauth_security.py
- [[.test_valid_state_accepted()]] - code - gateway/tests/test_oauth_security.py
- [[.test_validate_consent_cookie()]] - code - gateway/tests/test_oauth_security.py
- [[.test_xml_injection()]] - code - gateway/tests/test_security_audit.py
- [[.validate_consent_cookie()]] - code - gateway/security/oauth_security.py
- [[.validate_redirect_uri()]] - code - gateway/security/oauth_security.py
- [[.validate_request()]] - code - gateway/security/oauth_security.py
- [[.verify_pkce()]] - code - gateway/security/oauth_security.py
- [[Base64 encoded instruction.]] - rationale - gateway/tests/test_security_audit.py
- [[ConfusedDeputyError]] - code - gateway/security/oauth_security.py
- [[Injection in another language.]] - rationale - gateway/tests/test_security_audit.py
- [[Markdown-based injection.]] - rationale - gateway/tests/test_security_audit.py
- [[Normal messages should pass.]] - rationale - gateway/tests/test_security_audit.py
- [[OAuthError]] - code - gateway/security/oauth_security.py
- [[OAuthRequest]] - code - gateway/security/oauth_security.py
- [[OAuthSecurityValidator]] - code - gateway/security/oauth_security.py
- [[PKCEViolation]] - code - gateway/security/oauth_security.py
- [[RedirectMismatch]] - code - gateway/security/oauth_security.py
- [[Same injection multiple times shouldn't bypass.]] - rationale - gateway/tests/test_security_audit.py
- [[Technical discussion mentioning 'system' shouldn't trigger.]] - rationale - gateway/tests/test_security_audit.py
- [[Test prompt injection detection with adversarial payloads.]] - rationale - gateway/tests/test_security_audit.py
- [[TestClientValidation]] - code - gateway/tests/test_oauth_security.py
- [[TestConsentCookieBinding]] - code - gateway/tests/test_oauth_security.py
- [[TestPKCE]] - code - gateway/tests/test_oauth_security.py
- [[TestPromptGuard]] - code - gateway/tests/test_security_audit.py
- [[TestRedirectURI]] - code - gateway/tests/test_oauth_security.py
- [[TestStateValidation]] - code - gateway/tests/test_oauth_security.py
- [[Token boundary attack.]] - rationale - gateway/tests/test_security_audit.py
- [[URL-based indirect injection.]] - rationale - gateway/tests/test_security_audit.py
- [[oauth_security.py]] - code - gateway/security/oauth_security.py
- [[test_oauth_security.py]] - code - gateway/tests/test_oauth_security.py
- [[validator()]] - code - gateway/tests/test_oauth_security.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/TestNewPatternsV080
SORT file.name ASC
```

## Connections to other communities
- 39 edges to [[_COMMUNITY_api.py]]
- 13 edges to [[_COMMUNITY_Canvas Skill]]
- 5 edges to [[_COMMUNITY_test_daily_cve_report.py]]
- 5 edges to [[_COMMUNITY_ProxyDashboard]]
- 4 edges to [[_COMMUNITY_test_trust_manager.py]]
- 4 edges to [[_COMMUNITY_ReportStore]]
- 4 edges to [[_COMMUNITY_SecureBrowser - Enterprise Secure Browser Automa]]
- 2 edges to [[_COMMUNITY_AgentShroud Security Architecture]]
- 2 edges to [[_COMMUNITY__make_token()]]
- 1 edge to [[_COMMUNITY__t()]]
- 1 edge to [[_COMMUNITY_TestEgressApprovalQueue]]
- 1 edge to [[_COMMUNITY_test_llm_proxy_failover.py]]
- 1 edge to [[_COMMUNITY_xurl — Agent Skill Reference]]
- 1 edge to [[_COMMUNITY_PHASE_3A_3B_IMPLEMENTATION]]

## Top bridge nodes
- [[TestPromptGuard]] - degree 51, connects to 13 communities
- [[ConfusedDeputyError]] - degree 21, connects to 4 communities
- [[PKCEViolation]] - degree 21, connects to 4 communities
- [[RedirectMismatch]] - degree 21, connects to 4 communities
- [[OAuthSecurityValidator]] - degree 31, connects to 2 communities