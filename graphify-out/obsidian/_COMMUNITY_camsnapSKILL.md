---
type: community
members: 2
---

# camsnap/SKILL.md

**Members:** 2 nodes

## Members
- [[.test_form_outbound_owner_exempt_from_fail_closed()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[Owner form messages still pass through when the pipeline crashes.]] - rationale - gateway/tests/test_telegram_proxy_outbound.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/camsnap/SKILLmd
SORT file.name ASC
```

## Connections to other communities
- 1 edge to [[_COMMUNITY_asyncio]]
- 1 edge to [[_COMMUNITY_GroupRoleResolver]]
- 1 edge to [[_COMMUNITY_SlackAPIProxy]]

## Top bridge nodes
- [[.test_form_outbound_owner_exempt_from_fail_closed()]] - degree 4, connects to 3 communities