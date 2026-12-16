---
source_file: "gateway/tests/test_ssh_write_file_endpoint.py"
type: "code"
community: ".test_write_file_non_numeric_stdout_falls_back_to_zero_bytes"
location: "L483"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/test_write_file_non_numeric_stdout_falls_back_to_zero_bytes
---

# .test_write_file_remote_command_is_identical_across_calls()

## Connections
- [[SSHProxy]] - `calls` [EXTRACTED]
- [[TestSSHProxyWriteFileTransport]] - `method` [EXTRACTED]
- [[The remote command string must not vary with request content — proving it…]] - `rationale_for` [EXTRACTED]
- [[_b64()]] - `calls` [EXTRACTED]
- [[asyncio_46]] - `references` [EXTRACTED]
- [[communicate()_2]] - `contains` [EXTRACTED]
- [[fake_create_subprocess_exec()_3]] - `contains` [EXTRACTED]
- [[fake_create_subprocess_exec()_4]] - `indirect_call` [INFERRED]
- [[kill()_2]] - `contains` [EXTRACTED]
- [[wait()_2]] - `contains` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/test_write_file_non_numeric_stdout_falls_back_to_zero_bytes
