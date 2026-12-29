---
source_file: "gateway/tests/test_discover_upstream_versions.py"
type: "rationale"
community: "test_security_toolchain.py"
location: "L210"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/test_security_toolchainpy
---

# A fetch that never returns must not hang the unattended run.      2026-10-16: th

## Connections
- [[TestCallWithDeadline]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/test_security_toolchainpy