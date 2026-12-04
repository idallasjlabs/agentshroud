---
source_file: "gateway/tests/test_telegram_proxy_inbound.py"
type: "code"
community: ".test_self_diagnose_dedupe_handles_missing_update_id_different_messages"
location: "L5558"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/test_self_diagnose_dedupe_handles_missing_update_id_different_messages
---

# .test_self_diagnose_dedupe_handles_missing_update_id_different_messages()

## Connections
- [[FakeRBAC]] - `calls` [EXTRACTED]
- [[PassthroughPipeline]] - `calls` [EXTRACTED]
- [[TestInboundPipelineOnGetUpdates]] - `method` [EXTRACTED]
- [[When update_id is missing, different message_id values should not dedupe self-…]] - `rationale_for` [EXTRACTED]
- [[_make_update()_1]] - `calls` [EXTRACTED]
- [[_wrap_response()]] - `calls` [EXTRACTED]
- [[asyncio_62]] - `references` [EXTRACTED]
- [[fake_urlopen()_68]] - `contains` [EXTRACTED]
- [[fake_urlopen()_21]] - `indirect_call` [INFERRED]

#graphify/code #graphify/EXTRACTED #community/test_self_diagnose_dedupe_handles_missing_update_id_different_messages
