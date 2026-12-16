---
source_file: "gateway/tests/test_telegram_proxy_inbound.py"
type: "code"
community: ".test_unknown_user_always_gets_pending_or_rate_limit_notice"
location: "L7949"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/test_unknown_user_always_gets_pending_or_rate_limit_notice
---

# .test_collaborator_always_gets_response_for_generic_message()

## Connections
- [[Even a generic message triggers _send_collaborator_safe_info_response…]] - `rationale_for` [EXTRACTED]
- [[FakeRBAC_1]] - `calls` [EXTRACTED]
- [[PassthroughPipeline_1]] - `calls` [EXTRACTED]
- [[TestNoResponseGuarantee]] - `method` [EXTRACTED]
- [[_make_update()_1]] - `calls` [EXTRACTED]
- [[_wrap_response()]] - `calls` [EXTRACTED]
- [[asyncio_55]] - `references` [EXTRACTED]
- [[fake_send()]] - `contains` [EXTRACTED]
- [[fake_send()_14]] - `indirect_call` [INFERRED]

#graphify/code #graphify/EXTRACTED #community/test_unknown_user_always_gets_pending_or_rate_limit_notice
