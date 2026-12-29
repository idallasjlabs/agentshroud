---
type: community
members: 2
---

# UI Face API Header

**Members:** 2 nodes

## Members
- [[Env-split cron reconciliation (AGENTSHROUD_PROD_CRON_KEEP)]] - rationale - docker/bots/hermes/init-config.sh
- [[Missing-secret visibility banner (expected secrets loop)]] - rationale - docker/bots/hermes/start.sh

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/UI_Face_API_Header
SORT file.name ASC
```
