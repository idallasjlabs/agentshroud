---
source_file: "gateway/tests/test_security_audit_advanced.py"
type: "rationale"
community: "ingest_api/main.py"
location: "L81"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/ingest_api/mainpy
---

# PII scanning time should be roughly linear, not exponential.

## Connections
- [[dot-test_pii_scan_time_independent_of_content()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/ingest_api/mainpy
