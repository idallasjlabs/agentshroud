---
type: community
members: 22
---

# format_upstream_cve_alert()

**Members:** 22 nodes

## Members
- [[.test_0_0_0_0_blocked()]] - code - gateway/tests/test_url_analyzer.py
- [[.test_10_255_blocked()]] - code - gateway/tests/test_url_analyzer.py
- [[.test_10_x_blocked()]] - code - gateway/tests/test_url_analyzer.py
- [[.test_127_0_0_1_blocked()]] - code - gateway/tests/test_url_analyzer.py
- [[.test_127_x_blocked()]] - code - gateway/tests/test_url_analyzer.py
- [[.test_169_254_link_local_blocked()]] - code - gateway/tests/test_url_analyzer.py
- [[.test_172_16_blocked()]] - code - gateway/tests/test_url_analyzer.py
- [[.test_172_31_blocked()]] - code - gateway/tests/test_url_analyzer.py
- [[.test_192_168_blocked()]] - code - gateway/tests/test_url_analyzer.py
- [[.test_decimal_ip_blocked()]] - code - gateway/tests/test_url_analyzer.py
- [[.test_hex_ip_blocked()]] - code - gateway/tests/test_url_analyzer.py
- [[.test_ip6_localhost_blocked()]] - code - gateway/tests/test_url_analyzer.py
- [[.test_ipv4_mapped_ipv6_blocked()_1]] - code - gateway/tests/test_url_analyzer.py
- [[.test_ipv4_mapped_ipv6_private_blocked()]] - code - gateway/tests/test_url_analyzer.py
- [[.test_ipv6_link_local_blocked()]] - code - gateway/tests/test_url_analyzer.py
- [[.test_ipv6_loopback_blocked()]] - code - gateway/tests/test_url_analyzer.py
- [[.test_ipv6_ula_blocked()]] - code - gateway/tests/test_url_analyzer.py
- [[.test_localhost_blocked()]] - code - gateway/tests/test_url_analyzer.py
- [[0x7f000001 = 127.0.0.1 in hex.]] - rationale - gateway/tests/test_url_analyzer.py
- [[2130706433 = 127.0.0.1 in decimal.]] - rationale - gateway/tests/test_url_analyzer.py
- [[SSRF blocking — the one hard block.]] - rationale - gateway/tests/test_url_analyzer.py
- [[TestSSRFDetection]] - code - gateway/tests/test_url_analyzer.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/format_upstream_cve_alert
SORT file.name ASC
```

## Connections to other communities
- 1 edge to [[_COMMUNITY_Telegram Formatting Rule (bold only, no headers]]
- 1 edge to [[_COMMUNITY_Skill UX Expert (UX)]]
- 1 edge to [[_COMMUNITY_test_e2e_proxy.py]]

## Top bridge nodes
- [[TestSSRFDetection]] - degree 22, connects to 3 communities