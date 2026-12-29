---
source_file: "gateway/tests/test_telegram_proxy_multibot.py"
type: "rationale"
community: "3. AWS API MCP Authentication Reset"
location: "L292"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/3_AWS_API_MCP_Authentication_Reset
---

# The contextvar set by proxy_request is visible throughout _proxy_request_impl.

## Connections
- [[.test_proxy_request_contextvar_visible_inside_impl()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/3_AWS_API_MCP_Authentication_Reset