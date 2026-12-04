---
source_file: "gateway/tests/test_telegram_proxy_inbound.py"
type: "code"
community: ".test_self_diagnostic_command_is_handled_locally_for_owner"
location: "L5032"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/test_self_diagnostic_command_is_handled_locally_for_owner
---

# .test_self_diagnostic_command_is_handled_locally_for_owner()

## Connections
- [[FakeRBAC]] - `calls` [EXTRACTED]
- [[Owner self-diagnostic should be handled locally by gateway.]] - `rationale_for` [EXTRACTED]
- [[PassthroughPipeline]] - `calls` [EXTRACTED]
- [[TestInboundPipelineOnGetUpdates]] - `method` [EXTRACTED]
- [[_make_update()_1]] - `calls` [EXTRACTED]
- [[_wrap_response()]] - `calls` [EXTRACTED]
- [[asyncio_62]] - `references` [EXTRACTED]
- [[fake_urlopen()_63]] - `contains` [EXTRACTED]
- [[fake_urlopen()_21]] - `indirect_call` [INFERRED]

#graphify/code #graphify/EXTRACTED #community/test_self_diagnostic_command_is_handled_locally_for_owner
