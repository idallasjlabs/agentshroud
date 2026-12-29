---
source_file: "gateway/tests/test_llm_proxy_failover.py"
type: "rationale"
community: "DataExfilVolumeGuard"
location: "L598"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/DataExfilVolumeGuard
---

# HTTP 200 with an overloaded_error body must trigger local failover.

## Connections
- [[test_proxy_failover_anthropic_overloaded_http200()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/DataExfilVolumeGuard