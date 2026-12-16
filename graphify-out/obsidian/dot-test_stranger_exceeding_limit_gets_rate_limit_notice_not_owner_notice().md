---
source_file: "gateway/tests/test_telegram_proxy_inbound.py"
type: "code"
community: ".test_stranger_exceeding_limit_gets_rate_limit_notice_not_owner_notice"
location: "L7759"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/test_stranger_exceeding_limit_gets_rate_limit_notice_not_owner_notice
---

# .test_stranger_exceeding_limit_gets_rate_limit_notice_not_owner_notice()

## Connections
- [[FakeRBAC_1]] - `calls` [EXTRACTED]
- [[Once stranger exhausts rate limit, they get a rate-limit notice; owner is NOT…]] - `rationale_for` [EXTRACTED]
- [[PassthroughPipeline_1]] - `calls` [EXTRACTED]
- [[TestStrangerRateLimit]] - `method` [EXTRACTED]
- [[_make_update()]] - `calls` [EXTRACTED]
- [[_wrap_response()]] - `calls` [EXTRACTED]
- [[asyncio_59]] - `references` [EXTRACTED]
- [[fake_owner_notice()_1]] - `contains` [EXTRACTED]
- [[fake_owner_notice()_6]] - `indirect_call` [INFERRED]
- [[fake_rl_notice()_1]] - `indirect_call` [INFERRED]

#graphify/code #graphify/EXTRACTED #community/test_stranger_exceeding_limit_gets_rate_limit_notice_not_owner_notice
