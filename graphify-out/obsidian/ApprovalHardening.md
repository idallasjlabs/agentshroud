---
source_file: "gateway/security/approval_hardening.py"
type: "code"
community: "TestApprovalHardening"
location: "L111"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/TestApprovalHardening
---

# ApprovalHardening

## Connections
- [[dot-__init__()_212]] - `calls` [EXTRACTED]
- [[dot-__init__()_96]] - `method` [EXTRACTED]
- [[dot-_check_description_parameter_mismatch()]] - `method` [EXTRACTED]
- [[dot-_check_misleading_language()]] - `method` [EXTRACTED]
- [[dot-_check_parameter_obfuscation()]] - `method` [EXTRACTED]
- [[dot-_check_repeat_request_patterns()]] - `method` [EXTRACTED]
- [[dot-_cleanup_old_denied_requests()]] - `method` [EXTRACTED]
- [[dot-_create_parameter_fingerprint()]] - `method` [EXTRACTED]
- [[dot-_format_parameters_with_highlighting()]] - `method` [EXTRACTED]
- [[dot-_normalize_description()]] - `method` [EXTRACTED]
- [[dot-analyze_request()]] - `method` [EXTRACTED]
- [[dot-format_hardened_message()]] - `method` [EXTRACTED]
- [[dot-get_stats()_10]] - `method` [EXTRACTED]
- [[dot-hardening()]] - `calls` [EXTRACTED]
- [[dot-is_request_in_cooldown()]] - `method` [EXTRACTED]
- [[dot-record_denied_request()]] - `method` [EXTRACTED]
- [[dot-test_cooldown_disabled_when_feature_disabled()]] - `calls` [EXTRACTED]
- [[dot-test_deception_detection_disabled()]] - `calls` [EXTRACTED]
- [[Anti-social-engineering hardening for approval queue.]] - `rationale_for` [EXTRACTED]
- [[MiddlewareManager]] - `uses` [INFERRED]
- [[TestApprovalHardening]] - `uses` [INFERRED]
- [[approval_hardening.py]] - `contains` [EXTRACTED]
- [[enforcement-audit-script.py]] - `imports` [EXTRACTED]
- [[middleware.py_2]] - `imports` [EXTRACTED]
- [[run()_6]] - `calls` [EXTRACTED]
- [[test_approval_hardening.py]] - `imports` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/TestApprovalHardening
