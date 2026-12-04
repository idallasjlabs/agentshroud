---
source_file: "gateway/tests/test_telegram_proxy_inbound.py"
type: "code"
community: "PassthroughPipeline"
location: "L459"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/PassthroughPipeline
---

# .test_owner_help_uses_local_notice_and_includes_revoke()

## Connections
- [[FakeRBAC]] - `calls` [EXTRACTED]
- [[Owner help should be handled locally and include admin approval commands.]] - `rationale_for` [EXTRACTED]
- [[PassthroughPipeline]] - `calls` [EXTRACTED]
- [[TestInboundPipelineOnGetUpdates]] - `method` [EXTRACTED]
- [[_make_update()_1]] - `calls` [EXTRACTED]
- [[_wrap_response()]] - `calls` [EXTRACTED]
- [[asyncio_62]] - `references` [EXTRACTED]
- [[fake_urlopen()_33]] - `contains` [EXTRACTED]
- [[fake_urlopen()_21]] - `indirect_call` [INFERRED]

#graphify/code #graphify/EXTRACTED #community/PassthroughPipeline
