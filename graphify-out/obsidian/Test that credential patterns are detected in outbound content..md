---
source_file: "gateway/tests/test_credential_isolation.py"
type: "rationale"
community: ".get_or_create_group_session()"
location: "L97"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/get_or_create_group_session
---

# Test that credential patterns are detected in outbound content.

## Connections
- [[TestCredentialLeakDetection]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/get_or_create_group_session