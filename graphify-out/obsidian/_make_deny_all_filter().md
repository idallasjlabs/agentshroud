---
source_file: "gateway/tests/test_egress_filter.py"
type: "code"
community: "test_llm_proxy_failover.py"
location: "L511"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/test_llm_proxy_failoverpy
---

# _make_deny_all_filter()

## Connections
- [[EgressFilter_1]] - `calls` [EXTRACTED]
- [[EgressFilter_2]] - `references` [EXTRACTED]
- [[EgressFilterConfig]] - `calls` [EXTRACTED]
- [[EgressPolicy]] - `calls` [EXTRACTED]
- [[test_egress_filter.py]] - `contains` [EXTRACTED]
- [[test_grant_timed_approval_allows_domain()]] - `calls` [EXTRACTED]
- [[test_grant_timed_approval_cleans_stale_entries()]] - `calls` [EXTRACTED]
- [[test_grant_timed_approval_does_not_affect_other_domains()]] - `calls` [EXTRACTED]
- [[test_grant_timed_approval_expired_falls_back_to_deny()]] - `calls` [EXTRACTED]
- [[test_grant_timed_approval_invalid_iso_is_ignored()]] - `calls` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/test_llm_proxy_failoverpy