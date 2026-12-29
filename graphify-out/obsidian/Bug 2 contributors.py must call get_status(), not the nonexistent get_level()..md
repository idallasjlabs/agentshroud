---
source_file: "gateway/tests/test_soc_contributors.py"
type: "rationale"
community: ".claude/settings.json (hook + permission wiring)"
location: "L33"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/claude/settingsjson_hook__permission_wiring
---

# Bug 2: contributors.py must call get_status(), not the nonexistent get_level().

## Connections
- [[TestLockdownLevelWiring]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/claude/settingsjson_hook__permission_wiring