---
source_file: "gateway/tests/test_slack_proxy_coverage.py"
type: "code"
community: "AsyncMock"
location: "L305"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/AsyncMock
---

# .test_system_message_not_tracked()

## Connections
- [[AsyncMock]] - `calls` [INFERRED]
- [[TestOutboundTracking]] - `method` [EXTRACTED]
- [[_make_proxy()]] - `calls` [EXTRACTED]
- [[asyncio_43]] - `references` [EXTRACTED]
- [[is_system=True chat.postMessage bypasses the tracker entirely.]] - `rationale_for` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/AsyncMock
