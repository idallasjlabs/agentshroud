---
source_file: "gateway/tests/test_security_audit_advanced.py"
type: "rationale"
community: "api.py"
location: "L128"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/apipy
---

# Unicode tricks shouldn't bypass PII detection.

## Connections
- [[.test_unicode_normalization_bypass()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/apipy