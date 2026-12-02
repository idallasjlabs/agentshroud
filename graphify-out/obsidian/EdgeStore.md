---
source_file: "gateway/inbound_edge/store.py"
type: "code"
community: "Community 3"
location: "L112"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/Community_3
---

# EdgeStore

## Connections
- [[.__init__()_148]] - `references` [EXTRACTED]
- [[.__init__()_150]] - `references` [EXTRACTED]
- [[.__init__()_151]] - `references` [EXTRACTED]
- [[.__init__()_152]] - `method` [EXTRACTED]
- [[._one()]] - `method` [EXTRACTED]
- [[.add_client()]] - `method` [EXTRACTED]
- [[.add_ticket()]] - `method` [EXTRACTED]
- [[.approval_for_ticket()]] - `method` [EXTRACTED]
- [[.close()_12]] - `method` [EXTRACTED]
- [[.consume_approval()]] - `method` [EXTRACTED]
- [[.consume_enrollment()]] - `method` [EXTRACTED]
- [[.db()]] - `method` [EXTRACTED]
- [[.enrollment_window_vendor()]] - `method` [EXTRACTED]
- [[.get_client()_2]] - `method` [EXTRACTED]
- [[.has_jti()]] - `method` [EXTRACTED]
- [[.init()]] - `method` [EXTRACTED]
- [[.jti_issued()]] - `method` [EXTRACTED]
- [[.kill()_1]] - `method` [EXTRACTED]
- [[.killed_reason()]] - `method` [EXTRACTED]
- [[.list_clients()]] - `method` [EXTRACTED]
- [[.list_kills()]] - `method` [EXTRACTED]
- [[.open_approval_for()]] - `method` [EXTRACTED]
- [[.open_enrollment()]] - `method` [EXTRACTED]
- [[.peek_code()]] - `method` [EXTRACTED]
- [[.peek_pending()]] - `method` [EXTRACTED]
- [[.peek_refresh()]] - `method` [EXTRACTED]
- [[.put_approval()]] - `method` [EXTRACTED]
- [[.put_code()]] - `method` [EXTRACTED]
- [[.put_pending()]] - `method` [EXTRACTED]
- [[.put_refresh()]] - `method` [EXTRACTED]
- [[.record_jti()]] - `method` [EXTRACTED]
- [[.revoke_refresh_family()]] - `method` [EXTRACTED]
- [[.rotate_refresh()]] - `method` [EXTRACTED]
- [[.take_code()]] - `method` [EXTRACTED]
- [[.take_pending()]] - `method` [EXTRACTED]
- [[.unkill()]] - `method` [EXTRACTED]
- [[Async SQLite store. One instance per gateway process.]] - `rationale_for` [EXTRACTED]
- [[EdgeApprovals]] - `uses` [INFERRED]
- [[EdgeDeps]] - `uses` [INFERRED]
- [[EdgeOAuthService]] - `uses` [INFERRED]
- [[EdgeService]] - `uses` [INFERRED]
- [[TokenService]] - `uses` [INFERRED]
- [[approvals.py]] - `imports` [EXTRACTED]
- [[build_edge_service()]] - `calls` [EXTRACTED]
- [[call_pipeline.py]] - `imports` [EXTRACTED]
- [[edge()]] - `uses` [INFERRED]
- [[edge()_1]] - `uses` [INFERRED]
- [[edge_jwt.py]] - `imports` [EXTRACTED]
- [[env()]] - `uses` [INFERRED]
- [[inbound_edgestore.py]] - `contains` [EXTRACTED]
- [[oauth_service.py]] - `imports` [EXTRACTED]
- [[service.py]] - `imports` [EXTRACTED]
- [[stack()]] - `uses` [INFERRED]
- [[store()_2]] - `uses` [INFERRED]
- [[store_canaries()]] - `uses` [INFERRED]
- [[svc()_1]] - `uses` [INFERRED]
- [[test_edge_approvals.py]] - `imports` [EXTRACTED]
- [[test_edge_e2e_sdk.py]] - `imports` [EXTRACTED]
- [[test_edge_jwt.py]] - `imports` [EXTRACTED]
- [[test_edge_oauth.py]] - `imports` [EXTRACTED]
- [[test_edge_pipeline.py]] - `imports` [EXTRACTED]
- [[test_soc_edge.py]] - `imports` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/Community_3