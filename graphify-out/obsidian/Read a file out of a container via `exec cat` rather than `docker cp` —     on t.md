---
source_file: "scripts/export-bot-conversations.py"
type: "rationale"
community: "check_upstream_cves()"
location: "L61"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/check_upstream_cves
---

# Read a file out of a container via `exec cat` rather than `docker cp` —     on t

## Connections
- [[_docker_read_file()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/check_upstream_cves