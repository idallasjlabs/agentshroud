---
source_file: "gateway/security/egress_approval.py"
type: "rationale"
community: "llm_proxy.py"
location: "L205"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/llm_proxypy
---

# Pre-approve known service domains at startup without interactive prompts.

## Connections
- [[.preload_permanent_rules()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/llm_proxypy