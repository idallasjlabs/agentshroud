---
source_file: "scripts/sunday-upgrade-apply.sh"
type: "rationale"
community: "BaseModel"
location: "L822-L851"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/BaseModel
---

# Shared working-tree stability guard

## Connections
- [[_assert_head_unchanged()]] - `rationale_for` [EXTRACTED]
- [[_record_head()]] - `rationale_for` [EXTRACTED]
- [[detects HEAD moving mid-run]] - `references` [EXTRACTED]
- [[phase_apply()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/BaseModel