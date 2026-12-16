---
source_file: "gateway/tests/test_telegram_proxy_inbound.py"
type: "code"
community: "FakeRBAC"
location: "L725"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/FakeRBAC
---

# .test_owner_revoke_command_requires_target_user_id()

## Connections
- [[FakeRBAC_1]] - `calls` [EXTRACTED]
- [[Owner revoke without target should return usage guidance.]] - `rationale_for` [EXTRACTED]
- [[PassthroughPipeline_1]] - `calls` [EXTRACTED]
- [[TestInboundPipelineOnGetUpdates]] - `method` [EXTRACTED]
- [[_make_update()_1]] - `calls` [EXTRACTED]
- [[_wrap_response()]] - `calls` [EXTRACTED]
- [[asyncio_55]] - `references` [EXTRACTED]
- [[fake_urlopen()_64]] - `contains` [EXTRACTED]
- [[fake_urlopen()_14]] - `indirect_call` [INFERRED]

#graphify/code #graphify/EXTRACTED #community/FakeRBAC
