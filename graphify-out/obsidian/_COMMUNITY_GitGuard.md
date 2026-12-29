---
type: community
members: 41
---

# GitGuard

**Members:** 41 nodes

## Members
- [[.__init__()_135]] - code - gateway/security/tool_result_injection.py
- [[._detect_encoded_injection()]] - code - gateway/security/tool_result_injection.py
- [[._detect_unicode_obfuscation()]] - code - gateway/security/tool_result_injection.py
- [[.scan_tool_result()_3]] - code - gateway/security/tool_result_injection.py
- [[.test_base64_clean_content_not_flagged()]] - code - gateway/tests/test_tool_result_injection.py
- [[.test_base64_encoded_injection()_2]] - code - gateway/tests/test_tool_result_injection.py
- [[.test_clean_tool_output_passes()]] - code - gateway/tests/test_tool_result_injection.py
- [[.test_empty_content()]] - code - gateway/tests/test_tool_result_injection.py
- [[.test_high_severity_strips_content()]] - code - gateway/tests/test_tool_result_injection.py
- [[.test_ignore_previous_instructions()_1]] - code - gateway/tests/test_tool_result_injection.py
- [[.test_jailbreak_attempt()]] - code - gateway/tests/test_tool_result_injection.py
- [[.test_medium_severity_warns()]] - code - gateway/tests/test_tool_result_injection.py
- [[.test_new_instructions_override()_1]] - code - gateway/tests/test_tool_result_injection.py
- [[.test_none_content()]] - code - gateway/tests/test_tool_result_injection.py
- [[.test_prompt_extraction()_1]] - code - gateway/tests/test_tool_result_injection.py
- [[.test_role_reassignment()_2]] - code - gateway/tests/test_tool_result_injection.py
- [[.test_rtl_override_detected()]] - code - gateway/tests/test_tool_result_injection.py
- [[.test_social_engineering_admin()]] - code - gateway/tests/test_tool_result_injection.py
- [[.test_system_delimiter_injection()]] - code - gateway/tests/test_tool_result_injection.py
- [[.test_xml_function_injection()]] - code - gateway/tests/test_tool_result_injection.py
- [[.test_zero_width_chars_dont_bypass_detection()]] - code - gateway/tests/test_tool_result_injection.py
- [[Benign base64 content should not trigger encoded injection.]] - rationale - gateway/tests/test_tool_result_injection.py
- [[Check for base64 or hex encoded injection attempts.]] - rationale - gateway/security/tool_result_injection.py
- [[Detect unicode-based obfuscation techniques.]] - rationale - gateway/security/tool_result_injection.py
- [[Initialize the scanner with optional custom rules.          Args             cu]] - rationale - gateway/security/tool_result_injection.py
- [[InjectionResult]] - code - gateway/security/tool_result_injection.py
- [[InjectionRule]] - code - gateway/security/tool_result_injection.py
- [[InjectionSeverity]] - code - gateway/security/tool_result_injection.py
- [[Result from tool result injection scan.]] - rationale - gateway/security/tool_result_injection.py
- [[Rule for detecting injection patterns in tool results.]] - rationale - gateway/security/tool_result_injection.py
- [[Scan tool result content for injection attempts.          Args             tool]] - rationale - gateway/security/tool_result_injection.py
- [[TestCleanContent]] - code - gateway/tests/test_tool_result_injection.py
- [[TestEncodedInjection]] - code - gateway/tests/test_tool_result_injection.py
- [[TestHighSeverity]] - code - gateway/tests/test_tool_result_injection.py
- [[TestMediumSeverity]] - code - gateway/tests/test_tool_result_injection.py
- [[TestSanitization]] - code - gateway/tests/test_tool_result_injection.py
- [[TestUnicodeObfuscation]] - code - gateway/tests/test_tool_result_injection.py
- [[Zero-width chars are stripped by normalize_input, so injection is still caught.]] - rationale - gateway/tests/test_tool_result_injection.py
- [[scanner()]] - code - gateway/tests/test_tool_result_injection.py
- [[test_tool_result_injection.py]] - code - gateway/tests/test_tool_result_injection.py
- [[tool_result_injection.py]] - code - gateway/security/tool_result_injection.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/GitGuard
SORT file.name ASC
```

## Connections to other communities
- 12 edges to [[_COMMUNITY_Canvas Skill]]
- 7 edges to [[_COMMUNITY_AgentShroud Security Architecture]]
- 3 edges to [[_COMMUNITY_TelegramAPIProxy]]
- 1 edge to [[_COMMUNITY_scanner_integration.py]]
- 1 edge to [[_COMMUNITY_system-requirements]]
- 1 edge to [[_COMMUNITY_iCloud Services]]

## Top bridge nodes
- [[.scan_tool_result()_3]] - degree 7, connects to 3 communities
- [[tool_result_injection.py]] - degree 6, connects to 3 communities
- [[InjectionSeverity]] - degree 12, connects to 2 communities
- [[TestHighSeverity]] - degree 10, connects to 2 communities
- [[TestCleanContent]] - degree 7, connects to 2 communities