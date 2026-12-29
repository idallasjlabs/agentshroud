---
type: community
members: 14
---

# 3. Security Controls

**Members:** 14 nodes

## Members
- [[.manager()]] - code - gateway/tests/test_key_rotation.py
- [[.sample_credential()]] - code - gateway/tests/test_key_rotation.py
- [[.test_get_credential_status()]] - code - gateway/tests/test_key_rotation.py
- [[.test_get_health_score_all_healthy()]] - code - gateway/tests/test_key_rotation.py
- [[.test_get_health_score_mixed_states()]] - code - gateway/tests/test_key_rotation.py
- [[.test_register_credential()]] - code - gateway/tests/test_key_rotation.py
- [[Create a manager with test configuration.]] - rationale - gateway/tests/test_key_rotation.py
- [[Create a sample credential for testing.]] - rationale - gateway/tests/test_key_rotation.py
- [[Test credential registration.]] - rationale - gateway/tests/test_key_rotation.py
- [[Test credential status reporting.]] - rationale - gateway/tests/test_key_rotation.py
- [[Test health score calculation with all healthy credentials.]] - rationale - gateway/tests/test_key_rotation.py
- [[Test health score with mixed credential states.]] - rationale - gateway/tests/test_key_rotation.py
- [[Test key rotation manager functionality.]] - rationale - gateway/tests/test_key_rotation.py
- [[TestKeyRotationManager]] - code - gateway/tests/test_key_rotation.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/3_Security_Controls
SORT file.name ASC
```

## Connections to other communities
- 5 edges to [[_COMMUNITY_Skill MCP AWS Profile Configuration (MCPM-AWS-P]]
- 2 edges to [[_COMMUNITY_start-agentshroud.sh]]
- 2 edges to [[_COMMUNITY_Pre-Deployment Checklist]]
- 2 edges to [[_COMMUNITY_CollaboratorGreeter]]
- 1 edge to [[_COMMUNITY_AgentShroud™ Security Policy]]
- 1 edge to [[_COMMUNITY_AgentShroud Operations Cheat Sheet]]

## Top bridge nodes
- [[TestKeyRotationManager]] - degree 15, connects to 6 communities
- [[.manager()]] - degree 4, connects to 2 communities
- [[.sample_credential()]] - degree 3, connects to 1 community
- [[.test_get_health_score_all_healthy()]] - degree 3, connects to 1 community
- [[.test_get_health_score_mixed_states()]] - degree 3, connects to 1 community