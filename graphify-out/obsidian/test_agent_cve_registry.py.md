---
source_file: "gateway/tests/test_agent_cve_registry.py"
type: "code"
community: "test_agent_cve_registry.py"
location: "L1"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/test_agent_cve_registrypy
---

# test_agent_cve_registry.py

## Connections
- [[Tests for gatewaysecurityagent_cve_registry.py — multi-agent advisory…]] - `rationale_for` [EXTRACTED]
- [[_all_entries()]] - `contains` [EXTRACTED]
- [[_hermes_by_title()]] - `contains` [EXTRACTED]
- [[_load_triage_module()]] - `contains` [EXTRACTED]
- [[_run_triage()]] - `contains` [EXTRACTED]
- [[agent_cve_registry.py]] - `imports_from` [EXTRACTED]
- [[get_agent_cve_summary()]] - `imports` [EXTRACTED]
- [[list_cve_agents()]] - `imports` [EXTRACTED]
- [[test_agent_cve_registries_contains_both()]] - `contains` [EXTRACTED]
- [[test_agent_cve_registries_objects_match_lists()]] - `contains` [EXTRACTED]
- [[test_agent_cve_registry_alias_is_openclaw_list()]] - `contains` [EXTRACTED]
- [[test_agent_cve_registry_alias_nonempty()]] - `contains` [EXTRACTED]
- [[test_all_agents_flag_exists()]] - `contains` [EXTRACTED]
- [[test_all_agents_run_reports_untriaged_and_exits_nonzero()]] - `contains` [EXTRACTED]
- [[test_all_registered_sources_are_wrapped_agents_plus_security_tools()]] - `contains` [EXTRACTED]
- [[test_ash_ids_are_unique_and_stable_order()]] - `contains` [EXTRACTED]
- [[test_cve_id_field_only_holds_real_looking_cve_ids()]] - `contains` [EXTRACTED]
- [[test_default_single_agent_run_still_succeeds()]] - `contains` [EXTRACTED]
- [[test_default_summary_equals_openclaw_summary()]] - `contains` [EXTRACTED]
- [[test_default_summary_wrapped_agent_openclaw()]] - `contains` [EXTRACTED]
- [[test_empty_bot_id_raises_key_error()]] - `contains` [EXTRACTED]
- [[test_entry_with_cve_id_also_has_ghsa_id()]] - `contains` [EXTRACTED]
- [[test_every_entry_id_is_synthetic_ash_ref()]] - `contains` [EXTRACTED]
- [[test_every_security_tool_entry_id_is_synthetic_ash_ref()]] - `contains` [EXTRACTED]
- [[test_gap_reports_are_per_agent()]] - `contains` [EXTRACTED]
- [[test_ghsa_id_field_only_holds_real_looking_ghsa_ids()]] - `contains` [EXTRACTED]
- [[test_hermes_all_cves_have_required_fields()]] - `contains` [EXTRACTED]
- [[test_hermes_all_cvss_are_numeric()]] - `contains` [EXTRACTED]
- [[test_hermes_all_defense_layers_are_lists()]] - `contains` [EXTRACTED]
- [[test_hermes_all_required_titles_present()]] - `contains` [EXTRACTED]
- [[test_hermes_all_severities_valid()]] - `contains` [EXTRACTED]
- [[test_hermes_all_statuses_valid()]] - `contains` [EXTRACTED]
- [[test_hermes_audited_entries_are_never_dropped()]] - `contains` [EXTRACTED]
- [[test_hermes_auth_entries_use_gateway_auth_gate()]] - `contains` [EXTRACTED]
- [[test_hermes_by_severity_totals_match()]] - `contains` [EXTRACTED]
- [[test_hermes_by_status_totals_match()]] - `contains` [EXTRACTED]
- [[test_hermes_command_injection_high_severity()]] - `contains` [EXTRACTED]
- [[test_hermes_cve_registry_public_alias()]] - `contains` [EXTRACTED]
- [[test_hermes_summary_count_matches_registry()]] - `contains` [EXTRACTED]
- [[test_hermes_summary_cves_is_hermes_list()]] - `contains` [EXTRACTED]
- [[test_hermes_summary_keys()]] - `contains` [EXTRACTED]
- [[test_hermes_summary_wrapped_agent_is_hermes()]] - `contains` [EXTRACTED]
- [[test_hermes_symlink_entry_upstream_fix()]] - `contains` [EXTRACTED]
- [[test_hermes_verified_ids_are_never_fabricated()]] - `contains` [EXTRACTED]
- [[test_hermes_wechat_adapter_fully_mitigated()]] - `contains` [EXTRACTED]
- [[test_list_cve_agents_is_list_of_str()]] - `contains` [EXTRACTED]
- [[test_list_cve_agents_returns_wrapped_agents_and_security_tools()]] - `contains` [EXTRACTED]
- [[test_no_entry_id_looks_like_a_cve()]] - `contains` [EXTRACTED]
- [[test_no_security_tool_entry_id_looks_like_a_cve()]] - `contains` [EXTRACTED]
- [[test_openclaw_all_cves_have_required_fields()]] - `contains` [EXTRACTED]
- [[test_openclaw_all_severities_valid()]] - `contains` [EXTRACTED]
- [[test_openclaw_all_statuses_valid()]] - `contains` [EXTRACTED]
- [[test_openclaw_by_severity_totals_match()]] - `contains` [EXTRACTED]
- [[test_openclaw_by_status_totals_match()]] - `contains` [EXTRACTED]
- [[test_openclaw_first_entry_is_feishu_media_download()]] - `contains` [EXTRACTED]
- [[test_openclaw_has_some_confident_ghsa_matches()]] - `contains` [EXTRACTED]
- [[test_openclaw_match_counts_are_consistent()]] - `contains` [EXTRACTED]
- [[test_openclaw_summary_count_matches_registry()]] - `contains` [EXTRACTED]
- [[test_openclaw_summary_cves_is_openclaw_list()]] - `contains` [EXTRACTED]
- [[test_openclaw_summary_keys()]] - `contains` [EXTRACTED]
- [[test_security_tool_entries_ghsa_and_cve_ids_well_formed()]] - `contains` [EXTRACTED]
- [[test_security_tool_entries_have_required_fields()]] - `contains` [EXTRACTED]
- [[test_security_tool_entries_have_valid_status_and_severity()]] - `contains` [EXTRACTED]
- [[test_security_tool_entries_start_as_under_review_never_pre_claimed_mitigated()]] - `contains` [EXTRACTED]
- [[test_security_tool_registries_present_in_registries_dict()]] - `contains` [EXTRACTED]
- [[test_unknown_bot_id_raises_key_error()]] - `contains` [EXTRACTED]
- [[test_untriageable_agents_are_refused_not_guessed()]] - `contains` [EXTRACTED]
- [[test_wrapped_agent_constant_unchanged()]] - `contains` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/test_agent_cve_registrypy
