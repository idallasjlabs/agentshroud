---
source_file: "docs/diagrams/images/diagram-14-logic-flow.svg"
type: "concept"
community: "ToolChainAnalyzer.analyze_tool_call"
tags:
  - graphify/concept
  - graphify/EXTRACTED
  - community/ToolChainAnalyzeranalyze_tool_call
---

# Isaiah decides (approved / rejected / timeout)

## Connections
- [[Approval queue (notify Isaiah via Telegram, wait up to 1 hour)]] - `calls` [EXTRACTED]
- [[Execute action via HTTP CONNECT proxy]] - `calls` [EXTRACTED]

#graphify/concept #graphify/EXTRACTED #community/ToolChainAnalyzeranalyze_tool_call