---
source_file: "gateway/tests/test_us_ssn_regex_tightened.py"
type: "rationale"
community: "SSH Proxy Errors"
location: "L52"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/SSH_Proxy_Errors
---

# SSN at the very start of a string (no preceding character) is still flagged.

## Connections
- [[test_ssn_at_start_of_string_still_flagged()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/SSH_Proxy_Errors