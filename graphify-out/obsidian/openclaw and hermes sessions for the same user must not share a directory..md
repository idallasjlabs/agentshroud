---
source_file: "gateway/tests/test_session_manager.py"
type: "rationale"
community: "migrate-cve-registry-ghsa.py"
location: "L202"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/migrate-cve-registry-ghsapy
---

# openclaw and hermes sessions for the same user must not share a directory.

## Connections
- [[.test_different_bots_get_different_workspace_dirs()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/migrate-cve-registry-ghsapy