---
type: community
members: 54
---

# EgressFilterConfig

**Members:** 54 nodes

## Members
- [[dot-__init__()_75]] - code - gateway/security/egress_filter.py
- [[dot-_matches_any_pattern()]] - code - gateway/security/egress_config.py
- [[dot-get_effective_allowlist()]] - code - gateway/security/egress_config.py
- [[dot-is_denylisted()]] - code - gateway/security/egress_config.py
- [[dot-test_config_roundtrip()]] - code - gateway/tests/test_egress_enforce.py
- [[dot-test_domains_in_default_allowlist()]] - code - gateway/tests/test_egress_filter.py
- [[dot-test_domains_not_denylisted()]] - code - gateway/tests/test_egress_filter.py
- [[dot-test_egress_filter_allows_in_enforce_mode()]] - code - gateway/tests/test_egress_filter.py
- [[dot-test_invalid_mode_handling()]] - code - gateway/tests/test_egress_enforce.py
- [[A domain with an active timed approval should be allowed.]] - rationale - gateway/tests/test_egress_filter.py
- [[All four domains must be in EgressFilterConfig's default allowlist.]] - rationale - gateway/tests/test_egress_filter.py
- [[An expired timed approval should be evicted and the domain denied.]] - rationale - gateway/tests/test_egress_filter.py
- [[Check if a domain matches the denylist.]] - rationale - gateway/security/egress_config.py
- [[Check if domain matches any pattern in the list (supports wildcards).]] - rationale - gateway/security/egress_config.py
- [[Configuration for egress filtering enforcement.]] - rationale - gateway/security/egress_config.py
- [[EgressAction]] - code - gateway/security/egress_filter.py
- [[EgressFilter in enforce mode allows all four domains for openclaw.]] - rationale - gateway/tests/test_egress_filter.py
- [[EgressFilterConfig]] - code - gateway/security/egress_config.py
- [[Enum_17]] - code
- [[GENERATED FILE — do not hand-edit. Feed-source hostnames derived from…]] - rationale - gateway/security/feed_hosts.py
- [[Get the effective allowlist for a specific agent.]] - rationale - gateway/security/egress_config.py
- [[Get the global egress filter configuration.]] - rationale - gateway/security/egress_config.py
- [[Interactive egress approval flow (allow once  deny).]] - rationale - gateway/tests/test_egress_filter.py
- [[None of the four domains should match the default denylist.]] - rationale - gateway/tests/test_egress_filter.py
- [[Return True if domain matches any pattern (exact or ``.`` wildcard). Single…]] - rationale - gateway/security/egress_config.py
- [[Set the global egress filter configuration.]] - rationale - gateway/security/egress_config.py
- [[Test handling of invalid modes.]] - rationale - gateway/tests/test_egress_enforce.py
- [[Test that config can be saved and retrieved.]] - rationale - gateway/tests/test_egress_enforce.py
- [[Test the management API endpoints (would need FastAPI test client).]] - rationale - gateway/tests/test_egress_enforce.py
- [[TestEgressManagementAPI]] - code - gateway/tests/test_egress_enforce.py
- [[TestInteractiveApproval]] - code - gateway/tests/test_egress_filter.py
- [[TestOpenClawResearchDomainsAllowlisted]] - code - gateway/tests/test_egress_filter.py
- [[Timed approval for one domain must not allow other domains.]] - rationale - gateway/tests/test_egress_filter.py
- [[Update egress allowlist configuration (owner only).]] - rationale - gateway/web/management.py
- [[Verify that OpenClaw's web_searchresearch destinations are pre-approved. These…]] - rationale - gateway/tests/test_egress_filter.py
- [[_make_deny_all_filter()]] - code - gateway/tests/test_egress_filter.py
- [[domain_matches()]] - code - gateway/security/egress_config.py
- [[egress_config.py]] - code - gateway/security/egress_config.py
- [[egress_filter.py]] - code - gateway/security/egress_filter.py
- [[feed_hosts.py]] - code - gateway/security/feed_hosts.py
- [[get_egress_config()]] - code - gateway/security/egress_config.py
- [[grant_timed_approval should purge expired entries on each call.]] - rationale - gateway/tests/test_egress_filter.py
- [[grant_timed_approval with a malformed date should not raise or store anything.]] - rationale - gateway/tests/test_egress_filter.py
- [[put_1]] - code
- [[set_egress_config()]] - code - gateway/security/egress_config.py
- [[str_7]] - code
- [[test_egress_enforce.py]] - code - gateway/tests/test_egress_enforce.py
- [[test_egress_filter.py]] - code - gateway/tests/test_egress_filter.py
- [[test_grant_timed_approval_allows_domain()]] - code - gateway/tests/test_egress_filter.py
- [[test_grant_timed_approval_cleans_stale_entries()]] - code - gateway/tests/test_egress_filter.py
- [[test_grant_timed_approval_does_not_affect_other_domains()]] - code - gateway/tests/test_egress_filter.py
- [[test_grant_timed_approval_expired_falls_back_to_deny()]] - code - gateway/tests/test_egress_filter.py
- [[test_grant_timed_approval_invalid_iso_is_ignored()]] - code - gateway/tests/test_egress_filter.py
- [[update_egress_allowlist()]] - code - gateway/web/management.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/EgressFilterConfig
SORT file.name ASC
```

## Connections to other communities
- 29 edges to [[_COMMUNITY_EgressFilter]]
- 16 edges to [[_COMMUNITY_EgressPolicy]]
- 15 edges to [[_COMMUNITY_asyncio_7]]
- 14 edges to [[_COMMUNITY__make_filter]]
- 8 edges to [[_COMMUNITY_TestEgressFilterConfig]]
- 7 edges to [[_COMMUNITY_management.py]]
- 6 edges to [[_COMMUNITY_test_security_integration.py]]
- 6 edges to [[_COMMUNITY_HTTPConnectProxy]]
- 4 edges to [[_COMMUNITY_test_redteam_probes.py]]
- 3 edges to [[_COMMUNITY_ApprovalMode]]
- 3 edges to [[_COMMUNITY_test_e2e_proxy.py]]
- 3 edges to [[_COMMUNITY_AgentRegistry]]
- 3 edges to [[_COMMUNITY_run]]
- 3 edges to [[_COMMUNITY_WebProxyConfig]]
- 3 edges to [[_COMMUNITY_test_module_stats.py]]
- 2 edges to [[_COMMUNITY_CompetitiveIntelReport]]
- 2 edges to [[_COMMUNITY_lifespan.py]]
- 1 edge to [[_COMMUNITY_TestEgressSSRF]]
- 1 edge to [[_COMMUNITY_FileSandboxConfig]]
- 1 edge to [[_COMMUNITY_ingest_apimain.py]]
- 1 edge to [[_COMMUNITY_dot-verify_entry]]
- 1 edge to [[_COMMUNITY_ingest_apiconfig.py]]
- 1 edge to [[_COMMUNITY_test_all_modules_enforce.py]]

## Top bridge nodes
- [[egress_filter.py]] - degree 22, connects to 13 communities
- [[EgressFilterConfig]] - degree 65, connects to 12 communities
- [[EgressAction]] - degree 36, connects to 10 communities
- [[egress_config.py]] - degree 16, connects to 8 communities
- [[test_egress_filter.py]] - degree 30, connects to 5 communities
