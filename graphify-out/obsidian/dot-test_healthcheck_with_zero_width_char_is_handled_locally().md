---
source_file: "gateway/tests/test_telegram_proxy_inbound.py"
type: "code"
community: ".test_healthcheck_with_zero_width_char_is_handled_locally"
location: "L4818"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/test_healthcheck_with_zero_width_char_is_handled_locally
---

# .test_healthcheck_with_zero_width_char_is_handled_locally()

## Connections
- [[FakeRBAC]] - `calls` [EXTRACTED]
- [[PassthroughPipeline]] - `calls` [EXTRACTED]
- [[TestInboundPipelineOnGetUpdates]] - `method` [EXTRACTED]
- [[Zero-width obfuscation should not bypass local healthcheck handling.]] - `rationale_for` [EXTRACTED]
- [[_make_update()_1]] - `calls` [EXTRACTED]
- [[_wrap_response()]] - `calls` [EXTRACTED]
- [[asyncio_62]] - `references` [EXTRACTED]
- [[fake_urlopen()_61]] - `contains` [EXTRACTED]
- [[fake_urlopen()_21]] - `indirect_call` [INFERRED]

#graphify/code #graphify/EXTRACTED #community/test_healthcheck_with_zero_width_char_is_handled_locally
