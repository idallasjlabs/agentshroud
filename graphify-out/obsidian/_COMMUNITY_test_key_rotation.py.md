---
type: community
members: 17
---

# test_key_rotation.py

**Members:** 17 nodes

## Members
- [[dot-register_validator()]] - code - gateway/security/key_rotation.py
- [[dot-test_default_policy_values()]] - code - gateway/tests/test_key_rotation.py
- [[Base class for credential validators.]] - rationale - gateway/security/key_rotation.py
- [[CredentialRotationPolicy]] - code - gateway/security/key_rotation_config.py
- [[CredentialValidator]] - code - gateway/security/key_rotation.py
- [[Enum_42]] - code
- [[Register a validator for a credential type.]] - rationale - gateway/security/key_rotation.py
- [[Rotation policy for a specific credential type.]] - rationale - gateway/security/key_rotation_config.py
- [[RotationStatus]] - code - gateway/security/key_rotation.py
- [[Status of a credential rotation.]] - rationale - gateway/security/key_rotation.py
- [[Test credential rotation policy configuration.]] - rationale - gateway/tests/test_key_rotation.py
- [[Test default policy has reasonable values.]] - rationale - gateway/tests/test_key_rotation.py
- [[TestCredentialRotationPolicy]] - code - gateway/tests/test_key_rotation.py
- [[Tests for automated key rotation (R-22)]] - rationale - gateway/tests/test_key_rotation.py
- [[key_rotation.py]] - code - gateway/security/key_rotation.py
- [[key_rotation_config.py]] - code - gateway/security/key_rotation_config.py
- [[test_key_rotation.py]] - code - gateway/tests/test_key_rotation.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/test_key_rotationpy
SORT file.name ASC
```

## Connections to other communities
- 10 edges to [[_COMMUNITY_CredentialInfo]]
- 8 edges to [[_COMMUNITY_KeyRotationConfig]]
- 8 edges to [[_COMMUNITY_TestKeyRotationWorkflow]]
- 6 edges to [[_COMMUNITY_asyncio_3]]
- 5 edges to [[_COMMUNITY_middleware.py]]
- 2 edges to [[_COMMUNITY_TestKeyRotationManager]]
- 1 edge to [[_COMMUNITY__engine]]
- 1 edge to [[_COMMUNITY_run]]

## Top bridge nodes
- [[test_key_rotation.py]] - degree 20, connects to 6 communities
- [[key_rotation.py]] - degree 13, connects to 5 communities
- [[CredentialValidator]] - degree 8, connects to 3 communities
- [[RotationStatus]] - degree 8, connects to 3 communities
- [[CredentialRotationPolicy]] - degree 16, connects to 2 communities
