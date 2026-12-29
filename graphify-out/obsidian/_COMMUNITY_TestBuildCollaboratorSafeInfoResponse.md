---
type: community
members: 17
---

# TestBuildCollaboratorSafeInfoResponse

**Members:** 17 nodes

## Members
- [[.test_drift_detected_on_hash_mismatch()]] - code - gateway/tests/test_skills_manifest_sync.py
- [[.test_drift_detected_on_missing_file()]] - code - gateway/tests/test_skills_manifest_sync.py
- [[.test_dry_run_does_not_mutate_existing_dest()]] - code - gateway/tests/test_skills_manifest_sync.py
- [[.test_dry_run_writes_nothing_to_empty_dest()]] - code - gateway/tests/test_skills_manifest_sync.py
- [[.test_no_drift_returns_empty_list()]] - code - gateway/tests/test_skills_manifest_sync.py
- [[.test_planned_action_is_immutable()]] - code - gateway/tests/test_skills_manifest_sync.py
- [[.test_real_deploy_returns_actions_too()]] - code - gateway/tests/test_skills_manifest_sync.py
- [[.test_returns_all_drifted_items()]] - code - gateway/tests/test_skills_manifest_sync.py
- [[Copy all files in manifest from source to each per-bot destination.      Beh]] - rationale - gateway/skills/manifest.py
- [[One unit of work in a deploy plan (canonical entry - per-bot path).      ``acti]] - rationale - gateway/skills/manifest.py
- [[PlannedAction]] - code - gateway/skills/manifest.py
- [[Return names of entries that are missing or hash-mismatched in dest.      Retu]] - rationale - gateway/skills/manifest.py
- [[TestDeployDryRun]] - code - gateway/tests/test_skills_manifest_sync.py
- [[TestValidateManifest]] - code - gateway/tests/test_skills_manifest_sync.py
- [[deploy_manifest()]] - code - gateway/skills/manifest.py
- [[manifest.py]] - code - gateway/skills/manifest.py
- [[validate_manifest()]] - code - gateway/skills/manifest.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/TestBuildCollaboratorSafeInfoResponse
SORT file.name ASC
```

## Connections to other communities
- 29 edges to [[_COMMUNITY_test_llm_proxy.py]]
- 18 edges to [[_COMMUNITY_apple_engine.py]]
- 2 edges to [[_COMMUNITY_Community 1662]]
- 2 edges to [[_COMMUNITY_ServiceManager]]

## Top bridge nodes
- [[deploy_manifest()]] - degree 25, connects to 4 communities
- [[PlannedAction]] - degree 15, connects to 2 communities
- [[validate_manifest()]] - degree 9, connects to 2 communities
- [[manifest.py]] - degree 6, connects to 2 communities
- [[TestValidateManifest]] - degree 8, connects to 1 community