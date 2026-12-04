---
source_file: "gateway/tests/test_telegram_proxy_inbound.py"
type: "code"
community: "asyncio"
location: "L6557"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/asyncio
---

# .test_non_owner_ip_url_does_not_queue_egress_preflight()

## Connections
- [[FakeRBAC]] - `calls` [EXTRACTED]
- [[Literal IP URL targets should not enter domain approval preflight.]] - `rationale_for` [EXTRACTED]
- [[PassthroughPipeline]] - `calls` [EXTRACTED]
- [[TestInboundPipelineOnGetUpdates]] - `method` [EXTRACTED]
- [[_make_update()_1]] - `calls` [EXTRACTED]
- [[_wrap_response()]] - `calls` [EXTRACTED]
- [[asyncio_62]] - `references` [EXTRACTED]
- [[check_async()_49]] - `contains` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/asyncio
