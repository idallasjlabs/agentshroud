---
source_file: "gateway/tests/test_telegram_proxy_inbound.py"
type: "code"
community: ".test_proxy_request_returns_ack_only_updates_when_all_dropped"
location: "L337"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/test_proxy_request_returns_ack_only_updates_when_all_dropped
---

# .test_proxy_request_tracks_getupdates_stats_for_dropped_message()

## Connections
- [[FakeRBAC_1]] - `calls` [EXTRACTED]
- [[PassthroughPipeline_1]] - `calls` [EXTRACTED]
- [[TestInboundPipelineOnGetUpdates]] - `method` [EXTRACTED]
- [[asyncio_60]] - `references` [EXTRACTED]
- [[fake_forward()_1]] - `contains` [EXTRACTED]
- [[fake_forward()_2]] - `indirect_call` [INFERRED]
- [[proxy_request should track dropped updates (e.g. collaborator blocked command).]] - `rationale_for` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/test_proxy_request_returns_ack_only_updates_when_all_dropped
