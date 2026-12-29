---
type: community
members: 2
---

# VII. v0.8.0 Remediation

**Members:** 2 nodes

## Members
- [[.test_collaborator_form_empty_text_with_content_payload_is_normalized()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[Form payload empty text should not shadow content filtering.]] - rationale - gateway/tests/test_telegram_proxy_outbound.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/VII_v080_Remediation
SORT file.name ASC
```

## Connections to other communities
- 1 edge to [[_COMMUNITY_asyncio]]
- 1 edge to [[_COMMUNITY_GroupRoleResolver]]
- 1 edge to [[_COMMUNITY_SlackAPIProxy]]

## Top bridge nodes
- [[.test_collaborator_form_empty_text_with_content_payload_is_normalized()]] - degree 4, connects to 3 communities