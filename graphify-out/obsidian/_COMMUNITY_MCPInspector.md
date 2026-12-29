---
type: community
members: 72
---

# MCPInspector

**Members:** 72 nodes

## Members
- [[.__init__()_73]] - code - gateway/security/canary_tripwire.py
- [[.__init__()_123]] - code - gateway/security/prompt_protection.py
- [[._calculate_similarity()]] - code - gateway/security/prompt_protection.py
- [[._check_encoded()]] - code - gateway/security/canary_tripwire.py
- [[._check_plain()]] - code - gateway/security/canary_tripwire.py
- [[._compile_detection_patterns()_1]] - code - gateway/security/prompt_protection.py
- [[._load_protected_content()]] - code - gateway/security/prompt_protection.py
- [[._normalize()]] - code - gateway/security/canary_tripwire.py
- [[._record()_1]] - code - gateway/security/canary_tripwire.py
- [[._redact_fuzzy_match()]] - code - gateway/security/prompt_protection.py
- [[.add_protected_content()]] - code - gateway/security/prompt_protection.py
- [[.detection_count()]] - code - gateway/security/canary_tripwire.py
- [[.get_protection_stats()]] - code - gateway/security/prompt_protection.py
- [[.register_bot_hostnames()]] - code - gateway/security/prompt_protection.py
- [[.register_canary()]] - code - gateway/security/canary_tripwire.py
- [[.scan()_2]] - code - gateway/security/canary_tripwire.py
- [[.scan_response()_1]] - code - gateway/security/canary_tripwire.py
- [[.scan_response()_2]] - code - gateway/security/prompt_protection.py
- [[.setup_method()_1]] - code - gateway/tests/test_canary_tripwire.py
- [[.test_api_key_canary()]] - code - gateway/tests/test_canary_tripwire.py
- [[.test_base64_canary()]] - code - gateway/tests/test_canary_tripwire.py
- [[.test_case_insensitive()]] - code - gateway/tests/test_canary_tripwire.py
- [[.test_code_word_canary()]] - code - gateway/tests/test_canary_tripwire.py
- [[.test_counter_increments()]] - code - gateway/tests/test_canary_tripwire.py
- [[.test_custom_config()_1]] - code - gateway/tests/test_canary_tripwire.py
- [[.test_empty_input()]] - code - gateway/tests/test_canary_tripwire.py
- [[.test_no_canaries()]] - code - gateway/tests/test_canary_tripwire.py
- [[.test_normal_content_passes()]] - code - gateway/tests/test_canary_tripwire.py
- [[.test_plain_canary_detected()]] - code - gateway/tests/test_canary_tripwire.py
- [[.test_reversed_canary()]] - code - gateway/tests/test_canary_tripwire.py
- [[.test_rot13_canary()]] - code - gateway/tests/test_canary_tripwire.py
- [[.test_scan_response_blocks_on_canary()]] - code - gateway/tests/test_canary_tripwire.py
- [[.test_scan_response_no_block_when_block_disabled()]] - code - gateway/tests/test_canary_tripwire.py
- [[.test_scan_response_passes_clean_text()]] - code - gateway/tests/test_canary_tripwire.py
- [[.test_scan_response_records_scan_method()]] - code - gateway/tests/test_canary_tripwire.py
- [[.test_scan_response_returns_tripwire_response()]] - code - gateway/tests/test_canary_tripwire.py
- [[.test_spaced_canary()]] - code - gateway/tests/test_canary_tripwire.py
- [[.test_url_encoded_canary()]] - code - gateway/tests/test_canary_tripwire.py
- [[.test_zero_width_bypass()]] - code - gateway/tests/test_canary_tripwire.py
- [[A piece of content that should be protected from disclosure.]] - rationale - gateway/security/prompt_protection.py
- [[Add bot container hostnames to the infrastructure detection patterns.          C]] - rationale - gateway/security/prompt_protection.py
- [[Add content to the protected registry.          Args             name Identifi]] - rationale - gateway/security/prompt_protection.py
- [[Any_60]] - code - gateway/security/prompt_protection.py
- [[Bridge result returned by scan_response() for pipeline compatibility.]] - rationale - gateway/security/canary_tripwire.py
- [[Calculate similarity between text and protected content.]] - rationale - gateway/security/prompt_protection.py
- [[CanaryConfig]] - code - gateway/security/canary_tripwire.py
- [[CanaryResult_1]] - code - gateway/security/canary_tripwire.py
- [[CanaryTripwire]] - code - gateway/security/canary_tripwire.py
- [[Compile regex patterns for detecting disclosure attempts.]] - rationale - gateway/security/prompt_protection.py
- [[EgressFilterConfig_1]] - code - gateway/security/egress_filter.py
- [[Get statistics about the protection system.]] - rationale - gateway/security/prompt_protection.py
- [[Initialize prompt protection system.          Args             config Configur]] - rationale - gateway/security/prompt_protection.py
- [[Load protected content from configured sources.]] - rationale - gateway/security/prompt_protection.py
- [[Main system prompt protection engine.      Maintains fingerprints of sensitive c]] - rationale - gateway/security/prompt_protection.py
- [[Pipeline-compatible bridge scan response text and return TripwireResponse.]] - rationale - gateway/security/canary_tripwire.py
- [[PromptProtection]] - code - gateway/security/prompt_protection.py
- [[ProtectedContent]] - code - gateway/security/prompt_protection.py
- [[Redact text that fuzzy matches protected content.]] - rationale - gateway/security/prompt_protection.py
- [[RedactionResult_2]] - code - gateway/security/prompt_protection.py
- [[Register a new canary value at runtime for dynamic tripwire testing.]] - rationale - gateway/security/canary_tripwire.py
- [[Result of scanning and redacting content.]] - rationale - gateway/security/prompt_protection.py
- [[Scan text for protected content and return redacted version.          Args]] - rationale - gateway/security/prompt_protection.py
- [[TestCanaryTripwire]] - code - gateway/tests/test_canary_tripwire.py
- [[TripwireResponse]] - code - gateway/security/canary_tripwire.py
- [[canary_tripwire.py]] - code - gateway/security/canary_tripwire.py
- [[enforcement-audit-script.py]] - code - docs/planning/reviews/enforcement-audit-script.py
- [[fail()_2]] - code - docs/planning/reviews/enforcement-audit-script.py
- [[ok()]] - code - docs/planning/reviews/enforcement-audit-script.py
- [[prompt_protection.py]] - code - gateway/security/prompt_protection.py
- [[run()_2]] - code - docs/planning/reviews/enforcement-audit-script.py
- [[test_canary_tripwire.py]] - code - gateway/tests/test_canary_tripwire.py
- [[warn()_1]] - code - docs/planning/reviews/enforcement-audit-script.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/MCPInspector
SORT file.name ASC
```

## Connections to other communities
- 24 edges to [[_COMMUNITY_test_trust_manager.py]]
- 20 edges to [[_COMMUNITY__t()]]
- 6 edges to [[_COMMUNITY_api.py]]
- 6 edges to [[_COMMUNITY_server.py]]
- 5 edges to [[_COMMUNITY_lifespan.py]]
- 5 edges to [[_COMMUNITY_plan_remediation()]]
- 4 edges to [[_COMMUNITY_Canvas Skill]]
- 4 edges to [[_COMMUNITY_soc.js]]
- 4 edges to [[_COMMUNITY_MiddlewareManager]]
- 2 edges to [[_COMMUNITY_KeyRotationManager]]
- 2 edges to [[_COMMUNITY_The 8D Investigation Process]]
- 2 edges to [[_COMMUNITY_xurl — Agent Skill Reference]]
- 2 edges to [[_COMMUNITY_A2AMethod]]
- 2 edges to [[_COMMUNITY_SOCWebSocketHandler]]
- 2 edges to [[_COMMUNITY_KeyVaultConfig]]
- 2 edges to [[_COMMUNITY_GitGuard]]
- 2 edges to [[_COMMUNITY_What You Must Do When Invoked]]
- 1 edge to [[_COMMUNITY_SSHProxy]]
- 1 edge to [[_COMMUNITY_CollaboratorGreeter]]
- 1 edge to [[_COMMUNITY_main.rs]]
- 1 edge to [[_COMMUNITY_test_llm_proxy_failover.py]]
- 1 edge to [[_COMMUNITY_discover_upstream_versions.py]]

## Top bridge nodes
- [[enforcement-audit-script.py]] - degree 34, connects to 16 communities
- [[run()_2]] - degree 29, connects to 14 communities
- [[CanaryTripwire]] - degree 59, connects to 5 communities
- [[PromptProtection]] - degree 20, connects to 2 communities
- [[EgressFilterConfig_1]] - degree 4, connects to 2 communities