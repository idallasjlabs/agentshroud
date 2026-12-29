---
source_file: "gateway/tests/test_security_audit_advanced.py"
type: "rationale"
community: "TestNewPatternsV080"
location: "L45"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/TestNewPatternsV080
---

# Encryption/decryption time should not leak plaintext length.

## Connections
- [[.test_encrypted_store_constant_time()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/TestNewPatternsV080