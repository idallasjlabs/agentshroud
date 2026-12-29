---
type: community
members: 12
---

# Currently Unmitigable Residual Class

**Members:** 12 nodes

## Members
- [[._contains_env_access_patterns()]] - code - gateway/security/env_guard.py
- [[._looks_like_credential()]] - code - gateway/security/env_guard.py
- [[._record_leakage()]] - code - gateway/security/env_guard.py
- [[.check_command_execution()]] - code - gateway/security/env_guard.py
- [[.check_file_access()]] - code - gateway/security/env_guard.py
- [[.scrub_command_output()]] - code - gateway/security/env_guard.py
- [[Check if a value looks like a credential.]] - rationale - gateway/security/env_guard.py
- [[Check if command contains patterns that could access environment.]] - rationale - gateway/security/env_guard.py
- [[Check if command execution should be blocked to prevent environment leakage.]] - rationale - gateway/security/env_guard.py
- [[Check if file access should be blocked to prevent environment leakage.]] - rationale - gateway/security/env_guard.py
- [[Record a detected environment leakage.]] - rationale - gateway/security/env_guard.py
- [[Scrub environment variables and API keys from command output.          Args]] - rationale - gateway/security/env_guard.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Currently_Unmitigable_Residual_Class
SORT file.name ASC
```

## Connections to other communities
- 6 edges to [[_COMMUNITY_Canvas Skill]]
- 2 edges to [[_COMMUNITY_SecureBrowser]]

## Top bridge nodes
- [[._record_leakage()]] - degree 6, connects to 2 communities
- [[.check_command_execution()]] - degree 5, connects to 2 communities
- [[.scrub_command_output()]] - degree 4, connects to 1 community
- [[.check_file_access()]] - degree 3, connects to 1 community
- [[._contains_env_access_patterns()]] - degree 3, connects to 1 community