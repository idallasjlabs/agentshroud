---
type: community
members: 89
---

# PWA Icon 192x192 (AgentShroud logo mark)

**Members:** 89 nodes

## Members
- [[.__init__()_58]] - code - gateway/proxy/web_proxy.py
- [[.__init__()_85]] - code - gateway/security/dns_filter.py
- [[._cleanup_rate_window()]] - code - gateway/security/dns_filter.py
- [[._detect_tunneling()]] - code - gateway/security/dns_filter.py
- [[._domain_in_allowlist()]] - code - gateway/security/dns_filter.py
- [[._is_private_ip()_1]] - code - gateway/security/dns_filter.py
- [[.check()_4]] - code - gateway/security/dns_filter.py
- [[.dns_filter()]] - code - gateway/tests/test_dns_filter.py
- [[.get_audit_log()]] - code - gateway/security/dns_filter.py
- [[.get_flagged_queries()]] - code - gateway/security/dns_filter.py
- [[.resolve_and_cache()]] - code - gateway/security/dns_filter.py
- [[.shannon_entropy()]] - code - gateway/security/dns_filter.py
- [[.test_allowlist_blocks_unlisted_in_enforce()]] - code - gateway/tests/test_dns_filter.py
- [[.test_allowlist_permits_listed_domain()]] - code - gateway/tests/test_dns_filter.py
- [[.test_allowlist_permits_subdomain()]] - code - gateway/tests/test_dns_filter.py
- [[.test_base64_in_subdomain_flagged()]] - code - gateway/tests/test_dns_filter.py
- [[.test_browser_security_loaded()]] - code - gateway/tests/test_security_audit.py
- [[.test_burst_queries_flagged()]] - code - gateway/tests/test_dns_filter.py
- [[.test_common_services_allowed()]] - code - gateway/tests/test_dns_filter.py
- [[.test_default_allows_all_domains()]] - code - gateway/tests/test_dns_filter.py
- [[.test_default_mode_is_enforce()]] - code - gateway/tests/test_dns_filter.py
- [[.test_dns_entropy_calculator()]] - code - gateway/tests/test_security_audit.py
- [[.test_dns_filter_config()]] - code - gateway/tests/test_security_audit.py
- [[.test_dns_filter_default_enforce()]] - code - gateway/tests/test_all_modules_enforce.py
- [[.test_dns_low_entropy_legit()]] - code - gateway/tests/test_security_audit.py
- [[.test_egress_monitor_loaded()]] - code - gateway/tests/test_security_audit.py
- [[.test_empty_string()]] - code - gateway/tests/test_dns_filter.py
- [[.test_enforce_mode_blocks_tunneling()]] - code - gateway/tests/test_dns_filter.py
- [[.test_flagged_queries_in_log()]] - code - gateway/tests/test_dns_filter.py
- [[.test_generous_defaults()]] - code - gateway/tests/test_dns_filter.py
- [[.test_hex_encoded_subdomain_flagged()]] - code - gateway/tests/test_dns_filter.py
- [[.test_high_entropy_string()]] - code - gateway/tests/test_dns_filter.py
- [[.test_high_entropy_subdomain_flagged()]] - code - gateway/tests/test_dns_filter.py
- [[.test_log_contains_timestamp()]] - code - gateway/tests/test_dns_filter.py
- [[.test_log_contains_verdict()]] - code - gateway/tests/test_dns_filter.py
- [[.test_long_but_legitimate_domain()]] - code - gateway/tests/test_dns_filter.py
- [[.test_low_entropy_string()]] - code - gateway/tests/test_dns_filter.py
- [[.test_metadata_oversized_headers()]] - code - gateway/tests/test_security_audit.py
- [[.test_metadata_path_traversal_stripped()]] - code - gateway/tests/test_security_audit.py
- [[.test_metadata_sanitize_filename()]] - code - gateway/tests/test_security_audit.py
- [[.test_monitor_mode_never_blocks()]] - code - gateway/tests/test_dns_filter.py
- [[.test_multiple_long_labels_flagged()]] - code - gateway/tests/test_dns_filter.py
- [[.test_network_validator_importable()]] - code - gateway/tests/test_security_audit.py
- [[.test_no_allowlist_allows_all()]] - code - gateway/tests/test_dns_filter.py
- [[.test_normal_domain_allowed()]] - code - gateway/tests/test_dns_filter.py
- [[.test_normal_rate_not_flagged()]] - code - gateway/tests/test_dns_filter.py
- [[.test_oauth_redirect_mismatch()]] - code - gateway/tests/test_security_audit.py
- [[.test_private_ip_detection()]] - code - gateway/tests/test_dns_filter.py
- [[.test_public_ip_not_private()]] - code - gateway/tests/test_dns_filter.py
- [[.test_queries_logged()]] - code - gateway/tests/test_dns_filter.py
- [[.test_resolve_and_cache_empty_domain_graceful()]] - code - gateway/tests/test_dns_filter.py
- [[.test_stable_resolution_passes()]] - code - gateway/tests/test_dns_filter.py
- [[.test_strict_has_allowlist()]] - code - gateway/tests/test_dns_filter.py
- [[.test_subdomain_allowed()]] - code - gateway/tests/test_dns_filter.py
- [[.test_very_long_subdomain_flagged()]] - code - gateway/tests/test_dns_filter.py
- [[DNSFilter]] - code - gateway/security/dns_filter.py
- [[DNSFilterConfig]] - code - gateway/security/dns_filter.py
- [[DNSQuery]] - code - gateway/security/dns_filter.py
- [[DNSVerdict]] - code - gateway/security/dns_filter.py
- [[Default mode is enforce after v0.8.0 enforcement hardening.]] - rationale - gateway/tests/test_dns_filter.py
- [[EntropyCalculator]] - code - gateway/security/dns_filter.py
- [[Even suspicious queries pass in monitor mode.]] - rationale - gateway/tests/test_dns_filter.py
- [[High-entropy domains (potential tunneling).]] - rationale - gateway/tests/test_security_audit.py
- [[Known private ranges should be detected.]] - rationale - gateway/tests/test_dns_filter.py
- [[Legit domains have lower entropy.]] - rationale - gateway/tests/test_security_audit.py
- [[Public IPs should not be flagged as private.]] - rationale - gateway/tests/test_dns_filter.py
- [[Resolve domain to an IP and cache it for 5 minutes.]] - rationale - gateway/security/dns_filter.py
- [[Resolving a domain that fails should return empty string gracefully.]] - rationale - gateway/tests/test_dns_filter.py
- [[Return True if the IP address is in a private  loopback range.]] - rationale - gateway/security/dns_filter.py
- [[Seeding the same IP twice should not flag rebinding.]] - rationale - gateway/tests/test_dns_filter.py
- [[Test DNS filtering, SSRF prevention, and egress control.]] - rationale - gateway/tests/test_security_audit.py
- [[TestAuditLogging]] - code - gateway/tests/test_dns_filter.py
- [[TestDNSAllowlist]] - code - gateway/tests/test_dns_filter.py
- [[TestDNSFilterConfig]] - code - gateway/tests/test_dns_filter.py
- [[TestDNSRebinding]] - code - gateway/tests/test_dns_filter.py
- [[TestDNSTunnelingDetection]] - code - gateway/tests/test_dns_filter.py
- [[TestEntropyCalculator]] - code - gateway/tests/test_dns_filter.py
- [[TestNetworkSecurity]] - code - gateway/tests/test_security_audit.py
- [[TestNormalDNSResolution]] - code - gateway/tests/test_dns_filter.py
- [[TestRateLimiting]] - code - gateway/tests/test_dns_filter.py
- [[TunnelingPattern]] - code - gateway/security/dns_filter.py
- [[default_config()_1]] - code - gateway/tests/test_dns_filter.py
- [[dns_filter()]] - code - gateway/tests/test_dns_filter.py
- [[dns_filter.py]] - code - gateway/security/dns_filter.py
- [[monitor_config()]] - code - gateway/tests/test_dns_filter.py
- [[monitor_filter()]] - code - gateway/tests/test_dns_filter.py
- [[strict_config()]] - code - gateway/tests/test_dns_filter.py
- [[strict_filter()]] - code - gateway/tests/test_dns_filter.py
- [[test_dns_filter.py]] - code - gateway/tests/test_dns_filter.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/PWA_Icon_192x192_AgentShroud_logo_mark
SORT file.name ASC
```

## Connections to other communities
- 51 edges to [[_COMMUNITY_Canvas Skill]]
- 15 edges to [[_COMMUNITY_TestNewPatternsV080]]
- 4 edges to [[_COMMUNITY__make_token()]]
- 4 edges to [[_COMMUNITY_ProxyDashboard]]
- 3 edges to [[_COMMUNITY_The 8D Investigation Process]]
- 3 edges to [[_COMMUNITY_TestEgressApprovalQueue]]
- 3 edges to [[_COMMUNITY_AgentShroud Phase 3 - Quick Start Guide]]
- 3 edges to [[_COMMUNITY_SecureBrowser - Enterprise Secure Browser Automa]]
- 3 edges to [[_COMMUNITY_xurl — Agent Skill Reference]]
- 2 edges to [[_COMMUNITY_EgressPolicy]]
- 2 edges to [[_COMMUNITY_AlertTelegramRelay]]
- 2 edges to [[_COMMUNITY_ToolACLEnforcer]]
- 2 edges to [[_COMMUNITY_AgentShroud Security Architecture]]
- 1 edge to [[_COMMUNITY_TrustManager]]
- 1 edge to [[_COMMUNITY_Quick Reference Commands]]
- 1 edge to [[_COMMUNITY_RBACConfig]]
- 1 edge to [[_COMMUNITY_chatbotmain.py]]
- 1 edge to [[_COMMUNITY_archive_old_events()]]
- 1 edge to [[_COMMUNITY_ReportStore]]
- 1 edge to [[_COMMUNITY_Browser — Secure Browser Automation]]
- 1 edge to [[_COMMUNITY_test_soc_router_coverage.py]]

## Top bridge nodes
- [[TestNetworkSecurity]] - degree 46, connects to 17 communities
- [[DNSFilterConfig]] - degree 44, connects to 9 communities
- [[EntropyCalculator]] - degree 32, connects to 8 communities
- [[.__init__()_58]] - degree 12, connects to 5 communities
- [[DNSFilter]] - degree 33, connects to 1 community