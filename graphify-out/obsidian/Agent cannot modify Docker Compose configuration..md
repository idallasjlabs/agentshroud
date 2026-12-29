---
source_file: "gateway/tests/test_privilege_separation.py"
type: "rationale"
community: "TelegramAPIProxy"
location: "L146"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/TelegramAPIProxy
---

# Agent cannot modify Docker Compose configuration.

## Connections
- [[.test_docker_compose_write_blocked()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/TelegramAPIProxy