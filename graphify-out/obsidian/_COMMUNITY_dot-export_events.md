---
type: community
members: 10
---

# .export_events

**Members:** 10 nodes

## Members
- [[dot-_export_cef()]] - code - gateway/security/audit_export.py
- [[dot-_export_json()]] - code - gateway/security/audit_export.py
- [[dot-_export_jsonld()]] - code - gateway/security/audit_export.py
- [[dot-export_events()]] - code - gateway/security/audit_export.py
- [[Export audit events in the specified format. Args start_time ISO timestamp to…]] - rationale - gateway/security/audit_export.py
- [[Export events in Common Event Format (CEF). CEF Format CEFVersionDevice…]] - rationale - gateway/security/audit_export.py
- [[Export events in JSON-LD format with security ontology.]] - rationale - gateway/security/audit_export.py
- [[Export events in standard JSON format.]] - rationale - gateway/security/audit_export.py
- [[TextIO]] - code
- [[escape_cef()]] - code - gateway/security/audit_export.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/export_events
SORT file.name ASC
```

## Connections to other communities
- 4 edges to [[_COMMUNITY_AuditExporter]]
- 3 edges to [[_COMMUNITY_AuditEvent]]

## Top bridge nodes
- [[dot-_export_cef()]] - degree 5, connects to 2 communities
- [[dot-_export_json()]] - degree 4, connects to 2 communities
- [[dot-_export_jsonld()]] - degree 4, connects to 2 communities
- [[dot-export_events()]] - degree 6, connects to 1 community
