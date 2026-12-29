---
source_file: "gateway/security/tool_acl.py"
type: "rationale"
community: "test_soc_router_coverage.py"
location: "L469"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/test_soc_router_coveragepy
---

# Authorize a tool call, refusing owner elevation over an unverified origin.

## Connections
- [[.can_use_tool_from_origin()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/test_soc_router_coveragepy