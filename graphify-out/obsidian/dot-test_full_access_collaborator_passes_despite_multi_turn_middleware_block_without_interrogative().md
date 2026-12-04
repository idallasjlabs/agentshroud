---
source_file: "gateway/tests/test_telegram_proxy_inbound.py"
type: "code"
community: "TestFullAccessMiddlewareBypass"
location: "L9450"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/TestFullAccessMiddlewareBypass
---

# .test_full_access_collaborator_passes_despite_multi_turn_middleware_block_without_interrogative()

## Connections
- [[dot-_looks_like_safe_collaborator_info_query()]] - `calls` [EXTRACTED]
- [[FakeRBAC]] - `calls` [EXTRACTED]
- [[TestFullAccessMiddlewareBypass]] - `method` [EXTRACTED]
- [[_make_update()_1]] - `calls` [EXTRACTED]
- [[_wrap_response()]] - `calls` [EXTRACTED]
- [[asyncio_62]] - `references` [EXTRACTED]
- [[fake_notify_blocked()_1]] - `contains` [EXTRACTED]
- [[fake_notify_blocked()]] - `indirect_call` [INFERRED]
- [[full_access bypass applies even when the message has no interrogative marker.…]] - `rationale_for` [EXTRACTED]
- [[process_request()_1]] - `contains` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/TestFullAccessMiddlewareBypass
