---
source_file: "gateway/security/session_security.py"
type: "code"
community: "Community 517"
location: "L54"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/Community_517
---

# SessionManager

## Connections
- [[.__init__()_39]] - `calls` [EXTRACTED]
- [[.__init__()_195]] - `method` [EXTRACTED]
- [[._fingerprint()]] - `method` [EXTRACTED]
- [[.cleanup_expired()_3]] - `method` [EXTRACTED]
- [[.create_session()]] - `method` [EXTRACTED]
- [[.destroy_session()]] - `method` [EXTRACTED]
- [[.generate_instruction_nonce()]] - `method` [EXTRACTED]
- [[.manager()_1]] - `calls` [INFERRED]
- [[.register_event_source()]] - `method` [EXTRACTED]
- [[.rotate_session()]] - `method` [EXTRACTED]
- [[.test_cleanup_expired()]] - `calls` [INFERRED]
- [[.test_different_ips_not_rate_limited()]] - `calls` [INFERRED]
- [[.test_expired_session_rejected()]] - `calls` [INFERRED]
- [[.test_rate_limit_exceeded()]] - `calls` [INFERRED]
- [[.test_rate_limit_resets_after_window()]] - `calls` [INFERRED]
- [[.validate_event()]] - `method` [EXTRACTED]
- [[.validate_nonce()]] - `method` [EXTRACTED]
- [[.validate_session()]] - `method` [EXTRACTED]
- [[MiddlewareManager]] - `uses` [INFERRED]
- [[TestInstructionNonce]] - `uses` [INFERRED]
- [[TestRateLimiting_3]] - `uses` [INFERRED]
- [[TestSessionCleanup]] - `uses` [INFERRED]
- [[TestSessionValidation]] - `uses` [INFERRED]
- [[manager()_3]] - `uses` [INFERRED]
- [[middleware.py_2]] - `imports` [EXTRACTED]
- [[session_security.py_2]] - `contains` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/Community_517