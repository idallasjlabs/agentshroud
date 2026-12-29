---
type: community
members: 10
---

# 6. System Updates

**Members:** 10 nodes

## Members
- [[.test_empty_returns_none()_1]] - code - gateway/tests/test_discover_upstream_versions.py
- [[.test_handles_four_component_tags()]] - code - gateway/tests/test_discover_upstream_versions.py
- [[.test_picks_newest_date_tag()]] - code - gateway/tests/test_discover_upstream_versions.py
- [[.test_real_hermes_tail_picks_latest_date()]] - code - gateway/tests/test_discover_upstream_versions.py
- [[.test_rejects_floating_tags()]] - code - gateway/tests/test_discover_upstream_versions.py
- [[Hermes publishes date-based image tags (vYYYY.M.D).]] - rationale - gateway/tests/test_discover_upstream_versions.py
- [[Newest ``vYYYY.M.D`` Docker tag, ignoring floating tags.      'latest' and 'main]] - rationale - scripts/discover_upstream_versions.py
- [[TestPickLatestHermesTag]] - code - gateway/tests/test_discover_upstream_versions.py
- [[latest''main' float and would defeat the whole point of pinning.]] - rationale - gateway/tests/test_discover_upstream_versions.py
- [[pick_latest_hermes_tag()]] - code - scripts/discover_upstream_versions.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/6_System_Updates
SORT file.name ASC
```

## Connections to other communities
- 1 edge to [[_COMMUNITY_LLMProxy]]
- 1 edge to [[_COMMUNITY_asyncio]]
- 1 edge to [[_COMMUNITY_Shutdown & Recovery]]

## Top bridge nodes
- [[pick_latest_hermes_tag()]] - degree 8, connects to 2 communities
- [[TestPickLatestHermesTag]] - degree 7, connects to 1 community