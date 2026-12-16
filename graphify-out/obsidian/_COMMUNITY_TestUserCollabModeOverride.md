---
type: community
members: 12
---

# TestUserCollabModeOverride

**Members:** 12 nodes

## Members
- [[dot-test_apply_persisted_overrides_skips_user_overrides_key()]] - code - gateway/tests/test_group_config.py
- [[dot-test_get_user_collab_mode_falls_back_to_group()]] - code - gateway/tests/test_group_config.py
- [[dot-test_persist_user_collab_mode()]] - code - gateway/tests/test_group_config.py
- [[dot-test_persist_user_collab_mode_update()]] - code - gateway/tests/test_group_config.py
- [[dot-test_user_override_takes_precedence_over_group()]] - code - gateway/tests/test_group_config.py
- [[Calling persist_user_collab_mode twice updates the stored value.]] - rationale - gateway/tests/test_group_config.py
- [[Per-user collab_mode override persists to group_overrides.json and takes…]] - rationale - gateway/tests/test_group_config.py
- [[Per-user override beats group-derived collab_mode.]] - rationale - gateway/tests/test_group_config.py
- [[TestUserCollabModeOverride]] - code - gateway/tests/test_group_config.py
- [[Without a per-user override, group-derived mode is returned.]] - rationale - gateway/tests/test_group_config.py
- [[__user_overrides__ key must not be treated as a group_id.]] - rationale - gateway/tests/test_group_config.py
- [[persist_user_collab_mode writes under __user_overrides__ key.]] - rationale - gateway/tests/test_group_config.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/TestUserCollabModeOverride
SORT file.name ASC
```

## Connections to other communities
- 2 edges to [[_COMMUNITY_TeamsConfig]]
- 2 edges to [[_COMMUNITY_telegram_proxy.py]]

## Top bridge nodes
- [[TestUserCollabModeOverride]] - degree 8, connects to 1 community
- [[dot-test_persist_user_collab_mode()]] - degree 3, connects to 1 community
- [[dot-test_persist_user_collab_mode_update()]] - degree 3, connects to 1 community
