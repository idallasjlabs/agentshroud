---
type: community
members: 2
---

# ADR-002: Default-Allow Security Philosophy

**Members:** 2 nodes

## Members
- [[.test_comprehensive_attack_scenarios()]] - code - gateway/tests/test_outbound_filter.py
- [[Test against realistic attack scenarios.]] - rationale - gateway/tests/test_outbound_filter.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/ADR-002_Default-Allow_Security_Philosophy
SORT file.name ASC
```

## Connections to other communities
- 1 edge to [[_COMMUNITY_EgressApprovalQueue]]

## Top bridge nodes
- [[.test_comprehensive_attack_scenarios()]] - degree 2, connects to 1 community