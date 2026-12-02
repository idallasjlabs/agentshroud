---
source_file: "gateway/security/encrypted_store.py"
type: "code"
community: "Community 100"
location: "L58"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/Community_100
---

# EncryptedStore

## Connections
- [[.__init__()_11]] - `method` [EXTRACTED]
- [[._derive_key()]] - `method` [EXTRACTED]
- [[._resolve_secret()]] - `method` [EXTRACTED]
- [[.decrypt()]] - `method` [EXTRACTED]
- [[.decrypt_b64()]] - `method` [EXTRACTED]
- [[.decrypt_json()]] - `method` [EXTRACTED]
- [[.decrypt_str()]] - `method` [EXTRACTED]
- [[.encrypt()]] - `method` [EXTRACTED]
- [[.encrypt_b64()]] - `method` [EXTRACTED]
- [[.get_blob_key_id()]] - `method` [EXTRACTED]
- [[.rotate()]] - `calls` [EXTRACTED]
- [[.setup_method()_4]] - `calls` [EXTRACTED]
- [[.store()]] - `calls` [EXTRACTED]
- [[.test_custom_key_id()]] - `calls` [EXTRACTED]
- [[.test_encrypt_decrypt_still_works_after_zeroing()]] - `calls` [EXTRACTED]
- [[.test_encrypted_store_constant_time()]] - `calls` [INFERRED]
- [[.test_encrypted_store_error_no_key_leak()]] - `calls` [INFERRED]
- [[.test_env_var_secret()]] - `calls` [EXTRACTED]
- [[.test_file_secret()]] - `calls` [EXTRACTED]
- [[.test_key_rotation_auto_increment()]] - `calls` [EXTRACTED]
- [[.test_key_rotation_with_zeroing()]] - `calls` [EXTRACTED]
- [[.test_no_secret_raises()]] - `calls` [EXTRACTED]
- [[.test_wrong_key_fails()_1]] - `calls` [EXTRACTED]
- [[.test_wrong_key_fails()]] - `calls` [EXTRACTED]
- [[AES-256-GCM encrypted storage with key derivation and rotation support.]] - `rationale_for` [EXTRACTED]
- [[TestCryptography]] - `uses` [INFERRED]
- [[TestEncryptedStore]] - `uses` [INFERRED]
- [[TestInfoLeakage]] - `uses` [INFERRED]
- [[TestSecureZero]] - `uses` [INFERRED]
- [[TestTimingAttacks]] - `uses` [INFERRED]
- [[encrypted_store()]] - `uses` [INFERRED]
- [[encrypted_store.py]] - `contains` [EXTRACTED]
- [[lifespan()]] - `uses` [INFERRED]
- [[lifespan.py]] - `imports` [EXTRACTED]
- [[test_security_audit.py]] - `imports` [EXTRACTED]
- [[test_security_hardening.py]] - `imports` [EXTRACTED]
- [[test_security_integration.py]] - `imports` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/Community_100