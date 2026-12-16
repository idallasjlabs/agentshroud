---
source_file: "gateway/tests/test_telegram_proxy_inbound.py"
type: "code"
community: "MiddlewareResult"
location: "L9621"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/MiddlewareResult
---

# .test_project_scoped_collaborator_still_blocked_by_middleware()

## Connections
- [[FakeRBAC_1]] - `calls` [EXTRACTED]
- [[TestFullAccessMiddlewareBypass]] - `method` [EXTRACTED]
- [[_make_update()_1]] - `calls` [EXTRACTED]
- [[_wrap_response()]] - `calls` [EXTRACTED]
- [[asyncio_55]] - `references` [EXTRACTED]
- [[fake_notify_blocked()_2]] - `contains` [EXTRACTED]
- [[fake_notify_blocked()]] - `indirect_call` [INFERRED]
- [[process_request()_2]] - `contains` [EXTRACTED]
- [[project_scoped collaborators are still blocked when middleware blocks (non-…]] - `rationale_for` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/MiddlewareResult
