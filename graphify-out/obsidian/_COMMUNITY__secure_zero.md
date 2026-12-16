---
type: community
members: 25
---

# _secure_zero

**Members:** 25 nodes

## Members
- [[dot-_derive_key()]] - code - gateway/security/encrypted_store.py
- [[dot-decrypt()]] - code - gateway/security/encrypted_store.py
- [[dot-decrypt_b64()]] - code - gateway/security/encrypted_store.py
- [[dot-decrypt_json()]] - code - gateway/security/encrypted_store.py
- [[dot-decrypt_str()]] - code - gateway/security/encrypted_store.py
- [[dot-encrypt()]] - code - gateway/security/encrypted_store.py
- [[dot-encrypt_b64()]] - code - gateway/security/encrypted_store.py
- [[dot-rotate()]] - code - gateway/security/encrypted_store.py
- [[dot-test_encrypt_decrypt_still_works_after_zeroing()]] - code - gateway/tests/test_security_hardening.py
- [[dot-test_key_rotation_with_zeroing()]] - code - gateway/tests/test_security_hardening.py
- [[dot-test_secure_zero_bytearray()]] - code - gateway/tests/test_security_hardening.py
- [[dot-test_secure_zero_empty()]] - code - gateway/tests/test_security_hardening.py
- [[Best-effort zeroing of key material using ctypes.memset. Works on bytearray and…]] - rationale - gateway/security/encrypted_store.py
- [[Decrypt a base64-encoded blob.]] - rationale - gateway/security/encrypted_store.py
- [[Decrypt an AES-256-GCM encrypted blob. Args blob The encrypted blob from…]] - rationale - gateway/security/encrypted_store.py
- [[Decrypt and return as UTF-8 string.]] - rationale - gateway/security/encrypted_store.py
- [[Decrypt and return as parsed JSON dict.]] - rationale - gateway/security/encrypted_store.py
- [[Derive a 256-bit key from master secret using PBKDF2-HMAC-SHA256.]] - rationale - gateway/security/encrypted_store.py
- [[Encrypt and return as base64-encoded string.]] - rationale - gateway/security/encrypted_store.py
- [[Encrypt data using AES-256-GCM. Args data String, bytes, or dict (JSON-…]] - rationale - gateway/security/encrypted_store.py
- [[Ensure zeroing doesn't break normal encryptdecrypt flow.]] - rationale - gateway/tests/test_security_hardening.py
- [[Re-encrypt blobs with a new master secret. Args blobs List of encrypted blobs…]] - rationale - gateway/security/encrypted_store.py
- [[TestSecureZero]] - code - gateway/tests/test_security_hardening.py
- [[Tests for key material zeroing (C2 fix).]] - rationale - gateway/tests/test_security_hardening.py
- [[_secure_zero()]] - code - gateway/security/encrypted_store.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/_secure_zero
SORT file.name ASC
```

## Connections to other communities
- 11 edges to [[_COMMUNITY_EncryptedStore]]
- 3 edges to [[_COMMUNITY_test_security_audit.py]]

## Top bridge nodes
- [[TestSecureZero]] - degree 7, connects to 2 communities
- [[_secure_zero()]] - degree 9, connects to 1 community
- [[dot-decrypt()]] - degree 8, connects to 1 community
- [[dot-_derive_key()]] - degree 5, connects to 1 community
- [[dot-encrypt()]] - degree 5, connects to 1 community
