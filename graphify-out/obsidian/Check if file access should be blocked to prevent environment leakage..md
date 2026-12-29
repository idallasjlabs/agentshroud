---
source_file: "gateway/security/env_guard.py"
type: "rationale"
community: "AuditExporter"
location: "L99"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/AuditExporter
---

# Check if file access should be blocked to prevent environment leakage.

## Connections
- [[.check_file_access()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/AuditExporter