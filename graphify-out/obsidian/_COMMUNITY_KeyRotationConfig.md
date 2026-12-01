---
type: community
members: 24
---

# KeyRotationConfig

**Members:** 24 nodes

## Members
- [[dot-__init__()_16]] - code - gateway/security/key_rotation.py
- [[dot-add_custom_policy()]] - code - gateway/security/key_rotation_config.py
- [[dot-get_op_reference()]] - code - gateway/security/key_rotation_config.py
- [[dot-get_policy()]] - code - gateway/security/key_rotation_config.py
- [[dot-is_emergency_trigger_enabled()]] - code - gateway/security/key_rotation_config.py
- [[dot-test_add_custom_policy()]] - code - gateway/tests/test_key_rotation.py
- [[dot-test_default_config_has_common_policies()]] - code - gateway/tests/test_key_rotation.py
- [[dot-test_get_op_reference_builds_correctly()]] - code - gateway/tests/test_key_rotation.py
- [[dot-test_get_policy_returns_default_for_unknown_type()]] - code - gateway/tests/test_key_rotation.py
- [[Add or update a rotation policy for a specific credential type.]] - rationale - gateway/security/key_rotation_config.py
- [[Build a complete op reference for a credential.]] - rationale - gateway/security/key_rotation_config.py
- [[Check if a specific emergency trigger is enabled.]] - rationale - gateway/security/key_rotation_config.py
- [[Configuration for key rotation policies and schedules.]] - rationale - gateway/security/key_rotation_config.py
- [[Get rotation policy for a credential type, falling back to api_key default.]] - rationale - gateway/security/key_rotation_config.py
- [[Initialize the key rotation manager.]] - rationale - gateway/security/key_rotation.py
- [[KeyRotationConfig]] - code - gateway/security/key_rotation_config.py
- [[Test adding custom policy for new credential type.]] - rationale - gateway/tests/test_key_rotation.py
- [[Test default config includes policies for common credential types.]] - rationale - gateway/tests/test_key_rotation.py
- [[Test get_policy falls back to api_key for unknown types.]] - rationale - gateway/tests/test_key_rotation.py
- [[Test key rotation configuration.]] - rationale - gateway/tests/test_key_rotation.py
- [[Test op reference building.]] - rationale - gateway/tests/test_key_rotation.py
- [[TestKeyRotationConfig]] - code - gateway/tests/test_key_rotation.py
- [[fixture_15]] - code
- [[manager()]] - code - gateway/tests/test_key_rotation_internals.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/KeyRotationConfig
SORT file.name ASC
```

## Connections to other communities
- 8 edges to [[_COMMUNITY_test_key_rotation.py]]
- 4 edges to [[_COMMUNITY_management.py]]
- 3 edges to [[_COMMUNITY_TestKeyRotationManager]]
- 3 edges to [[_COMMUNITY_middleware.py]]
- 2 edges to [[_COMMUNITY_TestKeyRotationWorkflow]]
- 2 edges to [[_COMMUNITY_asyncio_3]]

## Top bridge nodes
- [[KeyRotationConfig]] - degree 26, connects to 6 communities
- [[manager()]] - degree 4, connects to 2 communities
- [[TestKeyRotationConfig]] - degree 8, connects to 1 community
- [[dot-test_add_custom_policy()]] - degree 4, connects to 1 community
- [[dot-add_custom_policy()]] - degree 3, connects to 1 community
