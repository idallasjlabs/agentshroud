---
source_file: "gateway/security/session_manager.py"
type: "rationale"
community: "migrate-cve-registry-ghsa.py"
location: "L244"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/migrate-cve-registry-ghsapy
---

# Validate and sanitize user_id to prevent path traversal.          Only allows al

## Connections
- [[._validate_user_id()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/migrate-cve-registry-ghsapy