---
type: community
members: 37
---

# start-agentshroud.sh

**Members:** 37 nodes

## Members
- [[.register_validator()]] - code - gateway/security/key_rotation.py
- [[.test_emergency_disabled_trigger_rejected()]] - code - gateway/tests/test_key_rotation_internals.py
- [[.test_generate_returns_typed_token()]] - code - gateway/tests/test_key_rotation_internals.py
- [[.test_get_all_credentials_status_lists_registered()]] - code - gateway/tests/test_key_rotation_internals.py
- [[.test_get_credential_status_none_for_unknown()]] - code - gateway/tests/test_key_rotation_internals.py
- [[.test_health_score_empty_is_perfect()]] - code - gateway/tests/test_key_rotation_internals.py
- [[.test_in_progress_is_rejected()]] - code - gateway/tests/test_key_rotation_internals.py
- [[.test_max_attempts_exceeded_is_rejected()]] - code - gateway/tests/test_key_rotation_internals.py
- [[.test_read_generic_exception_yields_none()]] - code - gateway/tests/test_key_rotation_internals.py
- [[.test_read_nonzero_returncode_yields_none()]] - code - gateway/tests/test_key_rotation_internals.py
- [[.test_read_success_strips_whitespace()]] - code - gateway/tests/test_key_rotation_internals.py
- [[.test_read_timeout_yields_none()]] - code - gateway/tests/test_key_rotation_internals.py
- [[.test_retire_clears_old_reference_when_grace_expired()]] - code - gateway/tests/test_key_rotation_internals.py
- [[.test_retire_noop_when_no_grace_period()]] - code - gateway/tests/test_key_rotation_internals.py
- [[.test_scheduled_rotation_disabled_short_circuits()]] - code - gateway/tests/test_key_rotation_internals.py
- [[.test_store_failure_marks_failed()]] - code - gateway/tests/test_key_rotation_internals.py
- [[.test_store_nonzero_returncode_is_false()]] - code - gateway/tests/test_key_rotation_internals.py
- [[.test_store_rejects_malformed_reference()]] - code - gateway/tests/test_key_rotation_internals.py
- [[.test_store_success()]] - code - gateway/tests/test_key_rotation_internals.py
- [[.test_store_timeout_is_false()]] - code - gateway/tests/test_key_rotation_internals.py
- [[.test_unknown_credential_returns_error()]] - code - gateway/tests/test_key_rotation_internals.py
- [[.test_validate_with_validator_that_raises_fails_closed()]] - code - gateway/tests/test_key_rotation_internals.py
- [[.test_validate_without_registered_validator_passes()]] - code - gateway/tests/test_key_rotation_internals.py
- [[Base class for credential validators.]] - rationale - gateway/security/key_rotation.py
- [[CredentialValidator]] - code - gateway/security/key_rotation.py
- [[Register a validator for a credential type.]] - rationale - gateway/security/key_rotation.py
- [[RotationStatus]] - code - gateway/security/key_rotation.py
- [[Status of a credential rotation.]] - rationale - gateway/security/key_rotation.py
- [[TestCheckAndRotateDisabled]] - code - gateway/tests/test_key_rotation_internals.py
- [[TestEmergencyAndRetire]] - code - gateway/tests/test_key_rotation_internals.py
- [[TestGenerateAndValidate]] - code - gateway/tests/test_key_rotation_internals.py
- [[TestReadFrom1Password]] - code - gateway/tests/test_key_rotation_internals.py
- [[TestRotateGuardBranches]] - code - gateway/tests/test_key_rotation_internals.py
- [[TestStatusHelpers]] - code - gateway/tests/test_key_rotation_internals.py
- [[TestStoreIn1Password]] - code - gateway/tests/test_key_rotation_internals.py
- [[_old_cred()]] - code - gateway/tests/test_key_rotation_internals.py
- [[test_key_rotation_internals.py]] - code - gateway/tests/test_key_rotation_internals.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/start-agentshroudsh
SORT file.name ASC
```

## Connections to other communities
- 15 edges to [[_COMMUNITY_Skill MCP AWS Profile Configuration (MCPM-AWS-P]]
- 12 edges to [[_COMMUNITY_CollaboratorGreeter]]
- 9 edges to [[_COMMUNITY_Pre-Deployment Checklist]]
- 4 edges to [[_COMMUNITY_AgentShroud Operations Cheat Sheet]]
- 2 edges to [[_COMMUNITY_AgentShroud™ Security Policy]]
- 2 edges to [[_COMMUNITY_3. Security Controls]]
- 1 edge to [[_COMMUNITY_TelegramAPIProxy]]

## Top bridge nodes
- [[CredentialValidator]] - degree 19, connects to 6 communities
- [[RotationStatus]] - degree 18, connects to 6 communities
- [[TestRotateGuardBranches]] - degree 11, connects to 3 communities
- [[TestReadFrom1Password]] - degree 10, connects to 3 communities
- [[TestStoreIn1Password]] - degree 10, connects to 3 communities