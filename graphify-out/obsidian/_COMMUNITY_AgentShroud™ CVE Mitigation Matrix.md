---
type: community
members: 21
---

# AgentShroud™ CVE Mitigation Matrix

**Members:** 21 nodes

## Members
- [[The route allowlist is enforced by EdgeGuard itself, not inherited from the SDK]] - rationale - gateway/tests/test_edge_fuzz.py
- [[Whatever passes the schema also passes the facade's own re-check, and never]] - rationale - gateway/tests/test_edge_fuzz.py
- [[_keys()]] - code - gateway/tests/test_edge_fuzz.py
- [[no_exec()]] - code - gateway/tests/test_edge_fuzz.py
- [[test_control_characters_rejected_in_single_line_fields()]] - code - gateway/tests/test_edge_fuzz.py
- [[test_control_characters_rejected_in_task()]] - code - gateway/tests/test_edge_fuzz.py
- [[test_edge_fuzz.py]] - code - gateway/tests/test_edge_fuzz.py
- [[test_edge_guard_allowlist_holds_even_if_inner_app_serves_everything()]] - code - gateway/tests/test_edge_fuzz.py
- [[test_enums_and_types()]] - code - gateway/tests/test_edge_fuzz.py
- [[test_gateway_rpc_parser_rejects_junk_without_500()]] - code - gateway/tests/test_edge_fuzz.py
- [[test_lab_search_length_cap()]] - code - gateway/tests/test_edge_fuzz.py
- [[test_max_results_enum()]] - code - gateway/tests/test_edge_fuzz.py
- [[test_ticket_format()]] - code - gateway/tests/test_edge_fuzz.py
- [[test_unknown_keys_always_rejected()]] - code - gateway/tests/test_edge_fuzz.py
- [[test_vault_body_length_cap()]] - code - gateway/tests/test_edge_fuzz.py
- [[test_vault_dates()]] - code - gateway/tests/test_edge_fuzz.py
- [[test_vault_enums_closed()]] - code - gateway/tests/test_edge_fuzz.py
- [[test_vault_shellish_text_is_stored_inert_and_never_executes()]] - code - gateway/tests/test_edge_fuzz.py
- [[test_vault_single_line_fields_reject_control_chars()]] - code - gateway/tests/test_edge_fuzz.py
- [[test_vault_title_never_carries_shell_or_paths()]] - code - gateway/tests/test_edge_fuzz.py
- [[test_vault_title_schema_and_facade_agree()]] - code - gateway/tests/test_edge_fuzz.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/AgentShroud_CVE_Mitigation_Matrix
SORT file.name ASC
```

## Connections to other communities
- 2 edges to [[_COMMUNITY_main.rs]]
- 2 edges to [[_COMMUNITY_._run_and_read()]]
- 1 edge to [[_COMMUNITY_test_a2a_policy.py]]

## Top bridge nodes
- [[test_edge_fuzz.py]] - degree 20, connects to 2 communities
- [[test_vault_shellish_text_is_stored_inert_and_never_executes()]] - degree 3, connects to 2 communities
- [[test_edge_guard_allowlist_holds_even_if_inner_app_serves_everything()]] - degree 3, connects to 1 community