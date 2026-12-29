---
type: community
members: 2
---

# ADR-004: API Keys Never in Agent Container

**Members:** 2 nodes

## Members
- [[Daily CVE Sync + Page Update Workflow]] - document - .github/workflows/update-cve-page.yml
- [[Pinned Vendor Versions Single Source of Truth (dockerversions.env)]] - rationale - .github/workflows/update-cve-page.yml

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/ADR-004_API_Keys_Never_in_Agent_Container
SORT file.name ASC
```
