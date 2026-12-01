---
type: community
members: 17
---

# TestKeyRotationManager

**Members:** 17 nodes

## Members
- [[dot-manager()_2]] - code - gateway/tests/test_key_rotation.py
- [[dot-sample_credential()]] - code - gateway/tests/test_key_rotation.py
- [[dot-setup_manager_with_credential()]] - code - gateway/tests/test_key_rotation.py
- [[dot-test_get_credential_status()]] - code - gateway/tests/test_key_rotation.py
- [[dot-test_get_health_score_all_healthy()]] - code - gateway/tests/test_key_rotation.py
- [[dot-test_get_health_score_mixed_states()]] - code - gateway/tests/test_key_rotation.py
- [[dot-test_register_credential()]] - code - gateway/tests/test_key_rotation.py
- [[Create a manager with test configuration.]] - rationale - gateway/tests/test_key_rotation.py
- [[Create a sample credential for testing.]] - rationale - gateway/tests/test_key_rotation.py
- [[Set up manager with a credential that needs rotation.]] - rationale - gateway/tests/test_key_rotation.py
- [[Test credential registration.]] - rationale - gateway/tests/test_key_rotation.py
- [[Test credential status reporting.]] - rationale - gateway/tests/test_key_rotation.py
- [[Test health score calculation with all healthy credentials.]] - rationale - gateway/tests/test_key_rotation.py
- [[Test health score with mixed credential states.]] - rationale - gateway/tests/test_key_rotation.py
- [[Test key rotation manager functionality.]] - rationale - gateway/tests/test_key_rotation.py
- [[TestKeyRotationManager]] - code - gateway/tests/test_key_rotation.py
- [[fixture_135]] - code

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/TestKeyRotationManager
SORT file.name ASC
```

## Connections to other communities
- 5 edges to [[_COMMUNITY_CredentialInfo]]
- 3 edges to [[_COMMUNITY_KeyRotationConfig]]
- 3 edges to [[_COMMUNITY_middleware.py]]
- 3 edges to [[_COMMUNITY_TestKeyRotationWorkflow]]
- 2 edges to [[_COMMUNITY_test_key_rotation.py]]

## Top bridge nodes
- [[TestKeyRotationManager]] - degree 13, connects to 5 communities
- [[dot-setup_manager_with_credential()]] - degree 7, connects to 4 communities
- [[dot-manager()_2]] - degree 5, connects to 2 communities
- [[dot-sample_credential()]] - degree 4, connects to 1 community
- [[dot-test_get_health_score_all_healthy()]] - degree 3, connects to 1 community
