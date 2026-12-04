---
source_file: "gateway/tests/test_telegram_proxy_inbound.py"
type: "code"
community: ".test_healthcheck_with_fullwidth_mention_and_punctuation_is_handled_locally"
location: "L4954"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/test_healthcheck_with_fullwidth_mention_and_punctuation_is_handled_locally
---

# .test_healthcheck_with_fullwidth_mention_and_punctuation_is_handled_locally()

## Connections
- [[FakeRBAC]] - `calls` [EXTRACTED]
- [[Fullwidth + mentionpunctuation healthcheck variants should still route locally.]] - `rationale_for` [EXTRACTED]
- [[PassthroughPipeline]] - `calls` [EXTRACTED]
- [[TestInboundPipelineOnGetUpdates]] - `method` [EXTRACTED]
- [[_make_update()_1]] - `calls` [EXTRACTED]
- [[_wrap_response()]] - `calls` [EXTRACTED]
- [[asyncio_62]] - `references` [EXTRACTED]
- [[fake_urlopen()_62]] - `contains` [EXTRACTED]
- [[fake_urlopen()_21]] - `indirect_call` [INFERRED]

#graphify/code #graphify/EXTRACTED #community/test_healthcheck_with_fullwidth_mention_and_punctuation_is_handled_locally
