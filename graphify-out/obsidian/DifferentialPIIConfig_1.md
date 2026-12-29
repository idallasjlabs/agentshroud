---
source_file: "gateway/tests/test_differential_pii_detector.py"
type: "code"
community: "TestCollaboratorPromptClassifiers"
location: "L35"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/TestCollaboratorPromptClassifiers
---

# DifferentialPIIConfig

## Connections
- [[.test_cannot_set_tool_floor_above_prompt_floor()]] - `calls` [EXTRACTED]
- [[.test_cannot_set_tool_floor_below_minimum()]] - `calls` [EXTRACTED]
- [[.test_redact_on_hit_false_preserves_original()]] - `calls` [EXTRACTED]
- [[.test_tool_specific_floor_override()]] - `calls` [EXTRACTED]
- [[DifferentialPIIConfig]] - `uses` [INFERRED]
- [[DifferentialPIIDetector]] - `uses` [INFERRED]
- [[PIIHit]] - `uses` [INFERRED]
- [[PIIHitSeverity]] - `uses` [INFERRED]
- [[default_config()]] - `references` [EXTRACTED]
- [[detector()]] - `references` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/TestCollaboratorPromptClassifiers