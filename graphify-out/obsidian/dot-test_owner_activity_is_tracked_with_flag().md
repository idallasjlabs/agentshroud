---
source_file: "gateway/tests/test_telegram_proxy_inbound.py"
type: "code"
community: ".test_owner_activity_is_tracked_with_flag"
location: "L5633"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/test_owner_activity_is_tracked_with_flag
---

# .test_owner_activity_is_tracked_with_flag()

## Connections
- [[FakeRBAC_1]] - `calls` [EXTRACTED]
- [[Owner messages are recorded in the tracker with is_owner=True.]] - `rationale_for` [EXTRACTED]
- [[PassthroughPipeline_1]] - `calls` [EXTRACTED]
- [[TestInboundPipelineOnGetUpdates]] - `method` [EXTRACTED]
- [[__init__()_13]] - `contains` [EXTRACTED]
- [[_make_update()]] - `calls` [EXTRACTED]
- [[_wrap_response()]] - `calls` [EXTRACTED]
- [[asyncio_59]] - `references` [EXTRACTED]
- [[record_activity()_1]] - `contains` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/test_owner_activity_is_tracked_with_flag
