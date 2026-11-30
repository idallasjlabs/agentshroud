---
type: community
members: 109
---

# test_mfa_guard.py

**Members:** 109 nodes

## Members
- [[NOTE Called within _lock context]] - rationale - gateway/approval_queue/queue.py
- [[dot-__init__()_221]] - code - gateway/approval_queue/queue.py
- [[dot-__init__()_222]] - code - gateway/security/mfa_guard.py
- [[dot-_append_audit_event()]] - code - gateway/approval_queue/queue.py
- [[dot-_decode_secret()]] - code - gateway/security/mfa_guard.py
- [[dot-_expire_stale()]] - code - gateway/approval_queue/queue.py
- [[dot-_load_pending_store()]] - code - gateway/approval_queue/queue.py
- [[dot-_persist_pending_store()]] - code - gateway/approval_queue/queue.py
- [[dot-_prune_used()]] - code - gateway/security/mfa_guard.py
- [[dot-_totp_for_counter()]] - code - gateway/security/mfa_guard.py
- [[dot-broadcast()_1]] - code - gateway/approval_queue/queue.py
- [[dot-cleanup_decided()]] - code - gateway/approval_queue/queue.py
- [[dot-connect()_2]] - code - gateway/approval_queue/queue.py
- [[dot-decide()_1]] - code - gateway/approval_queue/queue.py
- [[dot-disconnect()_1]] - code - gateway/approval_queue/queue.py
- [[dot-from_env()_2]] - code - gateway/security/mfa_guard.py
- [[dot-get_item()_2]] - code - gateway/approval_queue/queue.py
- [[dot-get_pending()_2]] - code - gateway/approval_queue/queue.py
- [[dot-is_required()]] - code - gateway/security/mfa_guard.py
- [[dot-submit()_1]] - code - gateway/approval_queue/queue.py
- [[dot-verify()_1]] - code - gateway/security/mfa_guard.py
- [[Accept a WebSocket connection and add to connected set Args websocket…]] - rationale - gateway/approval_queue/queue.py
- [[Add an action to the approval queue Args request Approval request from agent…]] - rationale - gateway/approval_queue/queue.py
- [[Any_86]] - code
- [[ApprovalQueue]] - code - gateway/approval_queue/queue.py
- [[Best-effort JSONL persistence for queue lifecycle events.]] - rationale - gateway/approval_queue/queue.py
- [[Build an MFAGuard from environment variables  Docker secret file. Recognized…]] - rationale - gateway/security/mfa_guard.py
- [[Check all pending items and expire those past timeout Returns List of expired…]] - rationale - gateway/approval_queue/queue.py
- [[Compute the RFC 6238 TOTP value for a specific time-step counter.]] - rationale - gateway/security/mfa_guard.py
- [[Decode a base32 secret; return b on emptyinvalid input.]] - rationale - gateway/security/mfa_guard.py
- [[Drop replay records older than the accepted window (bounded memory).]] - rationale - gateway/security/mfa_guard.py
- [[Fetch a single queue item by ID Args request_id Request UUID Returns…]] - rationale - gateway/approval_queue/queue.py
- [[Get all pending (not expired, not decided) items First expires any stale items.…]] - rationale - gateway/approval_queue/queue.py
- [[In-memory approval queue with WebSocket notifications Actions requiring…]] - rationale - gateway/approval_queue/queue.py
- [[Initialize approval queue Args config Approval queue configuration mfa_guard…]] - rationale - gateway/approval_queue/queue.py
- [[Load queue items from store file when present.]] - rationale - gateway/approval_queue/queue.py
- [[MFAGuard]] - code - gateway/security/mfa_guard.py
- [[MFAGuard — second factor for high-risk owner operations. SCRUM-93 · IEC 62443…]] - rationale - gateway/security/mfa_guard.py
- [[MFAResult]] - code - gateway/security/mfa_guard.py
- [[Outcome of an MFA verification. Attributes allowed True if the action may…]] - rationale - gateway/security/mfa_guard.py
- [[Persist queue items to disk for restart durability (best effort). Uses atomic…]] - rationale - gateway/approval_queue/queue.py
- [[Process an approval decision Args request_id Request UUID approved Whether…]] - rationale - gateway/approval_queue/queue.py
- [[Queue should restore persisted items from store file on startup.]] - rationale - gateway/tests/test_approval_queue.py
- [[Remove a WebSocket connection from connected set Args websocket WebSocket…]] - rationale - gateway/approval_queue/queue.py
- [[Remove decided (approvedrejectedexpired) items older than max_age_seconds.…]] - rationale - gateway/approval_queue/queue.py
- [[Return True if ``action_type`` requires a second factor right now. Two classes…]] - rationale - gateway/security/mfa_guard.py
- [[Send a JSON message to all connected WebSocket clients Silently removes clients…]] - rationale - gateway/approval_queue/queue.py
- [[Submit via the real tool-call path - action_type == f'tool_call_{tier}'.]] - rationale - gateway/tests/test_mfa_guard.py
- [[Tests for MFAGuard — second factor for high-risk owner operations. SCRUM-93 —…]] - rationale - gateway/tests/test_mfa_guard.py
- [[Verify a TOTP second factor for high-risk operations (fail-closed). Args…]] - rationale - gateway/security/mfa_guard.py
- [[Verify the second factor for a high-risk action. Args action_type The action…]] - rationale - gateway/security/mfa_guard.py
- [[WebSocket_8]] - code
- [[_none()]] - code - gateway/tests/test_mfa_guard.py
- [[_queue()]] - code - gateway/tests/test_mfa_guard.py
- [[_ref_totp()]] - code - gateway/tests/test_mfa_guard.py
- [[_submit_enhanced_high_risk()]] - code - gateway/tests/test_mfa_guard.py
- [[_submit_high_risk()]] - code - gateway/tests/test_mfa_guard.py
- [[_submit_tool_call()]] - code - gateway/tests/test_mfa_guard.py
- [[_truthy()]] - code - gateway/security/mfa_guard.py
- [[asyncio_86]] - code
- [[fixture_140]] - code
- [[mfa_guard.py]] - code - gateway/security/mfa_guard.py
- [[now()_11]] - code - gateway/tests/test_mfa_guard.py
- [[parametrize_31]] - code
- [[queue.py]] - code - gateway/approval_queue/queue.py
- [[spy()]] - code - gateway/tests/test_mfa_guard.py
- [[test_counter_below_zero_skipped()]] - code - gateway/tests/test_mfa_guard.py
- [[test_custom_high_risk_action_types()]] - code - gateway/tests/test_mfa_guard.py
- [[test_decide_mfa_disabled_approves_without_code()]] - code - gateway/tests/test_mfa_guard.py
- [[test_decide_mfa_enabled_invalid_code_denied()]] - code - gateway/tests/test_mfa_guard.py
- [[test_decide_mfa_enabled_missing_code_denied()]] - code - gateway/tests/test_mfa_guard.py
- [[test_decide_mfa_enabled_replayed_code_denied()]] - code - gateway/tests/test_mfa_guard.py
- [[test_decide_mfa_enabled_valid_code_approves()]] - code - gateway/tests/test_mfa_guard.py
- [[test_decide_reject_never_requires_mfa()]] - code - gateway/tests/test_mfa_guard.py
- [[test_disabled_allows_even_high_risk_with_no_code()]] - code - gateway/tests/test_mfa_guard.py
- [[test_disabled_by_default_allows_without_factor()]] - code - gateway/tests/test_mfa_guard.py
- [[test_empty_code_denies()]] - code - gateway/tests/test_mfa_guard.py
- [[test_enabled_without_secret_denies_fail_closed()]] - code - gateway/tests/test_mfa_guard.py
- [[test_enhanced_decide_missing_code_denied()]] - code - gateway/tests/test_mfa_guard.py
- [[test_enhanced_decide_missing_item_fail_closed()]] - code - gateway/tests/test_mfa_guard.py
- [[test_enhanced_decide_reject_no_mfa()]] - code - gateway/tests/test_mfa_guard.py
- [[test_enhanced_decide_valid_code_approves()]] - code - gateway/tests/test_mfa_guard.py
- [[test_enhanced_tool_call_critical_allowed_with_mfa()]] - code - gateway/tests/test_mfa_guard.py
- [[test_enhanced_tool_call_critical_blocked_without_mfa()]] - code - gateway/tests/test_mfa_guard.py
- [[test_enhanced_tool_call_high_allowed_with_mfa()]] - code - gateway/tests/test_mfa_guard.py
- [[test_enhanced_tool_call_high_blocked_without_mfa()]] - code - gateway/tests/test_mfa_guard.py
- [[test_enhanced_tool_call_medium_not_gated()]] - code - gateway/tests/test_mfa_guard.py
- [[test_expired_window_code_denies()]] - code - gateway/tests/test_mfa_guard.py
- [[test_from_env_bad_window_defaults_to_one()]] - code - gateway/tests/test_mfa_guard.py
- [[test_from_env_disabled_when_flag_unset()]] - code - gateway/tests/test_mfa_guard.py
- [[test_from_env_enabled_no_secret_warns()]] - code - gateway/tests/test_mfa_guard.py
- [[test_from_env_reads_secret_and_flag()]] - code - gateway/tests/test_mfa_guard.py
- [[test_from_env_reads_secret_file()]] - code - gateway/tests/test_mfa_guard.py
- [[test_from_env_unreadable_secret_file()]] - code - gateway/tests/test_mfa_guard.py
- [[test_invalid_base32_secret_treated_as_unconfigured()]] - code - gateway/tests/test_mfa_guard.py
- [[test_invalid_code_denies()]] - code - gateway/tests/test_mfa_guard.py
- [[test_is_required_tool_call_disabled_never_required()]] - code - gateway/tests/test_mfa_guard.py
- [[test_is_required_tool_call_tier_parsing()]] - code - gateway/tests/test_mfa_guard.py
- [[test_mfa_guard.py]] - code - gateway/tests/test_mfa_guard.py
- [[test_missing_code_denies_high_risk()]] - code - gateway/tests/test_mfa_guard.py
- [[test_non_high_risk_action_not_required()]] - code - gateway/tests/test_mfa_guard.py
- [[test_prune_used_drops_stale_entries()]] - code - gateway/tests/test_mfa_guard.py
- [[test_real_time_default_now()]] - code - gateway/tests/test_mfa_guard.py
- [[test_replayed_code_denies()]] - code - gateway/tests/test_mfa_guard.py
- [[test_store_restores_items_on_init()]] - code - gateway/tests/test_approval_queue.py
- [[test_uses_constant_time_compare()]] - code - gateway/tests/test_mfa_guard.py
- [[test_valid_totp_allows_high_risk()]] - code - gateway/tests/test_mfa_guard.py
- [[test_valid_totp_prev_window_allowed()]] - code - gateway/tests/test_mfa_guard.py
- [[test_wrong_length_code_denies()]] - code - gateway/tests/test_mfa_guard.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/test_mfa_guardpy
SORT file.name ASC
```

## Connections to other communities
- 32 edges to [[_COMMUNITY_EnhancedApprovalQueue]]
- 14 edges to [[_COMMUNITY_ApprovalRequest]]
- 8 edges to [[_COMMUNITY_SSHProxy]]
- 6 edges to [[_COMMUNITY_EdgeStore]]
- 5 edges to [[_COMMUNITY_PromptGuard]]
- 2 edges to [[_COMMUNITY_ingest_apiconfig.py]]
- 2 edges to [[_COMMUNITY_ingest_apimodels.py]]
- 1 edge to [[_COMMUNITY_run]]
- 1 edge to [[_COMMUNITY_ingest_apimain.py]]

## Top bridge nodes
- [[queue.py]] - degree 16, connects to 7 communities
- [[ApprovalQueue]] - degree 41, connects to 5 communities
- [[test_mfa_guard.py]] - degree 63, connects to 4 communities
- [[MFAGuard]] - degree 50, connects to 2 communities
- [[mfa_guard.py]] - degree 10, connects to 2 communities
