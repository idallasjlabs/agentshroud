---
type: community
members: 13
---

# WebProxyResult

**Members:** 13 nodes

## Members
- [[dot-_audit()]] - code - gateway/proxy/web_proxy.py
- [[dot-check_request()]] - code - gateway/proxy/web_proxy.py
- [[dot-flagged()]] - code - gateway/proxy/web_proxy.py
- [[dot-get_stats()_1]] - code - gateway/proxy/web_proxy.py
- [[dot-scan_response()]] - code - gateway/proxy/web_proxy.py
- [[dot-to_dict()]] - code - gateway/proxy/web_proxy.py
- [[Any_1]] - code
- [[Check an outbound HTTP request before it's sent. This is the pre-flight check.…]] - rationale - gateway/proxy/web_proxy.py
- [[Get proxy statistics.]] - rationale - gateway/proxy/web_proxy.py
- [[Record an audit entry in the hash chain.]] - rationale - gateway/proxy/web_proxy.py
- [[Result of proxying a web request.]] - rationale - gateway/proxy/web_proxy.py
- [[Scan a response body for prompt injection, PII, and hidden content. This is…]] - rationale - gateway/proxy/web_proxy.py
- [[WebProxyResult]] - code - gateway/proxy/web_proxy.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/WebProxyResult
SORT file.name ASC
```

## Connections to other communities
- 4 edges to [[_COMMUNITY_WebProxy]]
- 2 edges to [[_COMMUNITY_TestWebProxySecurityIntegration]]
- 1 edge to [[_COMMUNITY_web_proxy.py]]
- 1 edge to [[_COMMUNITY_EgressEvent]]

## Top bridge nodes
- [[WebProxyResult]] - degree 8, connects to 2 communities
- [[dot-scan_response()]] - degree 5, connects to 2 communities
- [[dot-_audit()]] - degree 5, connects to 1 community
- [[dot-check_request()]] - degree 4, connects to 1 community
- [[dot-get_stats()_1]] - degree 3, connects to 1 community
