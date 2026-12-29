---
source_file: "gateway/inbound_edge/edge_jwt.py"
type: "rationale"
community: "_t()"
location: "L120"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/_t
---

# Edge-side pre-screen: signature, alg, iss, aud, exp. No revocation check.

## Connections
- [[verify_signature_only()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/_t