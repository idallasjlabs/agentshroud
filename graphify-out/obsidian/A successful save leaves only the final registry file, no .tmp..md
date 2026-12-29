---
source_file: "gateway/tests/test_session_manager.py"
type: "rationale"
community: "migrate-cve-registry-ghsa.py"
location: "L345"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/migrate-cve-registry-ghsapy
---

# A successful save leaves only the final registry file, no *.tmp.

## Connections
- [[.test_no_temp_files_left_behind()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/migrate-cve-registry-ghsapy