---
source_file: "gateway/security/env_guard.py"
type: "rationale"
community: "AuditExporter"
location: "L201"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/AuditExporter
---

# Check if command contains patterns that could access environment.

## Connections
- [[._contains_env_access_patterns()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/AuditExporter