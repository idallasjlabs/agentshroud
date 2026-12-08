---
source_file: "gateway/tests/test_llm_proxy_failover.py"
type: "code"
community: "test_llm_proxy_failover.py"
location: "L597"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/test_llm_proxy_failoverpy
---

# test_proxy_failover_anthropic_overloaded_http200()

## Connections
- [[HTTP 200 with an overloaded_error body must trigger local failover.]] - `rationale_for` [EXTRACTED]
- [[_call_proxy()]] - `calls` [EXTRACTED]
- [[asyncio_86]] - `references` [EXTRACTED]
- [[make_proxy()_1]] - `calls` [EXTRACTED]
- [[mock_forward()_11]] - `contains` [EXTRACTED]
- [[mock_forward()_12]] - `indirect_call` [INFERRED]
- [[test_llm_proxy_failover.py]] - `contains` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/test_llm_proxy_failoverpy
