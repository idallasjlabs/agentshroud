---
type: community
members: 2
---

# ADR-008-progressive-trust-levels.md

**Members:** 2 nodes

## Members
- [[.test_collaborator_form_empty_text_with_draft_payload_is_normalized()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[Form payload empty text should not shadow draft filtering.]] - rationale - gateway/tests/test_telegram_proxy_outbound.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/ADR-008-progressive-trust-levelsmd
SORT file.name ASC
```

## Connections to other communities
- 1 edge to [[_COMMUNITY_asyncio]]
- 1 edge to [[_COMMUNITY_GroupRoleResolver]]
- 1 edge to [[_COMMUNITY_SlackAPIProxy]]

## Top bridge nodes
- [[.test_collaborator_form_empty_text_with_draft_payload_is_normalized()]] - degree 4, connects to 3 communities