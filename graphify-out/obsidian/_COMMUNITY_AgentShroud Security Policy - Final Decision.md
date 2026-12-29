---
type: community
members: 12
---

# AgentShroud Security Policy - Final Decision

**Members:** 12 nodes

## Members
- [[._assess_risk()]] - code - gateway/security/egress_approval.py
- [[.request_approval()]] - code - gateway/security/egress_approval.py
- [[.test_cleanup_expired_requests()]] - code - gateway/tests/test_egress_approval.py
- [[Assess risk level for a domainport combination.          Returns             R]] - rationale - gateway/security/egress_approval.py
- [[EgressRequest]] - code - gateway/security/egress_approval.py
- [[Public risk assessment helper for managementAPI surfaces.]] - rationale - gateway/security/egress_approval.py
- [[Represents a pending egress approval request.]] - rationale - gateway/security/egress_approval.py
- [[Request approval for egress to a domainport.          Args             domain]] - rationale - gateway/security/egress_approval.py
- [[Risk assessment levels for egress requests.]] - rationale - gateway/security/egress_approval.py
- [[RiskLevel]] - code - gateway/security/egress_approval.py
- [[Test cleanup of expired pending requests.]] - rationale - gateway/tests/test_egress_approval.py
- [[egress_approval.py]] - code - gateway/security/egress_approval.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/AgentShroud_Security_Policy_-_Final_Decision
SORT file.name ASC
```

## Connections to other communities
- 4 edges to [[_COMMUNITY_auto_remediate_cves.py]]
- 3 edges to [[_COMMUNITY_test_security_audit.py]]
- 2 edges to [[_COMMUNITY_TrustManager]]
- 2 edges to [[_COMMUNITY_Telegram Formatting Rule (bold only, no headers]]
- 2 edges to [[_COMMUNITY_ToolACLEnforcer]]
- 2 edges to [[_COMMUNITY_Skill Technical Illustrator (TI)]]
- 2 edges to [[_COMMUNITY_troubleshooting]]
- 1 edge to [[_COMMUNITY_SSHProxy]]

## Top bridge nodes
- [[egress_approval.py]] - degree 9, connects to 6 communities
- [[.request_approval()]] - degree 7, connects to 4 communities
- [[RiskLevel]] - degree 6, connects to 3 communities
- [[EgressRequest]] - degree 6, connects to 2 communities
- [[._assess_risk()]] - degree 5, connects to 1 community