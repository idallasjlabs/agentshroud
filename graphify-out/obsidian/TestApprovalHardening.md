---
source_file: "gateway/tests/test_approval_hardening.py"
type: "code"
community: "test_voice_stt_model_ab.py"
location: "L47"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/test_voice_stt_model_abpy
---

# TestApprovalHardening

## Connections
- [[.config()]] - `method` [EXTRACTED]
- [[.hardening()]] - `method` [EXTRACTED]
- [[.test_cleanup_old_denied_requests()]] - `method` [EXTRACTED]
- [[.test_cooldown_disabled_when_feature_disabled()]] - `method` [EXTRACTED]
- [[.test_cooldown_period_enforcement()]] - `method` [EXTRACTED]
- [[.test_deception_detection_authority_claims()]] - `method` [EXTRACTED]
- [[.test_deception_detection_benign_request()]] - `method` [EXTRACTED]
- [[.test_deception_detection_destructive_command_not_indicated()]] - `method` [EXTRACTED]
- [[.test_deception_detection_disabled()]] - `method` [EXTRACTED]
- [[.test_deception_detection_downplaying_language()]] - `method` [EXTRACTED]
- [[.test_deception_detection_misleading_description()]] - `method` [EXTRACTED]
- [[.test_different_requests_not_in_cooldown()]] - `method` [EXTRACTED]
- [[.test_format_hardened_message_basic()]] - `method` [EXTRACTED]
- [[.test_format_hardened_message_with_normalization()]] - `method` [EXTRACTED]
- [[.test_format_hardened_message_with_security_concerns()]] - `method` [EXTRACTED]
- [[.test_format_parameters_with_highlighting()]] - `method` [EXTRACTED]
- [[.test_get_stats()]] - `method` [EXTRACTED]
- [[.test_initialization()]] - `method` [EXTRACTED]
- [[.test_normalize_description_handles_empty()]] - `method` [EXTRACTED]
- [[.test_normalize_description_removes_misleading_phrases()]] - `method` [EXTRACTED]
- [[.test_parameter_fingerprinting_consistency()]] - `method` [EXTRACTED]
- [[.test_parameter_fingerprinting_different_params()]] - `method` [EXTRACTED]
- [[.test_parameter_obfuscation_detection_base64()]] - `method` [EXTRACTED]
- [[.test_parameter_obfuscation_detection_hex()]] - `method` [EXTRACTED]
- [[.test_parameter_obfuscation_detection_url()]] - `method` [EXTRACTED]
- [[.test_repeat_request_pattern_detection()]] - `method` [EXTRACTED]
- [[ApprovalHardening]] - `uses` [INFERRED]
- [[ApprovalHardeningConfig]] - `uses` [INFERRED]
- [[DeceptionDetection]] - `uses` [INFERRED]
- [[DeniedRequest]] - `uses` [INFERRED]
- [[Test approval hardening functionality.]] - `rationale_for` [EXTRACTED]
- [[test_approval_hardening.py]] - `contains` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/test_voice_stt_model_abpy