---
source_file: "gateway/tests/test_soc_services_coverage.py"
type: "rationale"
community: "Community 41"
location: "L85"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/Community_41
---

# Intercept builtins.open for specific paths; delegate everything else.

## Connections
- [[_patch_open()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/Community_41