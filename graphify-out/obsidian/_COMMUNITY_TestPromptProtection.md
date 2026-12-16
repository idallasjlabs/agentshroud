---
type: community
members: 72
---

# TestPromptProtection

**Members:** 72 nodes

## Members
- [[dot-__init__()_77]] - code - gateway/security/prompt_protection.py
- [[dot-_calculate_similarity()]] - code - gateway/security/prompt_protection.py
- [[dot-_compile_detection_patterns()_1]] - code - gateway/security/prompt_protection.py
- [[dot-_load_protected_content()]] - code - gateway/security/prompt_protection.py
- [[dot-_redact_fuzzy_match()]] - code - gateway/security/prompt_protection.py
- [[dot-add_protected_content()]] - code - gateway/security/prompt_protection.py
- [[dot-get_protection_stats()]] - code - gateway/security/prompt_protection.py
- [[dot-register_bot_hostnames()]] - code - gateway/security/prompt_protection.py
- [[dot-scan_response()]] - code - gateway/security/prompt_protection.py
- [[dot-test_add_protected_content()]] - code - gateway/tests/test_prompt_protection.py
- [[dot-test_credential_redaction()]] - code - gateway/tests/test_prompt_protection.py
- [[dot-test_disabled_protection()]] - code - gateway/tests/test_prompt_protection.py
- [[dot-test_dynamic_bot_hostname_redaction()]] - code - gateway/tests/test_prompt_protection.py
- [[dot-test_edge_cases()_2]] - code - gateway/tests/test_prompt_protection.py
- [[dot-test_file_reference_redaction()]] - code - gateway/tests/test_prompt_protection.py
- [[dot-test_fuzzy_matching()]] - code - gateway/tests/test_prompt_protection.py
- [[dot-test_hash_fingerprinting()]] - code - gateway/tests/test_prompt_protection.py
- [[dot-test_infrastructure_redaction()]] - code - gateway/tests/test_prompt_protection.py
- [[dot-test_initialization()_2]] - code - gateway/tests/test_prompt_protection.py
- [[dot-test_multiple_redactions()]] - code - gateway/tests/test_prompt_protection.py
- [[dot-test_normal_content_passes()]] - code - gateway/tests/test_prompt_protection.py
- [[dot-test_product_name_not_redacted()]] - code - gateway/tests/test_prompt_protection.py
- [[dot-test_protected_content_loading()]] - code - gateway/tests/test_prompt_protection.py
- [[dot-test_protection_stats()]] - code - gateway/tests/test_prompt_protection.py
- [[dot-test_structural_pattern_redaction()]] - code - gateway/tests/test_prompt_protection.py
- [[dot-test_tool_inventory_redaction()]] - code - gateway/tests/test_prompt_protection.py
- [[dot-test_user_id_redaction()]] - code - gateway/tests/test_prompt_protection.py
- [[A piece of content that should be protected from disclosure.]] - rationale - gateway/security/prompt_protection.py
- [[Add bot container hostnames to the infrastructure detection patterns. Called at…]] - rationale - gateway/security/prompt_protection.py
- [[Add content to the protected registry. Args name Identifier for this content…]] - rationale - gateway/security/prompt_protection.py
- [[Any_26]] - code
- [[Calculate similarity between text and protected content.]] - rationale - gateway/security/prompt_protection.py
- [[Compile regex patterns for detecting disclosure attempts.]] - rationale - gateway/security/prompt_protection.py
- [[Create a PromptProtection instance for testing.]] - rationale - gateway/tests/test_prompt_protection.py
- [[Get statistics about the protection system.]] - rationale - gateway/security/prompt_protection.py
- [[Initialize prompt protection system. Args config Configuration dictionary…]] - rationale - gateway/security/prompt_protection.py
- [[Load protected content from configured sources.]] - rationale - gateway/security/prompt_protection.py
- [[Main system prompt protection engine. Maintains fingerprints of sensitive…]] - rationale - gateway/security/prompt_protection.py
- [[Product name 'agentshroud' and 'agentshroud-openclaw' are public branding —…]] - rationale - gateway/tests/test_prompt_protection.py
- [[PromptProtection]] - code - gateway/security/prompt_protection.py
- [[ProtectedContent]] - code - gateway/security/prompt_protection.py
- [[Redact text that fuzzy matches protected content.]] - rationale - gateway/security/prompt_protection.py
- [[RedactionResult_1]] - code - gateway/security/prompt_protection.py
- [[Result of scanning and redacting content.]] - rationale - gateway/security/prompt_protection.py
- [[Sample protected content for testing.]] - rationale - gateway/tests/test_prompt_protection.py
- [[Scan text for protected content and return redacted version. Args text The…]] - rationale - gateway/security/prompt_protection.py
- [[System Prompt Protection for AgentShroud Gateway Prevents extraction of system…]] - rationale - gateway/security/prompt_protection.py
- [[Test adding protected content.]] - rationale - gateway/tests/test_prompt_protection.py
- [[Test cases for PromptProtection class.]] - rationale - gateway/tests/test_prompt_protection.py
- [[Test edge cases and error conditions._1]] - rationale - gateway/tests/test_prompt_protection.py
- [[Test fuzzy matching against protected content.]] - rationale - gateway/tests/test_prompt_protection.py
- [[Test getting protection statistics.]] - rationale - gateway/tests/test_prompt_protection.py
- [[Test loading protected content from files.]] - rationale - gateway/tests/test_prompt_protection.py
- [[Test proper initialization of PromptProtection.]] - rationale - gateway/tests/test_prompt_protection.py
- [[Test redaction of credential patterns.]] - rationale - gateway/tests/test_prompt_protection.py
- [[Test redaction of file references.]] - rationale - gateway/tests/test_prompt_protection.py
- [[Test redaction of system prompt structural patterns.]] - rationale - gateway/tests/test_prompt_protection.py
- [[Test redaction of targeted infrastructure details. Generic hostnames (e.g.…]] - rationale - gateway/tests/test_prompt_protection.py
- [[Test redaction of tool inventory details.]] - rationale - gateway/tests/test_prompt_protection.py
- [[Test redaction of user ID patterns.]] - rationale - gateway/tests/test_prompt_protection.py
- [[Test text with multiple types of sensitive content.]] - rationale - gateway/tests/test_prompt_protection.py
- [[Test that content is properly fingerprinted with hashes.]] - rationale - gateway/tests/test_prompt_protection.py
- [[Test that disabled protection passes through content unchanged.]] - rationale - gateway/tests/test_prompt_protection.py
- [[Test that dynamically registered bot hostnames are redacted.]] - rationale - gateway/tests/test_prompt_protection.py
- [[Test that normal content passes through without redaction.]] - rationale - gateway/tests/test_prompt_protection.py
- [[TestPromptProtection]] - code - gateway/tests/test_prompt_protection.py
- [[Tests for System Prompt Protection module.]] - rationale - gateway/tests/test_prompt_protection.py
- [[fixture_47]] - code
- [[prompt_protection()]] - code - gateway/tests/test_prompt_protection.py
- [[prompt_protection.py]] - code - gateway/security/prompt_protection.py
- [[sample_protected_content()]] - code - gateway/tests/test_prompt_protection.py
- [[test_prompt_protection.py]] - code - gateway/tests/test_prompt_protection.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/TestPromptProtection
SORT file.name ASC
```

## Connections to other communities
- 3 edges to [[_COMMUNITY_middleware.py]]
- 1 edge to [[_COMMUNITY_lifespan.py]]
- 1 edge to [[_COMMUNITY_lifespan]]
- 1 edge to [[_COMMUNITY_ingest_apimain.py]]

## Top bridge nodes
- [[PromptProtection]] - degree 20, connects to 3 communities
- [[dot-add_protected_content()]] - degree 5, connects to 1 community
- [[prompt_protection()]] - degree 5, connects to 1 community
