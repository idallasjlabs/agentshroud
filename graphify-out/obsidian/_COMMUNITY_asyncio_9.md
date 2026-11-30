---
type: community
members: 15
---

# asyncio

**Members:** 15 nodes

## Members
- [[Clean message flows through entire pipeline without issues.]] - rationale - gateway/tests/test_security_integration.py
- [[Message with PII gets sanitized and logged correctly.]] - rationale - gateway/tests/test_security_integration.py
- [[Multiple messages through pipeline concurrently — thread safety.]] - rationale - gateway/tests/test_security_integration.py
- [[Outbound responses have credentials blocked for untrusted sources.]] - rationale - gateway/tests/test_security_integration.py
- [[When both PII sanitizer and prompt guard detect issues.]] - rationale - gateway/tests/test_security_integration.py
- [[asyncio_82]] - code
- [[parametrize_27]] - code
- [[process_message()]] - code - gateway/tests/test_security_integration.py
- [[sk- key families with hyphensunderscores were missed by a-zA-Z0-9{20,}.]] - rationale - gateway/tests/test_security_integration.py
- [[test_full_pipeline_clean_message()]] - code - gateway/tests/test_security_integration.py
- [[test_full_pipeline_pii_message()]] - code - gateway/tests/test_security_integration.py
- [[test_hyphenated_sk_keys_are_blocked()]] - code - gateway/tests/test_security_integration.py
- [[test_pii_and_prompt_guard_both_trigger()]] - code - gateway/tests/test_security_integration.py
- [[test_pipeline_concurrent_messages()]] - code - gateway/tests/test_security_integration.py
- [[test_response_credential_blocking()]] - code - gateway/tests/test_security_integration.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/asyncio
SORT file.name ASC
```

## Connections to other communities
- 7 edges to [[_COMMUNITY_PromptGuard]]
- 1 edge to [[_COMMUNITY_EgressAction]]

## Top bridge nodes
- [[test_full_pipeline_clean_message()]] - degree 4, connects to 2 communities
- [[asyncio_82]] - degree 7, connects to 1 community
- [[test_hyphenated_sk_keys_are_blocked()]] - degree 4, connects to 1 community
- [[test_pipeline_concurrent_messages()]] - degree 4, connects to 1 community
- [[test_full_pipeline_pii_message()]] - degree 3, connects to 1 community
