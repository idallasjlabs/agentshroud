---
source_file: "gateway/security/progressive_lockdown.py"
type: "code"
community: "ProgressiveLockdown"
location: "L44"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/ProgressiveLockdown
---

# LockdownLevel

## Connections
- [[dot-_action()]] - `references` [EXTRACTED]
- [[dot-_claim_notify()]] - `references` [EXTRACTED]
- [[dot-_effective_level()]] - `references` [EXTRACTED]
- [[dot-escalate_to()]] - `calls` [EXTRACTED]
- [[dot-level_of()]] - `references` [EXTRACTED]
- [[EdgeCallPipeline]] - `uses` [INFERRED]
- [[Enum_8]] - `inherits` [EXTRACTED]
- [[TestAgentsRegistry]] - `uses` [INFERRED]
- [[TestDecay]] - `uses` [INFERRED]
- [[TestEscalateTo]] - `uses` [INFERRED]
- [[TestPrincipalKeys]] - `uses` [INFERRED]
- [[TestProgressiveLockdownUnit]] - `uses` [INFERRED]
- [[TestT2Exfiltration]] - `uses` [INFERRED]
- [[TestT9Abuse]] - `uses` [INFERRED]
- [[_level_for_count()]] - `references` [EXTRACTED]
- [[_max_level()]] - `references` [EXTRACTED]
- [[_rank()]] - `uses` [INFERRED]
- [[call_pipeline.py]] - `imports` [EXTRACTED]
- [[progressive_lockdown.py]] - `contains` [EXTRACTED]
- [[str_3]] - `inherits` [EXTRACTED]
- [[test_edge_pipeline.py]] - `imports` [EXTRACTED]
- [[test_progressive_lockdown.py]] - `imports` [EXTRACTED]
- [[test_soc_edge.py]] - `imports` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/ProgressiveLockdown
