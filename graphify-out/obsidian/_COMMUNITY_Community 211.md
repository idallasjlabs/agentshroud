---
type: community
members: 36
---

# Community 211

**Members:** 36 nodes

## Members
- [[..' escaping the allowed root is rejected — never reaches proxy.write_file().]] - rationale - gateway/tests/test_ssh_write_file_endpoint.py
- [[.test_absolute_path_outside_root_rejected()]] - code - gateway/tests/test_ssh_write_file_endpoint.py
- [[.test_absolute_path_under_root_accepted()]] - code - gateway/tests/test_ssh_write_file_endpoint.py
- [[.test_content_at_exact_cap_accepted()]] - code - gateway/tests/test_ssh_write_file_endpoint.py
- [[.test_dotdot_traversal_from_absolute_path_rejected()]] - code - gateway/tests/test_ssh_write_file_endpoint.py
- [[.test_dotdot_traversal_rejected()]] - code - gateway/tests/test_ssh_write_file_endpoint.py
- [[.test_invalid_base64_rejected()]] - code - gateway/tests/test_ssh_write_file_endpoint.py
- [[.test_null_byte_rejected()]] - code - gateway/tests/test_ssh_write_file_endpoint.py
- [[.test_oversized_content_rejected()]] - code - gateway/tests/test_ssh_write_file_endpoint.py
- [[.test_prefix_collision_sibling_dir_rejected()]] - code - gateway/tests/test_ssh_write_file_endpoint.py
- [[.test_relative_path_resolved_under_root_accepted()]] - code - gateway/tests/test_ssh_write_file_endpoint.py
- [[.test_root_itself_rejected()]] - code - gateway/tests/test_ssh_write_file_endpoint.py
- [[.test_unknown_host_rejected()]] - code - gateway/tests/test_ssh_write_file_endpoint.py
- [[.test_whitespace_only_path_rejected_at_proxy_layer()]] - code - gateway/tests/test_ssh_write_file_endpoint.py
- [[.test_write_file_absolute_path_outside_root_rejected()]] - code - gateway/tests/test_ssh_write_file_endpoint.py
- [[.test_write_file_absolute_path_prefix_collision_rejected()]] - code - gateway/tests/test_ssh_write_file_endpoint.py
- [[.test_write_file_denial_is_audited()]] - code - gateway/tests/test_ssh_write_file_endpoint.py
- [[.test_write_file_disallowed_host_rejected()]] - code - gateway/tests/test_ssh_write_file_endpoint.py
- [[.test_write_file_empty_path_rejected()]] - code - gateway/tests/test_ssh_write_file_endpoint.py
- [[.test_write_file_invalid_base64_rejected()]] - code - gateway/tests/test_ssh_write_file_endpoint.py
- [[.test_write_file_no_auth()]] - code - gateway/tests/test_ssh_write_file_endpoint.py
- [[.test_write_file_oversized_content_rejected()]] - code - gateway/tests/test_ssh_write_file_endpoint.py
- [[.test_write_file_path_traversal_dotdot_rejected()]] - code - gateway/tests/test_ssh_write_file_endpoint.py
- [[.test_write_file_ssh_disabled_returns_503()]] - code - gateway/tests/test_ssh_write_file_endpoint.py
- [[A directory that shares the root as a raw string prefix but is not actually…]] - rationale - gateway/tests/test_ssh_write_file_endpoint.py
- [[A host not present in the SSH allowlist is rejected with 404.]] - rationale - gateway/tests/test_ssh_write_file_endpoint.py
- [[A sibling directory that merely shares the root as a string prefix (no ''…]] - rationale - gateway/tests/test_ssh_write_file_endpoint.py
- [[Absolute path outside the approved root is rejected.]] - rationale - gateway/tests/test_ssh_write_file_endpoint.py
- [[Decoded content exceeding the ~500KB cap is rejected with 413, and…]] - rationale - gateway/tests/test_ssh_write_file_endpoint.py
- [[Denied write attempts are logged to the ledger for audit (no raw content stored…]] - rationale - gateway/tests/test_ssh_write_file_endpoint.py
- [[Direct unit coverage of validate_write_file()'s own empty-path guard (the…]] - rationale - gateway/tests/test_ssh_write_file_endpoint.py
- [[Malformed base64 is rejected at the Pydantic model layer (422), never silently…]] - rationale - gateway/tests/test_ssh_write_file_endpoint.py
- [[TestSSHProxyValidateWriteFile]] - code - gateway/tests/test_ssh_write_file_endpoint.py
- [[TestSSHWriteFileEndpoint]] - code - gateway/tests/test_ssh_write_file_endpoint.py
- [[Unit tests for SSHProxy.validate_write_file().]] - rationale - gateway/tests/test_ssh_write_file_endpoint.py
- [[_b64()]] - code - gateway/tests/test_ssh_write_file_endpoint.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Community_211
SORT file.name ASC
```

## Connections to other communities
- 14 edges to [[_COMMUNITY_Community 131]]
- 7 edges to [[_COMMUNITY_Community 1023]]
- 6 edges to [[_COMMUNITY_Community 348]]
- 3 edges to [[_COMMUNITY_Community 2]]
- 1 edge to [[_COMMUNITY_Community 1506]]

## Top bridge nodes
- [[_b64()]] - degree 33, connects to 4 communities
- [[TestSSHProxyValidateWriteFile]] - degree 16, connects to 2 communities
- [[TestSSHWriteFileEndpoint]] - degree 14, connects to 2 communities
- [[.test_prefix_collision_sibling_dir_rejected()]] - degree 4, connects to 1 community
- [[.test_whitespace_only_path_rejected_at_proxy_layer()]] - degree 4, connects to 1 community