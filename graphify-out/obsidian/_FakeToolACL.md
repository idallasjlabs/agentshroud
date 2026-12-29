---
source_file: "gateway/tests/test_llm_proxy.py"
type: "code"
community: "WebProxyConfig"
location: "L556"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/WebProxyConfig
---

# _FakeToolACL

## Connections
- [[.__init__()_192]] - `method` [EXTRACTED]
- [[.can_use_tool()_1]] - `method` [EXTRACTED]
- [[LLMProxy]] - `uses` [INFERRED]
- [[Minimal ToolACLEnforcer stub that denies a named tool.]] - `rationale_for` [EXTRACTED]
- [[StreamHead]] - `uses` [INFERRED]
- [[test_llm_proxy.py]] - `contains` [EXTRACTED]
- [[test_streaming_tool_acl_allows_permitted_tool()]] - `calls` [EXTRACTED]
- [[test_streaming_tool_acl_blocks_terminal_tool()]] - `calls` [EXTRACTED]
- [[test_streaming_tool_acl_skips_unknown_user()]] - `calls` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/WebProxyConfig