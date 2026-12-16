---
source_file: "gateway/tests/test_ssh_write_file_endpoint.py"
type: "code"
community: ".test_write_file_non_numeric_stdout_falls_back_to_zero_bytes"
location: "L436"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/test_write_file_non_numeric_stdout_falls_back_to_zero_bytes
---

# .test_write_file_sends_path_and_content_via_stdin()

## Connections
- [[SSHProxy]] - `calls` [EXTRACTED]
- [[TestSSHProxyWriteFileTransport]] - `method` [EXTRACTED]
- [[_b64()]] - `calls` [EXTRACTED]
- [[asyncio_46]] - `references` [EXTRACTED]
- [[communicate()_3]] - `contains` [EXTRACTED]
- [[fake_create_subprocess_exec()_4]] - `indirect_call` [INFERRED]
- [[kill()_3]] - `contains` [EXTRACTED]
- [[wait()_3]] - `contains` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/test_write_file_non_numeric_stdout_falls_back_to_zero_bytes
