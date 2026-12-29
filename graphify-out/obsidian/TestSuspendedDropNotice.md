---
source_file: "gateway/tests/test_progressive_lockdown.py"
type: "code"
community: "test_scorecard_integrity.py"
location: "L260"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/test_scorecard_integritypy
---

# TestSuspendedDropNotice

## Connections
- [[.test_owner_messages_pass_despite_collab_suspension()]] - `method` [EXTRACTED]
- [[.test_suspended_drop_notice_respects_cooldown()]] - `method` [EXTRACTED]
- [[.test_suspended_user_gets_drop_notice()]] - `method` [EXTRACTED]
- [[FalcoAlertWatcher]] - `uses` [INFERRED]
- [[LockdownLevel_1]] - `uses` [INFERRED]
- [[ProgressiveLockdown]] - `uses` [INFERRED]
- [[TelegramAPIProxy]] - `uses` [INFERRED]
- [[Verify suspended users get a drop notice (rate-limited to avoid spam).]] - `rationale_for` [EXTRACTED]
- [[test_progressive_lockdown.py]] - `contains` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/test_scorecard_integritypy