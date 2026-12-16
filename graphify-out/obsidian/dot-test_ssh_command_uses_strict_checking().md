---
source_file: "gateway/tests/test_security_fixes.py"
type: "code"
community: "ingest_api/main.py"
location: "L62"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/ingest_api/mainpy
---

# .test_ssh_command_uses_strict_checking()

## Connections
- [[SSH execute builds command with StrictHostKeyChecking=yes]] - `rationale_for` [EXTRACTED]
- [[SSHConfig]] - `calls` [EXTRACTED]
- [[SSHHostConfig]] - `calls` [EXTRACTED]
- [[SSHProxy]] - `calls` [EXTRACTED]
- [[TestSSHStrictHostKeyChecking]] - `method` [EXTRACTED]
- [[asyncio_55]] - `references` [EXTRACTED]
- [[mock_create_subprocess()]] - `indirect_call` [INFERRED]

#graphify/code #graphify/EXTRACTED #community/ingest_api/mainpy
