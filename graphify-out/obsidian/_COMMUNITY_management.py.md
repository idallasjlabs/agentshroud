---
type: community
members: 47
---

# management.py

**Members:** 47 nodes

## Members
- [[AgentShroud Management Dashboard routes. All manage routes require…]] - rationale - gateway/web/management.py
- [[BaseModel_6]] - code
- [[EgressAllowlistResponse]] - code - gateway/web/management.py
- [[EgressAllowlistUpdate]] - code - gateway/web/management.py
- [[Falco runtime security alerts viewer.]] - rationale - gateway/web/management.py
- [[Field Validators]] - document - docs/vault/05 - Dependencies/pydantic.md
- [[Get current egress allowlist configuration.]] - rationale - gateway/web/management.py
- [[Get overall credential health score and status summary.]] - rationale - gateway/web/management.py
- [[Get status of all managed credentials including age and rotation schedule.]] - rationale - gateway/web/management.py
- [[Key Configuration Models]] - document - docs/vault/05 - Dependencies/pydantic.md
- [[Purpose_85]] - document - docs/vault/05 - Dependencies/pydantic.md
- [[Pydantic_1]] - document - docs/vault/05 - Dependencies/pydantic.md
- [[Related Notes_57]] - document - docs/vault/05 - Dependencies/pydantic.md
- [[Request model for updating egress allowlist.]] - rationale - gateway/web/management.py
- [[Response model for egress allowlist.]] - rationale - gateway/web/management.py
- [[Security tools overview — links to all tool-specific dashboards.]] - rationale - gateway/web/management.py
- [[Serve the SSH hosts page.]] - rationale - gateway/web/management.py
- [[Serve the approval queue page.]] - rationale - gateway/web/management.py
- [[Serve the audit log page.]] - rationale - gateway/web/management.py
- [[Serve the collaborators page (dynamic — fetches live activity data).]] - rationale - gateway/web/management.py
- [[Serve the emergency kill switch page.]] - rationale - gateway/web/management.py
- [[Serve the main dashboard page.]] - rationale - gateway/web/management.py
- [[Serve the main management dashboard.]] - rationale - gateway/web/management.py
- [[Serve the security modules page (dynamic — fetches live data).]] - rationale - gateway/web/management.py
- [[Trigger manual rotation for a specific credential (owner only).]] - rationale - gateway/web/management.py
- [[Wazuh HIDS alerts and FIM events viewer.]] - rationale - gateway/web/management.py
- [[Where Used_3]] - document - docs/vault/05 - Dependencies/pydantic.md
- [[approvals()]] - code - gateway/web/management.py
- [[audit()_1]] - code - gateway/web/management.py
- [[collaborators()]] - code - gateway/web/management.py
- [[credentials_health()]] - code - gateway/web/management.py
- [[credentials_status()]] - code - gateway/web/management.py
- [[dashboard()]] - code - gateway/web/management.py
- [[dashboard_main()]] - code - gateway/web/management.py
- [[falco_dashboard()]] - code - gateway/web/management.py
- [[get_6]] - code
- [[get_egress_allowlist()]] - code - gateway/web/management.py
- [[killswitch()]] - code - gateway/web/management.py
- [[management.py]] - code - gateway/web/management.py
- [[modules()]] - code - gateway/web/management.py
- [[post_4]] - code
- [[pydantic]] - document - docs/vault/05 - Dependencies/pydantic.md
- [[rotate_credential()]] - code - gateway/web/management.py
- [[security_overview()]] - code - gateway/web/management.py
- [[ssh()]] - code - gateway/web/management.py
- [[v2 vs v1]] - document - docs/vault/05 - Dependencies/pydantic.md
- [[wazuh_dashboard()]] - code - gateway/web/management.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/managementpy
SORT file.name ASC
```

## Connections to other communities
- 7 edges to [[_COMMUNITY_EgressFilter]]
- 4 edges to [[_COMMUNITY_KeyRotationConfig]]
- 4 edges to [[_COMMUNITY_middleware.py]]
- 3 edges to [[_COMMUNITY_ingest_apimain.py]]
- 2 edges to [[_COMMUNITY_ingest_apiconfig.py]]
- 2 edges to [[_COMMUNITY_api.py]]
- 2 edges to [[_COMMUNITY_IntelReportStore]]
- 1 edge to [[_COMMUNITY__engine]]
- 1 edge to [[_COMMUNITY_socrouter.py]]
- 1 edge to [[_COMMUNITY_TeamsConfig]]
- 1 edge to [[_COMMUNITY_installer.py]]
- 1 edge to [[_COMMUNITY_chatbotmain.py]]
- 1 edge to [[_COMMUNITY_ingest_apimodels.py]]
- 1 edge to [[_COMMUNITY_ForwardRequest]]
- 1 edge to [[_COMMUNITY_SSHProxy]]
- 1 edge to [[_COMMUNITY_version_routes.py]]
- 1 edge to [[_COMMUNITY_socmodels.py]]

## Top bridge nodes
- [[pydantic]] - degree 17, connects to 13 communities
- [[management.py]] - degree 30, connects to 6 communities
- [[credentials_health()]] - degree 5, connects to 2 communities
- [[credentials_status()]] - degree 5, connects to 2 communities
- [[rotate_credential()]] - degree 5, connects to 2 communities
