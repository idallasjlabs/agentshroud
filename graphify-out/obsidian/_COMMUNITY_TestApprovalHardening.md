---
type: community
members: 68
---

# TestApprovalHardening

**Members:** 68 nodes

## Members
- [[dot-config()_3]] - code - gateway/tests/test_approval_hardening.py
- [[dot-hardening()]] - code - gateway/tests/test_approval_hardening.py
- [[dot-test_basic_detection()]] - code - gateway/tests/test_approval_hardening.py
- [[dot-test_cleanup_old_denied_requests()]] - code - gateway/tests/test_approval_hardening.py
- [[dot-test_cooldown_period_enforcement()]] - code - gateway/tests/test_approval_hardening.py
- [[dot-test_deception_detection_authority_claims()]] - code - gateway/tests/test_approval_hardening.py
- [[dot-test_deception_detection_benign_request()]] - code - gateway/tests/test_approval_hardening.py
- [[dot-test_deception_detection_destructive_command_not_indicated()]] - code - gateway/tests/test_approval_hardening.py
- [[dot-test_deception_detection_downplaying_language()]] - code - gateway/tests/test_approval_hardening.py
- [[dot-test_deception_detection_misleading_description()]] - code - gateway/tests/test_approval_hardening.py
- [[dot-test_default_detection()]] - code - gateway/tests/test_approval_hardening.py
- [[dot-test_denied_request_creation()]] - code - gateway/tests/test_approval_hardening.py
- [[dot-test_different_requests_not_in_cooldown()]] - code - gateway/tests/test_approval_hardening.py
- [[dot-test_format_hardened_message_basic()]] - code - gateway/tests/test_approval_hardening.py
- [[dot-test_format_hardened_message_with_normalization()]] - code - gateway/tests/test_approval_hardening.py
- [[dot-test_format_hardened_message_with_security_concerns()]] - code - gateway/tests/test_approval_hardening.py
- [[dot-test_format_parameters_with_highlighting()]] - code - gateway/tests/test_approval_hardening.py
- [[dot-test_get_stats()_1]] - code - gateway/tests/test_approval_hardening.py
- [[dot-test_initialization()_4]] - code - gateway/tests/test_approval_hardening.py
- [[dot-test_normalize_description_handles_empty()]] - code - gateway/tests/test_approval_hardening.py
- [[dot-test_normalize_description_removes_misleading_phrases()]] - code - gateway/tests/test_approval_hardening.py
- [[dot-test_parameter_fingerprinting_consistency()]] - code - gateway/tests/test_approval_hardening.py
- [[dot-test_parameter_fingerprinting_different_params()]] - code - gateway/tests/test_approval_hardening.py
- [[dot-test_parameter_obfuscation_detection_base64()]] - code - gateway/tests/test_approval_hardening.py
- [[dot-test_parameter_obfuscation_detection_hex()]] - code - gateway/tests/test_approval_hardening.py
- [[dot-test_parameter_obfuscation_detection_url()]] - code - gateway/tests/test_approval_hardening.py
- [[dot-test_repeat_request_pattern_detection()]] - code - gateway/tests/test_approval_hardening.py
- [[Create approval hardening instance for testing.]] - rationale - gateway/tests/test_approval_hardening.py
- [[Create test configuration.]] - rationale - gateway/tests/test_approval_hardening.py
- [[DeceptionDetection]] - code - gateway/security/approval_hardening.py
- [[DeniedRequest]] - code - gateway/security/approval_hardening.py
- [[Record of a denied approval request.]] - rationale - gateway/security/approval_hardening.py
- [[Result of deception detection analysis.]] - rationale - gateway/security/approval_hardening.py
- [[Test DeceptionDetection dataclass.]] - rationale - gateway/tests/test_approval_hardening.py
- [[Test DeniedRequest dataclass.]] - rationale - gateway/tests/test_approval_hardening.py
- [[Test approval hardening functionality.]] - rationale - gateway/tests/test_approval_hardening.py
- [[Test basic detection result creation.]] - rationale - gateway/tests/test_approval_hardening.py
- [[Test basic hardened message formatting.]] - rationale - gateway/tests/test_approval_hardening.py
- [[Test cleanup of old denied requests.]] - rationale - gateway/tests/test_approval_hardening.py
- [[Test cooldown period enforcement for denied requests.]] - rationale - gateway/tests/test_approval_hardening.py
- [[Test deception detection with legitimate request.]] - rationale - gateway/tests/test_approval_hardening.py
- [[Test denied request creation.]] - rationale - gateway/tests/test_approval_hardening.py
- [[Test description normalization removes misleading language.]] - rationale - gateway/tests/test_approval_hardening.py
- [[Test detection of URL-encoded parameters.]] - rationale - gateway/tests/test_approval_hardening.py
- [[Test detection of authoritylegitimacy claims.]] - rationale - gateway/tests/test_approval_hardening.py
- [[Test detection of base64-encoded parameters.]] - rationale - gateway/tests/test_approval_hardening.py
- [[Test detection of destructive commands not indicated in description.]] - rationale - gateway/tests/test_approval_hardening.py
- [[Test detection of downplaying language.]] - rationale - gateway/tests/test_approval_hardening.py
- [[Test detection of hex-encoded parameters.]] - rationale - gateway/tests/test_approval_hardening.py
- [[Test detection of misleading descriptions.]] - rationale - gateway/tests/test_approval_hardening.py
- [[Test detection of repeat request patterns.]] - rationale - gateway/tests/test_approval_hardening.py
- [[Test detection with default values.]] - rationale - gateway/tests/test_approval_hardening.py
- [[Test getting hardening statistics.]] - rationale - gateway/tests/test_approval_hardening.py
- [[Test hardened message formatting when description is normalized.]] - rationale - gateway/tests/test_approval_hardening.py
- [[Test hardened message formatting with security concerns.]] - rationale - gateway/tests/test_approval_hardening.py
- [[Test hardening initialization.]] - rationale - gateway/tests/test_approval_hardening.py
- [[Test normalization handles empty descriptions.]] - rationale - gateway/tests/test_approval_hardening.py
- [[Test parameter formatting with risk highlighting.]] - rationale - gateway/tests/test_approval_hardening.py
- [[Test that different parameters create different fingerprints.]] - rationale - gateway/tests/test_approval_hardening.py
- [[Test that different requests are not affected by cooldown.]] - rationale - gateway/tests/test_approval_hardening.py
- [[Test that parameter fingerprinting is consistent.]] - rationale - gateway/tests/test_approval_hardening.py
- [[TestApprovalHardening]] - code - gateway/tests/test_approval_hardening.py
- [[TestDeceptionDetection]] - code - gateway/tests/test_approval_hardening.py
- [[TestDeniedRequest]] - code - gateway/tests/test_approval_hardening.py
- [[approval_hardening.py]] - code - gateway/security/approval_hardening.py
- [[fixture_69]] - code
- [[patch_3]] - code
- [[test_approval_hardening.py]] - code - gateway/tests/test_approval_hardening.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/TestApprovalHardening
SORT file.name ASC
```

## Connections to other communities
- 19 edges to [[_COMMUNITY_MiddlewareManager]]

## Top bridge nodes
- [[TestApprovalHardening]] - degree 31, connects to 1 community
- [[DeceptionDetection]] - degree 16, connects to 1 community
- [[test_approval_hardening.py]] - degree 9, connects to 1 community
- [[DeniedRequest]] - degree 6, connects to 1 community
- [[approval_hardening.py]] - degree 6, connects to 1 community
