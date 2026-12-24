---
source_file: "gateway/proxy/llm_proxy.py"
type: "code"
community: ".proxy_messages"
location: "L807"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/proxy_messages
---

# ._failover_request()

## Connections
- [[dot-_forward_request()]] - `calls` [EXTRACTED]
- [[dot-_get_local_model()]] - `calls` [EXTRACTED]
- [[dot-_local_backend_headers()]] - `calls` [EXTRACTED]
- [[dot-_local_failover_base()]] - `calls` [EXTRACTED]
- [[dot-_normalize_local_model()]] - `calls` [EXTRACTED]
- [[dot-proxy_messages()]] - `calls` [EXTRACTED]
- [[Attempt a cloud→local failover dispatch. Returns (status, headers, body) from…]] - `rationale_for` [EXTRACTED]
- [[LLMProxy]] - `method` [EXTRACTED]
- [[anthropic_to_openai_request()]] - `calls` [EXTRACTED]
- [[gemini_failover_unsupported_reason()]] - `calls` [EXTRACTED]
- [[gemini_to_openai_request()]] - `calls` [EXTRACTED]
- [[openai_to_anthropic_response()]] - `calls` [EXTRACTED]
- [[openai_to_gemini_response()]] - `calls` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/proxy_messages
