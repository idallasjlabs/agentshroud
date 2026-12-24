---
source_file: "gateway/tests/test_telegram_proxy_inbound.py"
type: "code"
community: "_make_update"
location: "L4784"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/_make_update
---

# .test_healthcheck_with_mention_and_punctuation_is_handled_locally()

## Connections
- [[Bot mention + punctuation should still route to local healthcheck handler.]] - `rationale_for` [EXTRACTED]
- [[FakeRBAC]] - `calls` [EXTRACTED]
- [[PassthroughPipeline]] - `calls` [EXTRACTED]
- [[TestInboundPipelineOnGetUpdates]] - `method` [EXTRACTED]
- [[_make_update()_1]] - `calls` [EXTRACTED]
- [[_wrap_response()]] - `calls` [EXTRACTED]
- [[asyncio_4]] - `references` [EXTRACTED]
- [[fake_urlopen()_48]] - `contains` [EXTRACTED]
- [[fake_urlopen()_37]] - `indirect_call` [INFERRED]

#graphify/code #graphify/EXTRACTED #community/_make_update
