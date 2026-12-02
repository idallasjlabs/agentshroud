---
source_file: "gateway/soc/contributors.py"
type: "code"
community: "Community 301"
location: "L24"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/Community_301
---

# ContributorManager

## Connections
- [[.__init__()_143]] - `method` [EXTRACTED]
- [[._build_record()]] - `method` [EXTRACTED]
- [[._ensure_rbac()]] - `method` [EXTRACTED]
- [[._ensure_teams()]] - `method` [EXTRACTED]
- [[._load_paused_ids()]] - `method` [EXTRACTED]
- [[.get_contributor()]] - `method` [EXTRACTED]
- [[.list_contributors()]] - `method` [EXTRACTED]
- [[.test_build_record_defaults_to_normal_when_no_lockdown_state()]] - `calls` [EXTRACTED]
- [[.test_build_record_does_not_crash_if_lockdown_missing()]] - `calls` [EXTRACTED]
- [[.test_build_record_prefers_app_wide_progressive_lockdown()]] - `calls` [EXTRACTED]
- [[.test_build_record_reports_real_lockdown_level()]] - `calls` [EXTRACTED]
- [[.test_build_record_reports_suspended_level()]] - `calls` [EXTRACTED]
- [[.test_list_contributors_populates_paused_per_user()]] - `calls` [EXTRACTED]
- [[.test_non_paused_user_reports_paused_false()]] - `calls` [EXTRACTED]
- [[.test_paused_is_independent_of_lockdown_level()]] - `calls` [EXTRACTED]
- [[.test_paused_user_reports_paused_true()]] - `calls` [EXTRACTED]
- [[Builds ContributorRecord instances from RBACConfig + TeamsConfig.]] - `rationale_for` [EXTRACTED]
- [[ContributorRecord]] - `uses` [INFERRED]
- [[Platform]] - `uses` [INFERRED]
- [[RBACConfig]] - `uses` [INFERRED]
- [[TestLockdownLevelWiring]] - `uses` [INFERRED]
- [[TestPausedFieldWiring]] - `uses` [INFERRED]
- [[contributors.py]] - `contains` [EXTRACTED]
- [[get_user()]] - `uses` [INFERRED]
- [[list_users()]] - `uses` [INFERRED]
- [[socrouter.py]] - `imports` [EXTRACTED]
- [[test_soc_contributors.py]] - `imports` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/Community_301