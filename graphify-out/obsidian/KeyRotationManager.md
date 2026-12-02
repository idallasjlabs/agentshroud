---
source_file: "gateway/security/key_rotation.py"
type: "code"
community: "Community 23"
location: "L119"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/Community_23
---

# KeyRotationManager

## Connections
- [[.__init__()_39]] - `calls` [EXTRACTED]
- [[.__init__()_16]] - `method` [EXTRACTED]
- [[._generate_new_credential()]] - `method` [EXTRACTED]
- [[._read_credential_from_1password()]] - `method` [EXTRACTED]
- [[._retire_old_credential_after_grace_period()]] - `method` [EXTRACTED]
- [[._store_credential_in_1password()]] - `method` [EXTRACTED]
- [[._validate_credential()]] - `method` [EXTRACTED]
- [[.check_and_rotate_due_credentials()]] - `method` [EXTRACTED]
- [[.cleanup_retired_credentials()]] - `method` [EXTRACTED]
- [[.emergency_rotate_credential()]] - `method` [EXTRACTED]
- [[.get_all_credentials_status()]] - `method` [EXTRACTED]
- [[.get_credential_status()]] - `method` [EXTRACTED]
- [[.get_health_score()]] - `method` [EXTRACTED]
- [[.manager()_2]] - `calls` [EXTRACTED]
- [[.register_credential()]] - `method` [EXTRACTED]
- [[.register_validator()]] - `method` [EXTRACTED]
- [[.rotate_credential()]] - `method` [EXTRACTED]
- [[.setup_manager_with_credential()]] - `calls` [EXTRACTED]
- [[.test_check_and_rotate_due_credentials()]] - `calls` [EXTRACTED]
- [[KeyRotationConfig]] - `uses` [INFERRED]
- [[Manages automated rotation of credentials with zero downtime.]] - `rationale_for` [EXTRACTED]
- [[MiddlewareManager]] - `uses` [INFERRED]
- [[TestKeyRotationManager]] - `uses` [INFERRED]
- [[TestKeyRotationWorkflow]] - `uses` [INFERRED]
- [[credentials_health()]] - `uses` [INFERRED]
- [[credentials_status()]] - `uses` [INFERRED]
- [[key_rotation.py]] - `contains` [EXTRACTED]
- [[management.py]] - `imports` [EXTRACTED]
- [[manager()]] - `uses` [INFERRED]
- [[middleware.py_2]] - `imports` [EXTRACTED]
- [[rotate_credential()]] - `uses` [INFERRED]
- [[test_key_rotation.py]] - `imports` [EXTRACTED]
- [[test_key_rotation_internals.py]] - `imports` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/Community_23