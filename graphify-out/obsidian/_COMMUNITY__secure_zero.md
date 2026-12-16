---
type: community
members: 17
---

# _secure_zero

**Members:** 17 nodes

## Members
- [[dot-_derive_key()]] - code - gateway/security/encrypted_store.py
- [[dot-encrypt()]] - code - gateway/security/encrypted_store.py
- [[dot-encrypt_b64()]] - code - gateway/security/encrypted_store.py
- [[dot-test_encrypt_decrypt_still_works_after_zeroing()]] - code - gateway/tests/test_security_hardening.py
- [[dot-test_key_rotation_with_zeroing()]] - code - gateway/tests/test_security_hardening.py
- [[dot-test_secure_zero_bytearray()]] - code - gateway/tests/test_security_hardening.py
- [[dot-test_secure_zero_empty()]] - code - gateway/tests/test_security_hardening.py
- [[Best-effort zeroing of key material using ctypes.memset. Works on bytearray and…]] - rationale - gateway/security/encrypted_store.py
- [[Derive a 256-bit key from master secret using PBKDF2-HMAC-SHA256.]] - rationale - gateway/security/encrypted_store.py
- [[Encrypt and return as base64-encoded string.]] - rationale - gateway/security/encrypted_store.py
- [[Encrypt data using AES-256-GCM. Args data String, bytes, or dict (JSON-…]] - rationale - gateway/security/encrypted_store.py
- [[Encrypted Memory Store — AES-256-GCM encryption for data at rest. Provides…]] - rationale - gateway/security/encrypted_store.py
- [[Ensure zeroing doesn't break normal encryptdecrypt flow.]] - rationale - gateway/tests/test_security_hardening.py
- [[TestSecureZero]] - code - gateway/tests/test_security_hardening.py
- [[Tests for key material zeroing (C2 fix).]] - rationale - gateway/tests/test_security_hardening.py
- [[_secure_zero()]] - code - gateway/security/encrypted_store.py
- [[encrypted_store.py]] - code - gateway/security/encrypted_store.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/_secure_zero
SORT file.name ASC
```

## Connections to other communities
- 7 edges to [[_COMMUNITY_EncryptedStore]]
- 3 edges to [[_COMMUNITY_AgentRegistry]]
- 3 edges to [[_COMMUNITY_dot-decrypt]]
- 1 edge to [[_COMMUNITY_test_security_integration.py]]

## Top bridge nodes
- [[encrypted_store.py]] - degree 5, connects to 3 communities
- [[_secure_zero()]] - degree 9, connects to 2 communities
- [[TestSecureZero]] - degree 7, connects to 2 communities
- [[dot-_derive_key()]] - degree 5, connects to 2 communities
- [[dot-encrypt()]] - degree 5, connects to 1 community
