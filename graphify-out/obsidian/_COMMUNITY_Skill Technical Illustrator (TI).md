---
type: community
members: 11
---

# Skill: Technical Illustrator (TI)

**Members:** 11 nodes

## Members
- [[Any_87]] - code - scripts/sync-cve-registry.py
- [[Diff advisories against an agent's OWN registry and build under_review entri]] - rationale - scripts/sync-cve-registry.py
- [[Extract a numeric CVSS base score from an advisory, else None.      GitHub advis]] - rationale - scripts/sync-cve-registry.py
- [[Return the first patched version string across the advisory's vulns, else ''.]] - rationale - scripts/sync-cve-registry.py
- [[Return the next zero-padded ASH id number for an agent's registry list.]] - rationale - scripts/sync-cve-registry.py
- [[Serialize an under_review entry to Python source matching the file schema.]] - rationale - scripts/sync-cve-registry.py
- [[_ghsa_cvss_score()]] - code - scripts/sync-cve-registry.py
- [[_ghsa_entry_to_py()]] - code - scripts/sync-cve-registry.py
- [[_ghsa_patched_version()]] - code - scripts/sync-cve-registry.py
- [[_next_ash_number()]] - code - scripts/sync-cve-registry.py
- [[process_ghsa_advisories()]] - code - scripts/sync-cve-registry.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Skill_Technical_Illustrator_TI
SORT file.name ASC
```

## Connections to other communities
- 7 edges to [[_COMMUNITY_StdioConnection]]
- 1 edge to [[_COMMUNITY_BlockingPipeline]]
- 1 edge to [[_COMMUNITY_Skill Mindmap Architect (MM)]]
- 1 edge to [[_COMMUNITY_MCPServerConfig]]

## Top bridge nodes
- [[process_ghsa_advisories()]] - degree 8, connects to 3 communities
- [[Any_87]] - degree 8, connects to 2 communities
- [[_ghsa_cvss_score()]] - degree 4, connects to 1 community
- [[_ghsa_patched_version()]] - degree 4, connects to 1 community
- [[_next_ash_number()]] - degree 4, connects to 1 community