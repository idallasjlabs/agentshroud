---
type: community
members: 46
---

# AgentRegistry

**Members:** 46 nodes

## Members
- [[dot-__init__()_153]] - code - gateway/security/agent_isolation.py
- [[dot-__init__()_154]] - code - gateway/security/agent_isolation.py
- [[dot-generate_compose()]] - code - gateway/security/agent_isolation.py
- [[dot-list_agents()]] - code - gateway/security/agent_isolation.py
- [[dot-test_capabilities_not_dropped_flagged()]] - code - gateway/tests/test_agent_isolation.py
- [[dot-test_compose_contains_all_agents()]] - code - gateway/tests/test_agent_isolation.py
- [[dot-test_compose_networks_are_internal()]] - code - gateway/tests/test_agent_isolation.py
- [[dot-test_compose_security_opts()]] - code - gateway/tests/test_agent_isolation.py
- [[dot-test_fully_isolated_agents_pass()]] - code - gateway/tests/test_agent_isolation.py
- [[dot-test_get_missing_returns_none()_1]] - code - gateway/tests/test_agent_isolation.py
- [[dot-test_list_agents()_1]] - code - gateway/tests/test_agent_isolation.py
- [[dot-test_new_privileges_allowed_flagged()]] - code - gateway/tests/test_agent_isolation.py
- [[dot-test_register_and_get()_1]] - code - gateway/tests/test_agent_isolation.py
- [[dot-test_separate_networks_pass()]] - code - gateway/tests/test_agent_isolation.py
- [[dot-test_separate_volumes_pass()]] - code - gateway/tests/test_agent_isolation.py
- [[dot-test_serialization_roundtrip()]] - code - gateway/tests/test_agent_isolation.py
- [[dot-test_shared_network_detected()]] - code - gateway/tests/test_agent_isolation.py
- [[dot-test_shared_network_flagged_in_full_check()]] - code - gateway/tests/test_agent_isolation.py
- [[dot-test_shared_volume_detected()]] - code - gateway/tests/test_agent_isolation.py
- [[dot-test_shared_volume_flagged_in_full_check()]] - code - gateway/tests/test_agent_isolation.py
- [[dot-test_single_agent_fully_secure()]] - code - gateway/tests/test_agent_isolation.py
- [[dot-test_unregister_missing_returns_none()]] - code - gateway/tests/test_agent_isolation.py
- [[dot-test_unregister_removes_agent()]] - code - gateway/tests/test_agent_isolation.py
- [[dot-test_writable_root_flagged()]] - code - gateway/tests/test_agent_isolation.py
- [[dot-to_dict()_9]] - code - gateway/security/agent_isolation.py
- [[A single properly-configured agent should have zero issues.]] - rationale - gateway/tests/test_agent_isolation.py
- [[AgentRegistry]] - code - gateway/security/agent_isolation.py
- [[Enum_27]] - code
- [[Generate Docker Compose config for all registered agents.]] - rationale - gateway/security/agent_isolation.py
- [[Helper to create a ContainerConfig with sensible defaults.]] - rationale - gateway/tests/test_agent_isolation.py
- [[IsolationStatus]] - code - gateway/security/agent_isolation.py
- [[IsolationVerifier]] - code - gateway/security/agent_isolation.py
- [[List all registered agent IDs.]] - rationale - gateway/security/agent_isolation.py
- [[Registry mapping agent IDs to container configurations.]] - rationale - gateway/security/agent_isolation.py
- [[Serialize registry to dict.]] - rationale - gateway/security/agent_isolation.py
- [[TestAgentRegistry]] - code - gateway/tests/test_agent_isolation.py
- [[TestGenerateCompose]] - code - gateway/tests/test_agent_isolation.py
- [[TestNetworkIsolation]] - code - gateway/tests/test_agent_isolation.py
- [[TestSharedNothing]] - code - gateway/tests/test_agent_isolation.py
- [[TestVolumeIsolation]] - code - gateway/tests/test_agent_isolation.py
- [[Tests for gatewaysecurityagent_isolation.py — verify shared-nothing isolation.]] - rationale - gateway/tests/test_agent_isolation.py
- [[Verify container isolation properties.]] - rationale - gateway/security/agent_isolation.py
- [[_make_config()]] - code - gateway/tests/test_agent_isolation.py
- [[agent_isolation.py]] - code - gateway/security/agent_isolation.py
- [[str_14]] - code
- [[test_agent_isolation.py]] - code - gateway/tests/test_agent_isolation.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/AgentRegistry
SORT file.name ASC
```

## Connections to other communities
- 24 edges to [[_COMMUNITY_ContainerConfig]]
- 4 edges to [[_COMMUNITY_dot-verify_shared_nothing]]
- 4 edges to [[_COMMUNITY_middleware.py]]
- 4 edges to [[_COMMUNITY_EncryptedStore]]
- 3 edges to [[_COMMUNITY_lifespan.py]]
- 2 edges to [[_COMMUNITY_lifespan]]
- 1 edge to [[_COMMUNITY_dot-__init__]]
- 1 edge to [[_COMMUNITY_MiddlewareManager]]
- 1 edge to [[_COMMUNITY_test_security_audit.py]]
- 1 edge to [[_COMMUNITY_parse_clamscan_output]]

## Top bridge nodes
- [[AgentRegistry]] - degree 50, connects to 7 communities
- [[IsolationVerifier]] - degree 37, connects to 5 communities
- [[agent_isolation.py]] - degree 11, connects to 5 communities
- [[IsolationStatus]] - degree 11, connects to 4 communities
- [[_make_config()]] - degree 21, connects to 1 community
