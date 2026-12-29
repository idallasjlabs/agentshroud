---
type: community
members: 11
---

# Shutdown & Recovery

**Members:** 11 nodes

## Members
- [[.test_hermes_failure_is_reported_as_unknown_after_exhaustion()]] - code - gateway/tests/test_discover_upstream_versions.py
- [[.test_hermes_recovers_from_one_transient_failure()]] - code - gateway/tests/test_discover_upstream_versions.py
- [[.test_hung_hub_fetch_is_cut_by_deadline_and_retried()]] - code - gateway/tests/test_discover_upstream_versions.py
- [[.test_openclaw_recovers_from_one_transient_failure()]] - code - gateway/tests/test_discover_upstream_versions.py
- [[.test_retry_attempt_runs_with_ipv4_forced()]] - code - gateway/tests/test_discover_upstream_versions.py
- [[Resolve the latest stable release of each wrapped tool.      Each entry is indep]] - rationale - scripts/discover_upstream_versions.py
- [[TestDiscoverRetries]] - code - gateway/tests/test_discover_upstream_versions.py
- [[The 2026-10-16 CLOSE_WAIT hang attempt 1 never returns; the hard         deadli]] - rationale - gateway/tests/test_discover_upstream_versions.py
- [[_digest_for_tag()]] - code - scripts/discover_upstream_versions.py
- [[discover()]] - code - scripts/discover_upstream_versions.py
- [[discover() applies the retry to both sources, independently.]] - rationale - gateway/tests/test_discover_upstream_versions.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Shutdown__Recovery
SORT file.name ASC
```

## Connections to other communities
- 6 edges to [[_COMMUNITY_asyncio]]
- 1 edge to [[_COMMUNITY_LLMProxy]]
- 1 edge to [[_COMMUNITY_Pre-Purge Secret Rotation Checklist]]
- 1 edge to [[_COMMUNITY_6. System Updates]]
- 1 edge to [[_COMMUNITY_test_security_toolchain.py]]
- 1 edge to [[_COMMUNITY_Phase 2 Development Tools]]

## Top bridge nodes
- [[discover()]] - degree 15, connects to 5 communities
- [[TestDiscoverRetries]] - degree 7, connects to 1 community
- [[_digest_for_tag()]] - degree 3, connects to 1 community