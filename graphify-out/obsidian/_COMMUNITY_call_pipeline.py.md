---
type: community
members: 62
---

# call_pipeline.py

**Members:** 62 nodes

## Members
- [[dot-__init__()_182]] - code - gateway/inbound_edge/call_pipeline.py
- [[dot-__init__()_183]] - code - gateway/inbound_edge/call_pipeline.py
- [[dot-__init__()_184]] - code - gateway/inbound_edge/call_pipeline.py
- [[dot-_alert()]] - code - gateway/inbound_edge/call_pipeline.py
- [[dot-_authenticate()]] - code - gateway/inbound_edge/call_pipeline.py
- [[dot-_check_limits()]] - code - gateway/inbound_edge/call_pipeline.py
- [[dot-_count_denial()]] - code - gateway/inbound_edge/call_pipeline.py
- [[dot-_p0()]] - code - gateway/inbound_edge/call_pipeline.py
- [[dot-_record()_2]] - code - gateway/inbound_edge/call_pipeline.py
- [[dot-_scrub()]] - code - gateway/inbound_edge/call_pipeline.py
- [[dot-_status()]] - code - gateway/inbound_edge/approvals.py
- [[dot-_strike()]] - code - gateway/inbound_edge/call_pipeline.py
- [[dot-_visible_tools()]] - code - gateway/inbound_edge/call_pipeline.py
- [[dot-call_tool()]] - code - gateway/inbound_edge/call_pipeline.py
- [[dot-enforcing()]] - code - gateway/inbound_edge/profiles.py
- [[dot-hit()]] - code - gateway/inbound_edge/call_pipeline.py
- [[dot-list_tools()]] - code - gateway/inbound_edge/call_pipeline.py
- [[dot-principal_id()]] - code - gateway/inbound_edge/edge_jwt.py
- [[dot-profiles()]] - code - gateway/inbound_edge/service.py
- [[dot-record_auth_denial()]] - code - gateway/inbound_edge/call_pipeline.py
- [[dot-redeem()]] - code - gateway/inbound_edge/approvals.py
- [[dot-run()_10]] - code - gateway/inbound_edge/call_pipeline.py
- [[dot-tool_access()]] - code - gateway/inbound_edge/profiles.py
- [[A vendor profile is invalid. The edge must not start.]] - rationale - gateway/inbound_edge/profiles.py
- [[Any_70]] - code
- [[ApprovalContext]] - code - gateway/inbound_edge/approvals.py
- [[ApprovalDenied]] - code - gateway/inbound_edge/approvals.py
- [[ApprovalPending]] - code - gateway/inbound_edge/approvals.py
- [[Audit an OAuth-layer refusal of an identified vendor…]] - rationale - gateway/inbound_edge/call_pipeline.py
- [[Authorise exactly one execution, or raise. Never returns on a bad ticket.]] - rationale - gateway/inbound_edge/approvals.py
- [[CallContext]] - code - gateway/inbound_edge/call_pipeline.py
- [[Draft202012Validator]] - code
- [[EdgeCallPipeline]] - code - gateway/inbound_edge/call_pipeline.py
- [[EdgePrincipal]] - code - gateway/inbound_edge/edge_jwt.py
- [[Exception_18]] - code
- [[Exception_19]] - code
- [[Facade_1]] - code - gateway/inbound_edge/call_pipeline.py
- [[Load and validate every ``.yaml````.yml`` profile in ``directory``. Raises…]] - rationale - gateway/inbound_edge/profiles.py
- [[Namespaced identity used by every downstream module. Never an owner ID.]] - rationale - gateway/inbound_edge/edge_jwt.py
- [[Path_57]] - code
- [[ProfileError]] - code - gateway/inbound_edge/profiles.py
- [[Protocol_1]] - code
- [[Sliding one-minute window counter keyed by principal or vendor.]] - rationale - gateway/inbound_edge/call_pipeline.py
- [[The MCP ``Tool`` view of a descriptor (internal fields stripped).]] - rationale - gateway/inbound_edge/descriptors.py
- [[The owner has not decided yet. Not an error for the caller — try again later.]] - rationale - gateway/inbound_edge/approvals.py
- [[The ticket cannot authorise this call. ``str(exc)`` is safe to return.]] - rationale - gateway/inbound_edge/approvals.py
- [[The validated vendor profiles the pipeline enforces (read by the Command…]] - rationale - gateway/inbound_edge/service.py
- [[ValueError_2]] - code
- [[VendorProfile]] - code - gateway/inbound_edge/profiles.py
- [[_Denied]] - code - gateway/inbound_edge/call_pipeline.py
- [[_Window]] - code - gateway/inbound_edge/call_pipeline.py
- [[_parse()]] - code - gateway/inbound_edge/profiles.py
- [[_rank()]] - code - gateway/inbound_edge/call_pipeline.py
- [[_result()]] - code - gateway/inbound_edge/call_pipeline.py
- [[_schema_validator()]] - code - gateway/inbound_edge/profiles.py
- [[_string_leaves()]] - code - gateway/inbound_edge/call_pipeline.py
- [[_write_budget()]] - code - gateway/inbound_edge/call_pipeline.py
- [[``read````write`` when the vendor may call ``tool``, else ``None``.]] - rationale - gateway/inbound_edge/profiles.py
- [[call_pipeline.py]] - code - gateway/inbound_edge/call_pipeline.py
- [[load_profiles()]] - code - gateway/inbound_edge/profiles.py
- [[mcp_tool()]] - code - gateway/inbound_edge/descriptors.py
- [[profiles.py]] - code - gateway/inbound_edge/profiles.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/call_pipelinepy
SORT file.name ASC
```

## Connections to other communities
- 41 edges to [[_COMMUNITY_test_edge_e2e_sdk.py]]
- 9 edges to [[_COMMUNITY__ctx]]
- 5 edges to [[_COMMUNITY_test_edge_pipeline.py]]
- 5 edges to [[_COMMUNITY_descriptors.py]]
- 4 edges to [[_COMMUNITY_ProgressiveLockdown]]
- 4 edges to [[_COMMUNITY_ingest_apimain.py]]
- 3 edges to [[_COMMUNITY_EdgeOAuthService]]
- 3 edges to [[_COMMUNITY_test_soc_edge.py]]
- 3 edges to [[_COMMUNITY_socrouter.py]]
- 3 edges to [[_COMMUNITY_normalize_input]]
- 2 edges to [[_COMMUNITY_test_edge_service_routes.py]]
- 1 edge to [[_COMMUNITY_PIIConfig]]
- 1 edge to [[_COMMUNITY_EdgeStore]]
- 1 edge to [[_COMMUNITY__linked]]
- 1 edge to [[_COMMUNITY__write]]
- 1 edge to [[_COMMUNITY_lifespan.py]]

## Top bridge nodes
- [[call_pipeline.py]] - degree 37, connects to 9 communities
- [[profiles.py]] - degree 16, connects to 7 communities
- [[VendorProfile]] - degree 24, connects to 5 communities
- [[EdgeCallPipeline]] - degree 28, connects to 4 communities
- [[load_profiles()]] - degree 11, connects to 3 communities
