---
type: community
members: 40
---

# _b64

**Members:** 40 nodes

## Members
- [[dot-' escaping the allowed root is rejected — never reaches proxy.write_file().]] - rationale - gateway/tests/test_ssh_write_file_endpoint.py
- [[dot-test_absolute_path_outside_root_rejected()]] - code - gateway/tests/test_ssh_write_file_endpoint.py
- [[dot-test_absolute_path_under_root_accepted()]] - code - gateway/tests/test_ssh_write_file_endpoint.py
- [[dot-test_content_at_exact_cap_accepted()]] - code - gateway/tests/test_ssh_write_file_endpoint.py
- [[dot-test_dotdot_traversal_from_absolute_path_rejected()]] - code - gateway/tests/test_ssh_write_file_endpoint.py
- [[dot-test_dotdot_traversal_rejected()]] - code - gateway/tests/test_ssh_write_file_endpoint.py
- [[dot-test_invalid_base64_rejected()]] - code - gateway/tests/test_ssh_write_file_endpoint.py
- [[dot-test_null_byte_rejected()]] - code - gateway/tests/test_ssh_write_file_endpoint.py
- [[dot-test_oversized_content_rejected()]] - code - gateway/tests/test_ssh_write_file_endpoint.py
- [[dot-test_prefix_collision_sibling_dir_rejected()]] - code - gateway/tests/test_ssh_write_file_endpoint.py
- [[dot-test_relative_path_resolved_under_root_accepted()]] - code - gateway/tests/test_ssh_write_file_endpoint.py
- [[dot-test_root_itself_rejected()]] - code - gateway/tests/test_ssh_write_file_endpoint.py
- [[dot-test_unknown_host_rejected()]] - code - gateway/tests/test_ssh_write_file_endpoint.py
- [[dot-test_whitespace_only_path_rejected_at_proxy_layer()]] - code - gateway/tests/test_ssh_write_file_endpoint.py
- [[dot-test_write_file_absolute_path_outside_root_rejected()]] - code - gateway/tests/test_ssh_write_file_endpoint.py
- [[dot-test_write_file_absolute_path_prefix_collision_rejected()]] - code - gateway/tests/test_ssh_write_file_endpoint.py
- [[dot-test_write_file_denial_is_audited()]] - code - gateway/tests/test_ssh_write_file_endpoint.py
- [[dot-test_write_file_disallowed_host_rejected()]] - code - gateway/tests/test_ssh_write_file_endpoint.py
- [[dot-test_write_file_empty_path_rejected()]] - code - gateway/tests/test_ssh_write_file_endpoint.py
- [[dot-test_write_file_invalid_base64_rejected()]] - code - gateway/tests/test_ssh_write_file_endpoint.py
- [[dot-test_write_file_no_auth()]] - code - gateway/tests/test_ssh_write_file_endpoint.py
- [[dot-test_write_file_oversized_content_rejected()]] - code - gateway/tests/test_ssh_write_file_endpoint.py
- [[dot-test_write_file_path_traversal_dotdot_rejected()]] - code - gateway/tests/test_ssh_write_file_endpoint.py
- [[dot-test_write_file_remote_failure_returns_200_with_success_false()]] - code - gateway/tests/test_ssh_write_file_endpoint.py
- [[dot-test_write_file_ssh_disabled_returns_503()]] - code - gateway/tests/test_ssh_write_file_endpoint.py
- [[dot-test_write_file_valid_round_trip()]] - code - gateway/tests/test_ssh_write_file_endpoint.py
- [[A directory that shares the root as a raw string prefix but is not actually…]] - rationale - gateway/tests/test_ssh_write_file_endpoint.py
- [[A host not present in the SSH allowlist is rejected with 404.]] - rationale - gateway/tests/test_ssh_write_file_endpoint.py
- [[A sibling directory that merely shares the root as a string prefix (no ''…]] - rationale - gateway/tests/test_ssh_write_file_endpoint.py
- [[Absolute path outside the approved root is rejected.]] - rationale - gateway/tests/test_ssh_write_file_endpoint.py
- [[Decoded content exceeding the ~500KB cap is rejected with 413, and…]] - rationale - gateway/tests/test_ssh_write_file_endpoint.py
- [[Denied write attempts are logged to the ledger for audit (no raw content stored…]] - rationale - gateway/tests/test_ssh_write_file_endpoint.py
- [[Direct unit coverage of validate_write_file()'s own empty-path guard (the…]] - rationale - gateway/tests/test_ssh_write_file_endpoint.py
- [[Malformed base64 is rejected at the Pydantic model layer (422), never silently…]] - rationale - gateway/tests/test_ssh_write_file_endpoint.py
- [[Mirrors sshexec a nonzero remote exit code is surfaced in the 200 response…]] - rationale - gateway/tests/test_ssh_write_file_endpoint.py
- [[TestSSHProxyValidateWriteFile]] - code - gateway/tests/test_ssh_write_file_endpoint.py
- [[TestSSHWriteFileEndpoint]] - code - gateway/tests/test_ssh_write_file_endpoint.py
- [[Unit tests for SSHProxy.validate_write_file().]] - rationale - gateway/tests/test_ssh_write_file_endpoint.py
- [[Valid request SSHProxy.write_file() is invoked with decoded pathcontent…]] - rationale - gateway/tests/test_ssh_write_file_endpoint.py
- [[_b64()]] - code - gateway/tests/test_ssh_write_file_endpoint.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/_b64
SORT file.name ASC
```

## Connections to other communities
- 14 edges to [[_COMMUNITY_SSHProxy]]
- 6 edges to [[_COMMUNITY_dot-test_write_file_non_numeric_stdout_falls_back_to_zero_bytes]]
- 5 edges to [[_COMMUNITY_SSHWriteResult]]
- 3 edges to [[_COMMUNITY_lifespan.py]]
- 1 edge to [[_COMMUNITY_dot-test_content_with_semicolon_backtick_redirect_round_trips_through_full_endpoint]]

## Top bridge nodes
- [[_b64()]] - degree 33, connects to 4 communities
- [[TestSSHProxyValidateWriteFile]] - degree 16, connects to 2 communities
- [[TestSSHWriteFileEndpoint]] - degree 14, connects to 2 communities
- [[dot-test_prefix_collision_sibling_dir_rejected()]] - degree 4, connects to 1 community
- [[dot-test_whitespace_only_path_rejected_at_proxy_layer()]] - degree 4, connects to 1 community
