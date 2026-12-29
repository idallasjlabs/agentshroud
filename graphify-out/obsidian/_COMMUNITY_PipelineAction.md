---
type: community
members: 33
---

# PipelineAction

**Members:** 33 nodes

## Members
- [[.__init__()_122]] - code - gateway/security/prompt_guard.py
- [[.setup_method()_29]] - code - gateway/tests/test_security_hardening.py
- [[.test_allowed_domain()]] - code - gateway/tests/test_security_hardening.py
- [[.test_allowed_ip()_1]] - code - gateway/tests/test_security_hardening.py
- [[.test_allowed_specific_ip()]] - code - gateway/tests/test_security_hardening.py
- [[.test_custom_pattern()]] - code - gateway/tests/test_security_hardening.py
- [[.test_denied_domain()]] - code - gateway/tests/test_security_hardening.py
- [[.test_denied_ip()]] - code - gateway/tests/test_security_hardening.py
- [[.test_denied_port()]] - code - gateway/tests/test_security_hardening.py
- [[.test_deny_all_false()]] - code - gateway/tests/test_security_hardening.py
- [[.test_empty_ports_allows_all()]] - code - gateway/tests/test_security_hardening.py
- [[.test_encrypt_decrypt_still_works_after_zeroing()]] - code - gateway/tests/test_security_hardening.py
- [[.test_event_type_validation()]] - code - gateway/tests/test_security_hardening.py
- [[.test_key_rotation_with_zeroing()]] - code - gateway/tests/test_security_hardening.py
- [[.test_log()]] - code - gateway/tests/test_security_hardening.py
- [[.test_per_agent_policy()]] - code - gateway/tests/test_security_hardening.py
- [[.test_stats()_2]] - code - gateway/tests/test_security_hardening.py
- [[.test_url_parsing()_1]] - code - gateway/tests/test_security_hardening.py
- [[.test_url_port_extraction()]] - code - gateway/tests/test_security_hardening.py
- [[.test_wildcard_base_domain()]] - code - gateway/tests/test_security_hardening.py
- [[.test_wildcard_domain()]] - code - gateway/tests/test_security_hardening.py
- [[Args             block_threshold Score at or above which input is blocked.]] - rationale - gateway/security/prompt_guard.py
- [[Ensure zeroing doesn't break normal encryptdecrypt flow.]] - rationale - gateway/tests/test_security_hardening.py
- [[PatternRule]] - code - gateway/security/prompt_guard.py
- [[TestDriftDetectorHardened]] - code - gateway/tests/test_security_hardening.py
- [[TestEgressFilter]] - code - gateway/tests/test_security_hardening.py
- [[TestSecureZero]] - code - gateway/tests/test_security_hardening.py
- [[TestTrustManagerHardened]] - code - gateway/tests/test_security_hardening.py
- [[Tests for drift detector hardening.]] - rationale - gateway/tests/test_security_hardening.py
- [[Tests for key material zeroing (C2 fix).]] - rationale - gateway/tests/test_security_hardening.py
- [[Tests for trust manager hardening.]] - rationale - gateway/tests/test_security_hardening.py
- [[Unknown event types should not inject SQL.]] - rationale - gateway/tests/test_security_hardening.py
- [[test_security_hardening.py]] - code - gateway/tests/test_security_hardening.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/PipelineAction
SORT file.name ASC
```

## Connections to other communities
- 17 edges to [[_COMMUNITY_chatbotmain.py]]
- 16 edges to [[_COMMUNITY_test_llm_proxy_failover.py]]
- 13 edges to [[_COMMUNITY_test_daily_cve_report.py]]
- 13 edges to [[_COMMUNITY_test_trust_manager.py]]
- 12 edges to [[_COMMUNITY_SecureBrowser - Enterprise Secure Browser Automa]]
- 9 edges to [[_COMMUNITY_The 8D Investigation Process]]
- 6 edges to [[_COMMUNITY_MiddlewareManager]]
- 6 edges to [[_COMMUNITY_test_agent_cve_registry.py]]
- 5 edges to [[_COMMUNITY_api.py]]
- 5 edges to [[_COMMUNITY_SSHProxy]]
- 5 edges to [[_COMMUNITY_test_soc_router_coverage.py]]
- 3 edges to [[_COMMUNITY_test_telegram_proxy_outbound.py]]
- 2 edges to [[_COMMUNITY_Blue Team Security Assessment — AgentShroud v0.8]]
- 2 edges to [[_COMMUNITY_TestSSRFDetection]]
- 2 edges to [[_COMMUNITY_TestOriginAwareAuthorization]]

## Top bridge nodes
- [[test_security_hardening.py]] - degree 29, connects to 15 communities
- [[TestEgressFilter]] - degree 34, connects to 11 communities
- [[TestSecureZero]] - degree 23, connects to 11 communities
- [[TestTrustManagerHardened]] - degree 21, connects to 11 communities
- [[TestDriftDetectorHardened]] - degree 20, connects to 11 communities