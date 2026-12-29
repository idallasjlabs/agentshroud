---
type: community
members: 42
---

# AgentShroud Phase Review — 2026-02-23

**Members:** 42 nodes

## Members
- [[.__init__()_35]] - code - gateway/proxy/dns_blocklist.py
- [[._periodic_update_loop()]] - code - gateway/proxy/dns_blocklist.py
- [[.download_blocklist()]] - code - gateway/proxy/dns_blocklist.py
- [[.is_blocked()]] - code - gateway/proxy/dns_blocklist.py
- [[.is_blocked()_2]] - code - gateway/tests/test_dns_canvas_coverage.py
- [[.load_from_text()]] - code - gateway/proxy/dns_blocklist.py
- [[.parse_hosts_line()]] - code - gateway/proxy/dns_blocklist.py
- [[.start_periodic_updates()]] - code - gateway/proxy/dns_blocklist.py
- [[.stats()]] - code - gateway/proxy/dns_blocklist.py
- [[.stop()]] - code - gateway/proxy/dns_blocklist.py
- [[.test_download_failure_falls_back_to_cache()]] - code - gateway/tests/test_dns_canvas_coverage.py
- [[.test_download_failure_no_cache_returns_none()]] - code - gateway/tests/test_dns_canvas_coverage.py
- [[.test_download_success_caches_to_disk()]] - code - gateway/tests/test_dns_canvas_coverage.py
- [[.test_hosts_line_without_domain_returns_none()]] - code - gateway/tests/test_dns_canvas_coverage.py
- [[.test_parent_allowlist_overrides_grandparent_block()]] - code - gateway/tests/test_dns_canvas_coverage.py
- [[.test_periodic_loop_survives_errors_until_cancelled()]] - code - gateway/tests/test_dns_canvas_coverage.py
- [[.test_start_creates_task()]] - code - gateway/tests/test_dns_blocklist.py
- [[.test_stats_returns_counts()]] - code - gateway/tests/test_dns_blocklist.py
- [[.test_stop_cancels_task()]] - code - gateway/tests/test_dns_blocklist.py
- [[.test_update_rebuilds_blocked_domains()]] - code - gateway/tests/test_dns_canvas_coverage.py
- [[.test_wildcard_denylist_blocks_subdomains()]] - code - gateway/tests/test_dns_canvas_coverage.py
- [[.update()]] - code - gateway/proxy/dns_blocklist.py
- [[Background loop update blocklists every UPDATE_INTERVAL_SECONDS.]] - rationale - gateway/proxy/dns_blocklist.py
- [[Blocklist stub that blocks nothing.]] - rationale - gateway/tests/test_dns_canvas_coverage.py
- [[Check if a domain should be blocked.          Checks the domain and all parent d]] - rationale - gateway/proxy/dns_blocklist.py
- [[DNSBlocklist]] - code - gateway/proxy/dns_blocklist.py
- [[Domain blocklist with Pi-hole-compatible list parsing.]] - rationale - gateway/proxy/dns_blocklist.py
- [[Download a blocklist URL. Uses the gateway's own HTTP client.]] - rationale - gateway/proxy/dns_blocklist.py
- [[Download all blocklists and rebuild the blocked domains set.]] - rationale - gateway/proxy/dns_blocklist.py
- [[Lifecycle start_periodic_updates()stop() task management.]] - rationale - gateway/tests/test_dns_blocklist.py
- [[Parse a single line from a hosts-format or domain-only blocklist.          Suppo]] - rationale - gateway/proxy/dns_blocklist.py
- [[Parse blocklist text and add domains. Returns count of new domains.]] - rationale - gateway/proxy/dns_blocklist.py
- [[Path_5]] - code - gateway/proxy/dns_blocklist.py
- [[Return blocklist statistics.]] - rationale - gateway/proxy/dns_blocklist.py
- [[Start background task for periodic blocklist updates.]] - rationale - gateway/proxy/dns_blocklist.py
- [[Stop periodic updates.]] - rationale - gateway/proxy/dns_blocklist.py
- [[TestBlocklistDownload]] - code - gateway/tests/test_dns_canvas_coverage.py
- [[TestBlocklistUpdate]] - code - gateway/tests/test_dns_canvas_coverage.py
- [[TestBlocklistWildcardsAndAllowlist]] - code - gateway/tests/test_dns_canvas_coverage.py
- [[TestLifecycle]] - code - gateway/tests/test_dns_blocklist.py
- [[_BlockNone]] - code - gateway/tests/test_dns_canvas_coverage.py
- [[stats() returns the expected keys.]] - rationale - gateway/tests/test_dns_blocklist.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/AgentShroud_Phase_Review__2026-02-23
SORT file.name ASC
```

## Connections to other communities
- 8 edges to [[_COMMUNITY_test_egress_callback_stale.py]]
- 8 edges to [[_COMMUNITY_LOW — Informational]]
- 8 edges to [[_COMMUNITY_v1.3.0 — Platform Expansion (53 items)]]
- 4 edges to [[_COMMUNITY_TestLooksLikeSafeCollaboratorInfoQuery]]
- 4 edges to [[_COMMUNITY_.agentsskillsi-crSKILL]]
- 3 edges to [[_COMMUNITY_oracle — best use]]
- 2 edges to [[_COMMUNITY_MiddlewareManager]]
- 2 edges to [[_COMMUNITY_test_us_ssn_regex_tightened.py]]
- 1 edge to [[_COMMUNITY__any_detector_fires()]]
- 1 edge to [[_COMMUNITY_start-agentshroud.sh]]
- 1 edge to [[_COMMUNITY_AgentShroud Recovery Plan v0.4.0]]
- 1 edge to [[_COMMUNITY_AgentShroud Recovery Plan v0.4.0]]

## Top bridge nodes
- [[DNSBlocklist]] - degree 56, connects to 11 communities
- [[_BlockNone]] - degree 6, connects to 3 communities
- [[TestBlocklistWildcardsAndAllowlist]] - degree 6, connects to 2 communities
- [[TestBlocklistDownload]] - degree 6, connects to 2 communities
- [[TestBlocklistUpdate]] - degree 5, connects to 2 communities