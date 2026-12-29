---
type: community
members: 2
---

# Phase 1 — Raw Collection

**Members:** 2 nodes

## Members
- [[.test_healthcheck_skill_error_is_rewritten_for_form_content_field()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[Healthcheck sandbox SKILL.md errors should rewrite when form payload uses conten]] - rationale - gateway/tests/test_telegram_proxy_outbound.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Phase_1__Raw_Collection
SORT file.name ASC
```

## Connections to other communities
- 1 edge to [[_COMMUNITY_asyncio]]
- 1 edge to [[_COMMUNITY_GroupRoleResolver]]
- 1 edge to [[_COMMUNITY_SlackAPIProxy]]

## Top bridge nodes
- [[.test_healthcheck_skill_error_is_rewritten_for_form_content_field()]] - degree 4, connects to 3 communities