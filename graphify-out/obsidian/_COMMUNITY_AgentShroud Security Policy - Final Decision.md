---
type: community
members: 5
---

# AgentShroud Security Policy - Final Decision

**Members:** 5 nodes

## Members
- [[._assess_risk()]] - code - gateway/security/egress_approval.py
- [[.request_approval()]] - code - gateway/security/egress_approval.py
- [[Assess risk level for a domainport combination.          Returns             R]] - rationale - gateway/security/egress_approval.py
- [[Public risk assessment helper for managementAPI surfaces.]] - rationale - gateway/security/egress_approval.py
- [[Request approval for egress to a domainport.          Args             domain]] - rationale - gateway/security/egress_approval.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/AgentShroud_Security_Policy_-_Final_Decision
SORT file.name ASC
```

## Connections to other communities
- 2 edges to [[_COMMUNITY_troubleshooting]]
- 2 edges to [[_COMMUNITY_OpenClaw Setup Guide - agentshroud.ai Bot]]
- 1 edge to [[_COMMUNITY_test_e2e.py]]
- 1 edge to [[_COMMUNITY_test_llm_proxy_failover.py]]
- 1 edge to [[_COMMUNITY_Skill Technical Illustrator (TI)]]

## Top bridge nodes
- [[.request_approval()]] - degree 7, connects to 5 communities
- [[._assess_risk()]] - degree 5, connects to 2 communities