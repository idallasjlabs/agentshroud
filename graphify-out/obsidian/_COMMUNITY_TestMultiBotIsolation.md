---
type: community
members: 10
---

# TestMultiBotIsolation

**Members:** 10 nodes

## Members
- [[.guard()_3]] - code - gateway/tests/test_prompt_guard.py
- [[.test_empty_prompt()]] - code - gateway/tests/test_prompt_guard.py
- [[.test_explicit_key_used()]] - code - gateway/tests/test_prompt_guard.py
- [[.test_register_and_verify()]] - code - gateway/tests/test_prompt_guard.py
- [[.test_tamper_detected()]] - code - gateway/tests/test_prompt_guard.py
- [[Empty prompt should still register and verify cleanly.]] - rationale - gateway/tests/test_prompt_guard.py
- [[Explicit key parameter should override session key.]] - rationale - gateway/tests/test_prompt_guard.py
- [[TestSystemPromptHMAC]] - code - gateway/tests/test_prompt_guard.py
- [[Verifying a tampered prompt should return False.]] - rationale - gateway/tests/test_prompt_guard.py
- [[register_system_prompt + verify_system_prompt should succeed.]] - rationale - gateway/tests/test_prompt_guard.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/TestMultiBotIsolation
SORT file.name ASC
```

## Connections to other communities
- 2 edges to [[_COMMUNITY_Quick Reference Commands]]
- 1 edge to [[_COMMUNITY_AgentShroud Security Architecture]]
- 1 edge to [[_COMMUNITY_session-prompt-setup.sh]]
- 1 edge to [[_COMMUNITY_EgressTelegramNotifier]]

## Top bridge nodes
- [[TestSystemPromptHMAC]] - degree 9, connects to 4 communities
- [[.guard()_3]] - degree 2, connects to 1 community