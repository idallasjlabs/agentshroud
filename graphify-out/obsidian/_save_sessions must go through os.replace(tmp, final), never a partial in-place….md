---
source_file: "gateway/tests/test_session_manager.py"
type: "rationale"
community: "TestMultiBotIsolation"
location: "L321"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/TestMultiBotIsolation
---

# _save_sessions must go through os.replace(tmp, final), never a partial in-place…

## Connections
- [[dot-test_save_uses_atomic_replace()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/TestMultiBotIsolation
