---
type: community
members: 12
---

# URLAnalyzer

**Members:** 12 nodes

## Members
- [[dot-__init__()_48]] - code - gateway/proxy/url_analyzer.py
- [[dot-_is_private_ip()]] - code - gateway/proxy/url_analyzer.py
- [[dot-_is_ssrf()]] - code - gateway/proxy/url_analyzer.py
- [[dot-_resolve_host()]] - code - gateway/proxy/url_analyzer.py
- [[dot-analyze()_1]] - code - gateway/proxy/url_analyzer.py
- [[Analyze URLs for SSRF, data exfiltration, and suspicious patterns.]] - rationale - gateway/proxy/url_analyzer.py
- [[Analyze a URL for security issues. Returns URLAnalysisResult with verdict and…]] - rationale - gateway/proxy/url_analyzer.py
- [[Args resolve_dns If True, resolve hostnames to IPs and check those too.…]] - rationale - gateway/proxy/url_analyzer.py
- [[Check if an IP address is privatereservedloopback.]] - rationale - gateway/proxy/url_analyzer.py
- [[Check if hostname is a privatereserved address (SSRF attempt).]] - rationale - gateway/proxy/url_analyzer.py
- [[Resolve hostname to IP. Returns None on failure. NOTE DNS rebinding attacks…]] - rationale - gateway/proxy/url_analyzer.py
- [[URLAnalyzer]] - code - gateway/proxy/url_analyzer.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/URLAnalyzer
SORT file.name ASC
```

## Connections to other communities
- 5 edges to [[_COMMUNITY_url_analyzer.py]]
- 2 edges to [[_COMMUNITY_WebProxy]]
- 2 edges to [[_COMMUNITY_test_url_analyzer.py]]
- 1 edge to [[_COMMUNITY_test_all_modules_enforce.py]]

## Top bridge nodes
- [[URLAnalyzer]] - degree 13, connects to 4 communities
- [[dot-analyze()_1]] - degree 8, connects to 1 community
