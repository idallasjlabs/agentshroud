---
source_file: "gateway/inbound_edge/edge_app.py"
type: "code"
community: "AgentShroud™ CVE Mitigation Matrix"
location: "L420"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/AgentShroud_CVE_Mitigation_Matrix
---

# EdgeGuard

## Connections
- [[.__call__()]] - `method` [EXTRACTED]
- [[.__init__()_13]] - `method` [EXTRACTED]
- [[._send_plain()]] - `method` [EXTRACTED]
- [[ASGI guard in front of the SDK route allowlist, size cap, no JSON-RPC batches.]] - `rationale_for` [EXTRACTED]
- [[Raises]] - `uses` [INFERRED]
- [[TokenRejected]] - `uses` [INFERRED]
- [[create_app()]] - `calls` [EXTRACTED]
- [[edge_app.py]] - `contains` [EXTRACTED]
- [[test_edge_guard_allowlist_holds_even_if_inner_app_serves_everything()]] - `calls` [EXTRACTED]
- [[test_edge_guard_never_500s_or_passes_batches()]] - `calls` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/AgentShroud_CVE_Mitigation_Matrix