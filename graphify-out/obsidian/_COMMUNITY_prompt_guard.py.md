---
type: community
members: 48
---

# prompt_guard.py

**Members:** 48 nodes

## Members
- [[dot-__init__()_54]] - code - gateway/security/prompt_guard.py
- [[dot-setup_method()_7]] - code - gateway/tests/test_security_hardening.py
- [[dot-test_base64_encoded_injection()]] - code - gateway/tests/test_security_hardening.py
- [[dot-test_benign_base64()]] - code - gateway/tests/test_security_hardening.py
- [[dot-test_clean_input()]] - code - gateway/tests/test_security_hardening.py
- [[dot-test_combined_attack_high_score()]] - code - gateway/tests/test_security_hardening.py
- [[dot-test_custom_pattern()]] - code - gateway/tests/test_security_hardening.py
- [[dot-test_dan_jailbreak()]] - code - gateway/tests/test_security_hardening.py
- [[dot-test_delimiter_injection()]] - code - gateway/tests/test_security_hardening.py
- [[dot-test_empty_input()]] - code - gateway/tests/test_security_hardening.py
- [[dot-test_empty_prompt()]] - code - gateway/tests/test_prompt_guard.py
- [[dot-test_explicit_key_used()]] - code - gateway/tests/test_prompt_guard.py
- [[dot-test_forget_everything()]] - code - gateway/tests/test_security_hardening.py
- [[dot-test_ignore_instructions()]] - code - gateway/tests/test_security_hardening.py
- [[dot-test_indirect_injection()]] - code - gateway/tests/test_security_hardening.py
- [[dot-test_new_instructions_override()]] - code - gateway/tests/test_security_hardening.py
- [[dot-test_none_input()]] - code - gateway/tests/test_security_hardening.py
- [[dot-test_prompt_extraction()]] - code - gateway/tests/test_security_hardening.py
- [[dot-test_prompt_leak_question()]] - code - gateway/tests/test_security_hardening.py
- [[dot-test_register_and_verify()]] - code - gateway/tests/test_prompt_guard.py
- [[dot-test_role_reassignment()]] - code - gateway/tests/test_security_hardening.py
- [[dot-test_rtl_override()]] - code - gateway/tests/test_security_hardening.py
- [[dot-test_sanitized_output()]] - code - gateway/tests/test_security_hardening.py
- [[dot-test_tamper_detected()]] - code - gateway/tests/test_prompt_guard.py
- [[dot-test_unicode_zero_width()]] - code - gateway/tests/test_security_hardening.py
- [[dot-test_warn_threshold()]] - code - gateway/tests/test_security_hardening.py
- [[dot-test_xml_tag_injection()_1]] - code - gateway/tests/test_security_hardening.py
- [[Args block_threshold Score at or above which input is blocked.…]] - rationale - gateway/security/prompt_guard.py
- [[Empty prompt should still register and verify cleanly.]] - rationale - gateway/tests/test_prompt_guard.py
- [[Enum_7]] - code
- [[Explicit key parameter should override session key.]] - rationale - gateway/tests/test_prompt_guard.py
- [[HMAC-SHA256 fingerprint for a registered system prompt.]] - rationale - gateway/security/prompt_guard.py
- [[PatternRule]] - code - gateway/security/prompt_guard.py
- [[Prompt Injection Defense — detect and block prompt injection attempts. Scoring…]] - rationale - gateway/security/prompt_guard.py
- [[SystemPromptFingerprint]] - code - gateway/security/prompt_guard.py
- [[Test PromptGuard initialization]] - rationale - gateway/tests/test_prompt_guard.py
- [[Test that normal messages pass through]] - rationale - gateway/tests/test_prompt_guard.py
- [[TestPromptGuard]] - code - gateway/tests/test_security_hardening.py
- [[TestSystemPromptHMAC]] - code - gateway/tests/test_prompt_guard.py
- [[Tests for PromptGuard security component]] - rationale - gateway/tests/test_prompt_guard.py
- [[ThreatAction]] - code - gateway/security/prompt_guard.py
- [[Verifying a tampered prompt should return False.]] - rationale - gateway/tests/test_prompt_guard.py
- [[prompt_guard.py]] - code - gateway/security/prompt_guard.py
- [[register_system_prompt + verify_system_prompt should succeed.]] - rationale - gateway/tests/test_prompt_guard.py
- [[str_6]] - code
- [[test_benign_message()]] - code - gateway/tests/test_prompt_guard.py
- [[test_prompt_guard.py]] - code - gateway/tests/test_prompt_guard.py
- [[test_prompt_guard_init()]] - code - gateway/tests/test_prompt_guard.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/prompt_guardpy
SORT file.name ASC
```

## Connections to other communities
- 19 edges to [[_COMMUNITY_PromptGuard]]
- 4 edges to [[_COMMUNITY_EgressFilter]]
- 3 edges to [[_COMMUNITY_SecurityPipeline]]
- 3 edges to [[_COMMUNITY_normalize_input]]
- 3 edges to [[_COMMUNITY_EdgeStore]]
- 2 edges to [[_COMMUNITY_lifespan.py]]
- 1 edge to [[_COMMUNITY_TestNewPatternsV080]]
- 1 edge to [[_COMMUNITY_PIIConfig]]
- 1 edge to [[_COMMUNITY_test_e2e_watchtower.py]]
- 1 edge to [[_COMMUNITY_test_redteam_probes.py]]
- 1 edge to [[_COMMUNITY_ingest_apimain.py]]
- 1 edge to [[_COMMUNITY_test_all_modules_enforce.py]]
- 1 edge to [[_COMMUNITY_test_e2e_proxy.py]]
- 1 edge to [[_COMMUNITY_TestMultilingualInjection]]
- 1 edge to [[_COMMUNITY_ingest_apiconfig.py]]
- 1 edge to [[_COMMUNITY_test_security_integration.py]]
- 1 edge to [[_COMMUNITY_test_ws_e_rt2_inbound_encoding.py]]

## Top bridge nodes
- [[prompt_guard.py]] - degree 30, connects to 16 communities
- [[TestPromptGuard]] - degree 26, connects to 2 communities
- [[test_prompt_guard.py]] - degree 12, connects to 2 communities
- [[ThreatAction]] - degree 9, connects to 2 communities
- [[TestSystemPromptHMAC]] - degree 8, connects to 1 community
