---
source_file: "gateway/tests/test_llm_proxy_failover.py"
type: "code"
community: "test_llm_proxy_failover.py"
location: "L662"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/test_llm_proxy_failoverpy
---

# test_proxy_normal_200_passthrough_untouched()

## Connections
- [[A healthy 200 message body must NOT be failed over.]] - `rationale_for` [EXTRACTED]
- [[_call_proxy()]] - `calls` [EXTRACTED]
- [[asyncio_87]] - `references` [EXTRACTED]
- [[make_proxy()_1]] - `calls` [EXTRACTED]
- [[mock_forward()_20]] - `contains` [EXTRACTED]
- [[mock_forward()_12]] - `indirect_call` [INFERRED]
- [[test_llm_proxy_failover.py]] - `contains` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/test_llm_proxy_failoverpy
