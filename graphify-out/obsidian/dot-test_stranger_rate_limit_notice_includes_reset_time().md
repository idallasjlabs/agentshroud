---
source_file: "gateway/tests/test_telegram_proxy_inbound.py"
type: "code"
community: ".test_stranger_exceeding_limit_gets_rate_limit_notice_not_owner_notice"
location: "L7820"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/test_stranger_exceeding_limit_gets_rate_limit_notice_not_owner_notice
---

# .test_stranger_rate_limit_notice_includes_reset_time()

## Connections
- [[FakeRBAC_1]] - `calls` [EXTRACTED]
- [[PassthroughPipeline_1]] - `calls` [EXTRACTED]
- [[TestStrangerRateLimit]] - `method` [EXTRACTED]
- [[_send_stranger_rate_limit_notice must include a reset time in HHMM UTC format.]] - `rationale_for` [EXTRACTED]
- [[asyncio_59]] - `references` [EXTRACTED]
- [[fake_urlopen()_79]] - `contains` [EXTRACTED]
- [[fake_urlopen()_24]] - `indirect_call` [INFERRED]

#graphify/code #graphify/EXTRACTED #community/test_stranger_exceeding_limit_gets_rate_limit_notice_not_owner_notice
