---
type: community
members: 50
---

# PortManager

**Members:** 50 nodes

## Members
- [[.test_add_collaborator()]] - code - gateway/tests/test_cli_coverage.py
- [[.test_add_group_member()]] - code - gateway/tests/test_cli_coverage.py
- [[.test_approve()]] - code - gateway/tests/test_cli_coverage.py
- [[.test_default_format_is_json_when_not_tty()]] - code - gateway/tests/test_cli_coverage.py
- [[.test_deny()]] - code - gateway/tests/test_cli_coverage.py
- [[.test_enroll()]] - code - gateway/tests/test_cli_coverage.py
- [[.test_enroll_ttl_bounded()]] - code - gateway/tests/test_cli_coverage.py
- [[.test_freeze_confirmation_required()]] - code - gateway/tests/test_cli_coverage.py
- [[.test_freeze_success()]] - code - gateway/tests/test_cli_coverage.py
- [[.test_get_events_passes_severity_and_limit()]] - code - gateway/tests/test_cli_coverage.py
- [[.test_get_logs_echoes_lines()]] - code - gateway/tests/test_cli_coverage.py
- [[.test_get_logs_non_dict_result_prints_nothing()]] - code - gateway/tests/test_cli_coverage.py
- [[.test_get_services()]] - code - gateway/tests/test_cli_coverage.py
- [[.test_kill_each_scope()]] - code - gateway/tests/test_cli_coverage.py
- [[.test_kill_needs_exactly_one_target()]] - code - gateway/tests/test_cli_coverage.py
- [[.test_kill_without_confirm_is_not_success()]] - code - gateway/tests/test_cli_coverage.py
- [[.test_restart_service_confirmation_required()]] - code - gateway/tests/test_cli_coverage.py
- [[.test_restart_service_success()]] - code - gateway/tests/test_cli_coverage.py
- [[.test_scan()]] - code - gateway/tests/test_cli_coverage.py
- [[.test_scan_invalid_scanner_rejected()]] - code - gateway/tests/test_cli_coverage.py
- [[.test_server_error_exits_nonzero()]] - code - gateway/tests/test_cli_coverage.py
- [[.test_set_mode_invalid_choice_rejected()]] - code - gateway/tests/test_cli_coverage.py
- [[.test_set_mode_valid_choice()]] - code - gateway/tests/test_cli_coverage.py
- [[.test_simple_get_subcommands()]] - code - gateway/tests/test_cli_coverage.py
- [[.test_status_disabled_table()]] - code - gateway/tests/test_cli_coverage.py
- [[.test_status_json()]] - code - gateway/tests/test_cli_coverage.py
- [[.test_status_table_lists_vendors_and_recent()]] - code - gateway/tests/test_cli_coverage.py
- [[.test_stop_service_confirmation_required()]] - code - gateway/tests/test_cli_coverage.py
- [[.test_stop_service_success()]] - code - gateway/tests/test_cli_coverage.py
- [[.test_tail_import_error_prints_message()]] - code - gateway/tests/test_cli_coverage.py
- [[.test_tail_keyboard_interrupt_prints_disconnected()]] - code - gateway/tests/test_cli_coverage.py
- [[.test_tail_runs_stream_and_uses_client_token()]] - code - gateway/tests/test_cli_coverage.py
- [[.test_token_falls_back_to_gateway_password_env()]] - code - gateway/tests/test_cli_coverage.py
- [[.test_token_read_from_token_file()]] - code - gateway/tests/test_cli_coverage.py
- [[.test_unkill()]] - code - gateway/tests/test_cli_coverage.py
- [[.test_unreadable_token_file_is_an_error()]] - code - gateway/tests/test_cli_coverage.py
- [[Replace SCLClient in main with a MagicMock factory; return the instance.]] - rationale - gateway/tests/test_cli_coverage.py
- [[TestEdgeCommands]] - code - gateway/tests/test_cli_coverage.py
- [[TestEgressAndAdminCommands]] - code - gateway/tests/test_cli_coverage.py
- [[TestGetCommands]] - code - gateway/tests/test_cli_coverage.py
- [[TestLifecycleCommands]] - code - gateway/tests/test_cli_coverage.py
- [[TestTailCommand]] - code - gateway/tests/test_cli_coverage.py
- [[_all_output()]] - code - gateway/tests/test_cli_coverage.py
- [[_invoke()]] - code - gateway/tests/test_cli_coverage.py
- [[_stub_client()]] - code - gateway/tests/test_cli_coverage.py
- [[`asb edge ...` runs the SOC CLI inside the gateway container, passing only a]] - rationale - gateway/tests/test_cli_coverage.py
- [[stdout + stderr regardless of click version (mix_stderr removed in 8.2).]] - rationale - gateway/tests/test_cli_coverage.py
- [[test_asb_edge_delegates_to_cli_in_gateway_without_secret_in_argv()]] - code - gateway/tests/test_cli_coverage.py
- [[test_cli_coverage.py]] - code - gateway/tests/test_cli_coverage.py
- [[test_main_entrypoint_runs_cli_group()]] - code - gateway/tests/test_cli_coverage.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/PortManager
SORT file.name ASC
```

## Connections to other communities
- 9 edges to [[_COMMUNITY_A2AMessage]]
- 4 edges to [[_COMMUNITY_AgentShroud v0.7.0 Blue Team Security Audit Repo]]
- 1 edge to [[_COMMUNITY_check_command()]]
- 1 edge to [[_COMMUNITY_test_soc_realtime_coverage.py]]

## Top bridge nodes
- [[test_cli_coverage.py]] - degree 20, connects to 4 communities
- [[TestEdgeCommands]] - degree 12, connects to 1 community
- [[TestGetCommands]] - degree 11, connects to 1 community
- [[TestEgressAndAdminCommands]] - degree 10, connects to 1 community
- [[TestLifecycleCommands]] - degree 8, connects to 1 community