---
source_file: "gateway/security/audit_store.py"
type: "rationale"
community: "test_ptt_state.c"
location: "L104"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/test_ptt_statec
---

# Compute SHA-256 hash of event content (excluding hashes).

## Connections
- [[.compute_content_hash()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/test_ptt_statec