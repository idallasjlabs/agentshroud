---
type: community
members: 5
---

# --watch debounce avoids per-file rebuild storms

**Members:** 5 nodes

## Members
- [[CVE Registry — Manual Review List]] - document - scripts/cve-registry-manual-review.md
- [[Hermes — 7 entries]] - document - scripts/cve-registry-manual-review.md
- [[Openclaw — 168 entries]] - document - scripts/cve-registry-manual-review.md
- [[Summary_48]] - document - scripts/cve-registry-manual-review.md
- [[cve-registry-manual-review]] - document - scripts/cve-registry-manual-review.md

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/--watch_debounce_avoids_per-file_rebuild_storms
SORT file.name ASC
```
