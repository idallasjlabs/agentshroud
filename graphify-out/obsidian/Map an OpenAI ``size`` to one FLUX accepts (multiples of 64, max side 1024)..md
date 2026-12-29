---
source_file: "gateway/proxy/llm_proxy.py"
type: "rationale"
community: "ProgressiveLockdown"
location: "L86"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/ProgressiveLockdown
---

# Map an OpenAI ``size`` to one FLUX accepts (multiples of 64, max side 1024).

## Connections
- [[clamp_flux_size()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/ProgressiveLockdown