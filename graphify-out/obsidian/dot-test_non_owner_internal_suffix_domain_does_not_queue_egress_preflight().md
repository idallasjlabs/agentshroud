---
source_file: "gateway/tests/test_telegram_proxy_inbound.py"
type: "code"
community: "_wrap_response"
location: "L6278"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/_wrap_response
---

# .test_non_owner_internal_suffix_domain_does_not_queue_egress_preflight()

## Connections
- [[FakeRBAC_1]] - `calls` [EXTRACTED]
- [[Internalnon-routable pseudo-TLDs should not enter approval queue.]] - `rationale_for` [EXTRACTED]
- [[PassthroughPipeline_1]] - `calls` [EXTRACTED]
- [[TestInboundPipelineOnGetUpdates]] - `method` [EXTRACTED]
- [[_make_update()]] - `calls` [EXTRACTED]
- [[_wrap_response()]] - `calls` [EXTRACTED]
- [[asyncio_60]] - `references` [EXTRACTED]
- [[check_async()_30]] - `contains` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/_wrap_response
