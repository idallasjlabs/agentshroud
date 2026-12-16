---
type: community
members: 10
---

# AuditExportConfig

**Members:** 10 nodes

## Members
- [[dot-__init__()_29]] - code - gateway/security/audit_export.py
- [[dot-__init__()_30]] - code - gateway/security/audit_export.py
- [[dot-_default_jsonld_context()]] - code - gateway/security/audit_export.py
- [[dot-export_config()]] - code - gateway/tests/test_audit_export.py
- [[AuditExportConfig]] - code - gateway/security/audit_export.py
- [[Configuration for audit export functionality.]] - rationale - gateway/security/audit_export.py
- [[Create test export configuration.]] - rationale - gateway/tests/test_audit_export.py
- [[Default JSON-LD context for security ontology.]] - rationale - gateway/security/audit_export.py
- [[Export tamper-evident audit events in SOCSIEM formats.]] - rationale - gateway/ingest_api/main.py
- [[soc_export()]] - code - gateway/ingest_api/main.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/AuditExportConfig
SORT file.name ASC
```

## Connections to other communities
- 4 edges to [[_COMMUNITY_AuditExporter]]
- 2 edges to [[_COMMUNITY_ingest_apimain.py]]
- 2 edges to [[_COMMUNITY_AuditEvent]]
- 2 edges to [[_COMMUNITY_AuditStore]]
- 2 edges to [[_COMMUNITY_AuthRequired]]

## Top bridge nodes
- [[AuditExportConfig]] - degree 10, connects to 3 communities
- [[soc_export()]] - degree 6, connects to 3 communities
- [[dot-export_config()]] - degree 4, connects to 2 communities
- [[dot-__init__()_30]] - degree 3, connects to 2 communities
