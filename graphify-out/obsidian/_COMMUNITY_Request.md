---
type: community
members: 25
---

# Request

**Members:** 25 nodes

## Members
- [[Alias for Hermes Anthropic SDK's apiv1 preflight path. Some Anthropic SDK…]] - rationale - gateway/ingest_api/main.py
- [[Alias for hermes v0.16.0+'s OpenAI client. Hermes upgraded to v0.16.0 on…]] - rationale - gateway/ingest_api/main.py
- [[Get permissions summary for the current user.]] - rationale - gateway/ingest_api/main.py
- [[List all users and their roles (admin+ only).]] - rationale - gateway/ingest_api/main.py
- [[Proxy Anthropic API calls through security pipeline.]] - rationale - gateway/ingest_api/main.py
- [[Proxy Google Gemini API calls through security pipeline.]] - rationale - gateway/ingest_api/main.py
- [[Proxy bot Slack Web API calls through SecurityPipeline. Restricted to the…]] - rationale - gateway/ingest_api/main.py
- [[Proxy native Ollama API calls through security pipeline.]] - rationale - gateway/ingest_api/main.py
- [[Receive structured security alerts from gateway-internal scripts. Called by…]] - rationale - gateway/ingest_api/main.py
- [[Redirect bare hermes-dashboard to hermes-dashboard so assets resolve.]] - rationale - gateway/ingest_api/main.py
- [[Request_4]] - code
- [[Set a user's role (owner only).]] - rationale - gateway/ingest_api/main.py
- [[api_route_1]] - code
- [[get_my_permissions()]] - code - gateway/ingest_api/main.py
- [[google_api_proxy()]] - code - gateway/ingest_api/main.py
- [[hermes_dashboard_root()]] - code - gateway/ingest_api/main.py
- [[list_users_and_roles()]] - code - gateway/ingest_api/main.py
- [[llm_api_proxy()]] - code - gateway/ingest_api/main.py
- [[llm_api_v1_prefix_alias()]] - code - gateway/ingest_api/main.py
- [[llm_openai_chat_alias()]] - code - gateway/ingest_api/main.py
- [[ollama_api_proxy()]] - code - gateway/ingest_api/main.py
- [[put_1]] - code
- [[receive_security_alert()]] - code - gateway/ingest_api/main.py
- [[set_user_role()]] - code - gateway/ingest_api/main.py
- [[slack_api_proxy()]] - code - gateway/ingest_api/main.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Request
SORT file.name ASC
```

## Connections to other communities
- 11 edges to [[_COMMUNITY_ingest_apimain.py]]
- 10 edges to [[_COMMUNITY_AuthRequired]]
- 5 edges to [[_COMMUNITY_test_main_simple.py]]
- 2 edges to [[_COMMUNITY_TestHermesDashboardPathTraversal]]
- 2 edges to [[_COMMUNITY_app]]
- 2 edges to [[_COMMUNITY_LLMProxy.proxy_messages (non-streaming)]]
- 2 edges to [[_COMMUNITY_telegram_api_proxy]]
- 1 edge to [[_COMMUNITY_RBACConfig]]
- 1 edge to [[_COMMUNITY_make_event]]
- 1 edge to [[_COMMUNITY_AlertTelegramRelay]]
- 1 edge to [[_COMMUNITY_hermes_dashboard_ws_proxy]]

## Top bridge nodes
- [[receive_security_alert()]] - degree 8, connects to 6 communities
- [[Request_4]] - degree 22, connects to 5 communities
- [[set_user_role()]] - degree 6, connects to 3 communities
- [[api_route_1]] - degree 9, connects to 2 communities
- [[get_my_permissions()]] - degree 5, connects to 2 communities
