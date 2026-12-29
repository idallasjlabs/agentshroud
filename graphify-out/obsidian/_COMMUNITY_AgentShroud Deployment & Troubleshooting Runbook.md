---
type: community
members: 2
---

# AgentShroud Deployment & Troubleshooting Runbook

**Members:** 2 nodes

## Members
- [[Fieldflare and other no-auth local backends are left untouched.]] - rationale - gateway/tests/test_llm_proxy_local_parity.py
- [[test_local_backend_headers_no_auth_for_fieldflare()]] - code - gateway/tests/test_llm_proxy_local_parity.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/AgentShroud_Deployment__Troubleshooting_Runbook
SORT file.name ASC
```

## Connections to other communities
- 1 edge to [[_COMMUNITY_test_voice_gateway.py]]

## Top bridge nodes
- [[test_local_backend_headers_no_auth_for_fieldflare()]] - degree 2, connects to 1 community