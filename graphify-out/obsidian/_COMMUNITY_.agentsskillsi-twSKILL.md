---
type: community
members: 13
---

# .agents/skills/i-tw/SKILL.md

**Members:** 13 nodes

## Members
- [[ApprovalDecision_1]] - code - gateway/ingest_api/routes/approval.py
- [[ApprovalRequest_4]] - code - gateway/ingest_api/routes/approval.py
- [[Approve or reject a pending action      Authentication required.]] - rationale - gateway/ingest_api/routes/approval.py
- [[Auth dependency that uses the app state config.]] - rationale - gateway/ingest_api/routes/approval.py
- [[AuthRequired_1]] - code - gateway/ingest_api/routes/approval.py
- [[List all pending approval requests      Authentication required.]] - rationale - gateway/ingest_api/routes/approval.py
- [[Request_3]] - code - gateway/ingest_api/routes/approval.py
- [[Submit an action for human approval      Called by agents when attempting sensit]] - rationale - gateway/ingest_api/routes/approval.py
- [[approval.py]] - code - gateway/ingest_api/routes/approval.py
- [[auth_dep()_1]] - code - gateway/ingest_api/routes/approval.py
- [[decide_approval()]] - code - gateway/ingest_api/routes/approval.py
- [[list_pending_approvals()]] - code - gateway/ingest_api/routes/approval.py
- [[submit_approval_request()]] - code - gateway/ingest_api/routes/approval.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/agents/skills/i-tw/SKILLmd
SORT file.name ASC
```

## Connections to other communities
- 2 edges to [[_COMMUNITY_AWS Cloud Management & FinOps Agent]]
- 2 edges to [[_COMMUNITY_TrustManager]]
- 2 edges to [[_COMMUNITY_AgentTarget]]
- 1 edge to [[_COMMUNITY_gen.py]]
- 1 edge to [[_COMMUNITY_check_command()]]
- 1 edge to [[_COMMUNITY_Production Safety Checklist (SKILL)]]

## Top bridge nodes
- [[approval.py]] - degree 8, connects to 4 communities
- [[decide_approval()]] - degree 7, connects to 2 communities
- [[auth_dep()_1]] - degree 5, connects to 2 communities
- [[submit_approval_request()]] - degree 6, connects to 1 community