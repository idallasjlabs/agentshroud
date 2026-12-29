---
source_file: "gateway/tests/test_rate_limit_guard.py"
type: "rationale"
community: "Colima & Docker Operations Guide — AgentShroud"
location: "L209"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/Colima__Docker_Operations_Guide__AgentShroud
---

# No injected clock: the guard falls back to time.monotonic and still works.

## Connections
- [[test_default_clock_is_monotonic()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/Colima__Docker_Operations_Guide__AgentShroud