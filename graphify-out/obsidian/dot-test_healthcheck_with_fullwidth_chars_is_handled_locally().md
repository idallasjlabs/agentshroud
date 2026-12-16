---
source_file: "gateway/tests/test_telegram_proxy_inbound.py"
type: "code"
community: "fake_urlopen"
location: "L4920"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/fake_urlopen
---

# .test_healthcheck_with_fullwidth_chars_is_handled_locally()

## Connections
- [[FakeRBAC_1]] - `calls` [EXTRACTED]
- [[PassthroughPipeline_1]] - `calls` [EXTRACTED]
- [[TestInboundPipelineOnGetUpdates]] - `method` [EXTRACTED]
- [[Unicode fullwidth healthcheck command should still route to local handler.]] - `rationale_for` [EXTRACTED]
- [[_make_update()_1]] - `calls` [EXTRACTED]
- [[_wrap_response()]] - `calls` [EXTRACTED]
- [[asyncio_55]] - `references` [EXTRACTED]
- [[fake_urlopen()_19]] - `contains` [EXTRACTED]
- [[fake_urlopen()_14]] - `indirect_call` [INFERRED]

#graphify/code #graphify/EXTRACTED #community/fake_urlopen
