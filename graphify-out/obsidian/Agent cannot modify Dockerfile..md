---
source_file: "gateway/tests/test_privilege_separation.py"
type: "rationale"
community: "api.py"
location: "L154"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/apipy
---

# Agent cannot modify Dockerfile.

## Connections
- [[.test_dockerfile_write_blocked()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/apipy