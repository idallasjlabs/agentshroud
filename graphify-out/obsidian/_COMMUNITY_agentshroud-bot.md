---
type: community
members: 6
---

# agentshroud-bot

**Members:** 6 nodes

## Members
- [[CVE ids NVD lists for label that no registry entry carries as ``cve_id``.]] - rationale - scripts/sync-cve-registry.py
- [[Namespace_1]] - code - scripts/sync-cve-registry.py
- [[Report the NVD keyword backlog for OpenClaw + Hermes. Writes NOTHING.      The N]] - rationale - scripts/sync-cve-registry.py
- [[_nvd_backlog()]] - code - scripts/sync-cve-registry.py
- [[_run_nvd_sync()]] - code - scripts/sync-cve-registry.py
- [[fetch_nvd_cves()]] - code - scripts/sync-cve-registry.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/agentshroud-bot
SORT file.name ASC
```

## Connections to other communities
- 4 edges to [[_COMMUNITY_StdioConnection]]

## Top bridge nodes
- [[_run_nvd_sync()]] - degree 6, connects to 1 community
- [[_nvd_backlog()]] - degree 3, connects to 1 community
- [[fetch_nvd_cves()]] - degree 2, connects to 1 community