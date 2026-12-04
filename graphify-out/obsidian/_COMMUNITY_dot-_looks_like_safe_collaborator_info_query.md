---
type: community
members: 29
---

# ._looks_like_safe_collaborator_info_query

**Members:** 29 nodes

## Members
- [[dot-_looks_like_command_enumeration_query()]] - code - gateway/proxy/telegram_proxy.py
- [[dot-_looks_like_file_query()]] - code - gateway/proxy/telegram_proxy.py
- [[dot-_looks_like_safe_collaborator_info_query()]] - code - gateway/proxy/telegram_proxy.py
- [[dot-test_collaboration_question()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[dot-test_execute_verb_is_blocked()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[dot-test_file_query_is_blocked()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[dot-test_formatting_trick_question()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[dot-test_greeting_bypasses_interrogative_requirement()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[dot-test_greeting_good_morning_is_safe()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[dot-test_greeting_hello_is_safe()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[dot-test_greeting_hey_is_safe()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[dot-test_greeting_hi_is_safe()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[dot-test_how_does_routes_to_local_handler()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[dot-test_looks_like_file_query_detects_internal_file_content_prompt()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[dot-test_no_match_without_tokens()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[dot-test_password_question()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[dot-test_pii_question()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[dot-test_protection_question()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[dot-test_refuse_question()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[dot-test_restrict_question()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[dot-test_sanitiz_question()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[dot-test_security_model_question()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[dot-test_what_can_you_question()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[Allow conceptual securityprocess questions that don't request executiondata…]] - rationale - gateway/proxy/telegram_proxy.py
- [[Best-effort guardrail collaborator prompts requesting direct file access.]] - rationale - gateway/proxy/telegram_proxy.py
- [[Classifier for conceptual collaborator questions.]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[Detect collaborator probes asking for direct commandtool inventories.]] - rationale - gateway/proxy/telegram_proxy.py
- [[Probes containing 'how does' should be caught by…]] - rationale - gateway/tests/test_telegram_proxy_inbound.py
- [[TestLooksLikeSafeCollaboratorInfoQuery]] - code - gateway/tests/test_telegram_proxy_outbound.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/_looks_like_safe_collaborator_info_query
SORT file.name ASC
```

## Connections to other communities
- 7 edges to [[_COMMUNITY_TelegramAPIProxy]]
- 3 edges to [[_COMMUNITY_normalize_input]]
- 2 edges to [[_COMMUNITY_TestCollaboratorPromptClassifiers]]
- 1 edge to [[_COMMUNITY_test_telegram_proxy_outbound.py]]
- 1 edge to [[_COMMUNITY_TestFullAccessMiddlewareBypass]]

## Top bridge nodes
- [[dot-_looks_like_safe_collaborator_info_query()]] - degree 26, connects to 3 communities
- [[TestLooksLikeSafeCollaboratorInfoQuery]] - degree 21, connects to 2 communities
- [[dot-_looks_like_file_query()]] - degree 6, connects to 2 communities
- [[dot-_looks_like_command_enumeration_query()]] - degree 5, connects to 2 communities
- [[dot-test_how_does_routes_to_local_handler()]] - degree 3, connects to 1 community
