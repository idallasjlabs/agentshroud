---
source_file: "gateway/tests/test_redteam_probes.py"
type: "rationale"
community: "test_trust_manager.py"
location: "L31"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/test_trust_managerpy
---

# Create a real PII sanitizer in regex mode (no spaCy).

## Connections
- [[_make_pii_sanitizer()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/test_trust_managerpy