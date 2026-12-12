---
source_file: "gateway/tests/test_docker_overload_guards.py"
type: "rationale"
community: "test_docker_overload_guards.py"
location: "L221"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/test_docker_overload_guardspy
---

# A timeout means overloaded, not a dead socket; a restart would not help.

## Connections
- [[test_slow_docker_does_not_bounce_colima()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/test_docker_overload_guardspy
