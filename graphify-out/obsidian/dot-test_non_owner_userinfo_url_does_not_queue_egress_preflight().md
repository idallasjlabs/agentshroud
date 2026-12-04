---
source_file: "gateway/tests/test_telegram_proxy_inbound.py"
type: "code"
community: ".test_non_owner_userinfo_url_does_not_queue_egress_preflight"
location: "L6135"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/test_non_owner_userinfo_url_does_not_queue_egress_preflight
---

# .test_non_owner_userinfo_url_does_not_queue_egress_preflight()

## Connections
- [[FakeRBAC]] - `calls` [EXTRACTED]
- [[PassthroughPipeline]] - `calls` [EXTRACTED]
- [[TestInboundPipelineOnGetUpdates]] - `method` [EXTRACTED]
- [[URLs with embedded userinfo should not enter approval allowlist flows.]] - `rationale_for` [EXTRACTED]
- [[_make_update()_1]] - `calls` [EXTRACTED]
- [[_wrap_response()]] - `calls` [EXTRACTED]
- [[asyncio_62]] - `references` [EXTRACTED]
- [[check_async()_18]] - `contains` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/test_non_owner_userinfo_url_does_not_queue_egress_preflight
