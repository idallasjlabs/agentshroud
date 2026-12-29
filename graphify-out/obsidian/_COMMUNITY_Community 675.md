---
type: community
members: 13
---

# Community 675

**Members:** 13 nodes

## Members
- [[Build normalized scanner summary for SOCdashboard telemetry.]] - rationale - gateway/ingest_api/main.py
- [[Persist last scanner result and emit live event-bus telemetry.]] - rationale - gateway/ingest_api/main.py
- [[Return normalized scanner state + latest results for SOCdashboard views.]] - rationale - gateway/ingest_api/main.py
- [[Run ClamAV antivirus scan. Tries clamdscan (daemon) first, falls back to clamsca]] - rationale - gateway/ingest_api/main.py
- [[Run OpenSCAP XCCDF evaluation against the running container.]] - rationale - gateway/ingest_api/main.py
- [[Run Trivy vulnerability scan.]] - rationale - gateway/ingest_api/main.py
- [[Run all locally available security scanners and return consolidated results.]] - rationale - gateway/ingest_api/main.py
- [[_record_scanner_result()]] - code - gateway/ingest_api/main.py
- [[_scanner_summary()]] - code - gateway/ingest_api/main.py
- [[run_all_scanners()]] - code - gateway/ingest_api/main.py
- [[run_clamav_scan()]] - code - gateway/ingest_api/main.py
- [[run_openscap_scan()]] - code - gateway/ingest_api/main.py
- [[run_trivy_scan()]] - code - gateway/ingest_api/main.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Community_675
SORT file.name ASC
```

## Connections to other communities
- 6 edges to [[_COMMUNITY_Community 0]]
- 5 edges to [[_COMMUNITY_Community 2]]
- 3 edges to [[_COMMUNITY_Community 8]]
- 1 edge to [[_COMMUNITY_Community 198]]

## Top bridge nodes
- [[run_trivy_scan()]] - degree 6, connects to 3 communities
- [[run_clamav_scan()]] - degree 5, connects to 3 communities
- [[run_openscap_scan()]] - degree 5, connects to 3 communities
- [[_record_scanner_result()]] - degree 8, connects to 2 communities
- [[_scanner_summary()]] - degree 6, connects to 2 communities