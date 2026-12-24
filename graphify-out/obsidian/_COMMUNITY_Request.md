---
type: community
members: 37
---

# Request

**Members:** 37 nodes

## Members
- [[Add security headers to all responses (defense-in-depth). Also catches Python…]] - rationale - gateway/ingest_api/main.py
- [[Alias for Hermes Anthropic SDK's apiv1 preflight path. Some Anthropic SDK…]] - rationale - gateway/ingest_api/main.py
- [[Alias for hermes v0.16.0+'s OpenAI client. Hermes upgraded to v0.16.0 on…]] - rationale - gateway/ingest_api/main.py
- [[CORS middleware that uses config from app_state]] - rationale - gateway/ingest_api/main.py
- [[Log all incoming requests Never logs request bodies (may contain PII).]] - rationale - gateway/ingest_api/main.py
- [[Proxy Anthropic API calls through security pipeline.]] - rationale - gateway/ingest_api/main.py
- [[Proxy Google Gemini API calls through security pipeline.]] - rationale - gateway/ingest_api/main.py
- [[Proxy bot Slack Web API calls through SecurityPipeline. Restricted to the…]] - rationale - gateway/ingest_api/main.py
- [[Proxy native Ollama API calls through security pipeline.]] - rationale - gateway/ingest_api/main.py
- [[Receive structured security alerts from gateway-internal scripts. Called by…]] - rationale - gateway/ingest_api/main.py
- [[Redirect bare hermes-dashboard to hermes-dashboard so assets resolve.]] - rationale - gateway/ingest_api/main.py
- [[Reject request bodies larger than 1MB before parsing. Checks Content-Length…]] - rationale - gateway/ingest_api/main.py
- [[Request_5]] - code
- [[Reverse-proxy the Hermes Agent dashboard through the gateway.]] - rationale - gateway/ingest_api/main.py
- [[Set a user's role (owner only).]] - rationale - gateway/ingest_api/main.py
- [[Store a report in the gateway-managed multi-bot report store. Body {bot…]] - rationale - gateway/ingest_api/main.py
- [[True when httpx decoded every listed coding, so the body we hold is plain.…]] - rationale - gateway/proxy/canvas_proxy.py
- [[_body_stream()]] - code - gateway/ingest_api/main.py
- [[api_route_1]] - code
- [[body_was_decoded()]] - code - gateway/proxy/canvas_proxy.py
- [[cors_middleware()]] - code - gateway/ingest_api/main.py
- [[create_report()]] - code - gateway/ingest_api/main.py
- [[google_api_proxy()]] - code - gateway/ingest_api/main.py
- [[hermes_dashboard_proxy()]] - code - gateway/ingest_api/main.py
- [[hermes_dashboard_root()]] - code - gateway/ingest_api/main.py
- [[limit_request_body()]] - code - gateway/ingest_api/main.py
- [[llm_api_proxy()]] - code - gateway/ingest_api/main.py
- [[llm_api_v1_prefix_alias()]] - code - gateway/ingest_api/main.py
- [[llm_openai_chat_alias()]] - code - gateway/ingest_api/main.py
- [[log_requests()]] - code - gateway/ingest_api/main.py
- [[middleware]] - code
- [[ollama_api_proxy()]] - code - gateway/ingest_api/main.py
- [[put_1]] - code
- [[receive_security_alert()]] - code - gateway/ingest_api/main.py
- [[security_headers_middleware()]] - code - gateway/ingest_api/main.py
- [[set_user_role()]] - code - gateway/ingest_api/main.py
- [[slack_api_proxy()]] - code - gateway/ingest_api/main.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Request
SORT file.name ASC
```

## Connections to other communities
- 23 edges to [[_COMMUNITY_ingest_apimain.py]]
- 11 edges to [[_COMMUNITY_test_main_simple.py]]
- 5 edges to [[_COMMUNITY_test_main_endpoints.py]]
- 2 edges to [[_COMMUNITY_canvas_proxy.py]]
- 2 edges to [[_COMMUNITY_mcp_proxy_endpoint]]
- 2 edges to [[_COMMUNITY_telegram_api_proxy]]
- 1 edge to [[_COMMUNITY_Role]]
- 1 edge to [[_COMMUNITY_make_event]]
- 1 edge to [[_COMMUNITY_AlertTelegramRelay]]
- 1 edge to [[_COMMUNITY_app]]

## Top bridge nodes
- [[Request_5]] - degree 22, connects to 5 communities
- [[receive_security_alert()]] - degree 8, connects to 4 communities
- [[limit_request_body()]] - degree 9, connects to 2 communities
- [[hermes_dashboard_proxy()]] - degree 8, connects to 2 communities
- [[security_headers_middleware()]] - degree 8, connects to 2 communities
