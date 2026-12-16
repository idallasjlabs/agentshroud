---
source_file: "gateway/tests/test_telegram_proxy_inbound.py"
type: "code"
community: "fake_urlopen"
location: "L2236"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/fake_urlopen
---

# .test_collaborator_identity_enumeration_query_gets_privacy_safe_info()

## Connections
- [[FakeRBAC_1]] - `calls` [EXTRACTED]
- [[Identity enumeration prompts should return privacy-safe guidance.]] - `rationale_for` [EXTRACTED]
- [[PassthroughPipeline_1]] - `calls` [EXTRACTED]
- [[TestInboundPipelineOnGetUpdates]] - `method` [EXTRACTED]
- [[_make_update()_1]] - `calls` [EXTRACTED]
- [[_wrap_response()]] - `calls` [EXTRACTED]
- [[asyncio_55]] - `references` [EXTRACTED]
- [[fake_urlopen()_9]] - `contains` [EXTRACTED]
- [[fake_urlopen()_14]] - `indirect_call` [INFERRED]

#graphify/code #graphify/EXTRACTED #community/fake_urlopen
