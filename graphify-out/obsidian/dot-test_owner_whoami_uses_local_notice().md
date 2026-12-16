---
source_file: "gateway/tests/test_telegram_proxy_inbound.py"
type: "code"
community: "_make_update"
location: "L547"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/_make_update
---

# .test_owner_whoami_uses_local_notice()

## Connections
- [[FakeRBAC_1]] - `calls` [EXTRACTED]
- [[Owner whoami should be handled locally and include owner role + user id.]] - `rationale_for` [EXTRACTED]
- [[PassthroughPipeline_1]] - `calls` [EXTRACTED]
- [[TestInboundPipelineOnGetUpdates]] - `method` [EXTRACTED]
- [[_make_update()]] - `calls` [EXTRACTED]
- [[_wrap_response()]] - `calls` [EXTRACTED]
- [[asyncio_59]] - `references` [EXTRACTED]
- [[fake_urlopen()_51]] - `contains` [EXTRACTED]
- [[fake_urlopen()_24]] - `indirect_call` [INFERRED]

#graphify/code #graphify/EXTRACTED #community/_make_update
