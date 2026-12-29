---
source_file: "gateway/security/tool_acl.py"
type: "rationale"
community: "test_soc_router_coverage.py"
location: "L377"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/test_soc_router_coveragepy
---

# Check whether user_id may invoke tool_name when acting inside a group workspace.

## Connections
- [[.can_use_tool_in_group_context()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/test_soc_router_coveragepy