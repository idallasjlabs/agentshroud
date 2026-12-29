---
type: community
members: 10
---

# 02-infrastructure.md

**Members:** 10 nodes

## Members
- [[.test_hash_changes_when_content_changes()]] - code - gateway/tests/test_skills_manifest_sync.py
- [[.test_hash_is_sha256_of_content()]] - code - gateway/tests/test_skills_manifest_sync.py
- [[.test_planned_action_is_immutable()]] - code - gateway/tests/test_skills_manifest_sync.py
- [[.test_serialise_roundtrip()]] - code - gateway/tests/test_skills_manifest_sync.py
- [[One unit of work in a deploy plan (canonical entry - per-bot path).      ``acti]] - rationale - gateway/skills/manifest.py
- [[PlannedAction]] - code - gateway/skills/manifest.py
- [[TestDeployDryRun]] - code - gateway/tests/test_skills_manifest_sync.py
- [[TestManifestEntry]] - code - gateway/tests/test_skills_manifest_sync.py
- [[_sha256()_1]] - code - gateway/tests/test_skills_manifest_sync.py
- [[test_skills_manifest_sync.py]] - code - gateway/tests/test_skills_manifest_sync.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/02-infrastructuremd
SORT file.name ASC
```

## Connections to other communities
- 15 edges to [[_COMMUNITY_test_llm_proxy.py]]
- 8 edges to [[_COMMUNITY_GatewayEmailService]]
- 5 edges to [[_COMMUNITY_apple_engine.py]]

## Top bridge nodes
- [[PlannedAction]] - degree 14, connects to 3 communities
- [[test_skills_manifest_sync.py]] - degree 9, connects to 3 communities
- [[TestDeployDryRun]] - degree 8, connects to 3 communities
- [[TestManifestEntry]] - degree 7, connects to 2 communities
- [[_sha256()_1]] - degree 4, connects to 1 community