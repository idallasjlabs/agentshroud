---
source_file: "gateway/tests/test_session_manager.py"
type: "rationale"
community: "migrate-cve-registry-ghsa.py"
location: "L351"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/migrate-cve-registry-ghsapy
---

# A corrupt/partial registry file must not crash construction.

## Connections
- [[.test_load_tolerates_corrupt_registry()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/migrate-cve-registry-ghsapy