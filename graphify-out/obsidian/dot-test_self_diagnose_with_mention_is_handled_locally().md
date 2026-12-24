---
source_file: "gateway/tests/test_telegram_proxy_inbound.py"
type: "code"
community: "_make_update"
location: "L5102"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/_make_update
---

# .test_self_diagnose_with_mention_is_handled_locally()

## Connections
- [[FakeRBAC]] - `calls` [EXTRACTED]
- [[Mentioned self-diagnose variant should still route to local diagnostics…]] - `rationale_for` [EXTRACTED]
- [[PassthroughPipeline]] - `calls` [EXTRACTED]
- [[TestInboundPipelineOnGetUpdates]] - `method` [EXTRACTED]
- [[_make_update()_1]] - `calls` [EXTRACTED]
- [[_wrap_response()]] - `calls` [EXTRACTED]
- [[asyncio_4]] - `references` [EXTRACTED]
- [[fake_urlopen()_71]] - `contains` [EXTRACTED]
- [[fake_urlopen()_37]] - `indirect_call` [INFERRED]

#graphify/code #graphify/EXTRACTED #community/_make_update
