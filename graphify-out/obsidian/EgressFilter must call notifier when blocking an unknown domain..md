---
source_file: "gateway/tests/test_egress_filter.py"
type: "rationale"
community: "test_llm_proxy_failover.py"
location: "L446"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/test_llm_proxy_failoverpy
---

# EgressFilter must call notifier when blocking an unknown domain.

## Connections
- [[test_egress_filter_notifies_on_deny()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/test_llm_proxy_failoverpy