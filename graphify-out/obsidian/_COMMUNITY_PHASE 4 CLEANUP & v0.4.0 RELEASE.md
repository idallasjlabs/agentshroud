---
type: community
members: 18
---

# PHASE 4: CLEANUP & v0.4.0 RELEASE

**Members:** 18 nodes

## Members
- [[._apply_filters()]] - code - gateway/proxy/llm_proxy.py
- [[._filter_outbound()]] - code - gateway/proxy/llm_proxy.py
- [[._filter_outbound_streaming()]] - code - gateway/proxy/llm_proxy.py
- [[._filter_streaming_event()]] - code - gateway/proxy/llm_proxy.py
- [[.proxy_image_generation()]] - code - gateway/proxy/llm_proxy.py
- [[Any_24]] - code - gateway/proxy/llm_proxy.py
- [[Apply XML and credential filters to text.]] - rationale - gateway/proxy/llm_proxy.py
- [[Apply outbound text filters to known streaming response formats.          Also e]] - rationale - gateway/proxy/llm_proxy.py
- [[Filter buffered SSE-like streaming responses for XMLcredential leaks and ToolAC]] - rationale - gateway/proxy/llm_proxy.py
- [[Filter outbound LLM response for credential leaks and XML.]] - rationale - gateway/proxy/llm_proxy.py
- [[Forward POST v1imagesgenerations to the local FLUX server.          Returns `]] - rationale - gateway/proxy/llm_proxy.py
- [[Map an OpenAI ``size`` to one FLUX accepts (multiples of 64, max side 1024).]] - rationale - gateway/proxy/llm_proxy.py
- [[Rewrite an OpenAI image request for FLUX; raise ValueError when unusable.      F]] - rationale - gateway/proxy/llm_proxy.py
- [[_openai_error()]] - code - gateway/proxy/llm_proxy.py
- [[_retry_after_seconds()]] - code - gateway/proxy/llm_proxy.py
- [[build_flux_request()]] - code - gateway/proxy/llm_proxy.py
- [[clamp_flux_size()]] - code - gateway/proxy/llm_proxy.py
- [[llm_proxy.py]] - code - gateway/proxy/llm_proxy.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/PHASE_4_CLEANUP__v040_RELEASE
SORT file.name ASC
```

## Connections to other communities
- 6 edges to [[_COMMUNITY_WebProxyConfig]]
- 3 edges to [[_COMMUNITY_OutboundInfoFilter]]
- 1 edge to [[_COMMUNITY_Gateway ManagementControl-Plane API (v1.3.0)]]

## Top bridge nodes
- [[llm_proxy.py]] - degree 6, connects to 2 communities
- [[._filter_outbound()]] - degree 4, connects to 2 communities
- [[._filter_outbound_streaming()]] - degree 4, connects to 2 communities
- [[.proxy_image_generation()]] - degree 6, connects to 1 community
- [[._filter_streaming_event()]] - degree 5, connects to 1 community