---
type: community
members: 53
---

# A2AMessage

**Members:** 53 nodes

## Members
- [[.__init__()_4]] - code - gateway/cli/client.py
- [[._request()]] - code - gateway/cli/client.py
- [[.add_collaborator()]] - code - gateway/cli/client.py
- [[.add_group_member()]] - code - gateway/cli/client.py
- [[.approve_egress()]] - code - gateway/cli/client.py
- [[.block_egress()]] - code - gateway/cli/client.py
- [[.delete()]] - code - gateway/cli/client.py
- [[.deny_egress()]] - code - gateway/cli/client.py
- [[.edge_enroll()]] - code - gateway/cli/client.py
- [[.edge_kill()]] - code - gateway/cli/client.py
- [[.edge_status()]] - code - gateway/cli/client.py
- [[.edge_unkill()]] - code - gateway/cli/client.py
- [[.freeze()]] - code - gateway/cli/client.py
- [[.get()_2]] - code - gateway/cli/client.py
- [[.get_correlation()]] - code - gateway/cli/client.py
- [[.get_egress_pending()]] - code - gateway/cli/client.py
- [[.get_events()]] - code - gateway/cli/client.py
- [[.get_groups()]] - code - gateway/cli/client.py
- [[.get_health()]] - code - gateway/cli/client.py
- [[.get_logs()]] - code - gateway/cli/client.py
- [[.get_risk()]] - code - gateway/cli/client.py
- [[.get_services()]] - code - gateway/cli/client.py
- [[.get_users()]] - code - gateway/cli/client.py
- [[.post()_2]] - code - gateway/cli/client.py
- [[.put()]] - code - gateway/cli/client.py
- [[.restart_service()]] - code - gateway/cli/client.py
- [[.run_scan()]] - code - gateway/cli/client.py
- [[.set_group_mode()]] - code - gateway/cli/client.py
- [[.stop_service()]] - code - gateway/cli/client.py
- [[.test_empty_response_body_returns_empty_dict()]] - code - gateway/tests/test_cli_coverage.py
- [[.test_env_token_and_url_used()]] - code - gateway/tests/test_cli_coverage.py
- [[.test_explicit_args_win()]] - code - gateway/tests/test_cli_coverage.py
- [[.test_gateway_password_fallback()]] - code - gateway/tests/test_cli_coverage.py
- [[.test_get_builds_url_headers_and_parses_json()]] - code - gateway/tests/test_cli_coverage.py
- [[.test_get_with_params_encodes_query_string()]] - code - gateway/tests/test_cli_coverage.py
- [[.test_http_error_with_json_body_returns_parsed_payload()]] - code - gateway/tests/test_cli_coverage.py
- [[.test_http_error_with_non_json_body_returns_error_dict()]] - code - gateway/tests/test_cli_coverage.py
- [[.test_init_strips_trailing_slash_and_builds_soc_base()]] - code - gateway/tests/test_cli_coverage.py
- [[.test_missing_token_raises_value_error()]] - code - gateway/tests/test_cli_coverage.py
- [[.test_post_serializes_body()]] - code - gateway/tests/test_cli_coverage.py
- [[.test_put_and_delete_methods()]] - code - gateway/tests/test_cli_coverage.py
- [[Any_3]] - code - gateway/cli/client.py
- [[Build SCLClient from args or environment variables.]] - rationale - gateway/cli/client.py
- [[Exception_3]] - code - gateway/tests/test_cli_coverage.py
- [[Minimal synchronous httpx-free client for the SCL API.]] - rationale - gateway/cli/client.py
- [[Patch gateway.cli.client.urlopen; return list of captured Request objects.]] - rationale - gateway/tests/test_cli_coverage.py
- [[SCLClient]] - code - gateway/cli/client.py
- [[TestClientFromEnv]] - code - gateway/tests/test_cli_coverage.py
- [[TestSCLClientRequest]] - code - gateway/tests/test_cli_coverage.py
- [[_patch_urlopen()]] - code - gateway/tests/test_cli_coverage.py
- [[client.py]] - code - gateway/cli/client.py
- [[client_from_env()]] - code - gateway/cli/client.py
- [[test_convenience_methods_hit_expected_endpoints()]] - code - gateway/tests/test_cli_coverage.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/A2AMessage
SORT file.name ASC
```

## Connections to other communities
- 9 edges to [[_COMMUNITY_PortManager]]
- 5 edges to [[_COMMUNITY_test_soc_realtime_coverage.py]]
- 3 edges to [[_COMMUNITY_AgentShroud v0.7.0 Blue Team Security Audit Repo]]
- 2 edges to [[_COMMUNITY_AgentShroud (system, C4 context)]]
- 1 edge to [[_COMMUNITY_check_command()]]
- 1 edge to [[_COMMUNITY_SecurityConfig]]

## Top bridge nodes
- [[SCLClient]] - degree 57, connects to 4 communities
- [[test_convenience_methods_hit_expected_endpoints()]] - degree 4, connects to 2 communities
- [[_patch_urlopen()]] - degree 11, connects to 1 community
- [[TestSCLClientRequest]] - degree 10, connects to 1 community
- [[TestClientFromEnv]] - degree 6, connects to 1 community