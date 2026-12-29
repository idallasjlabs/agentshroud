---
type: community
members: 22
---

# Seccomp Profiles

**Members:** 22 nodes

## Members
- [[.test_append_on_unlocatable_list_exits_nonzero()]] - code - gateway/tests/test_sync_cve_registry_ghsa.py
- [[.test_append_targets_correct_agent_list()]] - code - gateway/tests/test_sync_cve_registry_ghsa.py
- [[.test_cvss_none_when_absent()]] - code - gateway/tests/test_sync_cve_registry_ghsa.py
- [[.test_dedup_by_cve_id()]] - code - gateway/tests/test_sync_cve_registry_ghsa.py
- [[.test_dedup_by_ghsa_id()]] - code - gateway/tests/test_sync_cve_registry_ghsa.py
- [[.test_dry_run_writes_nothing()]] - code - gateway/tests/test_sync_cve_registry_ghsa.py
- [[.test_duplicate_within_same_feed_page_registered_once()]] - code - gateway/tests/test_sync_cve_registry_ghsa.py
- [[.test_entry_to_py_handles_none_cvss()]] - code - gateway/tests/test_sync_cve_registry_ghsa.py
- [[.test_entry_to_py_roundtrips()]] - code - gateway/tests/test_sync_cve_registry_ghsa.py
- [[.test_every_agent_list_accepts_an_append()]] - code - gateway/tests/test_sync_cve_registry_ghsa.py
- [[.test_fetch_paginates_via_link_cursor()]] - code - gateway/tests/test_sync_cve_registry_ghsa.py
- [[.test_id_numbering_continues_from_max()]] - code - gateway/tests/test_sync_cve_registry_ghsa.py
- [[.test_idempotent_on_rerun()]] - code - gateway/tests/test_sync_cve_registry_ghsa.py
- [[.test_never_fabricates_ids_skips_advisory_without_ghsa()]] - code - gateway/tests/test_sync_cve_registry_ghsa.py
- [[.test_new_advisory_becomes_under_review()]] - code - gateway/tests/test_sync_cve_registry_ghsa.py
- [[.test_per_agent_prefix_applied()]] - code - gateway/tests/test_sync_cve_registry_ghsa.py
- [[.test_string_literals_match_black_quote_preference()]] - code - gateway/tests/test_sync_cve_registry_ghsa.py
- [[CI runs black on gateway; an appended registry block must already be clean.]] - rationale - gateway/tests/test_sync_cve_registry_ghsa.py
- [[TestProcessGhsaAdvisories]] - code - gateway/tests/test_sync_cve_registry_ghsa.py
- [[TestSerialization_2]] - code - gateway/tests/test_sync_cve_registry_ghsa.py
- [[_adv()]] - code - gateway/tests/test_sync_cve_registry_ghsa.py
- [[_sync()]] - code - gateway/tests/test_sync_cve_registry_ghsa.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Seccomp_Profiles
SORT file.name ASC
```

## Connections to other communities
- 12 edges to [[_COMMUNITY_Available MCP Servers]]
- 7 edges to [[_COMMUNITY_check-vendor-compat.sh]]
- 5 edges to [[_COMMUNITY_TestScoreLoggingMonitoring]]
- 4 edges to [[_COMMUNITY_TestScoreNetworkSegmentation]]
- 4 edges to [[_COMMUNITY_macOS System Administrator (MAC)]]
- 4 edges to [[_COMMUNITY_6. Tailscale — secure ESP→Hermes link ✅ LIVE (se]]
- 3 edges to [[_COMMUNITY_TestLifecycle]]

## Top bridge nodes
- [[_sync()]] - degree 48, connects to 7 communities
- [[_adv()]] - degree 18, connects to 1 community
- [[TestProcessGhsaAdvisories]] - degree 10, connects to 1 community
- [[TestSerialization_2]] - degree 6, connects to 1 community
- [[.test_append_targets_correct_agent_list()]] - degree 4, connects to 1 community