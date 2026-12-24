---
type: community
members: 34
---

# test_dns_canvas_coverage.py

**Members:** 34 nodes

## Members
- [[dot-__init__()_5]] - code - gateway/tests/test_dns_canvas_coverage.py
- [[dot-test_binds_and_returns_transport()]] - code - gateway/tests/test_dns_canvas_coverage.py
- [[dot-test_compression_pointer()]] - code - gateway/tests/test_dns_canvas_coverage.py
- [[dot-test_dns_blocklist_import_failure_sets_none()]] - code - gateway/tests/test_dns_canvas_coverage.py
- [[dot-test_malformed_pointer_returns_none()]] - code - gateway/tests/test_dns_canvas_coverage.py
- [[dot-test_pointer_loop_bounded()]] - code - gateway/tests/test_dns_canvas_coverage.py
- [[dot-test_simple_name()]] - code - gateway/tests/test_dns_canvas_coverage.py
- [[dot-test_too_short()]] - code - gateway/tests/test_dns_canvas_coverage.py
- [[dot-test_truncated_after_name()]] - code - gateway/tests/test_dns_canvas_coverage.py
- [[dot-test_truncated_name_breaks()]] - code - gateway/tests/test_dns_canvas_coverage.py
- [[dot-test_valid_a_query()]] - code - gateway/tests/test_dns_canvas_coverage.py
- [[dot-test_valid_aaaa_query()]] - code - gateway/tests/test_dns_canvas_coverage.py
- [[dot-test_zero_qdcount()]] - code - gateway/tests/test_dns_canvas_coverage.py
- [[AgentShroud DNS Forwarder — Lightweight DNS proxy for gateway container. Routes…]] - rationale - gateway/proxy/dns_forwarder.py
- [[Coverage tests for dns_forwarder, dns_blocklist, and canvas_proxy. Exercises…]] - rationale - gateway/tests/test_dns_canvas_coverage.py
- [[DatagramTransport]] - code
- [[Extract domain name and query type from a DNS query packet. Returns (domain,…]] - rationale - gateway/proxy/dns_forwarder.py
- [[Parse a DNS domain name from wire format, handling compression pointers.]] - rationale - gateway/proxy/dns_forwarder.py
- [[Provision a gateway password file and return the password.]] - rationale - gateway/tests/test_dns_canvas_coverage.py
- [[Start the DNS forwarding server with optional blocklist. Returns the transport…]] - rationale - gateway/proxy/dns_forwarder.py
- [[TestImportFallback]] - code - gateway/tests/test_dns_canvas_coverage.py
- [[TestParseDomainName]] - code - gateway/tests/test_dns_canvas_coverage.py
- [[TestParseQuery]] - code - gateway/tests/test_dns_canvas_coverage.py
- [[TestStartDNSForwarder]] - code - gateway/tests/test_dns_canvas_coverage.py
- [[_FakeUpstreamResponse]] - code - gateway/tests/test_dns_canvas_coverage.py
- [[dns_forwarder.py]] - code - gateway/proxy/dns_forwarder.py
- [[fake_httpx_client()]] - code - gateway/tests/test_dns_canvas_coverage.py
- [[fixture_4]] - code
- [[gateway_password()]] - code - gateway/tests/test_dns_canvas_coverage.py
- [[main()]] - code - gateway/proxy/dns_forwarder.py
- [[parse_domain_name()]] - code - gateway/proxy/dns_forwarder.py
- [[parse_query()]] - code - gateway/proxy/dns_forwarder.py
- [[start_dns_forwarder()]] - code - gateway/proxy/dns_forwarder.py
- [[test_dns_canvas_coverage.py]] - code - gateway/tests/test_dns_canvas_coverage.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/test_dns_canvas_coveragepy
SORT file.name ASC
```

## Connections to other communities
- 10 edges to [[_COMMUNITY_DNSForwarderProtocol]]
- 8 edges to [[_COMMUNITY_DNSBlocklist]]
- 7 edges to [[_COMMUNITY__run_asgi]]
- 4 edges to [[_COMMUNITY_make_fake_socket_module]]
- 3 edges to [[_COMMUNITY_lifespan.py]]
- 2 edges to [[_COMMUNITY_TestCanvasAuthHelpers]]
- 1 edge to [[_COMMUNITY__FakeWSConnect]]
- 1 edge to [[_COMMUNITY__FakeAsyncClient]]
- 1 edge to [[_COMMUNITY_AgentTarget]]
- 1 edge to [[_COMMUNITY_canvas_proxy.py]]

## Top bridge nodes
- [[test_dns_canvas_coverage.py]] - degree 38, connects to 9 communities
- [[dns_forwarder.py]] - degree 11, connects to 4 communities
- [[start_dns_forwarder()]] - degree 9, connects to 2 communities
- [[parse_query()]] - degree 11, connects to 1 community
- [[TestImportFallback]] - degree 3, connects to 1 community
