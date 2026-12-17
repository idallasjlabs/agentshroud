---
source_file: "gateway/tests/test_docker_overload_guards.py"
type: "rationale"
community: "Community 939"
location: "L229"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/Community_939
---

# A timeout means overloaded, not a dead socket; a restart would not help.

## Connections
- [[test_slow_docker_does_not_bounce_colima()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/Community_939