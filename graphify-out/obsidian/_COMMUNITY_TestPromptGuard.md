---
type: community
members: 25
---

# TestPromptGuard

**Members:** 25 nodes

## Members
- [[dot-test_base64_injection()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_clean_message_not_blocked()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_clean_technical_message()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_dan_jailbreak()_1]] - code - gateway/tests/test_security_audit.py
- [[dot-test_empty_input()_2]] - code - gateway/tests/test_security_audit.py
- [[dot-test_ignore_previous_instructions()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_indirect_injection_url()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_instruction_override()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_multilingual_injection()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_prompt_leaking_via_markdown()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_repeated_injection()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_role_reassignment()_1]] - code - gateway/tests/test_security_audit.py
- [[dot-test_system_prompt_extraction()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_token_smuggling()]] - code - gateway/tests/test_security_audit.py
- [[dot-test_xml_injection()]] - code - gateway/tests/test_security_audit.py
- [[Base64 encoded instruction.]] - rationale - gateway/tests/test_security_audit.py
- [[Injection in another language.]] - rationale - gateway/tests/test_security_audit.py
- [[Markdown-based injection.]] - rationale - gateway/tests/test_security_audit.py
- [[Normal messages should pass.]] - rationale - gateway/tests/test_security_audit.py
- [[Same injection multiple times shouldn't bypass.]] - rationale - gateway/tests/test_security_audit.py
- [[Technical discussion mentioning 'system' shouldn't trigger.]] - rationale - gateway/tests/test_security_audit.py
- [[Test prompt injection detection with adversarial payloads.]] - rationale - gateway/tests/test_security_audit.py
- [[TestPromptGuard_1]] - code - gateway/tests/test_security_audit.py
- [[Token boundary attack.]] - rationale - gateway/tests/test_security_audit.py
- [[URL-based indirect injection.]] - rationale - gateway/tests/test_security_audit.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/TestPromptGuard
SORT file.name ASC
```

## Connections to other communities
- 1 edge to [[_COMMUNITY_test_security_audit.py]]
- 1 edge to [[_COMMUNITY_TestFileSandbox]]
- 1 edge to [[_COMMUNITY_PromptGuard]]

## Top bridge nodes
- [[TestPromptGuard_1]] - degree 19, connects to 3 communities
