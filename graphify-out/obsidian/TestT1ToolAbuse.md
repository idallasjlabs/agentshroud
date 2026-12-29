---
source_file: "gateway/tests/test_edge_pipeline.py"
type: "code"
community: "SessionManager"
location: "L226"
tags:
  - graphify/code
  - graphify/INFERRED
  - community/SessionManager
---

# TestT1ToolAbuse

## Connections
- [[.test_benign_read_call_dispatches()]] - `method` [EXTRACTED]
- [[.test_encoded_injection_blocked()]] - `method` [EXTRACTED]
- [[.test_extra_argument_rejected()]] - `method` [EXTRACTED]
- [[.test_injection_in_arguments_blocked()]] - `method` [EXTRACTED]
- [[.test_principal_is_never_the_owner()]] - `method` [EXTRACTED]
- [[.test_tool_not_in_vendor_profile()]] - `method` [EXTRACTED]
- [[.test_unknown_tool_denied_and_audited()]] - `method` [EXTRACTED]
- [[ApprovalQueueConfig_2]] - `uses` [INFERRED]
- [[ApprovalStore_1]] - `uses` [INFERRED]
- [[AuditStore_1]] - `uses` [INFERRED]
- [[CanaryTripwire]] - `uses` [INFERRED]
- [[EdgeApprovals]] - `uses` [INFERRED]
- [[EdgeCallPipeline]] - `uses` [INFERRED]
- [[EdgeDeps]] - `uses` [INFERRED]
- [[EncodingDetector]] - `uses` [INFERRED]
- [[EnhancedApprovalQueue]] - `uses` [INFERRED]
- [[EnvelopeSigner_1]] - `uses` [INFERRED]
- [[LockdownLevel_1]] - `uses` [INFERRED]
- [[MFAGuard_2]] - `uses` [INFERRED]
- [[ObsidianVault]] - `uses` [INFERRED]
- [[PIIConfig]] - `uses` [INFERRED]
- [[PIISanitizer]] - `uses` [INFERRED]
- [[ProgressiveLockdown]] - `uses` [INFERRED]
- [[PromptGuard]] - `uses` [INFERRED]
- [[TokenService]] - `uses` [INFERRED]
- [[ToolRiskConfig_1]] - `uses` [INFERRED]
- [[test_edge_pipeline.py]] - `contains` [EXTRACTED]

#graphify/code #graphify/INFERRED #community/SessionManager