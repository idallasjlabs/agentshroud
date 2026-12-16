---
source_file: "gateway/security/scanner_integration.py"
type: "rationale"
community: "get_clamav_summary"
location: "L385"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/get_clamav_summary
---

# Return True if clamd Unix socket /tmp/clamd.ctl is connectable.

## Connections
- [[_is_clamd_running()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/get_clamav_summary
