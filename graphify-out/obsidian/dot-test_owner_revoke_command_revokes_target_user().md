---
source_file: "gateway/tests/test_telegram_proxy_inbound.py"
type: "code"
community: "_make_update"
location: "L665"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/_make_update
---

# .test_owner_revoke_command_revokes_target_user()

## Connections
- [[FakeRBAC_1]] - `calls` [EXTRACTED]
- [[Owner revoke should locally revoke collaborator access for the target user id.]] - `rationale_for` [EXTRACTED]
- [[PassthroughPipeline_1]] - `calls` [EXTRACTED]
- [[TestInboundPipelineOnGetUpdates]] - `method` [EXTRACTED]
- [[_make_update()]] - `calls` [EXTRACTED]
- [[_wrap_response()]] - `calls` [EXTRACTED]
- [[asyncio_60]] - `references` [EXTRACTED]
- [[fake_urlopen()_38]] - `contains` [EXTRACTED]
- [[fake_urlopen()_20]] - `indirect_call` [INFERRED]

#graphify/code #graphify/EXTRACTED #community/_make_update
