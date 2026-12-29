---
type: community
members: 20
---

# GatewayEmailService

**Members:** 20 nodes

## Members
- [[.test_deploy_copies_files_to_dest()]] - code - gateway/tests/test_skills_manifest_sync.py
- [[.test_deploy_is_idempotent()]] - code - gateway/tests/test_skills_manifest_sync.py
- [[.test_deploy_overwrites_changed_content()]] - code - gateway/tests/test_skills_manifest_sync.py
- [[.test_deploy_to_multiple_destinations()]] - code - gateway/tests/test_skills_manifest_sync.py
- [[.test_deploy_writes_manifest_json()]] - code - gateway/tests/test_skills_manifest_sync.py
- [[.test_drift_detected_on_hash_mismatch()]] - code - gateway/tests/test_skills_manifest_sync.py
- [[.test_drift_detected_on_missing_file()]] - code - gateway/tests/test_skills_manifest_sync.py
- [[.test_no_drift_returns_empty_list()]] - code - gateway/tests/test_skills_manifest_sync.py
- [[.test_returns_all_drifted_items()]] - code - gateway/tests/test_skills_manifest_sync.py
- [[.to_dict()_14]] - code - gateway/skills/manifest.py
- [[.to_json()]] - code - gateway/skills/manifest.py
- [[Copy all files in manifest from source to each per-bot destination.      Beh]] - rationale - gateway/skills/manifest.py
- [[In-memory representation of the skillsagentsMCP manifest.]] - rationale - gateway/skills/manifest.py
- [[Return names of entries that are missing or hash-mismatched in dest.      Retu]] - rationale - gateway/skills/manifest.py
- [[SkillsManifest]] - code - gateway/skills/manifest.py
- [[TestDeployManifest]] - code - gateway/tests/test_skills_manifest_sync.py
- [[TestValidateManifest]] - code - gateway/tests/test_skills_manifest_sync.py
- [[deploy_manifest()]] - code - gateway/skills/manifest.py
- [[manifest.py]] - code - gateway/skills/manifest.py
- [[validate_manifest()]] - code - gateway/skills/manifest.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/GatewayEmailService
SORT file.name ASC
```

## Connections to other communities
- 29 edges to [[_COMMUNITY_test_llm_proxy.py]]
- 8 edges to [[_COMMUNITY_02-infrastructure]]
- 7 edges to [[_COMMUNITY_apple_engine.py]]
- 3 edges to [[_COMMUNITY_Community 1662]]
- 2 edges to [[_COMMUNITY_IEC 62443 Compliance Matrix — AgentShroud]]
- 1 edge to [[_COMMUNITY_ServiceManager]]

## Top bridge nodes
- [[deploy_manifest()]] - degree 23, connects to 5 communities
- [[SkillsManifest]] - degree 20, connects to 5 communities
- [[manifest.py]] - degree 6, connects to 3 communities
- [[TestDeployManifest]] - degree 9, connects to 2 communities
- [[TestValidateManifest]] - degree 8, connects to 2 communities