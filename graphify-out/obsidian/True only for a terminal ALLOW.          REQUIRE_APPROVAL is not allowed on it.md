---
source_file: "gateway/security/mcp_policy.py"
type: "rationale"
community: "_wrap_response()"
location: "L72"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/_wrap_response
---

# True only for a terminal ALLOW.          REQUIRE_APPROVAL is *not* allowed on it

## Connections
- [[.allowed()_1]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/_wrap_response