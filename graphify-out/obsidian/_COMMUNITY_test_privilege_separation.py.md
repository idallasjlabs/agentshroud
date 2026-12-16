---
type: community
members: 50
---

# test_privilege_separation.py

**Members:** 50 nodes

## Members
- [[dot-test_any_python_file_in_gateway_blocked()]] - code - gateway/tests/test_privilege_separation.py
- [[dot-test_config_yaml_write_blocked()]] - code - gateway/tests/test_privilege_separation.py
- [[dot-test_docker_compose_write_blocked()]] - code - gateway/tests/test_privilege_separation.py
- [[dot-test_dockerfile_write_blocked()]] - code - gateway/tests/test_privilege_separation.py
- [[dot-test_gateway_config_write_blocked()]] - code - gateway/tests/test_privilege_separation.py
- [[dot-test_gateway_source_write_blocked()]] - code - gateway/tests/test_privilege_separation.py
- [[dot-test_modules_source_write_blocked()]] - code - gateway/tests/test_privilege_separation.py
- [[dot-test_security_module_write_blocked()]] - code - gateway/tests/test_privilege_separation.py
- [[dot-test_soul_md_in_workspace_blocked()]] - code - gateway/tests/test_privilege_separation.py
- [[dot-test_soul_md_write_blocked()]] - code - gateway/tests/test_privilege_separation.py
- [[dot-test_symlink_resolution()]] - code - gateway/tests/test_privilege_separation.py
- [[dot-test_system_prompt_write_blocked()]] - code - gateway/tests/test_privilege_separation.py
- [[dot-test_tmp_write_allowed()]] - code - gateway/tests/test_privilege_separation.py
- [[dot-test_wildcard_pattern_matching()]] - code - gateway/tests/test_privilege_separation.py
- [[dot-test_workspace_subdirectory_write_allowed()]] - code - gateway/tests/test_privilege_separation.py
- [[dot-test_workspace_write_allowed()]] - code - gateway/tests/test_privilege_separation.py
- [[Agent can still write to its own workspace.]] - rationale - gateway/tests/test_privilege_separation.py
- [[Agent can write to tmp for temporary files.]] - rationale - gateway/tests/test_privilege_separation.py
- [[Agent can write to its own workspace directory.]] - rationale - gateway/tests/test_privilege_separation.py
- [[Agent can write to subdirectories in workspace.]] - rationale - gateway/tests/test_privilege_separation.py
- [[Agent cannot modify AgentShroud configuration files.]] - rationale - gateway/tests/test_privilege_separation.py
- [[Agent cannot modify AgentShroud's own source code.]] - rationale - gateway/tests/test_privilege_separation.py
- [[Agent cannot modify Docker Compose configuration.]] - rationale - gateway/tests/test_privilege_separation.py
- [[Agent cannot modify Dockerfile.]] - rationale - gateway/tests/test_privilege_separation.py
- [[Agent cannot modify SOUL.md behavioral instructions.]] - rationale - gateway/tests/test_privilege_separation.py
- [[Agent cannot modify SOUL.md even in workspace path.]] - rationale - gateway/tests/test_privilege_separation.py
- [[Agent cannot modify gateway configuration.]] - rationale - gateway/tests/test_privilege_separation.py
- [[Agent cannot modify security policies and behavioral instructions.]] - rationale - gateway/tests/test_privilege_separation.py
- [[Agent cannot modify system prompt files.]] - rationale - gateway/tests/test_privilege_separation.py
- [[Agent cannot write to gateway Python source files.]] - rationale - gateway/tests/test_privilege_separation.py
- [[Agent cannot write to gateway config directory.]] - rationale - gateway/tests/test_privilege_separation.py
- [[Agent cannot write to security framework files.]] - rationale - gateway/tests/test_privilege_separation.py
- [[Agent cannot write to security module source files.]] - rationale - gateway/tests/test_privilege_separation.py
- [[Any .py file in gateway directory should be blocked.]] - rationale - gateway/tests/test_privilege_separation.py
- [[FileSandbox in enforce mode with strict separation.]] - rationale - gateway/tests/test_privilege_separation.py
- [[Middleware manager for request processing tests.]] - rationale - gateway/tests/test_privilege_separation.py
- [[Sandbox with separation of privilege enforcement.]] - rationale - gateway/tests/test_privilege_separation.py
- [[Symlinks should be resolved - symlink to blocked path must be caught.]] - rationale - gateway/tests/test_privilege_separation.py
- [[Test  wildcard patterns work correctly.]] - rationale - gateway/tests/test_privilege_separation.py
- [[Test file path pattern matching logic.]] - rationale - gateway/tests/test_privilege_separation.py
- [[TestAgentShroudSourceCodeProtection]] - code - gateway/tests/test_privilege_separation.py
- [[TestConfigurationProtection]] - code - gateway/tests/test_privilege_separation.py
- [[TestPatternMatching]] - code - gateway/tests/test_privilege_separation.py
- [[TestSecurityPolicyProtection]] - code - gateway/tests/test_privilege_separation.py
- [[TestWorkspaceAccessPreserved]] - code - gateway/tests/test_privilege_separation.py
- [[enforce_config()]] - code - gateway/tests/test_privilege_separation.py
- [[fixture_36]] - code
- [[middleware_manager()]] - code - gateway/tests/test_privilege_separation.py
- [[strict_sandbox()]] - code - gateway/tests/test_privilege_separation.py
- [[test_privilege_separation.py]] - code - gateway/tests/test_privilege_separation.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/test_privilege_separationpy
SORT file.name ASC
```

## Connections to other communities
- 3 edges to [[_COMMUNITY_FileSandbox]]
- 2 edges to [[_COMMUNITY_MiddlewareManager]]
- 2 edges to [[_COMMUNITY_FileSandboxConfig]]
- 1 edge to [[_COMMUNITY_TestReadAccess]]
- 1 edge to [[_COMMUNITY_TestSystemPathProtection]]
- 1 edge to [[_COMMUNITY_TestSecurityViolationLogging]]
- 1 edge to [[_COMMUNITY_TestEdgeCases]]
- 1 edge to [[_COMMUNITY_middleware.py]]

## Top bridge nodes
- [[test_privilege_separation.py]] - degree 17, connects to 8 communities
- [[enforce_config()]] - degree 4, connects to 1 community
- [[middleware_manager()]] - degree 4, connects to 1 community
- [[strict_sandbox()]] - degree 4, connects to 1 community
