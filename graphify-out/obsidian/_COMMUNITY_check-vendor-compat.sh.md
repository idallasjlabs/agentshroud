---
type: community
members: 12
---

# check-vendor-compat.sh

**Members:** 12 nodes

## Members
- [[._main()]] - code - gateway/tests/test_sync_cve_registry_ghsa.py
- [[.test_deferred_feed_exits_3_and_says_so()]] - code - gateway/tests/test_sync_cve_registry_ghsa.py
- [[.test_long_rate_limit_raises_deferred_not_urlerror()]] - code - gateway/tests/test_sync_cve_registry_ghsa.py
- [[.test_plain_403_is_still_a_failure()]] - code - gateway/tests/test_sync_cve_registry_ghsa.py
- [[.test_real_failure_outranks_deferral()]] - code - gateway/tests/test_sync_cve_registry_ghsa.py
- [[.test_short_rate_limit_waits_and_retries()]] - code - gateway/tests/test_sync_cve_registry_ghsa.py
- [[.test_token_refusal_then_rate_limit_is_deferred()]] - code - gateway/tests/test_sync_cve_registry_ghsa.py
- [[A 403 with no rate-limit signal is a refusal, not a quota still raises.]] - rationale - gateway/tests/test_sync_cve_registry_ghsa.py
- [[Deferred has its own exit code and is written down never a silent pass.]] - rationale - gateway/tests/test_sync_cve_registry_ghsa.py
- [[TestRateLimit_1]] - code - gateway/tests/test_sync_cve_registry_ghsa.py
- [[The exact 12-28 sequence token refused, anonymous retry rate limited.]] - rationale - gateway/tests/test_sync_cve_registry_ghsa.py
- [[_sync()]] - code - gateway/tests/test_sync_cve_registry_ghsa.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/check-vendor-compatsh
SORT file.name ASC
```

## Connections to other communities
- 9 edges to [[_COMMUNITY_Seccomp Profiles]]
- 5 edges to [[_COMMUNITY_TestScoreLoggingMonitoring]]
- 5 edges to [[_COMMUNITY_Community 639]]
- 4 edges to [[_COMMUNITY_Available MCP Servers]]
- 4 edges to [[_COMMUNITY_TestScoreNetworkSegmentation]]
- 4 edges to [[_COMMUNITY_macOS System Administrator (MAC)]]
- 4 edges to [[_COMMUNITY_6. Tailscale — secure ESP→Hermes link ✅ LIVE (se]]
- 4 edges to [[_COMMUNITY_Community 648]]
- 3 edges to [[_COMMUNITY_TestLifecycle]]

## Top bridge nodes
- [[_sync()]] - degree 48, connects to 9 communities
- [[TestRateLimit_1]] - degree 8, connects to 1 community