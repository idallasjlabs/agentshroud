---
source_file: "gateway/tests/test_rbac.py"
type: "rationale"
community: "TrustManager"
location: "L353"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/TrustManager
---

# Close sqlite-holding sub-modules so Python 3.13's GC does not         finalize t

## Connections
- [[.teardown_method()_4]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/TrustManager