---
type: community
members: 6
---

# Layer-by-Layer Breakdown

**Members:** 6 nodes

## Members
- [[Env-split note (prod FYI, for init-config.sh work)]] - document - docs/dev-notes/job-quality-matrix.md
- [[Failure classes (prod investigation handover, 2026-08-31)]] - document - docs/dev-notes/job-quality-matrix.md
- [[Job Quality Matrix — local-model reportnewsletter jobs (Mission 1)]] - document - docs/dev-notes/job-quality-matrix.md
- [[Per-job verdicts]] - document - docs/dev-notes/job-quality-matrix.md
- [[Related delivery-layer defects (separate from model quality)]] - document - docs/dev-notes/job-quality-matrix.md
- [[job-quality-matrix]] - document - docs/dev-notes/job-quality-matrix.md

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Layer-by-Layer_Breakdown
SORT file.name ASC
```
