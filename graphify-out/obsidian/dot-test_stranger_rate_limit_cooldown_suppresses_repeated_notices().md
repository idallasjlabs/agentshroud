---
source_file: "gateway/tests/test_telegram_proxy_inbound.py"
type: "code"
community: ".test_stranger_exceeding_limit_gets_rate_limit_notice_not_owner_notice"
location: "L7789"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/test_stranger_exceeding_limit_gets_rate_limit_notice_not_owner_notice
---

# .test_stranger_rate_limit_cooldown_suppresses_repeated_notices()

## Connections
- [[FakeRBAC_1]] - `calls` [EXTRACTED]
- [[PassthroughPipeline_1]] - `calls` [EXTRACTED]
- [[Repeated rate-limited messages within the cooldown window send at most one…]] - `rationale_for` [EXTRACTED]
- [[TestStrangerRateLimit]] - `method` [EXTRACTED]
- [[_make_update()]] - `calls` [EXTRACTED]
- [[_wrap_response()]] - `calls` [EXTRACTED]
- [[asyncio_59]] - `references` [EXTRACTED]
- [[fake_rl_notice()_2]] - `contains` [EXTRACTED]
- [[fake_rl_notice()_1]] - `indirect_call` [INFERRED]

#graphify/code #graphify/EXTRACTED #community/test_stranger_exceeding_limit_gets_rate_limit_notice_not_owner_notice
