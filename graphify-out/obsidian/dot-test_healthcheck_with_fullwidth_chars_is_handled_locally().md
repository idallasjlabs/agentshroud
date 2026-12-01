---
source_file: "gateway/tests/test_telegram_proxy_inbound.py"
type: "code"
community: ".test_collaborator_direct_file_query_returns_protect_file_notice"
location: "L4920"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/test_collaborator_direct_file_query_returns_protect_file_notice
---

# .test_healthcheck_with_fullwidth_chars_is_handled_locally()

## Connections
- [[FakeRBAC]] - `calls` [EXTRACTED]
- [[PassthroughPipeline]] - `calls` [EXTRACTED]
- [[TestInboundPipelineOnGetUpdates]] - `method` [EXTRACTED]
- [[Unicode fullwidth healthcheck command should still route to local handler.]] - `rationale_for` [EXTRACTED]
- [[_make_update()]] - `calls` [EXTRACTED]
- [[_wrap_response()]] - `calls` [EXTRACTED]
- [[asyncio_15]] - `references` [EXTRACTED]
- [[fake_urlopen()_24]] - `contains` [EXTRACTED]
- [[fake_urlopen()_47]] - `indirect_call` [INFERRED]

#graphify/code #graphify/EXTRACTED #community/test_collaborator_direct_file_query_returns_protect_file_notice
