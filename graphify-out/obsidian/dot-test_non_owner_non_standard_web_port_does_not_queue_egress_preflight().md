---
source_file: "gateway/tests/test_telegram_proxy_inbound.py"
type: "code"
community: "FakeRBAC"
location: "L6242"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/FakeRBAC
---

# .test_non_owner_non_standard_web_port_does_not_queue_egress_preflight()

## Connections
- [[FakeRBAC]] - `calls` [EXTRACTED]
- [[PassthroughPipeline]] - `calls` [EXTRACTED]
- [[TestInboundPipelineOnGetUpdates]] - `method` [EXTRACTED]
- [[_make_update()_1]] - `calls` [EXTRACTED]
- [[_wrap_response()]] - `calls` [EXTRACTED]
- [[asyncio_62]] - `references` [EXTRACTED]
- [[check_async()_34]] - `contains` [EXTRACTED]
- [[web_fetch preflight approvals should only allow standard web ports.]] - `rationale_for` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/FakeRBAC
