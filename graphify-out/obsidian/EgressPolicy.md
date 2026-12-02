---
source_file: "gateway/security/egress_filter.py"
type: "code"
community: "Community 110"
location: "L47"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/Community_110
---

# EgressPolicy

## Connections
- [[.__init__()_215]] - `calls` [EXTRACTED]
- [[.get_policy()_1]] - `references` [EXTRACTED]
- [[.matches_domain()]] - `method` [EXTRACTED]
- [[.matches_ip()]] - `method` [EXTRACTED]
- [[.matches_port()]] - `method` [EXTRACTED]
- [[.set_agent_policy()]] - `references` [EXTRACTED]
- [[.setup_method()_38]] - `calls` [EXTRACTED]
- [[.setup_method()_6]] - `calls` [EXTRACTED]
- [[.test_agent_specific_policy()]] - `calls` [EXTRACTED]
- [[.test_allowed_cidr()]] - `calls` [EXTRACTED]
- [[.test_connect_proxy_policy_allows_smtp_gmail_465()]] - `calls` [EXTRACTED]
- [[.test_connect_proxy_policy_allows_smtp_mail_me_587()]] - `calls` [EXTRACTED]
- [[.test_default_policy_allows_imaps()]] - `calls` [EXTRACTED]
- [[.test_default_policy_allows_smtp_submission()]] - `calls` [EXTRACTED]
- [[.test_default_policy_allows_smtps()]] - `calls` [EXTRACTED]
- [[.test_deny_all_false()]] - `calls` [EXTRACTED]
- [[.test_egress_filter_blocks_mcp_exfil()]] - `calls` [INFERRED]
- [[.test_egress_filter_loaded()]] - `calls` [EXTRACTED]
- [[.test_empty_ports_allows_all()]] - `calls` [EXTRACTED]
- [[.test_matches_domain_exact()]] - `calls` [EXTRACTED]
- [[.test_matches_domain_wildcard()]] - `calls` [EXTRACTED]
- [[.test_matches_ip_cidr()]] - `calls` [EXTRACTED]
- [[.test_matches_ip_invalid()]] - `calls` [EXTRACTED]
- [[.test_matches_ip_single()]] - `calls` [EXTRACTED]
- [[.test_matches_port()]] - `calls` [EXTRACTED]
- [[.test_matches_port_empty_allows_all()]] - `calls` [EXTRACTED]
- [[.test_non_email_port_still_denied_for_unlisted_domain()]] - `calls` [EXTRACTED]
- [[.test_port_not_allowed()]] - `calls` [EXTRACTED]
- [[.test_private_ip_allowed_if_in_policy_allowlist()]] - `calls` [EXTRACTED]
- [[Egress policy for an agent or global default.]] - `rationale_for` [EXTRACTED]
- [[TestEgressFilter]] - `uses` [INFERRED]
- [[TestEgressPolicy]] - `uses` [INFERRED]
- [[TestEgressSSRF]] - `uses` [INFERRED]
- [[TestEnforceMode]] - `uses` [INFERRED]
- [[TestIPRules]] - `uses` [INFERRED]
- [[TestMCPSecurity]] - `uses` [INFERRED]
- [[TestNetworkSecurity]] - `uses` [INFERRED]
- [[TestPerAgentPolicy]] - `uses` [INFERRED]
- [[TestSMTPIMAPPorts]] - `uses` [INFERRED]
- [[_make_deny_all_filter()]] - `calls` [EXTRACTED]
- [[_make_full_pipeline()]] - `calls` [EXTRACTED]
- [[deep_security_test()]] - `uses` [INFERRED]
- [[egress_filter()_1]] - `uses` [INFERRED]
- [[egress_filter()]] - `uses` [INFERRED]
- [[egress_filter.py_2]] - `contains` [EXTRACTED]
- [[ingest_apimain.py]] - `imports` [EXTRACTED]
- [[lifespan()]] - `uses` [INFERRED]
- [[lifespan.py]] - `imports` [EXTRACTED]
- [[t_egress()]] - `calls` [EXTRACTED]
- [[test_e2e_proxy.py]] - `imports` [EXTRACTED]
- [[test_egress_filter.py]] - `imports` [EXTRACTED]
- [[test_egress_filter_flush_without_notifier()]] - `uses` [INFERRED]
- [[test_egress_filter_no_notification_on_allow()]] - `uses` [INFERRED]
- [[test_egress_filter_notifies_on_deny()]] - `uses` [INFERRED]
- [[test_redteam_probes.py]] - `imports` [EXTRACTED]
- [[test_security_audit.py]] - `imports` [EXTRACTED]
- [[test_security_hardening.py]] - `imports` [EXTRACTED]
- [[test_security_integration.py]] - `imports` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/Community_110