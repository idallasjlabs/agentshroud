---
type: community
members: 10
---

# export-telegram-history.py

**Members:** 10 nodes

## Members
- [[Export full Telegram chat history with a contactbot to JSONL. Requirements…]] - rationale - scripts/export-telegram-history.py
- [[Parse --since into a UTC-aware datetime. Accepts 'YYYY-MM-DD' or 'YYYY-MM-DD…_1]] - rationale - scripts/export-telegram-history.py
- [[Path_26]] - code
- [[_parse_since()_1]] - code - scripts/export-telegram-history.py
- [[_require_env()]] - code - scripts/export-telegram-history.py
- [[_serialize()]] - code - scripts/export-telegram-history.py
- [[datetime_2]] - code
- [[export()]] - code - scripts/export-telegram-history.py
- [[export-telegram-history.py]] - code - scripts/export-telegram-history.py
- [[main()_18]] - code - scripts/export-telegram-history.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/export-telegram-historypy
SORT file.name ASC
```

## Connections to other communities
- 2 edges to [[_COMMUNITY_export-bot-conversations.py]]
- 1 edge to [[_COMMUNITY_export-email-reports.py]]

## Top bridge nodes
- [[_parse_since()_1]] - degree 6, connects to 2 communities
- [[export()]] - degree 7, connects to 1 community
