---
type: community
members: 23
---

# trivy_report.py

**Members:** 23 nodes

## Members
- [[Any_20]] - code - gateway/ingest_api/version_routes.py
- [[Downgrade to a previous version. Requires approval_id unless dry_run.]] - rationale - gateway/ingest_api/version_routes.py
- [[Get the currently installed OpenClaw version.]] - rationale - gateway/ingest_api/version_routes.py
- [[Get version change history.]] - rationale - gateway/ingest_api/version_routes.py
- [[List available OpenClaw versions (from git tags or known versions).]] - rationale - gateway/tools/agentshroud_manager.py
- [[List available OpenClaw versions.]] - rationale - gateway/ingest_api/version_routes.py
- [[Perform security review for a target version (no approval needed).]] - rationale - gateway/ingest_api/version_routes.py
- [[Request for rollback operation.]] - rationale - gateway/ingest_api/version_routes.py
- [[Request for version change operations.]] - rationale - gateway/ingest_api/version_routes.py
- [[Rollback to the previous version. Requires approval_id.]] - rationale - gateway/ingest_api/version_routes.py
- [[RollbackRequest]] - code - gateway/ingest_api/version_routes.py
- [[Upgrade to a target version. Requires approval_id unless dry_run.]] - rationale - gateway/ingest_api/version_routes.py
- [[VersionRequest]] - code - gateway/ingest_api/version_routes.py
- [[agentshroud_manager.py]] - code - gateway/tools/agentshroud_manager.py
- [[downgrade_version()]] - code - gateway/ingest_api/version_routes.py
- [[get_available_versions()]] - code - gateway/ingest_api/version_routes.py
- [[get_current_version()]] - code - gateway/ingest_api/version_routes.py
- [[get_version_history()]] - code - gateway/ingest_api/version_routes.py
- [[list_available_versions()]] - code - gateway/tools/agentshroud_manager.py
- [[review_version()]] - code - gateway/ingest_api/version_routes.py
- [[rollback_version()]] - code - gateway/ingest_api/version_routes.py
- [[upgrade_version()]] - code - gateway/ingest_api/version_routes.py
- [[version_routes.py]] - code - gateway/ingest_api/version_routes.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/trivy_reportpy
SORT file.name ASC
```

## Connections to other communities
- 4 edges to [[_COMMUNITY_Skill UI Expert (UI)]]
- 3 edges to [[_COMMUNITY_graphify reference extra exports and benchmark]]
- 3 edges to [[_COMMUNITY_TrustManager]]
- 2 edges to [[_COMMUNITY_GSDE&G Skills Reference Guide]]
- 2 edges to [[_COMMUNITY_Restart Procedure]]
- 2 edges to [[_COMMUNITY_TestSecurityFeatures]]
- 2 edges to [[_COMMUNITY_A2AGovernanceProxy]]
- 2 edges to [[_COMMUNITY_Path]]
- 1 edge to [[_COMMUNITY__process_inbound()]]

## Top bridge nodes
- [[agentshroud_manager.py]] - degree 10, connects to 6 communities
- [[upgrade_version()]] - degree 6, connects to 2 communities
- [[downgrade_version()]] - degree 6, connects to 2 communities
- [[rollback_version()]] - degree 6, connects to 2 communities
- [[get_version_history()]] - degree 5, connects to 2 communities