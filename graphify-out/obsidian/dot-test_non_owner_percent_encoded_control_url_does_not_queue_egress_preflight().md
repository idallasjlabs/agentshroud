---
source_file: "gateway/tests/test_telegram_proxy_inbound.py"
type: "code"
community: "asyncio"
location: "L6169"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/asyncio
---

# .test_non_owner_percent_encoded_control_url_does_not_queue_egress_preflight()

## Connections
- [[FakeRBAC_1]] - `calls` [EXTRACTED]
- [[PassthroughPipeline_1]] - `calls` [EXTRACTED]
- [[Percent-encoded control bytes in URL should block preflight queueing.]] - `rationale_for` [EXTRACTED]
- [[TestInboundPipelineOnGetUpdates]] - `method` [EXTRACTED]
- [[_make_update()]] - `calls` [EXTRACTED]
- [[_wrap_response()]] - `calls` [EXTRACTED]
- [[asyncio_59]] - `references` [EXTRACTED]
- [[check_async()_55]] - `contains` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/asyncio
