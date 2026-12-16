---
source_file: "gateway/tests/test_llm_proxy_local_parity.py"
type: "code"
community: "test_resource_guard_limits.py"
location: "L480"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/test_resource_guard_limitspy
---

# test_resource_guard_vram_headroom_check_raises_on_insufficient_vram()

## Connections
- [[ResourceGuard]] - `calls` [EXTRACTED]
- [[ResourceLimits]] - `calls` [EXTRACTED]
- [[VRAMHeadroomError]] - `uses` [INFERRED]
- [[check_vram_headroom raises VRAMHeadroomError when estimated VRAM exceeds budget.]] - `rationale_for` [EXTRACTED]
- [[test_llm_proxy_local_parity.py]] - `contains` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/test_resource_guard_limitspy
