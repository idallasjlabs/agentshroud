---
source_file: "gateway/tests/test_llm_proxy_local_parity.py"
type: "rationale"
community: "._is_local_oom()"
location: "L539"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/_is_local_oom
---

# VRAMHeadroomError must be a distinct exception, not a subclass of ResourceWarnin

## Connections
- [[test_vram_headroom_error_is_not_resource_warning()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/_is_local_oom