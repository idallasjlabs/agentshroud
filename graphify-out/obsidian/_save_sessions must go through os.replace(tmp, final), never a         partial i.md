---
source_file: "gateway/tests/test_session_manager.py"
type: "rationale"
community: "Core Security Principles"
location: "L321"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/Core_Security_Principles
---

# _save_sessions must go through os.replace(tmp, final), never a         partial i

## Connections
- [[.test_save_uses_atomic_replace()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/Core_Security_Principles