---
source_file: "gateway/tests/test_egress_filter.py"
type: "rationale"
community: "test_llm_proxy_failover.py"
location: "L271"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/test_llm_proxy_failoverpy
---

# Only DENY decisions are persisted to the tamper-evident audit store.      ALLOW

## Connections
- [[TestAuditStorePersistence]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/test_llm_proxy_failoverpy