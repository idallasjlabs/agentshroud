---
type: community
members: 2
---

# MCP Proxy Errors

**Members:** 2 nodes

## Members
- [[.test_dynamic_bot_hostname_redaction()]] - code - gateway/tests/test_prompt_protection.py
- [[Test that dynamically registered bot hostnames are redacted.]] - rationale - gateway/tests/test_prompt_protection.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/MCP_Proxy_Errors
SORT file.name ASC
```

## Connections to other communities
- 1 edge to [[_COMMUNITY_plan_remediation()]]

## Top bridge nodes
- [[.test_dynamic_bot_hostname_redaction()]] - degree 2, connects to 1 community