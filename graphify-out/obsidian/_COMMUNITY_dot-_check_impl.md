---
type: community
members: 22
---

# ._check_impl

**Members:** 22 nodes

## Members
- [[dot-_check_impl()]] - code - gateway/security/egress_filter.py
- [[dot-_is_ipv6()]] - code - gateway/security/egress_filter.py
- [[dot-_is_private_ip()_1]] - code - gateway/security/egress_filter.py
- [[dot-_matches_ip_list()]] - code - gateway/security/egress_filter.py
- [[dot-_record()]] - code - gateway/security/egress_filter.py
- [[dot-check()]] - code - gateway/security/egress_filter.py
- [[dot-check_async()]] - code - gateway/security/egress_filter.py
- [[dot-get_log()]] - code - gateway/security/egress_filter.py
- [[dot-get_policy()]] - code - gateway/security/egress_filter.py
- [[dot-get_stats()_1]] - code - gateway/security/egress_filter.py
- [[dot-get_top_destinations()]] - code - gateway/security/egress_filter.py
- [[Async egress check with interactive approval for unknown domains.]] - rationale - gateway/security/egress_filter.py
- [[Check if IP matches any IPCIDR in the list.]] - rationale - gateway/security/egress_filter.py
- [[Check if an outbound connection is allowed. Args agent_id The agent making…]] - rationale - gateway/security/egress_filter.py
- [[Check if host is a private, loopback, link-local, or reserved IP. Covers RFC…]] - rationale - gateway/security/egress_filter.py
- [[Check if host looks like an IPv6 address.]] - rationale - gateway/security/egress_filter.py
- [[EgressAttempt]] - code - gateway/security/egress_filter.py
- [[Get effective policy for an agent.]] - rationale - gateway/security/egress_filter.py
- [[Get egress attempt log, optionally filtered by agent.]] - rationale - gateway/security/egress_filter.py
- [[Get summary statistics of egress attempts.]] - rationale - gateway/security/egress_filter.py
- [[Public entry — records the decision for the SOC heat-map (SCRUM-80), then…]] - rationale - gateway/security/egress_filter.py
- [[Return top destination domains by volume.]] - rationale - gateway/security/egress_filter.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/_check_impl
SORT file.name ASC
```

## Connections to other communities
- 15 edges to [[_COMMUNITY_EgressFilter]]
- 2 edges to [[_COMMUNITY_make_event]]
- 1 edge to [[_COMMUNITY__make_filter]]
- 1 edge to [[_COMMUNITY_EgressPolicy]]
- 1 edge to [[_COMMUNITY_test_module_stats.py]]

## Top bridge nodes
- [[EgressAttempt]] - degree 8, connects to 2 communities
- [[dot-check()]] - degree 6, connects to 2 communities
- [[dot-check_async()]] - degree 6, connects to 2 communities
- [[dot-_record()]] - degree 6, connects to 2 communities
- [[dot-get_policy()]] - degree 4, connects to 2 communities
