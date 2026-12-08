---
type: community
members: 28
---

# test_key_rotation.py

**Members:** 28 nodes

## Members
- [[dot-__init__()_197]] - code - gateway/tests/test_key_rotation.py
- [[dot-test_check_and_rotate_due_credentials()]] - code - gateway/tests/test_key_rotation.py
- [[dot-test_emergency_rotation()]] - code - gateway/tests/test_key_rotation.py
- [[dot-test_grace_period_cleanup()]] - code - gateway/tests/test_key_rotation.py
- [[dot-test_register_validator()]] - code - gateway/tests/test_key_rotation.py
- [[dot-test_rotation_with_validation_failure()]] - code - gateway/tests/test_key_rotation.py
- [[dot-test_successful_rotation_workflow()]] - code - gateway/tests/test_key_rotation.py
- [[dot-validate()_3]] - code - gateway/tests/test_key_rotation.py
- [[Mock validation that can be controlled.]] - rationale - gateway/tests/test_key_rotation.py
- [[Mock validator for testing.]] - rationale - gateway/tests/test_key_rotation.py
- [[MockValidator]] - code - gateway/tests/test_key_rotation.py
- [[Test bulk rotation check and execution.]] - rationale - gateway/tests/test_key_rotation.py
- [[Test complete successful rotation workflow.]] - rationale - gateway/tests/test_key_rotation.py
- [[Test emergency rotation workflow.]] - rationale - gateway/tests/test_key_rotation.py
- [[Test grace period and old credential cleanup.]] - rationale - gateway/tests/test_key_rotation.py
- [[Test rotation workflow with validation failure and rollback.]] - rationale - gateway/tests/test_key_rotation.py
- [[Test the managecredentialshealth endpoint.]] - rationale - gateway/tests/test_key_rotation.py
- [[Test the managecredentialsstatus endpoint.]] - rationale - gateway/tests/test_key_rotation.py
- [[Test the POST managecredentialsrotate{credential_id} endpoint.]] - rationale - gateway/tests/test_key_rotation.py
- [[Test the complete rotation workflow.]] - rationale - gateway/tests/test_key_rotation.py
- [[Test validator registration.]] - rationale - gateway/tests/test_key_rotation.py
- [[TestKeyRotationWorkflow]] - code - gateway/tests/test_key_rotation.py
- [[Tests for automated key rotation (R-22)]] - rationale - gateway/tests/test_key_rotation.py
- [[asyncio_71]] - code
- [[test_credentials_health_endpoint()]] - code - gateway/tests/test_key_rotation.py
- [[test_credentials_status_endpoint()]] - code - gateway/tests/test_key_rotation.py
- [[test_key_rotation.py]] - code - gateway/tests/test_key_rotation.py
- [[test_rotate_credential_endpoint()]] - code - gateway/tests/test_key_rotation.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/test_key_rotationpy
SORT file.name ASC
```

## Connections to other communities
- 11 edges to [[_COMMUNITY_KeyRotationConfig]]
- 4 edges to [[_COMMUNITY_CredentialInfo]]
- 4 edges to [[_COMMUNITY_TestKeyRotationManager]]
- 3 edges to [[_COMMUNITY_KeyRotationManager]]
- 1 edge to [[_COMMUNITY_TestCredentialRotationPolicy]]
- 1 edge to [[_COMMUNITY_ingest_apimain.py]]

## Top bridge nodes
- [[test_key_rotation.py]] - degree 20, connects to 6 communities
- [[TestKeyRotationWorkflow]] - degree 12, connects to 4 communities
- [[dot-test_check_and_rotate_due_credentials()]] - degree 7, connects to 3 communities
- [[MockValidator]] - degree 9, connects to 2 communities
- [[dot-test_register_validator()]] - degree 3, connects to 1 community
