---
source_file: "gateway/tests/test_telegram_proxy_inbound.py"
type: "rationale"
community: "TestSSRFDetection"
location: "L1251"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/TestSSRFDetection
---

# Owner /deny should fail closed when target has no pending request.

## Connections
- [[.test_owner_deny_command_requires_pending_request()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/TestSSRFDetection