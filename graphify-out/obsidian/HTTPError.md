---
source_file: "scripts/sync-cve-registry.py"
type: "code"
community: "AgentShroud (system, C4 context)"
location: "L384"
tags:
  - graphify/code
  - graphify/INFERRED
  - community/AgentShroud_system_C4_context
---

# HTTPError

## Connections
- [[.test_http_error_with_json_body_returns_parsed_payload()]] - `calls` [INFERRED]
- [[.test_http_error_with_non_json_body_returns_error_dict()]] - `calls` [INFERRED]
- [[_rate_limit_wait()]] - `references` [EXTRACTED]
- [[_real_err()]] - `calls` [INFERRED]
- [[_stale_callback_err()]] - `calls` [INFERRED]
- [[_stale_edit_err()]] - `calls` [INFERRED]

#graphify/code #graphify/INFERRED #community/AgentShroud_system_C4_context