---
source_file: "gateway/tests/test_discover_upstream_versions.py"
type: "rationale"
community: "test_security_toolchain.py"
location: "L237"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/test_security_toolchainpy
---

# Every Docker Hub failure on marvin was on IPv6; curl -4 was 100% clean.

## Connections
- [[TestIPv4Only]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/test_security_toolchainpy