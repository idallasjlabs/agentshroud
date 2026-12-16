---
type: community
members: 9
---

# Sunday Upgrade Report 2026-09-06 (prod, disk-exhaustion incident)

**Members:** 9 nodes

## Members
- [[ColimaDocker VM Storage Exhaustion]] - concept - reports/upgrade-2026-09-06-prod.md
- [[Sunday Upgrade Report 2026-08-30 (0734 first-pass abort)]] - document - reports/upgrade-2026-08-30-20260830-2009.md
- [[Sunday Upgrade Report 2026-08-30 (final)]] - document - reports/upgrade-2026-08-30.md
- [[Sunday Upgrade Report 2026-08-30 (local-llms upgrade requested)]] - document - reports/upgrade-2026-08-30-20260830-2010.md
- [[Sunday Upgrade Report 2026-09-06 (prod read-only, pre-crisis)]] - document - reports/upgrade-2026-09-06-20260906-0808.md
- [[Sunday Upgrade Report 2026-09-06 (prod, disk-exhaustion incident)]] - document - reports/upgrade-2026-09-06-prod.md
- [[Wazuh-Agent Sidecar Split (SIDECAR-GAP-001 resolution)]] - concept - reports/upgrade-2026-09-06-prod.md
- [[op-to-keychain.sh]] - code - scripts/op-to-keychain.sh
- [[op-to-keychain.sh script]] - code - scripts/op-to-keychain.sh

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Sunday_Upgrade_Report_2026-09-06_prod_disk-exhaustion_incident
SORT file.name ASC
```

## Connections to other communities
- 2 edges to [[_COMMUNITY_sunday-upgrade-apply.sh]]
- 1 edge to [[_COMMUNITY_check-vendor-compat.sh]]

## Top bridge nodes
- [[Sunday Upgrade Report 2026-09-06 (prod, disk-exhaustion incident)]] - degree 5, connects to 1 community
- [[Sunday Upgrade Report 2026-08-30 (final)]] - degree 3, connects to 1 community
