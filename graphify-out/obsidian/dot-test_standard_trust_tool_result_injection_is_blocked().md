---
source_file: "gateway/tests/test_pipeline_unit.py"
type: "code"
community: "TestKeyLeakDetection"
location: "L712"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/TestKeyLeakDetection
---

# .test_standard_trust_tool_result_injection_is_blocked()

## Connections
- [[dot-_blocking_prompt_guard()]] - `calls` [EXTRACTED]
- [[dot-_passthrough_pii()_1]] - `calls` [EXTRACTED]
- [[STANDARD-trust source also blocked — only FULL bypasses the block.]] - `rationale_for` [EXTRACTED]
- [[SecurityPipeline]] - `calls` [EXTRACTED]
- [[TestPromptGuardToolResultTrustGate]] - `method` [EXTRACTED]
- [[asyncio_22]] - `references` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/TestKeyLeakDetection
