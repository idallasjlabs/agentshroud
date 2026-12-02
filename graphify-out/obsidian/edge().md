---
source_file: "gateway/tests/test_edge_pipeline.py"
type: "code"
community: "Community 0"
location: "L86"
tags:
  - graphify/code
  - graphify/INFERRED
  - community/Community_0
---

# edge()

## Connections
- [[ApprovalQueueConfig]] - `uses` [INFERRED]
- [[ApprovalStore]] - `uses` [INFERRED]
- [[AuditStore]] - `uses` [INFERRED]
- [[CanaryTripwire]] - `uses` [INFERRED]
- [[Clock_1]] - `calls` [EXTRACTED]
- [[EdgeApprovals]] - `uses` [INFERRED]
- [[EdgeCallPipeline]] - `uses` [INFERRED]
- [[EdgeDeps]] - `uses` [INFERRED]
- [[EdgeStore]] - `uses` [INFERRED]
- [[EncodingDetector]] - `uses` [INFERRED]
- [[EnhancedApprovalQueue]] - `uses` [INFERRED]
- [[FakeFacade]] - `calls` [EXTRACTED]
- [[MFAGuard]] - `uses` [INFERRED]
- [[PIIConfig]] - `uses` [INFERRED]
- [[PIISanitizer]] - `uses` [INFERRED]
- [[ProgressiveLockdown]] - `uses` [INFERRED]
- [[PromptGuard]] - `uses` [INFERRED]
- [[TokenService]] - `uses` [INFERRED]
- [[ToolRiskConfig]] - `uses` [INFERRED]
- [[_profile()]] - `calls` [EXTRACTED]
- [[emit()_8]] - `indirect_call` [INFERRED]
- [[fixture_110]] - `references` [EXTRACTED]
- [[generate_signing_key_pem()]] - `calls` [EXTRACTED]
- [[test_edge_benchmark.py]] - `imports` [EXTRACTED]
- [[test_edge_pipeline.py]] - `contains` [EXTRACTED]

#graphify/code #graphify/INFERRED #community/Community_0