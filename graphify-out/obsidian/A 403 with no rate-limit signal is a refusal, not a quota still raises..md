---
source_file: "gateway/tests/test_sync_cve_registry_ghsa.py"
type: "rationale"
community: "check-vendor-compat.sh"
location: "L764"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/check-vendor-compatsh
---

# A 403 with no rate-limit signal is a refusal, not a quota: still raises.

## Connections
- [[.test_plain_403_is_still_a_failure()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/check-vendor-compatsh