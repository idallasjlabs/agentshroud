---
source_file: "gateway/tests/test_telegram_proxy_inbound.py"
type: "code"
community: "_make_update"
location: "L5174"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/_make_update
---

# .test_self_diagnostic_with_fullwidth_chars_is_handled_locally()

## Connections
- [[FakeRBAC_1]] - `calls` [EXTRACTED]
- [[PassthroughPipeline_1]] - `calls` [EXTRACTED]
- [[TestInboundPipelineOnGetUpdates]] - `method` [EXTRACTED]
- [[Unicode fullwidth self-diagnostic command should still be local-handled.]] - `rationale_for` [EXTRACTED]
- [[_make_update()]] - `calls` [EXTRACTED]
- [[_wrap_response()]] - `calls` [EXTRACTED]
- [[asyncio_59]] - `references` [EXTRACTED]
- [[fake_urlopen()_64]] - `contains` [EXTRACTED]
- [[fake_urlopen()_24]] - `indirect_call` [INFERRED]

#graphify/code #graphify/EXTRACTED #community/_make_update
