---
source_file: "gateway/tests/test_ssh_write_file_endpoint.py"
type: "rationale"
community: ".test_write_file_non_numeric_stdout_falls_back_to_zero_bytes"
location: "L565"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/test_write_file_non_numeric_stdout_falls_back_to_zero_bytes
---

# If the remote script exits 0 but its stdout isn't a parseable integer,…

## Connections
- [[dot-test_write_file_non_numeric_stdout_falls_back_to_zero_bytes()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/test_write_file_non_numeric_stdout_falls_back_to_zero_bytes
