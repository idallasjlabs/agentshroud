---
source_file: "gateway/proxy/telegram_proxy.py"
type: "rationale"
community: "TestCheckCommandExecution"
location: "L2771"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/TestCheckCommandExecution
---

# Parse leaked model tool-call JSON blobs (e.g. {'name': 'NO_REPLY', ...}).

## Connections
- [[._parse_tool_call_json()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/TestCheckCommandExecution