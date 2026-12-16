---
source_file: "gateway/tests/test_telegram_proxy_inbound.py"
type: "code"
community: "FakeRBAC"
location: "L4670"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/FakeRBAC
---

# .test_model_status_command_is_handled_locally()

## Connections
- [[model should be answered by gateway directly (no model invocation).]] - `rationale_for` [EXTRACTED]
- [[FakeRBAC_1]] - `calls` [EXTRACTED]
- [[PassthroughPipeline_1]] - `calls` [EXTRACTED]
- [[TestInboundPipelineOnGetUpdates]] - `method` [EXTRACTED]
- [[_make_update()_1]] - `calls` [EXTRACTED]
- [[_wrap_response()]] - `calls` [EXTRACTED]
- [[asyncio_55]] - `references` [EXTRACTED]
- [[fake_urlopen()_63]] - `contains` [EXTRACTED]
- [[fake_urlopen()_14]] - `indirect_call` [INFERRED]

#graphify/code #graphify/EXTRACTED #community/FakeRBAC
