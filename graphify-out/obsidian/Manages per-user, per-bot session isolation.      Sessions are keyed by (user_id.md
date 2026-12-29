---
source_file: "gateway/security/session_manager.py"
type: "rationale"
community: "migrate-cve-registry-ghsa.py"
location: "L122"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/migrate-cve-registry-ghsapy
---

# Manages per-user, per-bot session isolation.      Sessions are keyed by (user_id

## Connections
- [[UserSessionManager]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/migrate-cve-registry-ghsapy