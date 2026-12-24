---
source_file: "gateway/ingest_api/router.py"
type: "code"
community: "AgentTarget"
location: "L40"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/AgentTarget
---

# ForwardError

## Connections
- [[dot-forward_to_agent()]] - `calls` [EXTRACTED]
- [[dot-forward_to_agent_stream()]] - `calls` [EXTRACTED]
- [[Exception_15]] - `inherits` [EXTRACTED]
- [[Raised when forwarding to agent fails]] - `rationale_for` [EXTRACTED]
- [[_raise_forward_error()]] - `calls` [EXTRACTED]
- [[forward.py]] - `imports` [EXTRACTED]
- [[forward_content()]] - `uses` [INFERRED]
- [[forward_content_stream()]] - `uses` [INFERRED]
- [[ingest_apirouter.py]] - `contains` [EXTRACTED]
- [[test_forward_stream.py]] - `imports` [EXTRACTED]
- [[test_forward_stream_forward_error_still_emits_done_event()]] - `calls` [EXTRACTED]
- [[test_forward_to_agent_http_error()]] - `uses` [INFERRED]
- [[test_forward_to_agent_offline()]] - `uses` [INFERRED]
- [[test_forward_to_agent_timeout()]] - `uses` [INFERRED]
- [[test_forward_to_agent_unexpected_error()]] - `uses` [INFERRED]
- [[test_forward_undelivered_returns_502_and_still_records_ledger()]] - `calls` [EXTRACTED]
- [[test_openai_empty_choices_raises_forward_error()]] - `uses` [INFERRED]
- [[test_openai_malformed_response_raises_forward_error()]] - `uses` [INFERRED]
- [[test_router.py]] - `imports` [EXTRACTED]
- [[test_router_openai_translation.py]] - `imports` [EXTRACTED]
- [[test_router_streaming.py]] - `imports` [EXTRACTED]
- [[test_stream_raises_forward_error_on_connect_failure()]] - `uses` [INFERRED]
- [[test_stream_raises_forward_error_on_http_status_error()]] - `uses` [INFERRED]
- [[test_stream_raises_forward_error_on_malformed_json()]] - `uses` [INFERRED]
- [[test_stream_rejects_non_openai_compat_target()]] - `uses` [INFERRED]

#graphify/code #graphify/EXTRACTED #community/AgentTarget
