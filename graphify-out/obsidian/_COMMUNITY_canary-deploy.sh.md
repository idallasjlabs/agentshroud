---
type: community
members: 2
---

# canary-deploy.sh

**Members:** 2 nodes

## Members
- [[.test_collaborator_empty_text_with_draft_payload_is_normalized_json()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[Empty text field must not bypass filtering when draft contains tool payload.]] - rationale - gateway/tests/test_telegram_proxy_outbound.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/canary-deploysh
SORT file.name ASC
```

## Connections to other communities
- 1 edge to [[_COMMUNITY_asyncio]]
- 1 edge to [[_COMMUNITY_GroupRoleResolver]]
- 1 edge to [[_COMMUNITY_SlackAPIProxy]]

## Top bridge nodes
- [[.test_collaborator_empty_text_with_draft_payload_is_normalized_json()]] - degree 4, connects to 3 communities