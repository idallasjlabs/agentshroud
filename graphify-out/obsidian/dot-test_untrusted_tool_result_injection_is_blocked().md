---
source_file: "gateway/tests/test_pipeline_unit.py"
type: "code"
community: "TestKeyLeakDetection"
location: "L699"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/TestKeyLeakDetection
---

# .test_untrusted_tool_result_injection_is_blocked()

## Connections
- [[dot-_blocking_prompt_guard()]] - `calls` [EXTRACTED]
- [[dot-_passthrough_pii()_1]] - `calls` [EXTRACTED]
- [[SecurityPipeline]] - `calls` [EXTRACTED]
- [[TestPromptGuardToolResultTrustGate]] - `method` [EXTRACTED]
- [[UNTRUSTED source tool-result injection scan blocks as before (CVE-2026-31045).]] - `rationale_for` [EXTRACTED]
- [[asyncio_22]] - `references` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/TestKeyLeakDetection
