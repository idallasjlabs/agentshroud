---
source_file: "gateway/tests/test_soc_services_coverage.py"
type: "rationale"
community: "Crash Recovery"
location: "L43"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/Crash_Recovery
---

# Stand-in for socket.socket — records calls, never opens a real fd.

## Connections
- [[_FakeUnixSocket]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/Crash_Recovery