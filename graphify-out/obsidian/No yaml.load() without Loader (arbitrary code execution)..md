---
source_file: "gateway/tests/test_security_audit_advanced.py"
type: "rationale"
community: "TestNewPatternsV080"
location: "L643"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/TestNewPatternsV080
---

# No yaml.load() without Loader (arbitrary code execution).

## Connections
- [[.test_no_yaml_unsafe_load()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/TestNewPatternsV080