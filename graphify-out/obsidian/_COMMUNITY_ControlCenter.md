---
type: community
members: 35
---

# ControlCenter

**Members:** 35 nodes

## Members
- [[.test_clean_when_installed_not_running()]] - code - gateway/tests/test_scanner_integration.py
- [[.test_clean_when_installed_not_running()_1]] - code - gateway/tests/test_scanner_integration.py
- [[.test_get_fim_events()]] - code - gateway/tests/test_security_toolchain.py
- [[.test_get_rootkit_events()]] - code - gateway/tests/test_security_toolchain.py
- [[.test_level_to_severity()]] - code - gateway/tests/test_security_toolchain.py
- [[.test_not_run_when_no_alert_dir()]] - code - gateway/tests/test_scanner_integration.py
- [[.test_not_run_when_no_alert_dir()_1]] - code - gateway/tests/test_scanner_integration.py
- [[.test_parse_empty()]] - code - gateway/tests/test_security_toolchain.py
- [[.test_parse_fim_event()]] - code - gateway/tests/test_security_toolchain.py
- [[.test_parse_rootkit_event()]] - code - gateway/tests/test_security_toolchain.py
- [[.test_returns_summary_for_empty_dir()]] - code - gateway/tests/test_scanner_integration.py
- [[.test_returns_summary_for_empty_dir()_1]] - code - gateway/tests/test_scanner_integration.py
- [[Any_71]] - code - gateway/security/wazuh_client.py
- [[Filter alerts to file integrity monitoring events only.      Args         alert]] - rationale - gateway/security/wazuh_client.py
- [[Filter alerts to rootkit detection events only.      Args         alerts List]] - rationale - gateway/security/wazuh_client.py
- [[Generate a summary dict suitable for the health report.      Args         alert_1]] - rationale - gateway/security/wazuh_client.py
- [[Map Wazuh alert level to severity string.      Args         level Wazuh alert]] - rationale - gateway/security/wazuh_client.py
- [[Parse a single Wazuh alert.      Args         raw Raw Wazuh alert JSON.      R]] - rationale - gateway/security/wazuh_client.py
- [[Path_23]] - code - gateway/security/wazuh_client.py
- [[Read Wazuh alerts from the alert directory.      Args         alert_dir Direct]] - rationale - gateway/security/wazuh_client.py
- [[Return latest Falco alert summary from the local alert directory.      CC-20 If]] - rationale - gateway/security/scanner_integration.py
- [[Return latest Wazuh alert summary from the shared alert volume.      wazuh-agent]] - rationale - gateway/security/scanner_integration.py
- [[TestGetFalcoSummary]] - code - gateway/tests/test_scanner_integration.py
- [[TestGetWazuhSummary]] - code - gateway/tests/test_scanner_integration.py
- [[TestWazuhParser]] - code - gateway/tests/test_security_toolchain.py
- [[datetime_6]] - code - gateway/security/wazuh_client.py
- [[generate_summary()_3]] - code - gateway/security/wazuh_client.py
- [[get_falco_summary()]] - code - gateway/security/scanner_integration.py
- [[get_fim_events()]] - code - gateway/security/wazuh_client.py
- [[get_rootkit_events()]] - code - gateway/security/wazuh_client.py
- [[get_wazuh_summary()]] - code - gateway/security/scanner_integration.py
- [[level_to_severity()]] - code - gateway/security/wazuh_client.py
- [[parse_alert()_1]] - code - gateway/security/wazuh_client.py
- [[read_alerts()_1]] - code - gateway/security/wazuh_client.py
- [[wazuh_client.py]] - code - gateway/security/wazuh_client.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/ControlCenter
SORT file.name ASC
```

## Connections to other communities
- 6 edges to [[_COMMUNITY_TestOpProxyEndpoint]]
- 4 edges to [[_COMMUNITY_app_main.c]]
- 3 edges to [[_COMMUNITY_Mac App Discovery Skill]]
- 2 edges to [[_COMMUNITY_Community 2069]]
- 2 edges to [[_COMMUNITY_ADR-006 Multi-Runtime Container Support]]
- 1 edge to [[_COMMUNITY_MiddlewareManager]]
- 1 edge to [[_COMMUNITY_AgentShroud Phase 3 - Quick Start Guide]]
- 1 edge to [[_COMMUNITY_.scan()]]
- 1 edge to [[_COMMUNITY_.agentsskillsi-incident-responseSKILL]]
- 1 edge to [[_COMMUNITY_Step-by-Step Installation]]

## Top bridge nodes
- [[get_wazuh_summary()]] - degree 13, connects to 4 communities
- [[get_falco_summary()]] - degree 12, connects to 3 communities
- [[generate_summary()_3]] - degree 10, connects to 3 communities
- [[TestWazuhParser]] - degree 8, connects to 2 communities
- [[TestGetFalcoSummary]] - degree 4, connects to 1 community