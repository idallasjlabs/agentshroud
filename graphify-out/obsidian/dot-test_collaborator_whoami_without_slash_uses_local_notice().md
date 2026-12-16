---
source_file: "gateway/tests/test_telegram_proxy_inbound.py"
type: "code"
community: "_make_update"
location: "L635"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/_make_update
---

# .test_collaborator_whoami_without_slash_uses_local_notice()

## Connections
- [[Collaborator plain 'whoami' should be treated as local command.]] - `rationale_for` [EXTRACTED]
- [[FakeRBAC_1]] - `calls` [EXTRACTED]
- [[PassthroughPipeline_1]] - `calls` [EXTRACTED]
- [[TestInboundPipelineOnGetUpdates]] - `method` [EXTRACTED]
- [[_make_update()]] - `calls` [EXTRACTED]
- [[_wrap_response()]] - `calls` [EXTRACTED]
- [[asyncio_59]] - `references` [EXTRACTED]
- [[fake_urlopen()_28]] - `contains` [EXTRACTED]
- [[fake_urlopen()_24]] - `indirect_call` [INFERRED]

#graphify/code #graphify/EXTRACTED #community/_make_update
