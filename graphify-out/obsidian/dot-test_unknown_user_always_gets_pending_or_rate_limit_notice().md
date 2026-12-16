---
source_file: "gateway/tests/test_telegram_proxy_inbound.py"
type: "code"
community: ".test_unknown_user_always_gets_pending_or_rate_limit_notice"
location: "L7992"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/test_unknown_user_always_gets_pending_or_rate_limit_notice
---

# .test_unknown_user_always_gets_pending_or_rate_limit_notice()

## Connections
- [[FakeRBAC_1]] - `calls` [EXTRACTED]
- [[PassthroughPipeline_1]] - `calls` [EXTRACTED]
- [[TestNoResponseGuarantee]] - `method` [EXTRACTED]
- [[Unknown users must always receive either a pending notice or a rate-limit…]] - `rationale_for` [EXTRACTED]
- [[_make_update()_1]] - `calls` [EXTRACTED]
- [[_wrap_response()]] - `calls` [EXTRACTED]
- [[asyncio_55]] - `references` [EXTRACTED]
- [[fake_owner_notice()]] - `contains` [EXTRACTED]
- [[fake_owner_notice()_7]] - `indirect_call` [INFERRED]
- [[fake_send()_2]] - `contains` [EXTRACTED]
- [[fake_send()_14]] - `indirect_call` [INFERRED]

#graphify/code #graphify/EXTRACTED #community/test_unknown_user_always_gets_pending_or_rate_limit_notice
