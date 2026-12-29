---
type: community
members: 6
---

# test_hermes_cron_seed.py

**Members:** 6 nodes

## Members
- [[.test_clamav_binary_not_found()]] - code - gateway/tests/test_security_audit.py
- [[.test_run_not_found()]] - code - gateway/tests/test_security_toolchain.py
- [[.test_update_db_not_found()]] - code - gateway/tests/test_security_toolchain.py
- [[Run ClamAV scan and return parsed results.      Args         target Directory]] - rationale - gateway/security/clamav_scanner.py
- [[TestClamAVRun]] - code - gateway/tests/test_security_toolchain.py
- [[run_clamscan()]] - code - gateway/security/clamav_scanner.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/test_hermes_cron_seedpy
SORT file.name ASC
```

## Connections to other communities
- 4 edges to [[_COMMUNITY_Function Details]]
- 2 edges to [[_COMMUNITY_api.py]]
- 2 edges to [[_COMMUNITY_DNSFilterConfig]]
- 1 edge to [[_COMMUNITY_discover_upstream_versions.py]]
- 1 edge to [[_COMMUNITY_Resources]]
- 1 edge to [[_COMMUNITY_Canvas Skill]]

## Top bridge nodes
- [[run_clamscan()]] - degree 10, connects to 5 communities
- [[TestClamAVRun]] - degree 4, connects to 2 communities
- [[.test_clamav_binary_not_found()]] - degree 2, connects to 1 community
- [[.test_update_db_not_found()]] - degree 2, connects to 1 community