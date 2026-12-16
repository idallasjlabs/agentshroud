---
type: community
members: 11
---

# export-email-reports.py

**Members:** 11 nodes

## Members
- [[Export dated competitive-report .md files (the source content actually emailed…]] - rationale - scripts/export-email-reports.py
- [[Parse --since into a UTC-aware datetime. Accepts 'YYYY-MM-DD' or 'YYYY-MM-DD…]] - rationale - scripts/export-email-reports.py
- [[Path_11]] - code
- [[Why report .md source files stand in for a missing sent-mail ledger]] - rationale - scripts/export-email-reports.py
- [[_list_report_files()]] - code - scripts/export-email-reports.py
- [[_parse_since()]] - code - scripts/export-email-reports.py
- [[_report_date()]] - code - scripts/export-email-reports.py
- [[datetime]] - code
- [[export-email-reports.py]] - code - scripts/export-email-reports.py
- [[export_bot()]] - code - scripts/export-email-reports.py
- [[main()_6]] - code - scripts/export-email-reports.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/export-email-reportspy
SORT file.name ASC
```

## Connections to other communities
- 1 edge to [[_COMMUNITY_export-bot-conversations.py]]
- 1 edge to [[_COMMUNITY_export-telegram-history.py]]

## Top bridge nodes
- [[_parse_since()]] - degree 6, connects to 2 communities
