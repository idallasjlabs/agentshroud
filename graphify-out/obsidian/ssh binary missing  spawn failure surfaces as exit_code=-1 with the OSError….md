---
source_file: "gateway/tests/test_ssh_write_file_endpoint.py"
type: "rationale"
community: ".test_write_file_non_numeric_stdout_falls_back_to_zero_bytes"
location: "L550"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/test_write_file_non_numeric_stdout_falls_back_to_zero_bytes
---

# ssh binary missing / spawn failure surfaces as exit_code=-1 with the OSError…

## Connections
- [[dot-test_write_file_oserror_from_subprocess()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/test_write_file_non_numeric_stdout_falls_back_to_zero_bytes
