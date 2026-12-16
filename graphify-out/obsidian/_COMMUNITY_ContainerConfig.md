---
type: community
members: 33
---

# ContainerConfig

**Members:** 33 nodes

## Members
- [[dot-from_dict()_2]] - code - gateway/security/agent_isolation.py
- [[dot-get()_1]] - code - gateway/security/agent_isolation.py
- [[dot-register()]] - code - gateway/security/agent_isolation.py
- [[dot-setup_method()_9]] - code - gateway/tests/test_security_hardening.py
- [[dot-test_container_config_defaults()]] - code - gateway/tests/test_security_hardening.py
- [[dot-test_generate_compose()]] - code - gateway/tests/test_security_hardening.py
- [[dot-test_group_agents_are_isolatable()]] - code - gateway/tests/test_group_isolation.py
- [[dot-test_group_and_collab_identities_coexist()]] - code - gateway/tests/test_group_isolation.py
- [[dot-test_list_agents()]] - code - gateway/tests/test_security_hardening.py
- [[dot-test_network_isolation_ok()]] - code - gateway/tests/test_security_hardening.py
- [[dot-test_network_isolation_violation()]] - code - gateway/tests/test_security_hardening.py
- [[dot-test_register_and_get()]] - code - gateway/tests/test_security_hardening.py
- [[dot-test_register_group_agent_identity()]] - code - gateway/tests/test_group_isolation.py
- [[dot-test_register_group_agent_with_chat_type_supergroup()]] - code - gateway/tests/test_group_isolation.py
- [[dot-test_serialization()]] - code - gateway/tests/test_security_hardening.py
- [[dot-test_shared_nothing_ok()]] - code - gateway/tests/test_security_hardening.py
- [[dot-test_shared_nothing_security_issue()]] - code - gateway/tests/test_security_hardening.py
- [[dot-test_unregister()]] - code - gateway/tests/test_security_hardening.py
- [[dot-test_volume_isolation_ok()]] - code - gateway/tests/test_security_hardening.py
- [[dot-test_volume_isolation_violation()]] - code - gateway/tests/test_security_hardening.py
- [[dot-unregister()]] - code - gateway/security/agent_isolation.py
- [[AgentRegistry must accept group-{chat_id} agent IDs with chat_type metadata.]] - rationale - gateway/tests/test_group_isolation.py
- [[ContainerConfig]] - code - gateway/security/agent_isolation.py
- [[Deserialize registry from dict.]] - rationale - gateway/security/agent_isolation.py
- [[Get container config for an agent.]] - rationale - gateway/security/agent_isolation.py
- [[Register a group-{chat_id} identity in AgentRegistry.]] - rationale - gateway/tests/test_group_isolation.py
- [[Register a supergroup-type agent identity.]] - rationale - gateway/tests/test_group_isolation.py
- [[Register an agent with its container configuration.]] - rationale - gateway/security/agent_isolation.py
- [[Remove an agent from the registry.]] - rationale - gateway/security/agent_isolation.py
- [[TestAgentIsolation]] - code - gateway/tests/test_security_hardening.py
- [[TestAgentRegistryGroupIdentity]] - code - gateway/tests/test_group_isolation.py
- [[Two group identities should each have distinct volumes.]] - rationale - gateway/tests/test_group_isolation.py
- [[group-{chat_id} and collab-{uid} identities can coexist in the same registry.]] - rationale - gateway/tests/test_group_isolation.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/ContainerConfig
SORT file.name ASC
```

## Connections to other communities
- 24 edges to [[_COMMUNITY_AgentRegistry]]
- 2 edges to [[_COMMUNITY_middleware.py]]
- 2 edges to [[_COMMUNITY_EncryptedStore]]
- 1 edge to [[_COMMUNITY_lifespan.py]]
- 1 edge to [[_COMMUNITY_lifespan]]

## Top bridge nodes
- [[ContainerConfig]] - degree 22, connects to 5 communities
- [[TestAgentIsolation]] - degree 18, connects to 2 communities
- [[TestAgentRegistryGroupIdentity]] - degree 8, connects to 2 communities
- [[dot-from_dict()_2]] - degree 5, connects to 1 community
- [[dot-test_group_agents_are_isolatable()]] - degree 4, connects to 1 community
