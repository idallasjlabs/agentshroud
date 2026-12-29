---
source_file: "gateway/tests/test_security_hardening.py"
type: "rationale"
community: "ToolACLEnforcer"
location: "L804"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/ToolACLEnforcer
---

# Zero-width chars between letters should not bypass detection.

## Connections
- [[.test_zero_width_evasion()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/ToolACLEnforcer