---
source_file: "scripts/migrate-cve-registry-ghsa.py"
type: "rationale"
community: "KeyRotationConfig"
location: "L361"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/KeyRotationConfig
---

# Rewrite every ``"id": "<old>"`` line and set ghsa_id/cve_id right after it.

## Connections
- [[rewrite_registry_text()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/KeyRotationConfig