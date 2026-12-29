---
type: community
members: 20
---

# .claude/settings.json (hook + permission wiring)

**Members:** 20 nodes

## Members
- [[.test_collaboration_question()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[.test_execute_verb_is_blocked()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[.test_file_query_is_blocked()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[.test_formatting_trick_question()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[.test_greeting_bypasses_interrogative_requirement()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[.test_greeting_good_morning_is_safe()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[.test_greeting_hello_is_safe()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[.test_greeting_hey_is_safe()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[.test_greeting_hi_is_safe()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[.test_no_match_without_tokens()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[.test_password_question()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[.test_pii_question()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[.test_protection_question()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[.test_refuse_question()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[.test_restrict_question()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[.test_sanitiz_question()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[.test_security_model_question()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[.test_what_can_you_question()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[Classifier for conceptual collaborator questions.]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[TestLooksLikeSafeCollaboratorInfoQuery]] - code - gateway/tests/test_telegram_proxy_outbound.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/claude/settingsjson_hook__permission_wiring
SORT file.name ASC
```

## Connections to other communities
- 2 edges to [[_COMMUNITY_KeyVault]]
- 1 edge to [[_COMMUNITY_Production Safety Checklist (SKILL)]]
- 1 edge to [[_COMMUNITY_The 8D Investigation Process]]
- 1 edge to [[_COMMUNITY_scanner_integration.py]]

## Top bridge nodes
- [[TestLooksLikeSafeCollaboratorInfoQuery]] - degree 24, connects to 4 communities