---
type: community
members: 16
---

# parse_query

**Members:** 16 nodes

## Members
- [[dot-test_compression_pointer()]] - code - gateway/tests/test_dns_canvas_coverage.py
- [[dot-test_malformed_pointer_returns_none()]] - code - gateway/tests/test_dns_canvas_coverage.py
- [[dot-test_pointer_loop_bounded()]] - code - gateway/tests/test_dns_canvas_coverage.py
- [[dot-test_simple_name()]] - code - gateway/tests/test_dns_canvas_coverage.py
- [[dot-test_too_short()]] - code - gateway/tests/test_dns_canvas_coverage.py
- [[dot-test_truncated_after_name()]] - code - gateway/tests/test_dns_canvas_coverage.py
- [[dot-test_truncated_name_breaks()]] - code - gateway/tests/test_dns_canvas_coverage.py
- [[dot-test_valid_a_query()]] - code - gateway/tests/test_dns_canvas_coverage.py
- [[dot-test_valid_aaaa_query()]] - code - gateway/tests/test_dns_canvas_coverage.py
- [[dot-test_zero_qdcount()]] - code - gateway/tests/test_dns_canvas_coverage.py
- [[Extract domain name and query type from a DNS query packet. Returns (domain,…]] - rationale - gateway/proxy/dns_forwarder.py
- [[Parse a DNS domain name from wire format, handling compression pointers.]] - rationale - gateway/proxy/dns_forwarder.py
- [[TestParseDomainName]] - code - gateway/tests/test_dns_canvas_coverage.py
- [[TestParseQuery]] - code - gateway/tests/test_dns_canvas_coverage.py
- [[parse_domain_name()]] - code - gateway/proxy/dns_forwarder.py
- [[parse_query()]] - code - gateway/proxy/dns_forwarder.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/parse_query
SORT file.name ASC
```

## Connections to other communities
- 6 edges to [[_COMMUNITY_test_dns_canvas_coverage.py]]
- 3 edges to [[_COMMUNITY_DNSForwarderProtocol]]

## Top bridge nodes
- [[parse_query()]] - degree 11, connects to 2 communities
- [[parse_domain_name()]] - degree 8, connects to 1 community
- [[TestParseQuery]] - degree 7, connects to 1 community
- [[TestParseDomainName]] - degree 5, connects to 1 community
- [[dot-test_valid_a_query()]] - degree 3, connects to 1 community
