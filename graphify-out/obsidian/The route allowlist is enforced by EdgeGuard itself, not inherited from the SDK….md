---
source_file: "gateway/tests/test_edge_fuzz.py"
type: "rationale"
community: "test_edge_service_routes.py"
location: "L241"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/test_edge_service_routespy
---

# The route allowlist is enforced by EdgeGuard itself, not inherited from the SDK…

## Connections
- [[test_edge_guard_allowlist_holds_even_if_inner_app_serves_everything()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/test_edge_service_routespy
