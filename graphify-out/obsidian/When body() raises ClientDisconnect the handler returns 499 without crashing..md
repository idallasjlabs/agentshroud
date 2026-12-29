---
source_file: "gateway/tests/test_security_fixes.py"
type: "rationale"
community: "mcp_oauth_preflight.py"
location: "L398"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/mcp_oauth_preflightpy
---

# When body() raises ClientDisconnect the handler returns 499 without crashing.

## Connections
- [[.test_client_disconnect_returns_499()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/mcp_oauth_preflightpy