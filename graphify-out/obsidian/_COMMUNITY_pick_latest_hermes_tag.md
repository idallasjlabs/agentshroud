---
type: community
members: 10
---

# pick_latest_hermes_tag

**Members:** 10 nodes

## Members
- [[dot-test_empty_returns_none()]] - code - gateway/tests/test_discover_upstream_versions.py
- [[dot-test_handles_four_component_tags()]] - code - gateway/tests/test_discover_upstream_versions.py
- [[dot-test_picks_newest_date_tag()]] - code - gateway/tests/test_discover_upstream_versions.py
- [[dot-test_real_hermes_tail_picks_latest_date()]] - code - gateway/tests/test_discover_upstream_versions.py
- [[dot-test_rejects_floating_tags()]] - code - gateway/tests/test_discover_upstream_versions.py
- [[Hermes publishes date-based image tags (vYYYY.M.D).]] - rationale - gateway/tests/test_discover_upstream_versions.py
- [[Newest ``vYYYY.M.D`` Docker tag, ignoring floating tags. 'latest' and 'main'…]] - rationale - scripts/discover_upstream_versions.py
- [[TestPickLatestHermesTag]] - code - gateway/tests/test_discover_upstream_versions.py
- [[latest''main' float and would defeat the whole point of pinning.]] - rationale - gateway/tests/test_discover_upstream_versions.py
- [[pick_latest_hermes_tag()]] - code - scripts/discover_upstream_versions.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/pick_latest_hermes_tag
SORT file.name ASC
```

## Connections to other communities
- 1 edge to [[_COMMUNITY_test_discover_upstream_versions.py]]
- 1 edge to [[_COMMUNITY_discover]]
- 1 edge to [[_COMMUNITY_discover_upstream_versions.py]]

## Top bridge nodes
- [[pick_latest_hermes_tag()]] - degree 8, connects to 2 communities
- [[TestPickLatestHermesTag]] - degree 7, connects to 1 community
