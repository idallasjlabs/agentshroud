---
type: community
members: 4
---

# TestServiceManagerImport

**Members:** 4 nodes

## Members
- [[dot-test_import()]] - code - gateway/tests/test_soc_services.py
- [[dot-test_instantiate_without_engine()]] - code - gateway/tests/test_soc_services.py
- [[TestServiceManagerImport]] - code - gateway/tests/test_soc_services.py
- [[Verify ServiceManager can be imported without a running container engine.]] - rationale - gateway/tests/test_soc_services.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/TestServiceManagerImport
SORT file.name ASC
```

## Connections to other communities
- 2 edges to [[_COMMUNITY_ServiceManager]]
- 1 edge to [[_COMMUNITY_socmodels.py]]

## Top bridge nodes
- [[TestServiceManagerImport]] - degree 5, connects to 2 communities
- [[dot-test_instantiate_without_engine()]] - degree 2, connects to 1 community
