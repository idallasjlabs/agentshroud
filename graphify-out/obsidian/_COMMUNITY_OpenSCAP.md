---
type: community
members: 5
---

# OpenSCAP

**Members:** 5 nodes

## Members
- [[Append new_entries to AGENT_CVE_REGISTRY (OpenClaw).  Returns count appended.]] - rationale - scripts/sync-cve-registry.py
- [[Append new_entries to _HERMES_CVE_REGISTRY.  Returns count appended.]] - rationale - scripts/sync-cve-registry.py
- [[_append_nvd_entries()]] - code - scripts/sync-cve-registry.py
- [[append_to_hermes_registry()]] - code - scripts/sync-cve-registry.py
- [[append_to_registry()]] - code - scripts/sync-cve-registry.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/OpenSCAP
SORT file.name ASC
```

## Connections to other communities
- 3 edges to [[_COMMUNITY_StdioConnection]]
- 1 edge to [[_COMMUNITY_TestScoreIncidentResponse]]

## Top bridge nodes
- [[_append_nvd_entries()]] - degree 4, connects to 2 communities
- [[append_to_registry()]] - degree 3, connects to 1 community
- [[append_to_hermes_registry()]] - degree 3, connects to 1 community