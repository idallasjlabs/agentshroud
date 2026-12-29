---
type: community
members: 8
---

# Restart Procedure

**Members:** 8 nodes

## Members
- [[.test_masks_bearer()]] - code - gateway/tests/test_agentshroud_manager.py
- [[.test_masks_password()]] - code - gateway/tests/test_agentshroud_manager.py
- [[.test_masks_token()]] - code - gateway/tests/test_agentshroud_manager.py
- [[.test_no_mask_short_values()]] - code - gateway/tests/test_agentshroud_manager.py
- [[.test_plain_text_unchanged()]] - code - gateway/tests/test_agentshroud_manager.py
- [[Mask sensitive credentials in text output.]] - rationale - gateway/tools/agentshroud_manager.py
- [[TestMaskCredentials]] - code - gateway/tests/test_agentshroud_manager.py
- [[mask_credentials()]] - code - gateway/tools/agentshroud_manager.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Restart_Procedure
SORT file.name ASC
```

## Connections to other communities
- 2 edges to [[_COMMUNITY_trivy_report.py]]
- 1 edge to [[_COMMUNITY__process_inbound()]]

## Top bridge nodes
- [[mask_credentials()]] - degree 8, connects to 1 community
- [[TestMaskCredentials]] - degree 6, connects to 1 community