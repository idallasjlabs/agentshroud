---
type: community
members: 7
---

# BlockingPipeline

**Members:** 7 nodes

## Members
- [[(seconds to wait, reset epoch) if exc is a GitHub rate limit, else None.]] - rationale - scripts/sync-cve-registry.py
- [[.__init__()_233]] - code - scripts/sync-cve-registry.py
- [[A GHSA feed refused by GitHub's rate limit beyond the wait budget.      Delibera]] - rationale - scripts/sync-cve-registry.py
- [[Fetch every published GitHub Security Advisory for repo (cursor-paginated)._1]] - rationale - scripts/sync-cve-registry.py
- [[GhsaRateLimited]] - code - scripts/sync-cve-registry.py
- [[_rate_limit_wait()]] - code - scripts/sync-cve-registry.py
- [[fetch_ghsa_advisories()]] - code - scripts/sync-cve-registry.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/BlockingPipeline
SORT file.name ASC
```

## Connections to other communities
- 3 edges to [[_COMMUNITY_StdioConnection]]
- 1 edge to [[_COMMUNITY__t()]]
- 1 edge to [[_COMMUNITY_Skill Technical Illustrator (TI)]]
- 1 edge to [[_COMMUNITY_AgentShroud (system, C4 context)]]
- 1 edge to [[_COMMUNITY_Skill Mindmap Architect (MM)]]

## Top bridge nodes
- [[fetch_ghsa_advisories()]] - degree 6, connects to 3 communities
- [[GhsaRateLimited]] - degree 5, connects to 2 communities
- [[_rate_limit_wait()]] - degree 4, connects to 2 communities