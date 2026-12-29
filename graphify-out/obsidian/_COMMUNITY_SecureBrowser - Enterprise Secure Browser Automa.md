---
type: community
members: 45
---

# SecureBrowser - Enterprise Secure Browser Automa

**Members:** 45 nodes

## Members
- [[.__init__()_91]] - code - gateway/security/encrypted_store.py
- [[._derive_key()]] - code - gateway/security/encrypted_store.py
- [[._resolve_secret()]] - code - gateway/security/encrypted_store.py
- [[.decrypt()]] - code - gateway/security/encrypted_store.py
- [[.decrypt_b64()]] - code - gateway/security/encrypted_store.py
- [[.decrypt_json()]] - code - gateway/security/encrypted_store.py
- [[.decrypt_str()]] - code - gateway/security/encrypted_store.py
- [[.encrypt()]] - code - gateway/security/encrypted_store.py
- [[.encrypt_b64()]] - code - gateway/security/encrypted_store.py
- [[.get_blob_key_id()]] - code - gateway/security/encrypted_store.py
- [[.rotate()]] - code - gateway/security/encrypted_store.py
- [[.store()_3]] - code - gateway/tests/test_security_audit.py
- [[.test_ciphertext_not_plaintext()]] - code - gateway/tests/test_security_audit.py
- [[.test_different_plaintexts_different_ciphertexts()]] - code - gateway/tests/test_security_audit.py
- [[.test_encrypt_decrypt_roundtrip()]] - code - gateway/tests/test_security_audit.py
- [[.test_encrypt_json()]] - code - gateway/tests/test_security_audit.py
- [[.test_encrypted_store_constant_time()]] - code - gateway/tests/test_security_audit_advanced.py
- [[.test_encrypted_store_error_no_key_leak()]] - code - gateway/tests/test_security_audit_advanced.py
- [[.test_key_rotation()]] - code - gateway/tests/test_security_audit.py
- [[.test_secure_zero_bytearray()]] - code - gateway/tests/test_security_hardening.py
- [[.test_secure_zero_empty()]] - code - gateway/tests/test_security_hardening.py
- [[.test_tampered_ciphertext_fails()]] - code - gateway/tests/test_security_audit.py
- [[.test_wrong_key_fails()]] - code - gateway/tests/test_security_audit.py
- [[AES-256-GCM encrypted storage with key derivation and rotation support.]] - rationale - gateway/security/encrypted_store.py
- [[Best-effort zeroing of key material using ctypes.memset.      Works on bytearray]] - rationale - gateway/security/encrypted_store.py
- [[Decrypt a base64-encoded blob.]] - rationale - gateway/security/encrypted_store.py
- [[Decrypt an AES-256-GCM encrypted blob.          Args             blob The encr]] - rationale - gateway/security/encrypted_store.py
- [[Decrypt and return as UTF-8 string.]] - rationale - gateway/security/encrypted_store.py
- [[Decrypt and return as parsed JSON dict.]] - rationale - gateway/security/encrypted_store.py
- [[Decryption errors shouldn't expose the encryption key.]] - rationale - gateway/tests/test_security_audit_advanced.py
- [[Derive a 256-bit key from master secret using PBKDF2-HMAC-SHA256.]] - rationale - gateway/security/encrypted_store.py
- [[Encrypt and return as base64-encoded string.]] - rationale - gateway/security/encrypted_store.py
- [[Encrypt data using AES-256-GCM.          Args             data String, bytes,]] - rationale - gateway/security/encrypted_store.py
- [[EncryptedStore]] - code - gateway/security/encrypted_store.py
- [[Encryptiondecryption time should not leak plaintext length.]] - rationale - gateway/tests/test_security_audit_advanced.py
- [[Extract the key_id from an encrypted blob without decrypting.]] - rationale - gateway/security/encrypted_store.py
- [[Initialize the encrypted store.          Args             master_secret The ma]] - rationale - gateway/security/encrypted_store.py
- [[Key rotation should re-encrypt all blobs.]] - rationale - gateway/tests/test_security_audit.py
- [[Re-encrypt blobs with a new master secret.          Args             blobs Lis]] - rationale - gateway/security/encrypted_store.py
- [[Resolve master secret from args, file, or environment.]] - rationale - gateway/security/encrypted_store.py
- [[Same plaintext encrypted twice should produce different ciphertext (random IV).]] - rationale - gateway/tests/test_security_audit.py
- [[Test encryption, key management, and secret handling.]] - rationale - gateway/tests/test_security_audit.py
- [[TestCryptography]] - code - gateway/tests/test_security_audit.py
- [[_secure_zero()]] - code - gateway/security/encrypted_store.py
- [[encrypted_store.py]] - code - gateway/security/encrypted_store.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/SecureBrowser_-_Enterprise_Secure_Browser_Automa
SORT file.name ASC
```

## Connections to other communities
- 22 edges to [[_COMMUNITY_Canvas Skill]]
- 10 edges to [[_COMMUNITY_chatbotmain.py]]
- 9 edges to [[_COMMUNITY_TestNewPatternsV080]]
- 8 edges to [[_COMMUNITY_AuditExporter]]
- 3 edges to [[_COMMUNITY_PWA Icon 192x192 (AgentShroud logo mark)]]
- 3 edges to [[_COMMUNITY_AgentShroud Phase 3 - Quick Start Guide]]
- 3 edges to [[_COMMUNITY__make_token()]]
- 3 edges to [[_COMMUNITY_ProxyDashboard]]
- 3 edges to [[_COMMUNITY_AgentShroud Security Architecture]]
- 2 edges to [[_COMMUNITY_MiddlewareManager]]
- 2 edges to [[_COMMUNITY_TestEgressApprovalQueue]]
- 2 edges to [[_COMMUNITY_xurl — Agent Skill Reference]]
- 2 edges to [[_COMMUNITY_test_telegram_proxy_outbound.py]]
- 1 edge to [[_COMMUNITY_Quick Reference Commands]]
- 1 edge to [[_COMMUNITY_archive_old_events()]]
- 1 edge to [[_COMMUNITY_ToolACLEnforcer]]
- 1 edge to [[_COMMUNITY_ReportStore]]
- 1 edge to [[_COMMUNITY_Validation Runner Specialist]]
- 1 edge to [[_COMMUNITY_test_forward_stream.py]]
- 1 edge to [[_COMMUNITY_Browser — Secure Browser Automation (SKILL)]]
- 1 edge to [[_COMMUNITY_AlertTelegramRelay]]
- 1 edge to [[_COMMUNITY_Browser — Secure Browser Automation]]
- 1 edge to [[_COMMUNITY_test_soc_router_coverage.py]]

## Top bridge nodes
- [[TestCryptography]] - degree 44, connects to 17 communities
- [[EncryptedStore]] - degree 62, connects to 15 communities
- [[.test_encrypted_store_constant_time()]] - degree 3, connects to 1 community
- [[.test_encrypted_store_error_no_key_leak()]] - degree 3, connects to 1 community
- [[.test_secure_zero_bytearray()]] - degree 2, connects to 1 community