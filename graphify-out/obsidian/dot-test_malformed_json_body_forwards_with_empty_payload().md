---
source_file: "gateway/tests/test_slack_proxy_coverage.py"
type: "code"
community: "AsyncMock"
location: "L37"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/AsyncMock
---

# .test_malformed_json_body_forwards_with_empty_payload()

## Connections
- [[AsyncMock]] - `calls` [INFERRED]
- [[TestBodyParsing]] - `method` [EXTRACTED]
- [[Unparseable JSON body → warning logged, empty payload forwarded (no crash).]] - `rationale_for` [EXTRACTED]
- [[_make_proxy()]] - `calls` [EXTRACTED]
- [[asyncio_43]] - `references` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/AsyncMock
