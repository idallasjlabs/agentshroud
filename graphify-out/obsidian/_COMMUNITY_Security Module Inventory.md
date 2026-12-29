---
type: community
members: 15
---

# Security Module Inventory

**Members:** 15 nodes

## Members
- [[Persist a per-user collab mode override set via the SOC dashboard.      Stored u]] - rationale - gateway/security/group_config.py
- [[Persist a runtime collab mode change for a group.]] - rationale - gateway/security/group_config.py
- [[Persist a runtime group creation so it survives container restarts.]] - rationale - gateway/security/group_config.py
- [[Persist a runtime group deletion so it survives container restarts.]] - rationale - gateway/security/group_config.py
- [[Persist a runtime group membership addition.]] - rationale - gateway/security/group_config.py
- [[Persist a runtime group membership removal.]] - rationale - gateway/security/group_config.py
- [[_load_overrides()]] - code - gateway/security/group_config.py
- [[_save_overrides()]] - code - gateway/security/group_config.py
- [[group_config.py]] - code - gateway/security/group_config.py
- [[persist_group_collab_mode()]] - code - gateway/security/group_config.py
- [[persist_group_create()]] - code - gateway/security/group_config.py
- [[persist_group_delete()]] - code - gateway/security/group_config.py
- [[persist_group_member_add()]] - code - gateway/security/group_config.py
- [[persist_group_member_remove()]] - code - gateway/security/group_config.py
- [[persist_user_collab_mode()]] - code - gateway/security/group_config.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Security_Module_Inventory
SORT file.name ASC
```

## Connections to other communities
- 6 edges to [[_COMMUNITY_AgentTarget]]
- 5 edges to [[_COMMUNITY_ResourceGuard]]
- 3 edges to [[_COMMUNITY_TestPathIsolationManager]]
- 2 edges to [[_COMMUNITY_Enum]]
- 1 edge to [[_COMMUNITY_Production Safety Checklist (SKILL)]]
- 1 edge to [[_COMMUNITY__make_cve()]]

## Top bridge nodes
- [[group_config.py]] - degree 15, connects to 5 communities
- [[persist_user_collab_mode()]] - degree 7, connects to 2 communities
- [[persist_group_member_add()]] - degree 6, connects to 2 communities
- [[persist_group_member_remove()]] - degree 6, connects to 2 communities
- [[persist_group_collab_mode()]] - degree 6, connects to 2 communities