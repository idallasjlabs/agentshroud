---
type: community
members: 2
---

# I - Information Disclosure

**Members:** 2 nodes

## Members
- [[.test_json_without_content_type_empty_text_with_content_is_still_filtered()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[Missing content-type + empty text must not bypass content filtering (json path).]] - rationale - gateway/tests/test_telegram_proxy_outbound.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/I_-_Information_Disclosure
SORT file.name ASC
```

## Connections to other communities
- 1 edge to [[_COMMUNITY_asyncio]]
- 1 edge to [[_COMMUNITY_GroupRoleResolver]]
- 1 edge to [[_COMMUNITY_SlackAPIProxy]]

## Top bridge nodes
- [[.test_json_without_content_type_empty_text_with_content_is_still_filtered()]] - degree 4, connects to 3 communities