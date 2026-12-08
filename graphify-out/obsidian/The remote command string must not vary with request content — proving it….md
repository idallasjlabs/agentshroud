---
source_file: "gateway/tests/test_ssh_write_file_endpoint.py"
type: "rationale"
community: ".test_write_file_non_numeric_stdout_falls_back_to_zero_bytes"
location: "L484"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/test_write_file_non_numeric_stdout_falls_back_to_zero_bytes
---

# The remote command string must not vary with request content — proving it…

## Connections
- [[dot-test_write_file_remote_command_is_identical_across_calls()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/test_write_file_non_numeric_stdout_falls_back_to_zero_bytes
