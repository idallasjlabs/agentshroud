---
type: community
members: 70
---

# KeyVaultConfig

**Members:** 70 nodes

## Members
- [[.__init__()_59]] - code - gateway/proxy/webhook_receiver.py
- [[.__init__()_128]] - code - gateway/security/session_manager.py
- [[._can_create_directory()]] - code - gateway/proxy/webhook_receiver.py
- [[._load_sessions()]] - code - gateway/security/session_manager.py
- [[._save_sessions()]] - code - gateway/security/session_manager.py
- [[._session_key()]] - code - gateway/security/session_manager.py
- [[._validate_bot_id()]] - code - gateway/security/session_manager.py
- [[._validate_user_id()]] - code - gateway/security/session_manager.py
- [[.add_conversation_message()]] - code - gateway/security/session_manager.py
- [[.can_user_access_session()]] - code - gateway/security/session_manager.py
- [[.from_dict()_11]] - code - gateway/security/session_manager.py
- [[.get_or_create_group_session()]] - code - gateway/security/session_manager.py
- [[.get_or_create_session()]] - code - gateway/security/session_manager.py
- [[.get_session_context()]] - code - gateway/security/session_manager.py
- [[.get_session_prompt_addition()]] - code - gateway/security/session_manager.py
- [[.get_user_workspace_path()]] - code - gateway/security/session_manager.py
- [[.list_sessions_for_user()]] - code - gateway/security/session_manager.py
- [[.reanchor_system_prompt()]] - code - gateway/security/session_manager.py
- [[.temp_workspace()_3]] - code - gateway/tests/test_session_isolation.py
- [[.test_absolute_and_relative_paths()]] - code - gateway/tests/test_middleware_coverage.py
- [[.test_complete_user_isolation()]] - code - gateway/tests/test_session_isolation.py
- [[.test_editor_command_and_quotes()]] - code - gateway/tests/test_middleware_coverage.py
- [[.test_exception_fails_open()_1]] - code - gateway/tests/test_middleware_coverage.py
- [[.test_filter_applied()]] - code - gateway/tests/test_middleware_coverage.py
- [[.test_filter_not_applied()]] - code - gateway/tests/test_middleware_coverage.py
- [[.test_no_filter_passthrough()]] - code - gateway/tests/test_middleware_coverage.py
- [[.test_no_paths()]] - code - gateway/tests/test_middleware_coverage.py
- [[.test_owner_admin_access()]] - code - gateway/tests/test_session_isolation.py
- [[.test_session_persistence()]] - code - gateway/tests/test_session_isolation.py
- [[.to_dict()_11]] - code - gateway/security/session_manager.py
- [[.update_user_trust_level()]] - code - gateway/security/session_manager.py
- [[A single message in a conversation.]] - rationale - gateway/security/session_manager.py
- [[Add a message to the user's conversation history for a specific bot.]] - rationale - gateway/security/session_manager.py
- [[Any_65]] - code - gateway/security/session_manager.py
- [[Atomically persist current sessions to the metadata file.          Writes are se]] - rationale - gateway/security/session_manager.py
- [[Check if a user can access another user's session.]] - rationale - gateway/security/session_manager.py
- [[Check if we can create the given directory path.]] - rationale - gateway/proxy/webhook_receiver.py
- [[ConversationMessage]] - code - gateway/security/session_manager.py
- [[Convert session to dictionary for serialization.]] - rationale - gateway/security/session_manager.py
- [[Create a temporary workspace._1]] - rationale - gateway/tests/test_session_isolation.py
- [[Create session from dictionary.]] - rationale - gateway/security/session_manager.py
- [[End-to-end integration tests for session isolation.]] - rationale - gateway/tests/test_session_isolation.py
- [[Get existing session or create a new one for the (user_id, bot_id) pair.]] - rationale - gateway/security/session_manager.py
- [[Get or create a shared workspace + MEMORY.md for a group.]] - rationale - gateway/security/session_manager.py
- [[Get session context for injection into agent request.]] - rationale - gateway/security/session_manager.py
- [[Get session-specific prompt addition for the agent.]] - rationale - gateway/security/session_manager.py
- [[Get the workspace path for a user within a bot's namespace.]] - rationale - gateway/security/session_manager.py
- [[GroupSession]] - code - gateway/security/session_manager.py
- [[Initialize session manager.          Args             base_workspace Base dire]] - rationale - gateway/security/session_manager.py
- [[List session keys that the requesting user is allowed to see.          Returns t]] - rationale - gateway/security/session_manager.py
- [[Load existing sessions from metadata file.          Handles both the new ``{use]] - rationale - gateway/security/session_manager.py
- [[Manages per-user, per-bot session isolation.      Sessions are keyed by (user_id]] - rationale - gateway/security/session_manager.py
- [[Path_6]] - code - gateway/proxy/webhook_receiver.py
- [[Path_21]] - code - gateway/security/session_manager.py
- [[Represents a shared workspace + memory for a group.]] - rationale - gateway/security/session_manager.py
- [[Return the cache key string for a (user_id, bot_id) pair.]] - rationale - gateway/security/session_manager.py
- [[Return the system prompt with a re-anchoring preamble prepended.          Called]] - rationale - gateway/security/session_manager.py
- [[Test complete isolation between two users.]] - rationale - gateway/tests/test_session_isolation.py
- [[Test that owneradmin can access all user sessions.]] - rationale - gateway/tests/test_session_isolation.py
- [[Test that sessions persist across manager restarts.]] - rationale - gateway/tests/test_session_isolation.py
- [[TestExtractFilePaths]] - code - gateway/tests/test_middleware_coverage.py
- [[TestFilterOutboundResponse]] - code - gateway/tests/test_middleware_coverage.py
- [[TestSessionIsolationEndToEnd]] - code - gateway/tests/test_session_isolation.py
- [[Update the trust level for a user within a bot's namespace.]] - rationale - gateway/security/session_manager.py
- [[UserSessionManager]] - code - gateway/security/session_manager.py
- [[Validate and sanitize bot_id to prevent path traversal.          Allows alphanum]] - rationale - gateway/security/session_manager.py
- [[Validate and sanitize user_id to prevent path traversal.          Only allows al]] - rationale - gateway/security/session_manager.py
- [[session_manager()_2]] - code - gateway/tests/test_group_workspace_manager.py
- [[session_manager.py]] - code - gateway/security/session_manager.py
- [[test_session_isolation.py]] - code - gateway/tests/test_session_isolation.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/KeyVaultConfig
SORT file.name ASC
```

## Connections to other communities
- 19 edges to [[_COMMUNITY_Canvas Skill]]
- 17 edges to [[_COMMUNITY_DNSBlocklist]]
- 17 edges to [[_COMMUNITY_FileSandbox]]
- 15 edges to [[_COMMUNITY_CronStateMonitor]]
- 10 edges to [[_COMMUNITY_A2APolicyEngine]]
- 9 edges to [[_COMMUNITY_Enum]]
- 7 edges to [[_COMMUNITY_system-requirements]]
- 5 edges to [[_COMMUNITY__stub_client()]]
- 3 edges to [[_COMMUNITY_MiddlewareManager]]
- 3 edges to [[_COMMUNITY__sync()]]
- 3 edges to [[_COMMUNITY_ContainerEngine]]
- 3 edges to [[_COMMUNITY_AlertTelegramRelay]]
- 3 edges to [[_COMMUNITY_iCloud Services]]
- 2 edges to [[_COMMUNITY_MCPInspector]]
- 2 edges to [[_COMMUNITY_test_trust_manager.py]]
- 2 edges to [[_COMMUNITY_KillSwitchMonitor]]
- 2 edges to [[_COMMUNITY_SOCWebSocketHandler]]
- 2 edges to [[_COMMUNITY_lifespan.py]]
- 2 edges to [[_COMMUNITY_The 8D Investigation Process]]
- 2 edges to [[_COMMUNITY_.agentsskillsi-crSKILL]]
- 1 edge to [[_COMMUNITY_Community 1662]]
- 1 edge to [[_COMMUNITY_DraftEntry]]
- 1 edge to [[_COMMUNITY_hermesskillsi-bsREADME]]
- 1 edge to [[_COMMUNITY_browser-extensionmanifest.json]]
- 1 edge to [[_COMMUNITY_chatbotmain.py]]
- 1 edge to [[_COMMUNITY_voice_task]]
- 1 edge to [[_COMMUNITY_Coding Agent (bash-first)]]
- 1 edge to [[_COMMUNITY__process_inbound()]]
- 1 edge to [[_COMMUNITY_Validation Runner Specialist]]
- 1 edge to [[_COMMUNITY_UserSession]]
- 1 edge to [[_COMMUNITY_graphify reference extra exports and benchmark]]
- 1 edge to [[_COMMUNITY_test_forward_stream.py]]
- 1 edge to [[_COMMUNITY_GatewayEmailService]]
- 1 edge to [[_COMMUNITY_TestDockerEngine]]

## Top bridge nodes
- [[UserSessionManager]] - degree 142, connects to 29 communities
- [[test_session_isolation.py]] - degree 8, connects to 5 communities
- [[TestSessionIsolationEndToEnd]] - degree 10, connects to 3 communities
- [[TestFilterOutboundResponse]] - degree 9, connects to 3 communities
- [[TestExtractFilePaths]] - degree 8, connects to 3 communities