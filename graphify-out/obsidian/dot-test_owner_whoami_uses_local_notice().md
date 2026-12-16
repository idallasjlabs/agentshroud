---
source_file: "gateway/tests/test_telegram_proxy_inbound.py"
type: "code"
community: ".test_owner_whoami_uses_local_notice"
location: "L547"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/test_owner_whoami_uses_local_notice
---

# .test_owner_whoami_uses_local_notice()

## Connections
- [[FakeRBAC]] - `calls` [EXTRACTED]
- [[Owner whoami should be handled locally and include owner role + user id.]] - `rationale_for` [EXTRACTED]
- [[PassthroughPipeline_1]] - `calls` [EXTRACTED]
- [[TestInboundPipelineOnGetUpdates]] - `method` [EXTRACTED]
- [[_make_update()_1]] - `calls` [EXTRACTED]
- [[_wrap_response()]] - `calls` [EXTRACTED]
- [[asyncio_14]] - `references` [EXTRACTED]
- [[fake_urlopen()_60]] - `contains` [EXTRACTED]
- [[fake_urlopen()_20]] - `indirect_call` [INFERRED]

#graphify/code #graphify/EXTRACTED #community/test_owner_whoami_uses_local_notice
