---
type: community
members: 17
---

# Production Safety Checklist (SKILL)

**Members:** 17 nodes

## Members
- [[.__init__()_30]] - code - gateway/ingest_api/router.py
- [[._build_forward_payload()]] - code - gateway/ingest_api/router.py
- [[.forward_to_agent()]] - code - gateway/ingest_api/router.py
- [[.forward_to_agent_stream()]] - code - gateway/ingest_api/router.py
- [[.health_check()]] - code - gateway/ingest_api/router.py
- [[.list_targets()]] - code - gateway/ingest_api/router.py
- [[.register_bots()]] - code - gateway/ingest_api/router.py
- [[AgentTarget_1]] - code - gateway/ingest_api/router.py
- [[Any_19]] - code - gateway/ingest_api/router.py
- [[Build the outbound payload for `target`, shared by the blocking and         stre]] - rationale - gateway/ingest_api/router.py
- [[Check health of one or all agent targets          Args             target Spec]] - rationale - gateway/ingest_api/router.py
- [[Forward sanitized content to agent via HTTP POST          Args             targ]] - rationale - gateway/ingest_api/router.py
- [[Initialize router          Args             config Router configuration]] - rationale - gateway/ingest_api/router.py
- [[Populate routing targets from the bots registry.          Iterates all BotConfig]] - rationale - gateway/ingest_api/router.py
- [[Return all configured agent targets          Returns             List of AgentT]] - rationale - gateway/ingest_api/router.py
- [[RouterConfig_1]] - code - gateway/ingest_api/router.py
- [[Stream sanitized content to an OpenAI-compatible agent, yielding text         de]] - rationale - gateway/ingest_api/router.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Production_Safety_Checklist_SKILL
SORT file.name ASC
```

## Connections to other communities
- 10 edges to [[_COMMUNITY_KillSwitchMonitor]]
- 4 edges to [[_COMMUNITY_TestNormalizeForSpeech]]
- 3 edges to [[_COMMUNITY_TestEgressTelegramNotify]]
- 2 edges to [[_COMMUNITY__make_proxy()]]

## Top bridge nodes
- [[AgentTarget_1]] - degree 11, connects to 3 communities
- [[Any_19]] - degree 7, connects to 3 communities
- [[RouterConfig_1]] - degree 4, connects to 3 communities
- [[.forward_to_agent()]] - degree 6, connects to 2 communities
- [[.forward_to_agent_stream()]] - degree 6, connects to 2 communities