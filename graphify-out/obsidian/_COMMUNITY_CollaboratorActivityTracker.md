---
type: community
members: 46
---

# CollaboratorActivityTracker

**Members:** 46 nodes

## Members
- [[dot-__init__()_163]] - code - gateway/security/collaborator_tracker.py
- [[dot-_append_contributor_log()]] - code - gateway/security/collaborator_tracker.py
- [[dot-_coerce_timestamp()]] - code - gateway/security/collaborator_tracker.py
- [[dot-_normalize_preview()]] - code - gateway/security/collaborator_tracker.py
- [[dot-_normalize_username()]] - code - gateway/security/collaborator_tracker.py
- [[dot-get_activity()]] - code - gateway/security/collaborator_tracker.py
- [[dot-get_activity_summary()]] - code - gateway/security/collaborator_tracker.py
- [[dot-get_health()_1]] - code - gateway/security/collaborator_tracker.py
- [[dot-record_activity()]] - code - gateway/security/collaborator_tracker.py
- [[dot-test_failed_write_makes_unhealthy()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[dot-test_initial_state_healthy()]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[Append one activity entry for any tracked collaborator or the owner. Args…]] - rationale - gateway/security/collaborator_tracker.py
- [[Best-effort float timestamp coercion for resilient log reads.]] - rationale - gateway/security/collaborator_tracker.py
- [[CollaboratorActivityTracker]] - code - gateway/security/collaborator_tracker.py
- [[CollaboratorActivityTracker.get_health() must return accurate counters.]] - rationale - gateway/tests/test_telegram_proxy_outbound.py
- [[Create a fake contributor markdown file for the given uid.]] - rationale - gateway/tests/test_lifespan_prune.py
- [[Gateway-level collaborator activity tracker. Logs every non-owner message from…]] - rationale - gateway/security/collaborator_tracker.py
- [[Mirror activity into workspace contributor logs used by daily digests.]] - rationale - gateway/security/collaborator_tracker.py
- [[Normalize previews to single-line safe text for JSONL + markdown mirrors.]] - rationale - gateway/security/collaborator_tracker.py
- [[Normalize username for safe contributor-log tokenization.]] - rationale - gateway/security/collaborator_tracker.py
- [[Owner's Telegram first_name with pipe chars is replaced by owner_display_name.]] - rationale - gateway/tests/test_collaborator_tracker.py
- [[Path_47]] - code
- [[Path_48]] - code
- [[Real-UID markdown files must never be deleted by the prune pass.]] - rationale - gateway/tests/test_lifespan_prune.py
- [[Return True when uid looks like a test fixture that should be silently dropped.…]] - rationale - gateway/security/collaborator_tracker.py
- [[Return a health snapshot suitable for statusdetail.]] - rationale - gateway/security/collaborator_tracker.py
- [[Return activity entries sorted newest-first. Args since Unix timestamp — only…]] - rationale - gateway/security/collaborator_tracker.py
- [[Return aggregated statistics over all recorded activity. Returns Dict with…]] - rationale - gateway/security/collaborator_tracker.py
- [[Run the same markdown-prune logic as lifespan.py and return pruned count.]] - rationale - gateway/tests/test_lifespan_prune.py
- [[Startup prune must remove fixture markdown files from every contributor dir.]] - rationale - gateway/tests/test_lifespan_prune.py
- [[TestTrackerGetHealth]] - code - gateway/tests/test_telegram_proxy_outbound.py
- [[Tests for startup markdown contributor-log pruning (Bug B). Verifies that on…]] - rationale - gateway/tests/test_lifespan_prune.py
- [[Tracks collaborator messages at the gateway level. Records every inbound…]] - rationale - gateway/security/collaborator_tracker.py
- [[_is_fixture_uid()]] - code - gateway/security/collaborator_tracker.py
- [[_make_md()]] - code - gateway/tests/test_lifespan_prune.py
- [[_prune_fixture_markdown()]] - code - gateway/tests/test_lifespan_prune.py
- [[collaborator_tracker.py]] - code - gateway/security/collaborator_tracker.py
- [[parametrize_21]] - code
- [[test_is_fixture_uid_blocks_short_numeric()]] - code - gateway/tests/test_lifespan_prune.py
- [[test_is_fixture_uid_blocks_test_user_prefix()]] - code - gateway/tests/test_lifespan_prune.py
- [[test_is_fixture_uid_passes_real_uids()]] - code - gateway/tests/test_lifespan_prune.py
- [[test_lifespan_prune.py]] - code - gateway/tests/test_lifespan_prune.py
- [[test_owner_display_name_overrides_pipe()]] - code - gateway/tests/test_collaborator_tracker.py
- [[test_prune_keeps_real_uid_markdown()]] - code - gateway/tests/test_lifespan_prune.py
- [[test_prune_walks_all_contributor_dirs()]] - code - gateway/tests/test_lifespan_prune.py
- [[test_unknown_user_recorded_when_dynamic_tracking_enabled()]] - code - gateway/tests/test_collaborator_tracker.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/CollaboratorActivityTracker
SORT file.name ASC
```

## Connections to other communities
- 8 edges to [[_COMMUNITY_test_collaborator_tracker.py]]
- 3 edges to [[_COMMUNITY_lifespan.py]]
- 2 edges to [[_COMMUNITY_test_telegram_proxy_outbound.py]]

## Top bridge nodes
- [[CollaboratorActivityTracker]] - degree 28, connects to 3 communities
- [[_is_fixture_uid()]] - degree 9, connects to 1 community
- [[TestTrackerGetHealth]] - degree 5, connects to 1 community
- [[collaborator_tracker.py]] - degree 5, connects to 1 community
- [[test_owner_display_name_overrides_pipe()]] - degree 3, connects to 1 community
