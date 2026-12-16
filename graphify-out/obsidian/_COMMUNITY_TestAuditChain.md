---
type: community
members: 7
---

# TestAuditChain

**Members:** 7 nodes

## Members
- [[dot-test_audit_chain_valid()]] - code - gateway/tests/test_web_proxy.py
- [[dot-test_blocked_request_audited()]] - code - gateway/tests/test_web_proxy.py
- [[dot-test_no_audit_chain_no_crash()]] - code - gateway/tests/test_web_proxy.py
- [[dot-test_request_audited()]] - code - gateway/tests/test_web_proxy.py
- [[dot-test_response_audited()]] - code - gateway/tests/test_web_proxy.py
- [[Proxy works without an audit chain.]] - rationale - gateway/tests/test_web_proxy.py
- [[TestAuditChain]] - code - gateway/tests/test_web_proxy.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/TestAuditChain
SORT file.name ASC
```

## Connections to other communities
- 2 edges to [[_COMMUNITY_HTTPConnectProxy]]
- 1 edge to [[_COMMUNITY_WebProxyConfig]]

## Top bridge nodes
- [[TestAuditChain]] - degree 7, connects to 2 communities
- [[dot-test_no_audit_chain_no_crash()]] - degree 3, connects to 1 community
