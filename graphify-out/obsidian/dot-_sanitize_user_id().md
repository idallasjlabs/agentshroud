---
source_file: "gateway/security/path_isolation.py"
type: "code"
community: "._sanitize_user_id"
location: "L110"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/_sanitize_user_id
---

# ._sanitize_user_id()

## Connections
- [[dot-_check_cross_user_access()]] - `calls` [EXTRACTED]
- [[dot-_get_user_temp_dir()]] - `calls` [EXTRACTED]
- [[dot-cleanup_abandoned_directories()]] - `calls` [EXTRACTED]
- [[PathIsolationManager]] - `method` [EXTRACTED]
- [[Sanitize user ID to prevent path traversal attacks.]] - `rationale_for` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/_sanitize_user_id
