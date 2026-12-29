---
source_file: "gateway/tests/test_progressive_lockdown.py"
type: "code"
community: "test_scorecard_integrity.py"
location: "L606"
tags:
  - graphify/code
  - graphify/INFERRED
  - community/test_scorecard_integritypy
---

# TestLifespanWiring

## Connections
- [[.test_falco_critical_escalates_instance_shared_with_telegram()]] - `method` [EXTRACTED]
- [[.test_lifespan_sets_one_shared_instance_for_telegram_and_falco()]] - `method` [EXTRACTED]
- [[FalcoAlertWatcher]] - `uses` [INFERRED]
- [[LockdownLevel_1]] - `uses` [INFERRED]
- [[ProgressiveLockdown]] - `uses` [INFERRED]
- [[TelegramAPIProxy]] - `uses` [INFERRED]
- [[test_progressive_lockdown.py]] - `contains` [EXTRACTED]

#graphify/code #graphify/INFERRED #community/test_scorecard_integritypy