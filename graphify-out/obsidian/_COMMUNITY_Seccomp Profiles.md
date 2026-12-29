---
type: community
members: 11
---

# Seccomp Profiles

**Members:** 11 nodes

## Members
- [[.test_cvss_none_when_absent()]] - code - gateway/tests/test_sync_cve_registry_ghsa.py
- [[.test_dedup_by_cve_id()]] - code - gateway/tests/test_sync_cve_registry_ghsa.py
- [[.test_dedup_by_ghsa_id()]] - code - gateway/tests/test_sync_cve_registry_ghsa.py
- [[.test_duplicate_within_same_feed_page_registered_once()]] - code - gateway/tests/test_sync_cve_registry_ghsa.py
- [[.test_id_numbering_continues_from_max()]] - code - gateway/tests/test_sync_cve_registry_ghsa.py
- [[.test_idempotent_on_rerun()]] - code - gateway/tests/test_sync_cve_registry_ghsa.py
- [[.test_never_fabricates_ids_skips_advisory_without_ghsa()]] - code - gateway/tests/test_sync_cve_registry_ghsa.py
- [[.test_new_advisory_becomes_under_review()]] - code - gateway/tests/test_sync_cve_registry_ghsa.py
- [[.test_per_agent_prefix_applied()]] - code - gateway/tests/test_sync_cve_registry_ghsa.py
- [[TestProcessGhsaAdvisories]] - code - gateway/tests/test_sync_cve_registry_ghsa.py
- [[_adv()]] - code - gateway/tests/test_sync_cve_registry_ghsa.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Seccomp_Profiles
SORT file.name ASC
```

## Connections to other communities
- 9 edges to [[_COMMUNITY_check-vendor-compat.sh]]
- 4 edges to [[_COMMUNITY_Available MCP Servers]]
- 3 edges to [[_COMMUNITY_Community 648]]
- 1 edge to [[_COMMUNITY_TestScoreLoggingMonitoring]]
- 1 edge to [[_COMMUNITY_TestScoreNetworkSegmentation]]
- 1 edge to [[_COMMUNITY_Community 639]]

## Top bridge nodes
- [[_adv()]] - degree 18, connects to 5 communities
- [[TestProcessGhsaAdvisories]] - degree 10, connects to 1 community
- [[.test_new_advisory_becomes_under_review()]] - degree 3, connects to 1 community
- [[.test_id_numbering_continues_from_max()]] - degree 3, connects to 1 community
- [[.test_dedup_by_ghsa_id()]] - degree 3, connects to 1 community