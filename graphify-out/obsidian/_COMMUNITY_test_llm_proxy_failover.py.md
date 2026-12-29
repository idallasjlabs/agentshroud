---
type: community
members: 31
---

# test_llm_proxy_failover.py

**Members:** 31 nodes

## Members
- [[.set_agent_policy()]] - code - gateway/security/egress_filter.py
- [[.test_connect_proxy_policy_allows_smtp_gmail_465()]] - code - gateway/tests/test_egress_filter.py
- [[.test_connect_proxy_policy_allows_smtp_mail_me_587()]] - code - gateway/tests/test_egress_filter.py
- [[.test_default_policy_allows_imaps()]] - code - gateway/tests/test_egress_filter.py
- [[.test_default_policy_allows_smtp_submission()]] - code - gateway/tests/test_egress_filter.py
- [[.test_default_policy_allows_smtps()]] - code - gateway/tests/test_egress_filter.py
- [[.test_egress_filter_blocks_mcp_exfil()]] - code - gateway/tests/test_security_audit_advanced.py
- [[.test_egress_filter_loaded()]] - code - gateway/tests/test_security_audit.py
- [[.test_matches_domain_exact()]] - code - gateway/tests/test_egress_filter.py
- [[.test_matches_domain_wildcard()]] - code - gateway/tests/test_egress_filter.py
- [[.test_matches_ip_cidr()]] - code - gateway/tests/test_egress_filter.py
- [[.test_matches_ip_invalid()]] - code - gateway/tests/test_egress_filter.py
- [[.test_matches_ip_single()]] - code - gateway/tests/test_egress_filter.py
- [[.test_matches_port()]] - code - gateway/tests/test_egress_filter.py
- [[.test_matches_port_empty_allows_all()]] - code - gateway/tests/test_egress_filter.py
- [[.test_non_email_port_still_denied_for_unlisted_domain()]] - code - gateway/tests/test_egress_filter.py
- [[Egress filter should be available for MCP network calls.]] - rationale - gateway/tests/test_security_audit_advanced.py
- [[Egress policy for an agent or global default.]] - rationale - gateway/security/egress_filter.py
- [[EgressPolicy]] - code - gateway/security/egress_filter.py
- [[EgressPolicy default allows port 465 (SMTPS).]] - rationale - gateway/tests/test_egress_filter.py
- [[EgressPolicy default allows port 587 (SMTP submissionSTARTTLS).]] - rationale - gateway/tests/test_egress_filter.py
- [[EgressPolicy default allows port 993 (IMAPS).]] - rationale - gateway/tests/test_egress_filter.py
- [[Port 465 on an un-allowlisted domain is still denied in enforce mode.]] - rationale - gateway/tests/test_egress_filter.py
- [[Ports 465 (SMTPS), 587 (SMTP submission), 993 (IMAPS) must be allowed     by the]] - rationale - gateway/tests/test_egress_filter.py
- [[Set a per-agent egress policy.]] - rationale - gateway/security/egress_filter.py
- [[TestEgressPolicy]] - code - gateway/tests/test_egress_filter.py
- [[TestSMTPIMAPPorts]] - code - gateway/tests/test_egress_filter.py
- [[Unit tests for EgressPolicy matching methods.]] - rationale - gateway/tests/test_egress_filter.py
- [[egress_filter()_1]] - code - gateway/tests/test_security_integration.py
- [[http_connect_proxy policy allows CONNECT smtp.gmail.com465.]] - rationale - gateway/tests/test_egress_filter.py
- [[http_connect_proxy policy allows CONNECT smtp.mail.me.com587.]] - rationale - gateway/tests/test_egress_filter.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/test_llm_proxy_failoverpy
SORT file.name ASC
```

## Connections to other communities
- 29 edges to [[_COMMUNITY_ToolACLEnforcer]]
- 25 edges to [[_COMMUNITY_api.py]]
- 18 edges to [[_COMMUNITY_SSHProxy]]
- 6 edges to [[_COMMUNITY_The 8D Investigation Process]]
- 5 edges to [[_COMMUNITY_test_telegram_proxy_outbound.py]]
- 3 edges to [[_COMMUNITY_test_daily_cve_report.py]]
- 2 edges to [[_COMMUNITY_CollaboratorActivityTracker]]
- 2 edges to [[_COMMUNITY_chatbotmain.py]]
- 1 edge to [[_COMMUNITY_gen.py]]
- 1 edge to [[_COMMUNITY_AuditExporter]]
- 1 edge to [[_COMMUNITY_TestSSRFDetection]]
- 1 edge to [[_COMMUNITY_TestOriginAwareAuthorization]]
- 1 edge to [[_COMMUNITY_Browser — Secure Browser Automation (SKILL)]]

## Top bridge nodes
- [[EgressPolicy]] - degree 91, connects to 12 communities
- [[TestEgressPolicy]] - degree 15, connects to 3 communities
- [[TestSMTPIMAPPorts]] - degree 14, connects to 3 communities
- [[.test_connect_proxy_policy_allows_smtp_gmail_465()]] - degree 5, connects to 2 communities
- [[.test_connect_proxy_policy_allows_smtp_mail_me_587()]] - degree 5, connects to 2 communities