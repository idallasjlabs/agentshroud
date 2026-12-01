---
source_file: "gateway/tests/test_session_manager.py"
type: "code"
community: "TestMultiBotIsolation"
location: "L320"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/TestMultiBotIsolation
---

# .test_save_uses_atomic_replace()

## Connections
- [[TestAtomicRegistryWrites]] - `method` [EXTRACTED]
- [[_save_sessions must go through os.replace(tmp, final), never a partial in-place…]] - `rationale_for` [EXTRACTED]
- [[spy_replace()]] - `indirect_call` [INFERRED]

#graphify/code #graphify/EXTRACTED #community/TestMultiBotIsolation
