---
type: community
members: 111
---

# Community 25

**Members:** 111 nodes

## Members
- [[.__init__()_39]] - code - gateway/ingest_api/middleware.py
- [[.__init__()_56]] - code - gateway/proxy/web_proxy.py
- [[.__init__()_57]] - code - gateway/security/egress_monitor.py
- [[.__init__()_78]] - code - gateway/security/browser_security.py
- [[.__init__()_158]] - code - gateway/proxy/web_proxy.py
- [[.analyze_content()]] - code - gateway/security/browser_security.py
- [[.analyze_screenshot()]] - code - gateway/security/browser_security.py
- [[.can_enter_credentials()]] - code - gateway/security/browser_security.py
- [[.check()_5]] - code - gateway/proxy/web_proxy.py
- [[.check_anomalies()]] - code - gateway/security/egress_monitor.py
- [[.check_url_reputation()]] - code - gateway/security/browser_security.py
- [[.daily_summary()]] - code - gateway/security/egress_monitor.py
- [[.get_events()_1]] - code - gateway/security/egress_monitor.py
- [[.record()]] - code - gateway/security/egress_monitor.py
- [[.register_screenshot_hook()]] - code - gateway/security/browser_security.py
- [[.reset()_2]] - code - gateway/proxy/web_proxy.py
- [[.test_alert_has_description()]] - code - gateway/tests/test_egress_monitor.py
- [[.test_alert_has_severity()]] - code - gateway/tests/test_egress_monitor.py
- [[.test_alert_monitor_mode_no_block()]] - code - gateway/tests/test_egress_monitor.py
- [[.test_browser_security_guard_instantiates()]] - code - gateway/tests/test_all_modules_enforce.py
- [[.test_data_uri_blocked()]] - code - gateway/tests/test_browser_security.py
- [[.test_default_mode_is_enforce()_2]] - code - gateway/tests/test_egress_monitor.py
- [[.test_dns_filter_default_enforce()]] - code - gateway/tests/test_all_modules_enforce.py
- [[.test_egress_monitor_default_enforce()]] - code - gateway/tests/test_all_modules_enforce.py
- [[.test_empty_summary()]] - code - gateway/tests/test_egress_monitor.py
- [[.test_excessive_subdomains()]] - code - gateway/tests/test_browser_security.py
- [[.test_fake_captcha()]] - code - gateway/tests/test_browser_security.py
- [[.test_fake_dialog_detected()]] - code - gateway/tests/test_browser_security.py
- [[.test_fake_windows_alert()]] - code - gateway/tests/test_browser_security.py
- [[.test_generous_baselines()]] - code - gateway/tests/test_egress_monitor.py
- [[.test_high_volume_triggers_alert()]] - code - gateway/tests/test_egress_monitor.py
- [[.test_homograph_attack()]] - code - gateway/tests/test_browser_security.py
- [[.test_hook_can_flag_threat()]] - code - gateway/tests/test_browser_security.py
- [[.test_http_blocked()]] - code - gateway/tests/test_browser_security.py
- [[.test_https_allowed()_1]] - code - gateway/tests/test_browser_security.py
- [[.test_ip_address_url()]] - code - gateway/tests/test_browser_security.py
- [[.test_ip_blocked_for_credentials()]] - code - gateway/tests/test_browser_security.py
- [[.test_known_phishing_pattern()]] - code - gateway/tests/test_browser_security.py
- [[.test_legitimate_url()]] - code - gateway/tests/test_browser_security.py
- [[.test_localhost_allowed()]] - code - gateway/tests/test_browser_security.py
- [[.test_multiple_threats_aggregated()]] - code - gateway/tests/test_browser_security.py
- [[.test_no_hook_returns_none_threat()]] - code - gateway/tests/test_browser_security.py
- [[.test_normal_multi_channel_not_flagged()]] - code - gateway/tests/test_egress_monitor.py
- [[.test_normal_volume_no_alert()]] - code - gateway/tests/test_egress_monitor.py
- [[.test_rate_limiter_reset()]] - code - gateway/tests/test_web_proxy.py
- [[.test_record_dns_event()]] - code - gateway/tests/test_egress_monitor.py
- [[.test_record_file_event()]] - code - gateway/tests/test_egress_monitor.py
- [[.test_record_http_event()]] - code - gateway/tests/test_egress_monitor.py
- [[.test_record_mcp_event()]] - code - gateway/tests/test_egress_monitor.py
- [[.test_safe_content_passes()]] - code - gateway/tests/test_browser_security.py
- [[.test_screenshot_hook_registered()]] - code - gateway/tests/test_browser_security.py
- [[.test_slow_drip_across_channels()]] - code - gateway/tests/test_egress_monitor.py
- [[.test_subagent_monitor_default_enforce()]] - code - gateway/tests/test_all_modules_enforce.py
- [[.test_summary_report()]] - code - gateway/tests/test_egress_monitor.py
- [[.test_suspicious_domain_blocked()]] - code - gateway/tests/test_browser_security.py
- [[.test_suspicious_subdomain()]] - code - gateway/tests/test_browser_security.py
- [[.test_tech_support_scam()]] - code - gateway/tests/test_browser_security.py
- [[.test_unusual_destination_flagged()]] - code - gateway/tests/test_egress_monitor.py
- [[.test_urgent_action_required()]] - code - gateway/tests/test_browser_security.py
- [[AlertSeverity]] - code - gateway/security/egress_monitor.py
- [[Alerts in monitor mode should never block.]] - rationale - gateway/tests/test_egress_monitor.py
- [[AnomalyAlert]] - code - gateway/security/egress_monitor.py
- [[Batch F5 exit criterion verify ALL core security modules default to enforce…]] - rationale - gateway/tests/test_all_modules_enforce.py
- [[Browser Security Module - Detects social engineering in web content. Provides…]] - rationale - gateway/security/browser_security.py
- [[BrowserSecurityGuard]] - code - gateway/security/browser_security.py
- [[Check if request is within rate limit. Returns True if allowed.]] - rationale - gateway/proxy/web_proxy.py
- [[CredentialEntryBlocked]] - code - gateway/security/browser_security.py
- [[Default mode is enforce after v0.8.0 enforcement hardening._1]] - rationale - gateway/tests/test_egress_monitor.py
- [[EgressChannel]] - code - gateway/security/egress_monitor.py
- [[EgressEvent]] - code - gateway/security/egress_monitor.py
- [[EgressMonitor]] - code - gateway/security/egress_monitor.py
- [[EgressMonitorConfig]] - code - gateway/security/egress_monitor.py
- [[EgressSummary]] - code - gateway/security/egress_monitor.py
- [[Enum_14]] - code
- [[Exception_8]] - code
- [[Initialize all security modules.]] - rationale - gateway/ingest_api/middleware.py
- [[IntEnum_2]] - code
- [[IntEnum_3]] - code
- [[Normal usage across channels should not trigger drip detection.]] - rationale - gateway/tests/test_egress_monitor.py
- [[RateLimiter_1]] - code - gateway/proxy/web_proxy.py
- [[Simple in-memory per-domain rate limiter using sliding window.]] - rationale - gateway/proxy/web_proxy.py
- [[Small amounts across multiple channels should be detected.]] - rationale - gateway/tests/test_egress_monitor.py
- [[TestAlertGeneration]] - code - gateway/tests/test_egress_monitor.py
- [[TestAnomalyDetection_1]] - code - gateway/tests/test_egress_monitor.py
- [[TestCredentialProtection]] - code - gateway/tests/test_browser_security.py
- [[TestDailySummary]] - code - gateway/tests/test_egress_monitor.py
- [[TestEgressMonitorConfig]] - code - gateway/tests/test_egress_monitor.py
- [[TestEventRecording]] - code - gateway/tests/test_egress_monitor.py
- [[TestModuleConfigDefaults]] - code - gateway/tests/test_all_modules_enforce.py
- [[TestScreenshotAnalysis]] - code - gateway/tests/test_browser_security.py
- [[TestSlowDripDetection]] - code - gateway/tests/test_egress_monitor.py
- [[TestSocialEngineeringDetection]] - code - gateway/tests/test_browser_security.py
- [[TestURLReputation]] - code - gateway/tests/test_browser_security.py
- [[Tests for browser_security module. TDD Written before implementation.]] - rationale - gateway/tests/test_browser_security.py
- [[Tests for unified egress monitoring.]] - rationale - gateway/tests/test_egress_monitor.py
- [[ThreatAssessment]] - code - gateway/security/browser_security.py
- [[ThreatLevel]] - code - gateway/security/browser_security.py
- [[Verify individual module configs default to enforce mode.]] - rationale - gateway/tests/test_all_modules_enforce.py
- [[browser_security.py]] - code - gateway/security/browser_security.py
- [[default_config()_2]] - code - gateway/tests/test_egress_monitor.py
- [[egress_monitor.py_2]] - code - gateway/security/egress_monitor.py
- [[fixture_40]] - code
- [[fixture_57]] - code
- [[guard()_1]] - code - gateway/tests/test_browser_security.py
- [[monitor()]] - code - gateway/tests/test_egress_monitor.py
- [[monitor_config()_1]] - code - gateway/tests/test_egress_monitor.py
- [[str_9]] - code
- [[test_all_modules_enforce.py]] - code - gateway/tests/test_all_modules_enforce.py
- [[test_browser_security.py]] - code - gateway/tests/test_browser_security.py
- [[test_egress_monitor.py]] - code - gateway/tests/test_egress_monitor.py
- [[web_proxy.py_2]] - code - gateway/proxy/web_proxy.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Community_25
SORT file.name ASC
```

## Connections to other communities
- 13 edges to [[_COMMUNITY_Community 94]]
- 11 edges to [[_COMMUNITY_Community 56]]
- 8 edges to [[_COMMUNITY_Community 30]]
- 6 edges to [[_COMMUNITY_Community 105]]
- 6 edges to [[_COMMUNITY_Community 135]]
- 6 edges to [[_COMMUNITY_Community 74]]
- 5 edges to [[_COMMUNITY_Community 71]]
- 5 edges to [[_COMMUNITY_Community 6]]
- 5 edges to [[_COMMUNITY_Community 34]]
- 4 edges to [[_COMMUNITY_Community 209]]
- 4 edges to [[_COMMUNITY_Community 57]]
- 3 edges to [[_COMMUNITY_Community 85]]
- 3 edges to [[_COMMUNITY_Community 67]]
- 3 edges to [[_COMMUNITY_Community 61]]
- 3 edges to [[_COMMUNITY_Community 203]]
- 3 edges to [[_COMMUNITY_Community 111]]
- 3 edges to [[_COMMUNITY_Community 274]]
- 3 edges to [[_COMMUNITY_Community 0]]
- 2 edges to [[_COMMUNITY_Community 1016]]
- 2 edges to [[_COMMUNITY_Community 1094]]
- 2 edges to [[_COMMUNITY_Community 2]]
- 2 edges to [[_COMMUNITY_Community 490]]
- 2 edges to [[_COMMUNITY_Community 136]]
- 2 edges to [[_COMMUNITY_Community 97]]
- 2 edges to [[_COMMUNITY_Community 544]]
- 1 edge to [[_COMMUNITY_Community 54]]
- 1 edge to [[_COMMUNITY_Community 1017]]
- 1 edge to [[_COMMUNITY_Community 458]]
- 1 edge to [[_COMMUNITY_Community 5]]
- 1 edge to [[_COMMUNITY_Community 23]]
- 1 edge to [[_COMMUNITY_Community 489]]
- 1 edge to [[_COMMUNITY_Community 396]]
- 1 edge to [[_COMMUNITY_Community 107]]
- 1 edge to [[_COMMUNITY_Community 453]]
- 1 edge to [[_COMMUNITY_Community 62]]
- 1 edge to [[_COMMUNITY_Community 147]]
- 1 edge to [[_COMMUNITY_Community 95]]
- 1 edge to [[_COMMUNITY_Community 575]]
- 1 edge to [[_COMMUNITY_Community 38]]
- 1 edge to [[_COMMUNITY_Community 517]]
- 1 edge to [[_COMMUNITY_Community 39]]
- 1 edge to [[_COMMUNITY_Community 343]]
- 1 edge to [[_COMMUNITY_Community 1093]]
- 1 edge to [[_COMMUNITY_Community 1233]]
- 1 edge to [[_COMMUNITY_Community 137]]
- 1 edge to [[_COMMUNITY_Community 712]]
- 1 edge to [[_COMMUNITY_Community 69]]
- 1 edge to [[_COMMUNITY_Community 32]]

## Top bridge nodes
- [[.__init__()_39]] - degree 40, connects to 31 communities
- [[test_all_modules_enforce.py]] - degree 40, connects to 17 communities
- [[web_proxy.py_2]] - degree 30, connects to 13 communities
- [[.__init__()_56]] - degree 12, connects to 6 communities
- [[EgressEvent]] - degree 28, connects to 5 communities