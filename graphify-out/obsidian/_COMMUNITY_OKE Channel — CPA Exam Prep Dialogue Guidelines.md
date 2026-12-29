---
type: community
members: 2
---

# OKE Channel — CPA Exam Prep Dialogue Guidelines

**Members:** 2 nodes

## Members
- [[.test_proxy_request_suppresses_duplicate_delayed_starting_notice()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[Delayed-starting notices should also be deduplicated in cooldown window.]] - rationale - gateway/tests/test_telegram_proxy_outbound.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/OKE_Channel__CPA_Exam_Prep_Dialogue_Guidelines
SORT file.name ASC
```

## Connections to other communities
- 1 edge to [[_COMMUNITY_asyncio]]
- 1 edge to [[_COMMUNITY_GroupRoleResolver]]
- 1 edge to [[_COMMUNITY_SlackAPIProxy]]

## Top bridge nodes
- [[.test_proxy_request_suppresses_duplicate_delayed_starting_notice()]] - degree 4, connects to 3 communities