---
source_file: "gateway/security/egress_approval.py"
type: "code"
community: "ToolACLEnforcer"
location: "L21"
tags:
  - graphify/code
  - graphify/INFERRED
  - community/ToolACLEnforcer
---

# ApprovalResult

## Connections
- [[.request_approval()]] - `references` [EXTRACTED]
- [[EgressFilter_2]] - `uses` [INFERRED]
- [[Enum]] - `inherits` [EXTRACTED]
- [[FakeAuditStore]] - `uses` [INFERRED]
- [[Result of an approval request.]] - `rationale_for` [EXTRACTED]
- [[TestAuditStorePersistence]] - `uses` [INFERRED]
- [[TestEgressApprovalAPI]] - `uses` [INFERRED]
- [[TestEgressApprovalQueue]] - `uses` [INFERRED]
- [[TestEgressAttempt]] - `uses` [INFERRED]
- [[TestEgressPolicy]] - `uses` [INFERRED]
- [[TestEnforceMode]] - `uses` [INFERRED]
- [[TestIPRules]] - `uses` [INFERRED]
- [[TestInteractiveApproval]] - `uses` [INFERRED]
- [[TestLogging]] - `uses` [INFERRED]
- [[TestMonitorMode_2]] - `uses` [INFERRED]
- [[TestOpenClawResearchDomainsAllowlisted]] - `uses` [INFERRED]
- [[TestPerAgentPolicy]] - `uses` [INFERRED]
- [[TestSMTPIMAPPorts]] - `uses` [INFERRED]
- [[TestURLParsing]] - `uses` [INFERRED]
- [[egress_approval.py]] - `contains` [EXTRACTED]

#graphify/code #graphify/INFERRED #community/ToolACLEnforcer