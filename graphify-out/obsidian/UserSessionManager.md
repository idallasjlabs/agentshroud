---
source_file: "gateway/security/session_manager.py"
type: "code"
community: "Community 107"
location: "L121"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/Community_107
---

# UserSessionManager

## Connections
- [[.__init__()_39]] - `calls` [EXTRACTED]
- [[.__init__()_86]] - `calls` [EXTRACTED]
- [[.__init__()_87]] - `method` [EXTRACTED]
- [[._load_sessions()]] - `method` [EXTRACTED]
- [[._save_sessions()]] - `method` [EXTRACTED]
- [[._session_key()]] - `method` [EXTRACTED]
- [[._validate_bot_id()]] - `method` [EXTRACTED]
- [[._validate_user_id()]] - `method` [EXTRACTED]
- [[.add_conversation_message()]] - `method` [EXTRACTED]
- [[.can_user_access_session()]] - `method` [EXTRACTED]
- [[.get_or_create_group_session()]] - `method` [EXTRACTED]
- [[.get_or_create_session()]] - `method` [EXTRACTED]
- [[.get_session_context()]] - `method` [EXTRACTED]
- [[.get_session_prompt_addition()]] - `method` [EXTRACTED]
- [[.get_user_workspace_path()]] - `method` [EXTRACTED]
- [[.list_sessions_for_user()]] - `method` [EXTRACTED]
- [[.middleware_manager()]] - `calls` [EXTRACTED]
- [[.reanchor_system_prompt()]] - `method` [EXTRACTED]
- [[.session_manager()]] - `calls` [EXTRACTED]
- [[.session_manager()_1]] - `calls` [EXTRACTED]
- [[.test_complete_user_isolation()]] - `calls` [EXTRACTED]
- [[.test_lazy_migration_copies_legacy_memory()]] - `calls` [EXTRACTED]
- [[.test_legacy_session_promoted_on_load()]] - `calls` [EXTRACTED]
- [[.test_load_tolerates_corrupt_registry()]] - `calls` [EXTRACTED]
- [[.test_load_tolerates_empty_registry()]] - `calls` [EXTRACTED]
- [[.test_owner_admin_access()]] - `calls` [EXTRACTED]
- [[.test_session_persistence()]] - `calls` [EXTRACTED]
- [[.update_user_trust_level()]] - `method` [EXTRACTED]
- [[AppState]] - `uses` [INFERRED]
- [[Manages per-user, per-bot session isolation. Sessions are keyed by (user_id,…]] - `rationale_for` [EXTRACTED]
- [[MiddlewareManager]] - `uses` [INFERRED]
- [[TestAtomicRegistryWrites]] - `uses` [INFERRED]
- [[TestMiddlewareSessionEnforcement]] - `uses` [INFERRED]
- [[TestMultiBotIsolation]] - `uses` [INFERRED]
- [[TestSessionIsolationEndToEnd]] - `uses` [INFERRED]
- [[TestUserSessionManager]] - `uses` [INFERRED]
- [[TestWebhookReceiverIntegration]] - `uses` [INFERRED]
- [[WebhookReceiver]] - `uses` [INFERRED]
- [[enforcement-audit-script.py]] - `imports` [EXTRACTED]
- [[lifespan()]] - `uses` [INFERRED]
- [[lifespan.py]] - `imports` [EXTRACTED]
- [[mgr()_2]] - `uses` [INFERRED]
- [[middleware.py_2]] - `imports` [EXTRACTED]
- [[run()]] - `calls` [EXTRACTED]
- [[session_manager()_4]] - `uses` [INFERRED]
- [[session_manager()_1]] - `uses` [INFERRED]
- [[session_manager()]] - `uses` [INFERRED]
- [[session_manager()_2]] - `uses` [INFERRED]
- [[session_manager()_3]] - `uses` [INFERRED]
- [[session_manager.py]] - `contains` [EXTRACTED]
- [[session_mgr()]] - `uses` [INFERRED]
- [[shared_memory.py]] - `imports` [EXTRACTED]
- [[state.py]] - `imports` [EXTRACTED]
- [[test_file_sandbox_message_gate.py]] - `imports` [EXTRACTED]
- [[test_group_isolation.py]] - `imports` [EXTRACTED]
- [[test_group_workspace_manager.py]] - `imports` [EXTRACTED]
- [[test_middleware_coverage.py]] - `imports` [EXTRACTED]
- [[test_security_regressions_v1_2.py]] - `imports` [EXTRACTED]
- [[test_session_isolation.py]] - `imports` [EXTRACTED]
- [[test_session_manager.py]] - `imports` [EXTRACTED]
- [[test_shared_memory.py]] - `imports` [EXTRACTED]
- [[test_shared_memory_write_acl.py]] - `imports` [EXTRACTED]
- [[usm()]] - `uses` [INFERRED]
- [[webhook_receiver.py]] - `imports` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/Community_107