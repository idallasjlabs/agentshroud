---
source_file: "gateway/tests/test_privilege_separation.py"
type: "rationale"
community: "api.py"
location: "L118"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/apipy
---

# Agent cannot modify system prompt files.

## Connections
- [[.test_system_prompt_write_blocked()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/apipy