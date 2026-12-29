---
type: community
members: 16
---

# Kill Switch

**Members:** 16 nodes

## Members
- [[.test_bots_backward_compat_no_bots_config()]] - code - gateway/tests/test_soc_bots.py
- [[.test_bots_no_config_returns_synthetic_entry()]] - code - gateway/tests/test_soc_bots.py
- [[.test_bots_returns_correct_structure()]] - code - gateway/tests/test_soc_bots.py
- [[.test_bots_returns_default_true_on_default_bot()]] - code - gateway/tests/test_soc_bots.py
- [[.test_returns_default_when_config_is_none()]] - code - gateway/tests/test_soc_bots.py
- [[.test_security_events_filters_by_bot_id()]] - code - gateway/tests/test_soc_bots.py
- [[.test_security_events_nonexistent_bot_returns_empty_not_404()]] - code - gateway/tests/test_soc_bots.py
- [[.test_single_bot_returns_list_of_one()]] - code - gateway/tests/test_soc_bots.py
- [[Backward-compat config attr absent → return single OpenClaw default.]] - rationale - gateway/tests/test_soc_bots.py
- [[Return the list of registered bots. Falls back to backward-compat OpenClaw defau]] - rationale - gateway/soc/router.py
- [[TestBotSelectorFrontend]] - code - gateway/tests/test_soc_bots.py
- [[Unit tests for the M6 bot selector backend — socv1bots + bot_id filtering.]] - rationale - gateway/tests/test_soc_bots.py
- [[_make_m6_app_state()]] - code - gateway/tests/test_soc_bots.py
- [[_make_m6_bot_config()]] - code - gateway/tests/test_soc_bots.py
- [[_make_m6_caller()]] - code - gateway/tests/test_soc_bots.py
- [[list_bots()]] - code - gateway/soc/router.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Kill_Switch
SORT file.name ASC
```

## Connections to other communities
- 8 edges to [[_COMMUNITY_TrustManager]]
- 4 edges to [[_COMMUNITY_load_config()]]
- 3 edges to [[_COMMUNITY_AgentTarget]]
- 2 edges to [[_COMMUNITY_🟢 INFO (nice to have)]]
- 2 edges to [[_COMMUNITY_EncryptedStore]]

## Top bridge nodes
- [[list_bots()]] - degree 13, connects to 2 communities
- [[.test_returns_default_when_config_is_none()]] - degree 4, connects to 2 communities
- [[.test_security_events_filters_by_bot_id()]] - degree 4, connects to 2 communities
- [[.test_security_events_nonexistent_bot_returns_empty_not_404()]] - degree 4, connects to 2 communities
- [[TestBotSelectorFrontend]] - degree 11, connects to 1 community