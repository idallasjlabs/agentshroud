---
type: community
members: 5
---

# Incident Classification System

**Members:** 5 nodes

## Members
- [[sunday_docker_conns()]] - code - scripts/lib/sunday-scan.sh
- [[sunday_ensure_vm_network()]] - code - scripts/lib/sunday-scan.sh
- [[sunday_prepare_dev_branch()]] - code - scripts/lib/sunday-scan.sh
- [[sunday_timeout()]] - code - scripts/lib/sunday-scan.sh
- [[sunday_vm_http_code()]] - code - scripts/lib/sunday-scan.sh

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Incident_Classification_System
SORT file.name ASC
```

## Connections to other communities
- 5 edges to [[_COMMUNITY_TestMultiTurnTracker]]
- 1 edge to [[_COMMUNITY_Mode A — Single task]]
- 1 edge to [[_COMMUNITY_3. Viewing Audit Logs]]

## Top bridge nodes
- [[sunday_timeout()]] - degree 7, connects to 3 communities
- [[sunday_docker_conns()]] - degree 2, connects to 1 community
- [[sunday_prepare_dev_branch()]] - degree 2, connects to 1 community
- [[sunday_vm_http_code()]] - degree 2, connects to 1 community
- [[sunday_ensure_vm_network()]] - degree 2, connects to 1 community