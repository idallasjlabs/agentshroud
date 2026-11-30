---
type: community
members: 23
---

# CredentialInfo

**Members:** 23 nodes

## Members
- [[dot-age_days()]] - code - gateway/security/key_rotation.py
- [[dot-is_in_grace_period()]] - code - gateway/security/key_rotation.py
- [[dot-register_credential()]] - code - gateway/security/key_rotation.py
- [[dot-should_rotate()]] - code - gateway/security/key_rotation.py
- [[dot-should_warn()]] - code - gateway/security/key_rotation.py
- [[dot-test_age_calculation()]] - code - gateway/tests/test_key_rotation.py
- [[dot-test_grace_period_tracking()]] - code - gateway/tests/test_key_rotation.py
- [[dot-test_should_rotate()]] - code - gateway/tests/test_key_rotation.py
- [[dot-test_should_warn()]] - code - gateway/tests/test_key_rotation.py
- [[Age of credential in days.]] - rationale - gateway/security/key_rotation.py
- [[CredentialInfo]] - code - gateway/security/key_rotation.py
- [[Information about a managed credential.]] - rationale - gateway/security/key_rotation.py
- [[Register a credential for rotation management.]] - rationale - gateway/security/key_rotation.py
- [[Test credential age calculation.]] - rationale - gateway/tests/test_key_rotation.py
- [[Test credential information tracking.]] - rationale - gateway/tests/test_key_rotation.py
- [[Test grace period status tracking.]] - rationale - gateway/tests/test_key_rotation.py
- [[Test rotation requirement calculation.]] - rationale - gateway/tests/test_key_rotation.py
- [[Test warning threshold calculation.]] - rationale - gateway/tests/test_key_rotation.py
- [[TestCredentialInfo]] - code - gateway/tests/test_key_rotation.py
- [[Whether credential age warrants a warning.]] - rationale - gateway/security/key_rotation.py
- [[Whether credential is currently in grace period.]] - rationale - gateway/security/key_rotation.py
- [[Whether credential needs rotation based on age.]] - rationale - gateway/security/key_rotation.py
- [[datetime_9]] - code

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/CredentialInfo
SORT file.name ASC
```

## Connections to other communities
- 10 edges to [[_COMMUNITY_test_key_rotation.py]]
- 5 edges to [[_COMMUNITY_TestKeyRotationManager]]
- 4 edges to [[_COMMUNITY_asyncio_3]]
- 2 edges to [[_COMMUNITY_middleware.py]]
- 2 edges to [[_COMMUNITY_TestKeyRotationWorkflow]]

## Top bridge nodes
- [[CredentialInfo]] - degree 25, connects to 4 communities
- [[TestCredentialInfo]] - degree 8, connects to 1 community
- [[dot-register_credential()]] - degree 5, connects to 1 community
- [[dot-test_should_rotate()]] - degree 4, connects to 1 community
- [[dot-test_should_warn()]] - degree 4, connects to 1 community
