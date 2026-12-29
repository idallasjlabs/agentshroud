---
type: community
members: 2
---

# AgentShroud Security Policy - Final Decision

**Members:** 2 nodes

## Members
- [[.test_collaborator_web_access_request_without_url_is_restricted_without_approval()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[Web access intent without explicit URL should remain restricted and not queue ap]] - rationale - gateway/tests/test_telegram_proxy_inbound.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/AgentShroud_Security_Policy_-_Final_Decision
SORT file.name ASC
```

## Connections to other communities
- 5 edges to [[_COMMUNITY_TelegramAPIProxy]]
- 1 edge to [[_COMMUNITY_MemoryIntegrityMonitor]]

## Top bridge nodes
- [[.test_collaborator_web_access_request_without_url_is_restricted_without_approval()]] - degree 7, connects to 2 communities