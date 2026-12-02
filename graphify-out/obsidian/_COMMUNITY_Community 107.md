---
type: community
members: 50
---

# Community 107

**Members:** 50 nodes

## Members
- [[.__init__()_87]] - code - gateway/security/session_manager.py
- [[._load_sessions()]] - code - gateway/security/session_manager.py
- [[._save_sessions()]] - code - gateway/security/session_manager.py
- [[._session_key()]] - code - gateway/security/session_manager.py
- [[._validate_bot_id()]] - code - gateway/security/session_manager.py
- [[._validate_user_id()]] - code - gateway/security/session_manager.py
- [[.add_conversation_message()]] - code - gateway/security/session_manager.py
- [[.can_user_access_session()]] - code - gateway/security/session_manager.py
- [[.get_or_create_group_session()]] - code - gateway/security/session_manager.py
- [[.get_or_create_session()]] - code - gateway/security/session_manager.py
- [[.get_session_context()]] - code - gateway/security/session_manager.py
- [[.get_session_prompt_addition()]] - code - gateway/security/session_manager.py
- [[.get_user_workspace_path()]] - code - gateway/security/session_manager.py
- [[.list_sessions_for_user()]] - code - gateway/security/session_manager.py
- [[.test_complete_user_isolation()]] - code - gateway/tests/test_session_isolation.py
- [[.test_owner_admin_access()]] - code - gateway/tests/test_session_isolation.py
- [[.test_session_persistence()]] - code - gateway/tests/test_session_isolation.py
- [[.update_user_trust_level()]] - code - gateway/security/session_manager.py
- [[A single message in a conversation.]] - rationale - gateway/security/session_manager.py
- [[Add a message to the user's conversation history for a specific bot.]] - rationale - gateway/security/session_manager.py
- [[Atomically persist current sessions to the metadata file. Writes are serialized…]] - rationale - gateway/security/session_manager.py
- [[Check if a user can access another user's session.]] - rationale - gateway/security/session_manager.py
- [[ConversationMessage]] - code - gateway/security/session_manager.py
- [[End-to-end integration tests for session isolation.]] - rationale - gateway/tests/test_session_isolation.py
- [[Get existing session or create a new one for the (user_id, bot_id) pair. Each…]] - rationale - gateway/security/session_manager.py
- [[Get or create a shared workspace + MEMORY.md for a group.]] - rationale - gateway/security/session_manager.py
- [[Get session context for injection into agent request.]] - rationale - gateway/security/session_manager.py
- [[Get session-specific prompt addition for the agent.]] - rationale - gateway/security/session_manager.py
- [[Get the workspace path for a user within a bot's namespace.]] - rationale - gateway/security/session_manager.py
- [[GroupSession]] - code - gateway/security/session_manager.py
- [[Initialize session manager. Args base_workspace Base directory for user…]] - rationale - gateway/security/session_manager.py
- [[List session keys that the requesting user is allowed to see. Returns the full…]] - rationale - gateway/security/session_manager.py
- [[Load existing sessions from metadata file. Handles both the new…]] - rationale - gateway/security/session_manager.py
- [[Manages per-user, per-bot session isolation. Sessions are keyed by (user_id,…]] - rationale - gateway/security/session_manager.py
- [[Path_24]] - code
- [[Represents a shared workspace + memory for a group.]] - rationale - gateway/security/session_manager.py
- [[Return the cache key string for a (user_id, bot_id) pair.]] - rationale - gateway/security/session_manager.py
- [[Session Manager - Per-User Session Isolation Implements per-user session…]] - rationale - gateway/security/session_manager.py
- [[Test Session Isolation - Comprehensive tests for per-user session isolation.…]] - rationale - gateway/tests/test_session_isolation.py
- [[Test complete isolation between two users.]] - rationale - gateway/tests/test_session_isolation.py
- [[Test that owneradmin can access all user sessions.]] - rationale - gateway/tests/test_session_isolation.py
- [[Test that sessions persist across manager restarts.]] - rationale - gateway/tests/test_session_isolation.py
- [[TestSessionIsolationEndToEnd]] - code - gateway/tests/test_session_isolation.py
- [[Update the trust level for a user within a bot's namespace.]] - rationale - gateway/security/session_manager.py
- [[UserSessionManager]] - code - gateway/security/session_manager.py
- [[Validate and sanitize bot_id to prevent path traversal. Allows alphanumeric…]] - rationale - gateway/security/session_manager.py
- [[Validate and sanitize user_id to prevent path traversal. Only allows…]] - rationale - gateway/security/session_manager.py
- [[session_manager.py]] - code - gateway/security/session_manager.py
- [[test_session_isolation.py]] - code - gateway/tests/test_session_isolation.py
- [[webhook_receiver.py]] - code - gateway/proxy/webhook_receiver.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Community_107
SORT file.name ASC
```

## Connections to other communities
- 10 edges to [[_COMMUNITY_Community 148]]
- 9 edges to [[_COMMUNITY_Community 31]]
- 6 edges to [[_COMMUNITY_Community 401]]
- 4 edges to [[_COMMUNITY_Community 5]]
- 4 edges to [[_COMMUNITY_Community 432]]
- 4 edges to [[_COMMUNITY_Community 668]]
- 3 edges to [[_COMMUNITY_Community 759]]
- 3 edges to [[_COMMUNITY_Community 716]]
- 3 edges to [[_COMMUNITY_Community 135]]
- 3 edges to [[_COMMUNITY_Community 2]]
- 3 edges to [[_COMMUNITY_Community 302]]
- 3 edges to [[_COMMUNITY_Community 65]]
- 3 edges to [[_COMMUNITY_Community 585]]
- 3 edges to [[_COMMUNITY_Community 347]]
- 2 edges to [[_COMMUNITY_Community 71]]
- 2 edges to [[_COMMUNITY_Community 54]]
- 2 edges to [[_COMMUNITY_Community 0]]
- 2 edges to [[_COMMUNITY_Community 624]]
- 1 edge to [[_COMMUNITY_Community 18]]
- 1 edge to [[_COMMUNITY_Community 25]]
- 1 edge to [[_COMMUNITY_Community 1]]
- 1 edge to [[_COMMUNITY_Community 17]]

## Top bridge nodes
- [[UserSessionManager]] - degree 64, connects to 20 communities
- [[session_manager.py]] - degree 19, connects to 10 communities
- [[test_session_isolation.py]] - degree 12, connects to 7 communities
- [[webhook_receiver.py]] - degree 7, connects to 4 communities
- [[.get_or_create_session()]] - degree 12, connects to 1 community