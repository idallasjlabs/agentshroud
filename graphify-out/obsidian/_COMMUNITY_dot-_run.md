---
type: community
members: 11
---

# ._run

**Members:** 11 nodes

## Members
- [[dot-_run()_1]] - code - scripts/discover_upstream_versions.py
- [[dot-conduit_head()_1]] - code - scripts/discover_upstream_versions.py
- [[dot-conduit_plugin_yaml()_1]] - code - scripts/discover_upstream_versions.py
- [[dot-debian_version()_1]] - code - scripts/discover_upstream_versions.py
- [[dot-dependabot_prs()_1]] - code - scripts/discover_upstream_versions.py
- [[dot-github_versions()_1]] - code - scripts/discover_upstream_versions.py
- [[dot-hub_tags()_1]] - code - scripts/discover_upstream_versions.py
- [[dot-url_ok()_1]] - code - scripts/discover_upstream_versions.py
- [[LiveSources]] - code - scripts/discover_upstream_versions.py
- [[Network lookups for build_inventory(). Every call is retried and hard-deadlined…]] - rationale - scripts/discover_upstream_versions.py
- [[once()]] - code - scripts/discover_upstream_versions.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/_run
SORT file.name ASC
```

## Connections to other communities
- 4 edges to [[_COMMUNITY_discover_upstream_versions.py]]
- 2 edges to [[_COMMUNITY__guarded_fetch]]
- 1 edge to [[_COMMUNITY__retry]]

## Top bridge nodes
- [[dot-_run()_1]] - degree 12, connects to 2 communities
- [[LiveSources]] - degree 11, connects to 1 community
- [[dot-dependabot_prs()_1]] - degree 3, connects to 1 community
- [[dot-hub_tags()_1]] - degree 3, connects to 1 community
