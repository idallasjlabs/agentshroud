---
source_file: "gateway/tests/test_slack_proxy_coverage.py"
type: "code"
community: "_make_proxy"
location: "L292"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/_make_proxy
---

# .test_missing_channel_or_text_skips_tracking()

## Connections
- [[AsyncMock]] - `calls` [INFERRED]
- [[TestOutboundTracking]] - `method` [EXTRACTED]
- [[_make_proxy()]] - `calls` [EXTRACTED]
- [[asyncio_45]] - `references` [EXTRACTED]
- [[chat.postMessage without channeltext → nothing recorded, no lookups.]] - `rationale_for` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/_make_proxy
