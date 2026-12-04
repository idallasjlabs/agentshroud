---
source_file: "gateway/tests/test_telegram_proxy_inbound.py"
type: "code"
community: ".test_non_owner_email_only_text_does_not_queue_egress_preflight"
location: "L6523"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/test_non_owner_email_only_text_does_not_queue_egress_preflight
---

# .test_non_owner_email_only_text_does_not_queue_egress_preflight()

## Connections
- [[Email domains should not be mistaken for outbound web targets.]] - `rationale_for` [EXTRACTED]
- [[FakeRBAC]] - `calls` [EXTRACTED]
- [[PassthroughPipeline]] - `calls` [EXTRACTED]
- [[TestInboundPipelineOnGetUpdates]] - `method` [EXTRACTED]
- [[_make_update()_1]] - `calls` [EXTRACTED]
- [[_wrap_response()]] - `calls` [EXTRACTED]
- [[asyncio_62]] - `references` [EXTRACTED]
- [[check_async()_19]] - `contains` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/test_non_owner_email_only_text_does_not_queue_egress_preflight
