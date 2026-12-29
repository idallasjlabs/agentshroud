---
source_file: "gateway/inbound_edge/edge_jwt.py"
type: "rationale"
community: "main.rs"
location: "L120"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/mainrs
---

# Edge-side pre-screen: signature, alg, iss, aud, exp. No revocation check.

## Connections
- [[verify_signature_only()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/mainrs