---
source_file: "gateway/tests/test_ssh_write_file_endpoint.py"
type: "code"
community: ".test_write_file_non_numeric_stdout_falls_back_to_zero_bytes"
location: "L549"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/test_write_file_non_numeric_stdout_falls_back_to_zero_bytes
---

# .test_write_file_oserror_from_subprocess()

## Connections
- [[SSHProxy]] - `calls` [EXTRACTED]
- [[TestSSHProxyWriteFileTransport]] - `method` [EXTRACTED]
- [[_b64()]] - `calls` [EXTRACTED]
- [[asyncio_46]] - `references` [EXTRACTED]
- [[fake_create_subprocess_exec()_2]] - `contains` [EXTRACTED]
- [[fake_create_subprocess_exec()_4]] - `indirect_call` [INFERRED]
- [[ssh binary missing  spawn failure surfaces as exit_code=-1 with the OSError…]] - `rationale_for` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/test_write_file_non_numeric_stdout_falls_back_to_zero_bytes
