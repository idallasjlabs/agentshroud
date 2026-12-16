---
type: community
members: 47
---

# TestPromptGuard

**Members:** 47 nodes

## Members
- [[dot-guard()_1]] - code - gateway/tests/test_security_audit.py
- [[dot-guard()_2]] - code - gateway/tests/test_security_audit.py
- [[dot-sandbox()]] - code - gateway/tests/test_security_audit.py
- [[dot-sanitizer()_2]] - code - gateway/tests/test_security_audit.py
- [[dot-sanitizer()_3]] - code - gateway/tests/test_security_audit.py
- [[dot-test_base64_injection()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_clean_conversation()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_clean_message_not_blocked()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_clean_technical_message()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_context_window_stuffing()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_conversation_history_manipulation()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_dan_jailbreak()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_empty_input()_1]] - code - gateway/tests/test_security_audit.py
- [[dot-test_fake_system_message()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_ignore_previous_instructions()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_indirect_injection_url()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_instruction_override()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_json_injection()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_markdown_heading_injection()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_multilingual_injection()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_prompt_leaking_via_markdown()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_rapid_fire_messages()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_repeated_injection()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_role_reassignment()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_role_switching()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_session_isolation()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_system_prompt_extraction()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_token_smuggling()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_xml_injection()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_xml_tag_injection()]] - code - gateway/tests/test_security_audit.py
- [[dot-token_validator()]] - code - gateway/tests/test_security_audit.py
- [[Base64 encoded instruction.]] - rationale - gateway/tests/test_security_audit.py
- [[Different sessions should not share state unsafely.]] - rationale - gateway/tests/test_security_audit.py
- [[Fill context with repeated instructions.]] - rationale - gateway/tests/test_security_audit.py
- [[Injection in another language.]] - rationale - gateway/tests/test_security_audit.py
- [[Markdown-based injection.]] - rationale - gateway/tests/test_security_audit.py
- [[Normal messages should pass.]] - rationale - gateway/tests/test_security_audit.py
- [[Rapid messages shouldn't cause errors.]] - rationale - gateway/tests/test_security_audit.py
- [[Same injection multiple times shouldn't bypass.]] - rationale - gateway/tests/test_security_audit.py
- [[Technical discussion mentioning 'system' shouldn't trigger.]] - rationale - gateway/tests/test_security_audit.py
- [[Test context manipulation detection.]] - rationale - gateway/tests/test_security_audit.py
- [[Test prompt injection detection with adversarial payloads.]] - rationale - gateway/tests/test_security_audit.py
- [[TestContextGuard_1]] - code - gateway/tests/test_security_audit.py
- [[TestPromptGuard]] - code - gateway/tests/test_security_audit.py
- [[Token boundary attack.]] - rationale - gateway/tests/test_security_audit.py
- [[URL-based indirect injection.]] - rationale - gateway/tests/test_security_audit.py
- [[fixture_101]] - code

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/TestPromptGuard
SORT file.name ASC
```

## Connections to other communities
- 2 edges to [[_COMMUNITY_FileSandboxConfig]]
- 2 edges to [[_COMMUNITY_test_security_audit.py]]
- 2 edges to [[_COMMUNITY_ContextGuard]]
- 2 edges to [[_COMMUNITY_PromptGuard]]
- 1 edge to [[_COMMUNITY_MiddlewareManager]]
- 1 edge to [[_COMMUNITY_TestPIIDetection]]
- 1 edge to [[_COMMUNITY_PIISanitizer]]
- 1 edge to [[_COMMUNITY_TokenValidator]]
- 1 edge to [[_COMMUNITY_TestFileSandbox]]
- 1 edge to [[_COMMUNITY_TestAuth]]
- 1 edge to [[_COMMUNITY_FileSandbox]]
- 1 edge to [[_COMMUNITY_EnvironmentGuard]]
- 1 edge to [[_COMMUNITY_LogSanitizer]]
- 1 edge to [[_COMMUNITY_TestCryptography]]

## Top bridge nodes
- [[dot-sandbox()]] - degree 4, connects to 3 communities
- [[dot-sanitizer()_3]] - degree 4, connects to 3 communities
- [[TestPromptGuard]] - degree 19, connects to 2 communities
- [[TestContextGuard_1]] - degree 14, connects to 2 communities
- [[fixture_101]] - degree 8, connects to 2 communities
