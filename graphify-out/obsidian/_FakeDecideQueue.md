---
source_file: "gateway/tests/test_soc_router_coverage.py"
type: "code"
community: "ApprovalRequest"
location: "L1504"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/ApprovalRequest
---

# _FakeDecideQueue

## Connections
- [[.__init__()_217]] - `method` [EXTRACTED]
- [[.get_pending()_2]] - `method` [EXTRACTED]
- [[ApprovalMode]] - `uses` [INFERRED]
- [[ApprovalQueueItem_3]] - `uses` [INFERRED]
- [[Mirrors EnhancedApprovalQueue's public surface (gatewayapproval_queueenhanced_]] - `rationale_for` [EXTRACTED]
- [[Role_1]] - `uses` [INFERRED]
- [[test_approvals_approve_calls_decide()]] - `calls` [EXTRACTED]
- [[test_approvals_body_optional()]] - `calls` [EXTRACTED]
- [[test_approvals_deny_calls_decide()]] - `calls` [EXTRACTED]
- [[test_approvals_mfa_required_is_403()]] - `calls` [EXTRACTED]
- [[test_approvals_pending_uses_get_pending()]] - `calls` [EXTRACTED]
- [[test_approvals_unexpected_error_is_500()]] - `calls` [EXTRACTED]
- [[test_approvals_unknown_id_is_404()]] - `calls` [EXTRACTED]
- [[test_soc_router_coverage.py]] - `contains` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/ApprovalRequest