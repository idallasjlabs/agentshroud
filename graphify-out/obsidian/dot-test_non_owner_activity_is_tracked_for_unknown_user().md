---
source_file: "gateway/tests/test_telegram_proxy_inbound.py"
type: "code"
community: ".test_non_owner_activity_is_tracked_for_unknown_user"
location: "L5601"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/test_non_owner_activity_is_tracked_for_unknown_user
---

# .test_non_owner_activity_is_tracked_for_unknown_user()

## Connections
- [[FakeRBAC_1]] - `calls` [EXTRACTED]
- [[PassthroughPipeline_1]] - `calls` [EXTRACTED]
- [[TestInboundPipelineOnGetUpdates]] - `method` [EXTRACTED]
- [[Unknown non-owner users should still be tracked at gateway level.]] - `rationale_for` [EXTRACTED]
- [[__init__()_12]] - `contains` [EXTRACTED]
- [[_make_update()]] - `calls` [EXTRACTED]
- [[_wrap_response()]] - `calls` [EXTRACTED]
- [[asyncio_59]] - `references` [EXTRACTED]
- [[record_activity()]] - `contains` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/test_non_owner_activity_is_tracked_for_unknown_user
