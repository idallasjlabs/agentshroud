---
source_file: "gateway/proxy/collaborator_greeter.py"
type: "rationale"
community: "AuditChain"
location: "L71"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/AuditChain
---

# Greet user if cooldown has expired. Returns True when greeting was sent.

## Connections
- [[.maybe_greet()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/AuditChain