---
source_file: "gateway/tests/test_telegram_proxy_multibot.py"
type: "rationale"
community: "3. AWS API MCP Authentication Reset"
location: "L219"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/3_AWS_API_MCP_Authentication_Reset
---

# Outside a proxy_request call, _active_bot_id() returns 'openclaw'.

## Connections
- [[.test_active_bot_id_falls_back_to_openclaw()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/3_AWS_API_MCP_Authentication_Reset