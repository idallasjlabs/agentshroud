---
type: community
members: 4
---

# per_client_per_minute

**Members:** 4 nodes

## Members
- [[maximum_3]] - code - config/inbound-edge/schema.json
- [[minimum_2]] - code - config/inbound-edge/schema.json
- [[per_client_per_minute]] - code - config/inbound-edge/schema.json
- [[type_16]] - code - config/inbound-edge/schema.json

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/per_client_per_minute
SORT file.name ASC
```

## Connections to other communities
- 1 edge to [[_COMMUNITY_properties]]

## Top bridge nodes
- [[per_client_per_minute]] - degree 4, connects to 1 community
