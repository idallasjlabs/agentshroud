---
source_file: "gateway/tests/test_sync_cve_registry_ghsa.py"
type: "rationale"
community: "check-vendor-compat.sh"
location: "L791"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/check-vendor-compatsh
---

# Deferred has its own exit code and is written down: never a silent pass.

## Connections
- [[.test_deferred_feed_exits_3_and_says_so()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/check-vendor-compatsh