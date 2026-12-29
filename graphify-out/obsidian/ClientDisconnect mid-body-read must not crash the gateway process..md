---
source_file: "gateway/tests/test_security_fixes.py"
type: "rationale"
community: "mcp_oauth_preflight.py"
location: "L394"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/mcp_oauth_preflightpy
---

# ClientDisconnect mid-body-read must not crash the gateway process.

## Connections
- [[TestTelegramProxyClientDisconnect]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/mcp_oauth_preflightpy