---
type: community
members: 12
---

# AgentShroud User Guide

**Members:** 12 nodes

## Members
- [[A vendor profile is invalid. The edge must not start.]] - rationale - gateway/inbound_edge/profiles.py
- [[Draft202012Validator]] - code - gateway/inbound_edge/profiles.py
- [[Load and validate every ``.yaml````.yml`` profile in ``directory``.      Rais]] - rationale - gateway/inbound_edge/profiles.py
- [[Path_1]] - code - gateway/inbound_edge/profiles.py
- [[ProfileError]] - code - gateway/inbound_edge/profiles.py
- [[ValueError]] - code
- [[_parse()]] - code - gateway/inbound_edge/profiles.py
- [[_schema_validator()]] - code - gateway/inbound_edge/profiles.py
- [[load_profiles()]] - code - gateway/inbound_edge/profiles.py
- [[profiles.py]] - code - gateway/inbound_edge/profiles.py
- [[test_command_center_has_agents_and_edge_tabs()]] - code - gateway/tests/test_soc_edge.py
- [[test_command_center_shows_deployment_and_connection()]] - code - gateway/tests/test_soc_edge.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/AgentShroud_User_Guide
SORT file.name ASC
```

## Connections to other communities
- 8 edges to [[_COMMUNITY__t()]]
- 4 edges to [[_COMMUNITY_test_trust_manager.py]]
- 3 edges to [[_COMMUNITY_ToolResultSanitizer]]
- 2 edges to [[_COMMUNITY_AgentTarget]]
- 1 edge to [[_COMMUNITY_test_a2a_policy.py]]
- 1 edge to [[_COMMUNITY_RateLimiter]]
- 1 edge to [[_COMMUNITY_IEC 62443 Compliance Matrix — AgentShroud]]
- 1 edge to [[_COMMUNITY__seed_cron]]

## Top bridge nodes
- [[profiles.py]] - degree 11, connects to 4 communities
- [[ValueError]] - degree 4, connects to 3 communities
- [[load_profiles()]] - degree 11, connects to 2 communities
- [[ProfileError]] - degree 6, connects to 1 community
- [[_parse()]] - degree 6, connects to 1 community