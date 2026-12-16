---
type: community
members: 44
---

# telegram_proxy.py

**Members:** 44 nodes

## Members
- [[dot-__init__()_76]] - code - gateway/proxy/telegram_proxy.py
- [[Append a collaborator UID to the persistent store (idempotent, file-locked).]] - rationale - gateway/security/rbac_config.py
- [[Ensure the persistence store's parent directory exists. Returns False on…]] - rationale - gateway/security/rbac_config.py
- [[Field Validators]] - document - docs/vault/05 - Dependencies/pydantic.md
- [[Group and Project configuration models for v0.9.0 Team Collaboration. Defines…]] - rationale - gateway/security/group_config.py
- [[Key Configuration Models]] - document - docs/vault/05 - Dependencies/pydantic.md
- [[Pause a collaborator's bot access without removing their record (file-locked).…]] - rationale - gateway/security/rbac_config.py
- [[Persist a per-user collab mode override set via the SOC dashboard. Stored under…]] - rationale - gateway/security/group_config.py
- [[Persist a runtime collab mode change for a group.]] - rationale - gateway/security/group_config.py
- [[Persist a runtime group creation so it survives container restarts.]] - rationale - gateway/security/group_config.py
- [[Persist a runtime group deletion so it survives container restarts.]] - rationale - gateway/security/group_config.py
- [[Persist a runtime group membership addition.]] - rationale - gateway/security/group_config.py
- [[Persist a runtime group membership removal.]] - rationale - gateway/security/group_config.py
- [[Purpose_122]] - document - docs/vault/05 - Dependencies/pydantic.md
- [[Pydantic_1]] - document - docs/vault/05 - Dependencies/pydantic.md
- [[Read persisted paused-collaborator IDs from disk. Owner-initiated manual pause…]] - rationale - gateway/security/rbac_config.py
- [[Read the full collaborator persistence store (all keys) from disk.]] - rationale - gateway/security/rbac_config.py
- [[Related Notes_57]] - document - docs/vault/05 - Dependencies/pydantic.md
- [[Remove a collaborator from effective access (file-locked). Strips the UID from…]] - rationale - gateway/security/rbac_config.py
- [[Resume a paused collaborator's bot access (file-locked). Removes the UID from…]] - rationale - gateway/security/rbac_config.py
- [[Telegram API Reverse Proxy — intercepts all bot ↔ Telegram traffic. The gateway…]] - rationale - gateway/proxy/telegram_proxy.py
- [[Where Used_5]] - document - docs/vault/05 - Dependencies/pydantic.md
- [[Write the full collaborator persistence store (all keys) to disk.]] - rationale - gateway/security/rbac_config.py
- [[_ensure_collab_dir()]] - code - gateway/security/rbac_config.py
- [[_ipv4_first_getaddrinfo()]] - code - gateway/proxy/telegram_proxy.py
- [[_load_collab_store()]] - code - gateway/security/rbac_config.py
- [[_load_overrides()]] - code - gateway/security/group_config.py
- [[_save_overrides()]] - code - gateway/security/group_config.py
- [[_write_collab_store()]] - code - gateway/security/rbac_config.py
- [[group_config.py]] - code - gateway/security/group_config.py
- [[load_paused_collaborator_ids()]] - code - gateway/security/rbac_config.py
- [[pause_collaborator()]] - code - gateway/security/rbac_config.py
- [[persist_approved_collaborator()]] - code - gateway/security/rbac_config.py
- [[persist_group_collab_mode()]] - code - gateway/security/group_config.py
- [[persist_group_create()]] - code - gateway/security/group_config.py
- [[persist_group_delete()]] - code - gateway/security/group_config.py
- [[persist_group_member_add()]] - code - gateway/security/group_config.py
- [[persist_group_member_remove()]] - code - gateway/security/group_config.py
- [[persist_user_collab_mode()]] - code - gateway/security/group_config.py
- [[pydantic]] - document - docs/vault/05 - Dependencies/pydantic.md
- [[revoke_approved_collaborator()]] - code - gateway/security/rbac_config.py
- [[telegram_proxy.py]] - code - gateway/proxy/telegram_proxy.py
- [[unpause_collaborator()]] - code - gateway/security/rbac_config.py
- [[v2 vs v1]] - document - docs/vault/05 - Dependencies/pydantic.md

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/telegram_proxypy
SORT file.name ASC
```

## Connections to other communities
- 21 edges to [[_COMMUNITY_socrouter.py]]
- 14 edges to [[_COMMUNITY_RBACConfig]]
- 10 edges to [[_COMMUNITY_test_collaborator_responses.py]]
- 9 edges to [[_COMMUNITY_TelegramAPIProxy]]
- 6 edges to [[_COMMUNITY_TeamsConfig]]
- 4 edges to [[_COMMUNITY_SharedMemoryManager]]
- 3 edges to [[_COMMUNITY_dot-_filter_outbound]]
- 3 edges to [[_COMMUNITY_ingest_apimain.py]]
- 3 edges to [[_COMMUNITY_ingest_apiconfig.py]]
- 2 edges to [[_COMMUNITY_ProgressiveLockdown]]
- 2 edges to [[_COMMUNITY_RateLimiter]]
- 2 edges to [[_COMMUNITY_GroupWorkspaceManager]]
- 2 edges to [[_COMMUNITY_TestUserCollabModeOverride]]
- 2 edges to [[_COMMUNITY_test_soc_realtime_coverage.py]]
- 2 edges to [[_COMMUNITY_BotConfig]]
- 2 edges to [[_COMMUNITY_CompetitiveIntelReport]]
- 1 edge to [[_COMMUNITY_DelegationPrivilege]]
- 1 edge to [[_COMMUNITY_ApprovalMode]]
- 1 edge to [[_COMMUNITY_TestCollaboratorPromptClassifiers]]
- 1 edge to [[_COMMUNITY_ContributorManager]]
- 1 edge to [[_COMMUNITY_read_secret]]
- 1 edge to [[_COMMUNITY_test_telegram_proxy_outbound.py]]
- 1 edge to [[_COMMUNITY_test_progressive_lockdown.py]]
- 1 edge to [[_COMMUNITY_EnhancedApprovalQueue]]
- 1 edge to [[_COMMUNITY_management.py]]
- 1 edge to [[_COMMUNITY_EdgeStore]]
- 1 edge to [[_COMMUNITY_test_telegram_pipeline.py]]
- 1 edge to [[_COMMUNITY_test_telegram_proxy_inbound.py]]
- 1 edge to [[_COMMUNITY_GroupRoleResolver]]
- 1 edge to [[_COMMUNITY_PrivacyPolicyEnforcer]]
- 1 edge to [[_COMMUNITY_ToolACLEnforcer]]
- 1 edge to [[_COMMUNITY_chatbotmain.py]]
- 1 edge to [[_COMMUNITY_forward.py]]
- 1 edge to [[_COMMUNITY_version_routes.py]]
- 1 edge to [[_COMMUNITY_api.py]]
- 1 edge to [[_COMMUNITY_installer.py]]

## Top bridge nodes
- [[telegram_proxy.py]] - degree 39, connects to 18 communities
- [[pydantic]] - degree 17, connects to 13 communities
- [[group_config.py]] - degree 27, connects to 9 communities
- [[dot-__init__()_76]] - degree 5, connects to 4 communities
- [[persist_user_collab_mode()]] - degree 9, connects to 3 communities
