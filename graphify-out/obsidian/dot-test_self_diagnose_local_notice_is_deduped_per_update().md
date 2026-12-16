---
source_file: "gateway/tests/test_telegram_proxy_inbound.py"
type: "code"
community: ".test_self_diagnose_local_notice_is_deduped_per_update"
location: "L5482"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/test_self_diagnose_local_notice_is_deduped_per_update
---

# .test_self_diagnose_local_notice_is_deduped_per_update()

## Connections
- [[FakeRBAC]] - `calls` [EXTRACTED]
- [[PassthroughPipeline_1]] - `calls` [EXTRACTED]
- [[Self-diagnose local handler should dedupe repeated delivery of same update_id.]] - `rationale_for` [EXTRACTED]
- [[TestInboundPipelineOnGetUpdates]] - `method` [EXTRACTED]
- [[_make_update()_1]] - `calls` [EXTRACTED]
- [[_wrap_response()]] - `calls` [EXTRACTED]
- [[asyncio_14]] - `references` [EXTRACTED]
- [[fake_urlopen()_61]] - `contains` [EXTRACTED]
- [[fake_urlopen()_20]] - `indirect_call` [INFERRED]

#graphify/code #graphify/EXTRACTED #community/test_self_diagnose_local_notice_is_deduped_per_update
