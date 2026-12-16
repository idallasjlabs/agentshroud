---
source_file: "gateway/tests/test_telegram_proxy_inbound.py"
type: "code"
community: ".test_stranger_within_limit_triggers_approval_workflow"
location: "L7731"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/test_stranger_within_limit_triggers_approval_workflow
---

# .test_stranger_within_limit_triggers_approval_workflow()

## Connections
- [[FakeRBAC_1]] - `calls` [EXTRACTED]
- [[First message from unknown user (within limit) queues approval flow.]] - `rationale_for` [EXTRACTED]
- [[PassthroughPipeline_1]] - `calls` [EXTRACTED]
- [[TestStrangerRateLimit]] - `method` [EXTRACTED]
- [[_make_update()_1]] - `calls` [EXTRACTED]
- [[_wrap_response()]] - `calls` [EXTRACTED]
- [[asyncio_55]] - `references` [EXTRACTED]
- [[fake_owner_notice()_2]] - `contains` [EXTRACTED]
- [[fake_owner_notice()_7]] - `indirect_call` [INFERRED]
- [[fake_pending_notice()]] - `contains` [EXTRACTED]
- [[fake_pending_notice()_2]] - `indirect_call` [INFERRED]

#graphify/code #graphify/EXTRACTED #community/test_stranger_within_limit_triggers_approval_workflow
