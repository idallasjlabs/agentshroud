---
type: community
members: 83
---

# GroupApprovalRouter

**Members:** 83 nodes

## Members
- [[.__call__()_5]] - code - gateway/tests/test_cron_state_monitor.py
- [[.__call__()_6]] - code - gateway/tests/test_cron_state_monitor.py
- [[.__init__()_80]] - code - gateway/security/cron_state_monitor.py
- [[.__init__()_158]] - code - gateway/tests/test_cron_state_monitor.py
- [[.__init__()_159]] - code - gateway/tests/test_cron_state_monitor.py
- [[._append_history()]] - code - gateway/security/cron_state_monitor.py
- [[._dispatch_aggregate()]] - code - gateway/security/cron_state_monitor.py
- [[._episode_id()]] - code - gateway/security/cron_state_monitor.py
- [[._evaluate()]] - code - gateway/security/cron_state_monitor.py
- [[._history_path()]] - code - gateway/security/cron_state_monitor.py
- [[._load_history_state()]] - code - gateway/security/cron_state_monitor.py
- [[._mon()]] - code - gateway/tests/test_cron_state_monitor.py
- [[._record_run()]] - code - gateway/security/cron_state_monitor.py
- [[._run()_1]] - code - gateway/security/cron_state_monitor.py
- [[._safe_dispatch()]] - code - gateway/security/cron_state_monitor.py
- [[._save_history_state()]] - code - gateway/security/cron_state_monitor.py
- [[.check()_3]] - code - gateway/security/cron_state_monitor.py
- [[.parse_store()]] - code - gateway/security/cron_state_monitor.py
- [[.start()_2]] - code - gateway/security/cron_state_monitor.py
- [[.stop()_9]] - code - gateway/security/cron_state_monitor.py
- [[.test_alert_ids_stable_per_job_episode()]] - code - gateway/tests/test_cron_state_monitor.py
- [[.test_bot_controlled_text_cannot_forge_lines_or_leak_tokens()]] - code - gateway/tests/test_cron_state_monitor.py
- [[.test_bot_name_cannot_escape_history_dir()]] - code - gateway/tests/test_cron_state_monitor.py
- [[.test_corrupt_file_returns_empty()]] - code - gateway/tests/test_cron_state_monitor.py
- [[.test_disabled_and_never_run_jobs_write_nothing()]] - code - gateway/tests/test_cron_state_monitor.py
- [[.test_disabled_jobs_ignored()]] - code - gateway/tests/test_cron_state_monitor.py
- [[.test_dispatch_failure_does_not_raise()]] - code - gateway/tests/test_cron_state_monitor.py
- [[.test_each_run_is_logged_once_with_start_and_result()]] - code - gateway/tests/test_cron_state_monitor.py
- [[.test_first_sight_failing_alerts_once()]] - code - gateway/tests/test_cron_state_monitor.py
- [[.test_flood_capped_with_aggregate_alert()]] - code - gateway/tests/test_cron_state_monitor.py
- [[.test_hermes_jobs_reach_critical_via_observed_runs()]] - code - gateway/tests/test_cron_state_monitor.py
- [[.test_history_path_rejects_escape()]] - code - gateway/tests/test_cron_state_monitor.py
- [[.test_job_name_capped_in_alert()]] - code - gateway/tests/test_cron_state_monitor.py
- [[.test_malformed_consecutive_errors_does_not_blind_store()]] - code - gateway/tests/test_cron_state_monitor.py
- [[.test_missing_file_returns_empty()]] - code - gateway/tests/test_cron_state_monitor.py
- [[.test_multiple_stores_checked()]] - code - gateway/tests/test_cron_state_monitor.py
- [[.test_new_run_appends_and_failures_carry_the_error()]] - code - gateway/tests/test_cron_state_monitor.py
- [[.test_no_history_dir_means_no_files()]] - code - gateway/tests/test_cron_state_monitor.py
- [[.test_ok_jobs_not_failing()]] - code - gateway/tests/test_cron_state_monitor.py
- [[.test_ok_to_fail_dispatches_high_alert()]] - code - gateway/tests/test_cron_state_monitor.py
- [[.test_openclaw_epoch_ms_run_time_is_converted()]] - code - gateway/tests/test_cron_state_monitor.py
- [[.test_oversized_store_skipped()]] - code - gateway/tests/test_cron_state_monitor.py
- [[.test_parses_hermes_schema()]] - code - gateway/tests/test_cron_state_monitor.py
- [[.test_parses_openclaw_schema()]] - code - gateway/tests/test_cron_state_monitor.py
- [[.test_recovery_refail_realerts_through_real_dedup()]] - code - gateway/tests/test_cron_state_monitor.py
- [[.test_recovery_resets_alerting()]] - code - gateway/tests/test_cron_state_monitor.py
- [[.test_repeated_failure_escalates_to_critical()]] - code - gateway/tests/test_cron_state_monitor.py
- [[.test_restart_does_not_duplicate()]] - code - gateway/tests/test_cron_state_monitor.py
- [[.test_size_cap_keeps_one_older_copy()]] - code - gateway/tests/test_cron_state_monitor.py
- [[.test_start_is_idempotent()]] - code - gateway/tests/test_cron_state_monitor.py
- [[.test_status_mapping()]] - code - gateway/tests/test_cron_state_monitor.py
- [[.test_unwritable_history_never_breaks_alerting()]] - code - gateway/tests/test_cron_state_monitor.py
- [[Append a newly seen run to the bot's history file.  Never raises.]] - rationale - gateway/security/cron_state_monitor.py
- [[CronStateMonitor]] - code - gateway/security/cron_state_monitor.py
- [[Evaluate one job.  Returns 1 if a NEW episode was alerted.          Flood guard]] - rationale - gateway/security/cron_state_monitor.py
- [[JobState]] - code - gateway/security/cron_state_monitor.py
- [[Mimics AlertDispatcher's id-based 24h dedup — the real downstream.]] - rationale - gateway/tests/test_cron_state_monitor.py
- [[Normalized view of one bot cron job.]] - rationale - gateway/security/cron_state_monitor.py
- [[One poll pass over all stores.  Never raises.]] - rationale - gateway/security/cron_state_monitor.py
- [[One printable line, no quotesbackslashes, tokens masked, capped.]] - rationale - gateway/security/cron_state_monitor.py
- [[Path_13]] - code - gateway/security/cron_state_monitor.py
- [[Poll bot cron stores; dispatch AlertDispatcher alerts on failures.]] - rationale - gateway/security/cron_state_monitor.py
- [[Read one bot's cron store; tolerate absencecorruption.]] - rationale - gateway/security/cron_state_monitor.py
- [[Resolve ``name`` inside the history directory (CWE-22 guard).]] - rationale - gateway/security/cron_state_monitor.py
- [[SCRUM-860 append-only, size-capped run history per bot.      jobs.json keeps on]] - rationale - gateway/tests/test_cron_state_monitor.py
- [[Start the poll loop as an asyncio task (idempotent).]] - rationale - gateway/security/cron_state_monitor.py
- [[Store run time (ISO string or epoch ms) → ``%Y-%m-%dT%H%M%S%z`` UTC.]] - rationale - gateway/security/cron_state_monitor.py
- [[Task]] - code - gateway/security/cron_state_monitor.py
- [[TestAdversarial]] - code - gateway/tests/test_cron_state_monitor.py
- [[TestParsing]] - code - gateway/tests/test_cron_state_monitor.py
- [[TestRunHistory]] - code - gateway/tests/test_cron_state_monitor.py
- [[TestTransitions]] - code - gateway/tests/test_cron_state_monitor.py
- [[_DedupDispatchFake]] - code - gateway/tests/test_cron_state_monitor.py
- [[_DispatchSpy]] - code - gateway/tests/test_cron_state_monitor.py
- [[_clean()]] - code - gateway/security/cron_state_monitor.py
- [[_hermes_job()]] - code - gateway/tests/test_cron_state_monitor.py
- [[_hermes_store()]] - code - gateway/tests/test_cron_state_monitor.py
- [[_oc_job()]] - code - gateway/tests/test_cron_state_monitor.py
- [[_openclaw_store()]] - code - gateway/tests/test_cron_state_monitor.py
- [[_run_stamp()]] - code - gateway/security/cron_state_monitor.py
- [[cron_state_monitor.py]] - code - gateway/security/cron_state_monitor.py
- [[test_cron_state_monitor.py]] - code - gateway/tests/test_cron_state_monitor.py
- [[test_poll_loop_runs_and_stops()]] - code - gateway/tests/test_cron_state_monitor.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/GroupApprovalRouter
SORT file.name ASC
```

## Connections to other communities
- 2 edges to [[_COMMUNITY_MiddlewareManager]]
- 1 edge to [[_COMMUNITY_gateway service (prod, sole egress point, 75-mod]]
- 1 edge to [[_COMMUNITY_test_jira_dev_ticket.py]]

## Top bridge nodes
- [[Task]] - degree 3, connects to 2 communities
- [[CronStateMonitor]] - degree 47, connects to 1 community