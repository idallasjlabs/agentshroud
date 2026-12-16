---
type: community
members: 25
---

# TestPrivateContentDetection

**Members:** 25 nodes

## Members
- [[dot-_strip_private_content()]] - code - gateway/security/shared_memory.py
- [[dot-append_to_user_memory()]] - code - gateway/security/shared_memory.py
- [[dot-contains_private_content()]] - code - gateway/security/shared_memory.py
- [[dot-get_group_memory()]] - code - gateway/security/shared_memory.py
- [[dot-get_merged_memory_for_user()]] - code - gateway/security/shared_memory.py
- [[dot-get_topic_scoped_memory()]] - code - gateway/security/shared_memory.py
- [[dot-get_user_memory()]] - code - gateway/security/shared_memory.py
- [[dot-is_owner()_3]] - code - gateway/security/rbac_config.py
- [[dot-test_clean_text_not_flagged()]] - code - gateway/tests/test_shared_memory.py
- [[dot-test_collaborator_gets_filtered_group_memory()]] - code - gateway/tests/test_shared_memory.py
- [[dot-test_detects_api_key_pattern()]] - code - gateway/tests/test_shared_memory.py
- [[dot-test_detects_bearer_token()]] - code - gateway/tests/test_shared_memory.py
- [[dot-test_detects_private_section_header()]] - code - gateway/tests/test_shared_memory.py
- [[dot-test_owner_gets_unfiltered_group_memory()]] - code - gateway/tests/test_shared_memory.py
- [[dot-test_strip_private_content_redacts_api_key()]] - code - gateway/tests/test_shared_memory.py
- [[dot-test_strip_private_section()]] - code - gateway/tests/test_shared_memory.py
- [[Append content to user's private memory file. Authorization (RT-5, WS-E HIGH)…]] - rationale - gateway/security/shared_memory.py
- [[Build merged memory context for bot prompt injection. Includes 1. User's own…]] - rationale - gateway/security/shared_memory.py
- [[Check if user is the owner (any platform).]] - rationale - gateway/security/rbac_config.py
- [[Read raw group shared memory. Returns empty string if not yet created.]] - rationale - gateway/security/shared_memory.py
- [[Read raw private memory for a user. Args user_id The user whose memory to…]] - rationale - gateway/security/shared_memory.py
- [[Remove private-looking content from shared memory before serving to non-owner…]] - rationale - gateway/security/shared_memory.py
- [[Return True if text contains patterns matching privatesensitive content.]] - rationale - gateway/security/shared_memory.py
- [[Return memory from groups whose focus_topics match the query text. For…]] - rationale - gateway/security/shared_memory.py
- [[TestPrivateContentDetection]] - code - gateway/tests/test_shared_memory.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/TestPrivateContentDetection
SORT file.name ASC
```

## Connections to other communities
- 11 edges to [[_COMMUNITY_RBACConfig]]
- 1 edge to [[_COMMUNITY_GroupWorkspaceManager]]

## Top bridge nodes
- [[dot-is_owner()_3]] - degree 7, connects to 2 communities
- [[TestPrivateContentDetection]] - degree 10, connects to 1 community
- [[dot-contains_private_content()]] - degree 8, connects to 1 community
- [[dot-get_merged_memory_for_user()]] - degree 8, connects to 1 community
- [[dot-get_topic_scoped_memory()]] - degree 8, connects to 1 community
