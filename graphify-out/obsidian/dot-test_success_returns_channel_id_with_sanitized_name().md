---
source_file: "gateway/tests/test_slack_proxy_coverage.py"
type: "code"
community: "AsyncMock"
location: "L377"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/AsyncMock
---

# .test_success_returns_channel_id_with_sanitized_name()

## Connections
- [[AsyncMock]] - `calls` [INFERRED]
- [[Channel name is lowercased, spacesunderscores → hyphens, symbols dropped.]] - `rationale_for` [EXTRACTED]
- [[TestProvisionGroupChannel]] - `method` [EXTRACTED]
- [[_make_proxy()]] - `calls` [EXTRACTED]
- [[asyncio_43]] - `references` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/AsyncMock
