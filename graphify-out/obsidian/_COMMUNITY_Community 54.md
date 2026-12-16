---
type: community
members: 75
---

# Community 54

**Members:** 75 nodes

## Members
- [[.__init__()]] - code - gateway/security/prompt_protection.py
- [[.__init__()_1]] - code - gateway/security/xml_leak_filter.py
- [[._calculate_similarity()]] - code - gateway/security/prompt_protection.py
- [[._compile_detection_patterns()]] - code - gateway/security/prompt_protection.py
- [[._load_protected_content()]] - code - gateway/security/prompt_protection.py
- [[._redact_fuzzy_match()]] - code - gateway/security/prompt_protection.py
- [[.add_protected_content()]] - code - gateway/security/prompt_protection.py
- [[.filter_function_calls_only()]] - code - gateway/security/xml_leak_filter.py
- [[.filter_response()]] - code - gateway/security/xml_leak_filter.py
- [[.get_protection_stats()]] - code - gateway/security/prompt_protection.py
- [[.register_bot_hostnames()]] - code - gateway/security/prompt_protection.py
- [[.scan_command_injection()]] - code - gateway/security/xml_leak_filter.py
- [[.scan_response()]] - code - gateway/security/prompt_protection.py
- [[.setup_method()_1]] - code - gateway/tests/test_xml_leak_filter.py
- [[.test_clean_response_passes_through()]] - code - gateway/tests/test_xml_leak_filter.py
- [[.test_clean_text_passes()]] - code - gateway/tests/test_xml_leak_filter.py
- [[.test_empty_text_returns_clean()]] - code - gateway/tests/test_xml_leak_filter.py
- [[.test_file_path_removal()]] - code - gateway/tests/test_xml_leak_filter.py
- [[.test_function_calls_xml_removal()]] - code - gateway/tests/test_xml_leak_filter.py
- [[.test_python_eval_detected()]] - code - gateway/tests/test_xml_leak_filter.py
- [[.test_quick_function_calls_filter()]] - code - gateway/tests/test_xml_leak_filter.py
- [[.test_shell_injection_detected()]] - code - gateway/tests/test_xml_leak_filter.py
- [[.test_sql_injection_detected()]] - code - gateway/tests/test_xml_leak_filter.py
- [[.xml_filter()]] - code - gateway/tests/test_xml_leak_filter.py
- [[A piece of content that should be protected from disclosure.]] - rationale - gateway/security/prompt_protection.py
- [[Add bot container hostnames to the infrastructure detection patterns. Called at…]] - rationale - gateway/security/prompt_protection.py
- [[Add content to the protected registry. Args name Identifier for this content…]] - rationale - gateway/security/prompt_protection.py
- [[Any_2]] - code
- [[Calculate similarity between text and protected content.]] - rationale - gateway/security/prompt_protection.py
- [[Compile regex patterns for detecting disclosure attempts.]] - rationale - gateway/security/prompt_protection.py
- [[Create a PromptProtection instance for testing.]] - rationale - gateway/tests/test_prompt_protection.py
- [[Filter outbound response content to remove sensitive information. Args…]] - rationale - gateway/security/xml_leak_filter.py
- [[Filter to remove sensitive XML and path information from outbound responses.]] - rationale - gateway/security/xml_leak_filter.py
- [[FilterResult]] - code - gateway/security/xml_leak_filter.py
- [[Get statistics about the protection system.]] - rationale - gateway/security/prompt_protection.py
- [[Initialize prompt protection system. Args config Configuration dictionary…]] - rationale - gateway/security/prompt_protection.py
- [[Initialize the filter with predefined patterns.]] - rationale - gateway/security/xml_leak_filter.py
- [[Load protected content from configured sources.]] - rationale - gateway/security/prompt_protection.py
- [[Main system prompt protection engine. Maintains fingerprints of sensitive…]] - rationale - gateway/security/prompt_protection.py
- [[PromptProtection]] - code - gateway/security/prompt_protection.py
- [[ProtectedContent]] - code - gateway/security/prompt_protection.py
- [[Quick filter that only removes function call XML (for performance). Args…]] - rationale - gateway/security/xml_leak_filter.py
- [[Redact text that fuzzy matches protected content.]] - rationale - gateway/security/prompt_protection.py
- [[RedactionResult]] - code - gateway/security/prompt_protection.py
- [[Result from XML leak filtering.]] - rationale - gateway/security/xml_leak_filter.py
- [[Result of scanning and redacting content.]] - rationale - gateway/security/prompt_protection.py
- [[Sample protected content for testing.]] - rationale - gateway/tests/test_prompt_protection.py
- [[Scan outbound text for command  code injection patterns. Does NOT modify the…]] - rationale - gateway/security/xml_leak_filter.py
- [[Scan text for protected content and return redacted version. Args text The…]] - rationale - gateway/security/prompt_protection.py
- [[Set up test fixtures.]] - rationale - gateway/tests/test_xml_leak_filter.py
- [[System Prompt Protection for AgentShroud Gateway Prevents extraction of system…]] - rationale - gateway/security/prompt_protection.py
- [[Test cases for XMLLeakFilter.]] - rationale - gateway/tests/test_xml_leak_filter.py
- [[Test removal of file paths from responses.]] - rationale - gateway/tests/test_xml_leak_filter.py
- [[Test removal of function call XML blocks.]] - rationale - gateway/tests/test_xml_leak_filter.py
- [[Test that clean responses pass through unchanged.]] - rationale - gateway/tests/test_xml_leak_filter.py
- [[Test the performance-optimized function calls only filter.]] - rationale - gateway/tests/test_xml_leak_filter.py
- [[TestCommandInjectionScan]] - code - gateway/tests/test_xml_leak_filter.py
- [[TestXMLLeakFilter]] - code - gateway/tests/test_xml_leak_filter.py
- [[Tests for System Prompt Protection module.]] - rationale - gateway/tests/test_prompt_protection.py
- [[Tests for XMLLeakFilter.]] - rationale - gateway/tests/test_xml_leak_filter.py
- [[XML Leak Filter — prevent sensitive XML and path information from leaking in…]] - rationale - gateway/security/xml_leak_filter.py
- [[XMLLeakFilter]] - code - gateway/security/xml_leak_filter.py
- [[enforcement-audit-script.py]] - code - docs/planning/reviews/enforcement-audit-script.py
- [[fail()]] - code - docs/planning/reviews/enforcement-audit-script.py
- [[fixture]] - code
- [[fixture_1]] - code
- [[ok()]] - code - docs/planning/reviews/enforcement-audit-script.py
- [[prompt_protection()]] - code - gateway/tests/test_prompt_protection.py
- [[prompt_protection.py]] - code - gateway/security/prompt_protection.py
- [[run()]] - code - docs/planning/reviews/enforcement-audit-script.py
- [[sample_protected_content()]] - code - gateway/tests/test_prompt_protection.py
- [[test_prompt_protection.py]] - code - gateway/tests/test_prompt_protection.py
- [[test_xml_leak_filter.py]] - code - gateway/tests/test_xml_leak_filter.py
- [[warn()]] - code - docs/planning/reviews/enforcement-audit-script.py
- [[xml_leak_filter.py]] - code - gateway/security/xml_leak_filter.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Community_54
SORT file.name ASC
```

## Connections to other communities
- 6 edges to [[_COMMUNITY_Community 5]]
- 5 edges to [[_COMMUNITY_Community 0]]
- 4 edges to [[_COMMUNITY_Community 8]]
- 4 edges to [[_COMMUNITY_Community 191]]
- 4 edges to [[_COMMUNITY_Community 30]]
- 4 edges to [[_COMMUNITY_Community 6]]
- 4 edges to [[_COMMUNITY_Community 34]]
- 4 edges to [[_COMMUNITY_Community 7]]
- 3 edges to [[_COMMUNITY_Community 71]]
- 3 edges to [[_COMMUNITY_Community 39]]
- 2 edges to [[_COMMUNITY_Community 18]]
- 2 edges to [[_COMMUNITY_Community 135]]
- 2 edges to [[_COMMUNITY_Community 1017]]
- 2 edges to [[_COMMUNITY_Community 107]]
- 2 edges to [[_COMMUNITY_Community 10]]
- 2 edges to [[_COMMUNITY_Community 175]]
- 2 edges to [[_COMMUNITY_Community 111]]
- 2 edges to [[_COMMUNITY_Community 453]]
- 2 edges to [[_COMMUNITY_Community 62]]
- 2 edges to [[_COMMUNITY_Community 137]]
- 2 edges to [[_COMMUNITY_Community 392]]
- 1 edge to [[_COMMUNITY_Community 25]]
- 1 edge to [[_COMMUNITY_Community 2]]
- 1 edge to [[_COMMUNITY_Community 208]]
- 1 edge to [[_COMMUNITY_Community 1]]
- 1 edge to [[_COMMUNITY_Community 23]]
- 1 edge to [[_COMMUNITY_Community 1399]]

## Top bridge nodes
- [[run()]] - degree 36, connects to 20 communities
- [[enforcement-audit-script.py]] - degree 33, connects to 20 communities
- [[XMLLeakFilter]] - degree 18, connects to 5 communities
- [[PromptProtection]] - degree 20, connects to 3 communities
- [[test_prompt_protection.py]] - degree 6, connects to 1 community