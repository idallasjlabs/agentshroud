---
type: community
members: 6
---

# _DropInvalidHTTPRequestFilter

**Members:** 6 nodes

## Members
- [[dot-filter()]] - code - gateway/ingest_api/lifespan.py
- [[dot-test_lifespan_uvicorn_warning_filter_drops_invalid_http_noise()]] - code - gateway/tests/test_config_validation.py
- [[Lifespan filter should suppress repeated malformed HTTP warning noise.]] - rationale - gateway/tests/test_config_validation.py
- [[LogRecord_1]] - code
- [[Suppress noisy uvicorn warning spam for malformed probe traffic.]] - rationale - gateway/ingest_api/lifespan.py
- [[_DropInvalidHTTPRequestFilter]] - code - gateway/ingest_api/lifespan.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/_DropInvalidHTTPRequestFilter
SORT file.name ASC
```

## Connections to other communities
- 1 edge to [[_COMMUNITY_TestConfigValidation]]
- 1 edge to [[_COMMUNITY_lifespan]]
- 1 edge to [[_COMMUNITY_test_config_validation.py]]
- 1 edge to [[_COMMUNITY_lifespan.py]]

## Top bridge nodes
- [[_DropInvalidHTTPRequestFilter]] - degree 6, connects to 3 communities
- [[dot-test_lifespan_uvicorn_warning_filter_drops_invalid_http_noise()]] - degree 3, connects to 1 community
