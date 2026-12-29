---
source_file: "gateway/proxy/web_proxy.py"
type: "code"
community: "EgressPolicy"
location: "L140"
tags:
  - graphify/code
  - graphify/INFERRED
  - community/EgressPolicy
---

# WebProxy

## Connections
- [[.__init__()_58]] - `method` [EXTRACTED]
- [[._audit()_1]] - `method` [EXTRACTED]
- [[.allowlist_proxy()]] - `calls` [EXTRACTED]
- [[.check_request()]] - `method` [EXTRACTED]
- [[.get_stats()_10]] - `method` [EXTRACTED]
- [[.scan_response()]] - `method` [EXTRACTED]
- [[.setUp()]] - `calls` [EXTRACTED]
- [[.test_custom_denylist()_1]] - `calls` [EXTRACTED]
- [[.test_custom_domain_size_limit()]] - `calls` [EXTRACTED]
- [[.test_different_domains_independent()]] - `calls` [EXTRACTED]
- [[.test_no_audit_chain_no_crash()]] - `calls` [EXTRACTED]
- [[.test_rate_limit_blocks_excess()]] - `calls` [EXTRACTED]
- [[EgressFilter]] - `uses` [INFERRED]
- [[HTTP web traffic proxy for OpenClaw.      Intercepts all outbound web requests,]] - `rationale_for` [EXTRACTED]
- [[HTTPConnectProxy]] - `uses` [INFERRED]
- [[HTTPConnectProxy_1]] - `uses` [INFERRED]
- [[MockDNSVerdict]] - `uses` [INFERRED]
- [[MockEgressChannel]] - `uses` [INFERRED]
- [[MockEgressEvent]] - `uses` [INFERRED]
- [[MockThreatLevel]] - `uses` [INFERRED]
- [[MockURLResult]] - `uses` [INFERRED]
- [[StreamReader_2]] - `uses` [INFERRED]
- [[StreamReader_3]] - `uses` [INFERRED]
- [[StreamWriter_2]] - `uses` [INFERRED]
- [[TestAllowlistMode]] - `uses` [INFERRED]
- [[TestAuditChain_1]] - `uses` [INFERRED]
- [[TestContentTypeFiltering]] - `uses` [INFERRED]
- [[TestDataExfiltration_1]] - `uses` [INFERRED]
- [[TestDomainDenylist]] - `uses` [INFERRED]
- [[TestEncodedPayloads]] - `uses` [INFERRED]
- [[TestHiddenContent]] - `uses` [INFERRED]
- [[TestIsDomainAllowed]] - `uses` [INFERRED]
- [[TestPIIDetection_2]] - `uses` [INFERRED]
- [[TestPassthroughMode_1]] - `uses` [INFERRED]
- [[TestPromptInjectionDetection]] - `uses` [INFERRED]
- [[TestRateLimiting_3]] - `uses` [INFERRED]
- [[TestResponseSizeLimits]] - `uses` [INFERRED]
- [[TestSSRFBlocking]] - `uses` [INFERRED]
- [[TestStats_1]] - `uses` [INFERRED]
- [[TestWebProxyConfig]] - `uses` [INFERRED]
- [[TestWebProxySecurityIntegration]] - `uses` [INFERRED]
- [[TestZeroWidthAttacks]] - `uses` [INFERRED]
- [[URLAnalyzer]] - `uses` [INFERRED]
- [[WebContentScanner]] - `uses` [INFERRED]
- [[WebProxy]] - `uses` [INFERRED]
- [[WebProxyConfig]] - `uses` [INFERRED]
- [[_CloseRaisesTargetWriter]] - `uses` [INFERRED]
- [[_CloseRaisesWriter]] - `uses` [INFERRED]
- [[_DummyTargetWriter_1]] - `uses` [INFERRED]
- [[_DummyTargetWriter]] - `uses` [INFERRED]
- [[_HeaderTimeoutReader]] - `uses` [INFERRED]
- [[_MockWriter_1]] - `uses` [INFERRED]
- [[_MockWriter]] - `uses` [INFERRED]
- [[_SocketTransportWriter]] - `uses` [INFERRED]
- [[_TimeoutReader]] - `uses` [INFERRED]
- [[_allowlist_proxy()]] - `calls` [EXTRACTED]
- [[lifespan()_1]] - `calls` [EXTRACTED]
- [[lifespan.py]] - `imports` [EXTRACTED]
- [[passthrough_proxy()_1]] - `calls` [EXTRACTED]
- [[proxy()_3]] - `calls` [EXTRACTED]
- [[test_blocked_domain_is_tracked_in_recent()]] - `calls` [EXTRACTED]
- [[test_connect_blocked_domain_returns_403()]] - `calls` [EXTRACTED]
- [[test_connect_denied_by_egress_filter_returns_403()]] - `calls` [EXTRACTED]
- [[test_connect_system_bypass_domain_skips_policy_checks()]] - `calls` [EXTRACTED]
- [[test_connect_unknown_domain_can_be_allowed_by_interactive_egress()]] - `calls` [EXTRACTED]
- [[test_proxy_created_with_custom_web_proxy()]] - `calls` [EXTRACTED]
- [[test_telegram_api_blocked_in_connect_proxy()]] - `calls` [EXTRACTED]
- [[web_proxy.py]] - `contains` [EXTRACTED]

#graphify/code #graphify/INFERRED #community/EgressPolicy