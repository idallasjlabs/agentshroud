---
type: community
members: 20
---

# app_main.c

**Members:** 20 nodes

## Members
- [[._patch_all_not_run()]] - code - gateway/tests/test_scanner_integration.py
- [[.test_clean_report()]] - code - gateway/tests/test_scanner_integration.py
- [[.test_critical_on_critical_findings()]] - code - gateway/tests/test_scanner_integration.py
- [[.test_not_run_when_no_report()_1]] - code - gateway/tests/test_scanner_integration.py
- [[.test_overall_critical_when_any_critical()]] - code - gateway/tests/test_scanner_integration.py
- [[.test_overall_not_configured_when_all_not_run()]] - code - gateway/tests/test_scanner_integration.py
- [[.test_overall_warning_when_high_only()]] - code - gateway/tests/test_scanner_integration.py
- [[.test_scanners_dict_has_all_tools()]] - code - gateway/tests/test_scanner_integration.py
- [[.test_timestamp_present()]] - code - gateway/tests/test_scanner_integration.py
- [[.test_totals_sum_across_scanners()]] - code - gateway/tests/test_scanner_integration.py
- [[.test_warning_on_failures()]] - code - gateway/tests/test_scanner_integration.py
- [[Aggregate results from all security scanners into a unified dict.      Returns]] - rationale - gateway/security/scanner_integration.py
- [[Any_64]] - code - gateway/security/scanner_integration.py
- [[Return Fluent Bit log collector status.      Fluent Bit is a log shipper, not a]] - rationale - gateway/security/scanner_integration.py
- [[Return latest OpenSCAP compliance summary from saved reports.]] - rationale - gateway/security/scanner_integration.py
- [[TestAggregateResults]] - code - gateway/tests/test_scanner_integration.py
- [[TestGetOpenscapSummary]] - code - gateway/tests/test_scanner_integration.py
- [[aggregate_results()]] - code - gateway/security/scanner_integration.py
- [[get_fluent_bit_summary()]] - code - gateway/security/scanner_integration.py
- [[get_openscap_summary()]] - code - gateway/security/scanner_integration.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/app_mainc
SORT file.name ASC
```

## Connections to other communities
- 12 edges to [[_COMMUNITY_ADR-006 Multi-Runtime Container Support]]
- 7 edges to [[_COMMUNITY_TestOpProxyEndpoint]]
- 4 edges to [[_COMMUNITY_.scan()]]
- 4 edges to [[_COMMUNITY_ControlCenter]]
- 3 edges to [[_COMMUNITY_AgentShroud User Guide]]
- 2 edges to [[_COMMUNITY_Community 2069]]
- 2 edges to [[_COMMUNITY_.agentsskillsi-incident-responseSKILL]]
- 2 edges to [[_COMMUNITY_Mac App Discovery Skill]]
- 2 edges to [[_COMMUNITY_TestPromptProtection]]
- 1 edge to [[_COMMUNITY_load_config()]]
- 1 edge to [[_COMMUNITY_AgentShroud Enterprise Governance for Autonomou]]
- 1 edge to [[_COMMUNITY_AgentTarget]]

## Top bridge nodes
- [[Any_64]] - degree 22, connects to 11 communities
- [[aggregate_results()]] - degree 17, connects to 6 communities
- [[get_openscap_summary()]] - degree 10, connects to 3 communities
- [[._patch_all_not_run()]] - degree 10, connects to 2 communities
- [[TestAggregateResults]] - degree 9, connects to 1 community