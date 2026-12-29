---
type: community
members: 2
---

# ADR-007: Zero-Config Security (docker-compose up

**Members:** 2 nodes

## Members
- [[.test_collaborator_form_high_risk_leakage_text_is_normalized()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[Collaborator form payload with raw toolfile leakage markers should be blocked.]] - rationale - gateway/tests/test_telegram_proxy_outbound.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/ADR-007_Zero-Config_Security_docker-compose_up
SORT file.name ASC
```

## Connections to other communities
- 1 edge to [[_COMMUNITY_asyncio]]
- 1 edge to [[_COMMUNITY_GroupRoleResolver]]
- 1 edge to [[_COMMUNITY_SlackAPIProxy]]

## Top bridge nodes
- [[.test_collaborator_form_high_risk_leakage_text_is_normalized()]] - degree 4, connects to 3 communities