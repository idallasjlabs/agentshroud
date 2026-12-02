---
source_file: "gateway/security/agent_isolation.py"
type: "code"
community: "Community 38"
location: "L52"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/Community_38
---

# AgentRegistry

## Connections
- [[.__init__()_39]] - `calls` [EXTRACTED]
- [[.__init__()_192]] - `method` [EXTRACTED]
- [[.__init__()_193]] - `references` [EXTRACTED]
- [[.from_dict()_10]] - `method` [EXTRACTED]
- [[.get()_1]] - `method` [EXTRACTED]
- [[.list_agents()]] - `method` [EXTRACTED]
- [[.register()]] - `method` [EXTRACTED]
- [[.setup_method()_35]] - `calls` [EXTRACTED]
- [[.test_capabilities_not_dropped_flagged()]] - `calls` [EXTRACTED]
- [[.test_compose_contains_all_agents()]] - `calls` [EXTRACTED]
- [[.test_compose_networks_are_internal()]] - `calls` [EXTRACTED]
- [[.test_compose_security_opts()]] - `calls` [EXTRACTED]
- [[.test_fully_isolated_agents_pass()]] - `calls` [EXTRACTED]
- [[.test_get_missing_returns_none()_1]] - `calls` [EXTRACTED]
- [[.test_group_agents_are_isolatable()]] - `calls` [EXTRACTED]
- [[.test_group_and_collab_identities_coexist()]] - `calls` [EXTRACTED]
- [[.test_list_agents()]] - `calls` [EXTRACTED]
- [[.test_new_privileges_allowed_flagged()]] - `calls` [EXTRACTED]
- [[.test_register_and_get()]] - `calls` [EXTRACTED]
- [[.test_register_group_agent_identity()]] - `calls` [EXTRACTED]
- [[.test_register_group_agent_with_chat_type_supergroup()]] - `calls` [EXTRACTED]
- [[.test_separate_networks_pass()]] - `calls` [EXTRACTED]
- [[.test_separate_volumes_pass()]] - `calls` [EXTRACTED]
- [[.test_serialization_roundtrip()]] - `calls` [EXTRACTED]
- [[.test_shared_network_detected()]] - `calls` [EXTRACTED]
- [[.test_shared_network_flagged_in_full_check()]] - `calls` [EXTRACTED]
- [[.test_shared_volume_detected()]] - `calls` [EXTRACTED]
- [[.test_shared_volume_flagged_in_full_check()]] - `calls` [EXTRACTED]
- [[.test_single_agent_fully_secure()]] - `calls` [EXTRACTED]
- [[.test_unregister_missing_returns_none()]] - `calls` [EXTRACTED]
- [[.test_unregister_removes_agent()]] - `calls` [EXTRACTED]
- [[.test_writable_root_flagged()]] - `calls` [EXTRACTED]
- [[.to_dict()_11]] - `method` [EXTRACTED]
- [[.unregister()]] - `method` [EXTRACTED]
- [[MiddlewareManager]] - `uses` [INFERRED]
- [[Registry mapping agent IDs to container configurations.]] - `rationale_for` [EXTRACTED]
- [[TestAgentIsolation]] - `uses` [INFERRED]
- [[TestAgentRegistry]] - `uses` [INFERRED]
- [[TestAgentRegistryGroupIdentity]] - `uses` [INFERRED]
- [[TestGenerateCompose]] - `uses` [INFERRED]
- [[TestNetworkIsolation]] - `uses` [INFERRED]
- [[TestSharedNothing]] - `uses` [INFERRED]
- [[TestVolumeIsolation]] - `uses` [INFERRED]
- [[agent_isolation.py_2]] - `contains` [EXTRACTED]
- [[lifespan()]] - `uses` [INFERRED]
- [[lifespan.py]] - `imports` [EXTRACTED]
- [[middleware.py_2]] - `imports` [EXTRACTED]
- [[test_agent_isolation.py]] - `imports` [EXTRACTED]
- [[test_group_isolation.py]] - `imports` [EXTRACTED]
- [[test_security_hardening.py]] - `imports` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/Community_38