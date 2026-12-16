---
type: community
members: 73
---

# UserSessionManager

**Members:** 73 nodes

## Members
- [[dot-__init__()_12]] - code - gateway/security/session_manager.py
- [[dot-_load_sessions()]] - code - gateway/security/session_manager.py
- [[dot-_save_sessions()]] - code - gateway/security/session_manager.py
- [[dot-_session_key()]] - code - gateway/security/session_manager.py
- [[dot-_validate_bot_id()]] - code - gateway/security/session_manager.py
- [[dot-_validate_user_id()]] - code - gateway/security/session_manager.py
- [[dot-add_conversation_message()]] - code - gateway/security/session_manager.py
- [[dot-can_user_access_session()]] - code - gateway/security/session_manager.py
- [[dot-get_or_create_group_session()]] - code - gateway/security/session_manager.py
- [[dot-get_or_create_session()]] - code - gateway/security/session_manager.py
- [[dot-get_session_context()]] - code - gateway/security/session_manager.py
- [[dot-get_session_prompt_addition()]] - code - gateway/security/session_manager.py
- [[dot-get_user_workspace_path()]] - code - gateway/security/session_manager.py
- [[dot-list_sessions_for_user()]] - code - gateway/security/session_manager.py
- [[dot-middleware_manager()]] - code - gateway/tests/test_session_isolation.py
- [[dot-test_complete_user_isolation()]] - code - gateway/tests/test_session_isolation.py
- [[dot-test_middleware_cross_session_blocking()]] - code - gateway/tests/test_session_isolation.py
- [[dot-test_middleware_file_path_isolation()]] - code - gateway/tests/test_session_isolation.py
- [[dot-test_middleware_normalizes_invisible_unicode()]] - code - gateway/tests/test_session_isolation.py
- [[dot-test_middleware_own_workspace_allowed()]] - code - gateway/tests/test_session_isolation.py
- [[dot-test_middleware_owner_bypass()]] - code - gateway/tests/test_session_isolation.py
- [[dot-test_middleware_session_context_injection()]] - code - gateway/tests/test_session_isolation.py
- [[dot-test_middleware_user_identification()]] - code - gateway/tests/test_session_isolation.py
- [[dot-test_multi_turn_block_reason_hides_score()]] - code - gateway/tests/test_session_isolation.py
- [[dot-test_owner_admin_access()]] - code - gateway/tests/test_session_isolation.py
- [[dot-test_session_persistence()]] - code - gateway/tests/test_session_isolation.py
- [[dot-update_user_trust_level()]] - code - gateway/security/session_manager.py
- [[A single message in a conversation.]] - rationale - gateway/security/session_manager.py
- [[Add a message to the user's conversation history for a specific bot.]] - rationale - gateway/security/session_manager.py
- [[Atomically persist current sessions to the metadata file. Writes are serialized…]] - rationale - gateway/security/session_manager.py
- [[Blocked multi-turn sessions should not disclose scoring details.]] - rationale - gateway/tests/test_session_isolation.py
- [[Check if a user can access another user's session.]] - rationale - gateway/security/session_manager.py
- [[ConversationMessage]] - code - gateway/security/session_manager.py
- [[Create middleware manager with session isolation.]] - rationale - gateway/tests/test_session_isolation.py
- [[End-to-end integration tests for session isolation.]] - rationale - gateway/tests/test_session_isolation.py
- [[Get existing session or create a new one for the (user_id, bot_id) pair. Each…]] - rationale - gateway/security/session_manager.py
- [[Get or create a shared workspace + MEMORY.md for a group.]] - rationale - gateway/security/session_manager.py
- [[Get session context for injection into agent request.]] - rationale - gateway/security/session_manager.py
- [[Get session-specific prompt addition for the agent.]] - rationale - gateway/security/session_manager.py
- [[Get the workspace path for a user within a bot's namespace.]] - rationale - gateway/security/session_manager.py
- [[Group Shared Memory Manager (v0.9.0 Tranche 1) Provides a high-level API for…]] - rationale - gateway/security/shared_memory.py
- [[GroupSession]] - code - gateway/security/session_manager.py
- [[Initialize session manager. Args base_workspace Base directory for user…]] - rationale - gateway/security/session_manager.py
- [[Input normalization should strip zero-width obfuscation before guards run.]] - rationale - gateway/tests/test_session_isolation.py
- [[List session keys that the requesting user is allowed to see. Returns the full…]] - rationale - gateway/security/session_manager.py
- [[Load existing sessions from metadata file. Handles both the new…]] - rationale - gateway/security/session_manager.py
- [[Manages per-user, per-bot session isolation. Sessions are keyed by (user_id,…]] - rationale - gateway/security/session_manager.py
- [[Path_1]] - code
- [[Represents a shared workspace + memory for a group.]] - rationale - gateway/security/session_manager.py
- [[Return the cache key string for a (user_id, bot_id) pair.]] - rationale - gateway/security/session_manager.py
- [[Session Manager - Per-User Session Isolation Implements per-user session…]] - rationale - gateway/security/session_manager.py
- [[Test Session Isolation - Comprehensive tests for per-user session isolation.…]] - rationale - gateway/tests/test_session_isolation.py
- [[Test complete isolation between two users.]] - rationale - gateway/tests/test_session_isolation.py
- [[Test middleware enforcement of session boundaries.]] - rationale - gateway/tests/test_session_isolation.py
- [[Test that middleware blocks access to sensitive system files.]] - rationale - gateway/tests/test_session_isolation.py
- [[Test that middleware blocks cross-session access attempts.]] - rationale - gateway/tests/test_session_isolation.py
- [[Test that middleware injects session context.]] - rationale - gateway/tests/test_session_isolation.py
- [[Test that middleware requires user identification.]] - rationale - gateway/tests/test_session_isolation.py
- [[Test that owner can perform cross-session actions.]] - rationale - gateway/tests/test_session_isolation.py
- [[Test that owneradmin can access all user sessions.]] - rationale - gateway/tests/test_session_isolation.py
- [[Test that sessions persist across manager restarts.]] - rationale - gateway/tests/test_session_isolation.py
- [[Test that users can access their own workspace.]] - rationale - gateway/tests/test_session_isolation.py
- [[TestMiddlewareSessionEnforcement]] - code - gateway/tests/test_session_isolation.py
- [[TestSessionIsolationEndToEnd]] - code - gateway/tests/test_session_isolation.py
- [[Update the trust level for a user within a bot's namespace.]] - rationale - gateway/security/session_manager.py
- [[UserSessionManager]] - code - gateway/security/session_manager.py
- [[Validate and sanitize bot_id to prevent path traversal. Allows alphanumeric…]] - rationale - gateway/security/session_manager.py
- [[Validate and sanitize user_id to prevent path traversal. Only allows…]] - rationale - gateway/security/session_manager.py
- [[asyncio_5]] - code
- [[session_manager.py]] - code - gateway/security/session_manager.py
- [[shared_memory.py]] - code - gateway/security/shared_memory.py
- [[test_session_isolation.py]] - code - gateway/tests/test_session_isolation.py
- [[webhook_receiver.py]] - code - gateway/proxy/webhook_receiver.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/UserSessionManager
SORT file.name ASC
```

## Connections to other communities
- 10 edges to [[_COMMUNITY_test_session_manager.py]]
- 10 edges to [[_COMMUNITY_TestWebhookReceiverIntegration]]
- 5 edges to [[_COMMUNITY_lifespan.py]]
- 5 edges to [[_COMMUNITY_MiddlewareManager]]
- 5 edges to [[_COMMUNITY_GroupWorkspaceManager]]
- 5 edges to [[_COMMUNITY_RBACConfig]]
- 4 edges to [[_COMMUNITY_WebhookReceiver]]
- 4 edges to [[_COMMUNITY_test_group_isolation.py]]
- 4 edges to [[_COMMUNITY_test_security_regressions_v1_2.py]]
- 4 edges to [[_COMMUNITY_test_shared_memory.py]]
- 4 edges to [[_COMMUNITY_test_shared_memory_write_acl.py]]
- 3 edges to [[_COMMUNITY_TestAtomicRegistryWrites]]
- 3 edges to [[_COMMUNITY_TestMultiBotIsolation]]
- 3 edges to [[_COMMUNITY_middleware.py]]
- 3 edges to [[_COMMUNITY_test_file_sandbox_message_gate.py]]
- 3 edges to [[_COMMUNITY_test_middleware_coverage.py]]
- 2 edges to [[_COMMUNITY_run]]
- 2 edges to [[_COMMUNITY_TestUserSessionManager]]
- 1 edge to [[_COMMUNITY_lifespan]]
- 1 edge to [[_COMMUNITY_SharedMemoryManager]]
- 1 edge to [[_COMMUNITY_AgentTarget]]
- 1 edge to [[_COMMUNITY_test_e2e_proxy.py]]

## Top bridge nodes
- [[UserSessionManager]] - degree 64, connects to 18 communities
- [[session_manager.py]] - degree 19, connects to 10 communities
- [[shared_memory.py]] - degree 12, connects to 7 communities
- [[test_session_isolation.py]] - degree 12, connects to 6 communities
- [[webhook_receiver.py]] - degree 7, connects to 4 communities
