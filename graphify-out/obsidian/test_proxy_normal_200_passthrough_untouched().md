---
source_file: "gateway/tests/test_llm_proxy_failover.py"
type: "code"
community: "Community 82"
location: "L662"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/Community_82
---

# test_proxy_normal_200_passthrough_untouched()

## Connections
- [[A healthy 200 message body must NOT be failed over.]] - `rationale_for` [EXTRACTED]
- [[_call_proxy()]] - `calls` [EXTRACTED]
- [[asyncio_16]] - `references` [EXTRACTED]
- [[make_proxy()_1]] - `calls` [EXTRACTED]
- [[mock_forward()_6]] - `indirect_call` [INFERRED]
- [[mock_forward()_14]] - `contains` [EXTRACTED]
- [[test_llm_proxy_failover.py]] - `contains` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/Community_82