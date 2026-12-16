---
source_file: "gateway/tests/test_tool_acl.py"
type: "code"
community: "TestCVE2026_9367TerminalToolDenied"
location: "L266"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/TestCVE2026_9367TerminalToolDenied
---

# TestToolRateLimiting

## Connections
- [[dot-enforcer()]] - `method` [EXTRACTED]
- [[dot-test_per_minute_limit_exceeded_blocks()]] - `method` [EXTRACTED]
- [[dot-test_per_user_isolation()]] - `method` [EXTRACTED]
- [[dot-test_under_threshold_passes()]] - `method` [EXTRACTED]
- [[dot-test_unlisted_tool_always_passes()]] - `method` [EXTRACTED]
- [[ToolACLEnforcer]] - `uses` [INFERRED]
- [[test_tool_acl.py]] - `contains` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/TestCVE2026_9367TerminalToolDenied
