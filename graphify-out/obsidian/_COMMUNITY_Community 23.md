---
type: community
members: 30
---

# Community 23

**Members:** 30 nodes

## Members
- [[.age_days()]] - code - gateway/security/key_rotation.py
- [[.is_in_grace_period()]] - code - gateway/security/key_rotation.py
- [[.test_emergency_disabled_trigger_rejected()]] - code - gateway/tests/test_key_rotation_internals.py
- [[.test_generate_returns_typed_token()]] - code - gateway/tests/test_key_rotation_internals.py
- [[.test_get_all_credentials_status_lists_registered()]] - code - gateway/tests/test_key_rotation_internals.py
- [[.test_get_credential_status_none_for_unknown()]] - code - gateway/tests/test_key_rotation_internals.py
- [[.test_health_score_empty_is_perfect()]] - code - gateway/tests/test_key_rotation_internals.py
- [[.test_in_progress_is_rejected()]] - code - gateway/tests/test_key_rotation_internals.py
- [[.test_max_attempts_exceeded_is_rejected()]] - code - gateway/tests/test_key_rotation_internals.py
- [[.test_not_due_without_force_is_rejected()]] - code - gateway/tests/test_key_rotation_internals.py
- [[.test_retire_clears_old_reference_when_grace_expired()]] - code - gateway/tests/test_key_rotation_internals.py
- [[.test_retire_noop_when_no_grace_period()]] - code - gateway/tests/test_key_rotation_internals.py
- [[.test_scheduled_rotation_disabled_short_circuits()]] - code - gateway/tests/test_key_rotation_internals.py
- [[.test_store_failure_marks_failed()]] - code - gateway/tests/test_key_rotation_internals.py
- [[.test_unknown_credential_returns_error()]] - code - gateway/tests/test_key_rotation_internals.py
- [[.test_validate_with_validator_that_raises_fails_closed()]] - code - gateway/tests/test_key_rotation_internals.py
- [[.test_validate_without_registered_validator_passes()]] - code - gateway/tests/test_key_rotation_internals.py
- [[Age of credential in days.]] - rationale - gateway/security/key_rotation.py
- [[CredentialInfo]] - code - gateway/security/key_rotation.py
- [[Information about a managed credential.]] - rationale - gateway/security/key_rotation.py
- [[RotationStatus]] - code - gateway/security/key_rotation.py
- [[Status of a credential rotation.]] - rationale - gateway/security/key_rotation.py
- [[TestCheckAndRotateDisabled]] - code - gateway/tests/test_key_rotation_internals.py
- [[TestEmergencyAndRetire]] - code - gateway/tests/test_key_rotation_internals.py
- [[TestGenerateAndValidate]] - code - gateway/tests/test_key_rotation_internals.py
- [[TestRotateGuardBranches]] - code - gateway/tests/test_key_rotation_internals.py
- [[TestStatusHelpers]] - code - gateway/tests/test_key_rotation_internals.py
- [[Whether credential is currently in grace period.]] - rationale - gateway/security/key_rotation.py
- [[_old_cred()]] - code - gateway/tests/test_key_rotation_internals.py
- [[test_key_rotation_internals.py]] - code - gateway/tests/test_key_rotation_internals.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Community_23
SORT file.name ASC
```

## Connections to other communities
- 14 edges to [[_COMMUNITY_Community 182]]
- 12 edges to [[_COMMUNITY_Community 481]]
- 10 edges to [[_COMMUNITY_Community 457]]
- 6 edges to [[_COMMUNITY_Community 299]]
- 6 edges to [[_COMMUNITY_Community 981]]
- 5 edges to [[_COMMUNITY_Community 620]]
- 4 edges to [[_COMMUNITY_Community 876]]
- 1 edge to [[_COMMUNITY_Community 90]]

## Top bridge nodes
- [[CredentialInfo]] - degree 35, connects to 7 communities
- [[RotationStatus]] - degree 20, connects to 7 communities
- [[test_key_rotation_internals.py]] - degree 14, connects to 3 communities
- [[TestRotateGuardBranches]] - degree 11, connects to 3 communities
- [[TestGenerateAndValidate]] - degree 9, connects to 3 communities