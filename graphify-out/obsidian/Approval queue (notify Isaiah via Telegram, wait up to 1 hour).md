---
source_file: "docs/diagrams/images/diagram-14-logic-flow.svg"
type: "concept"
community: "ToolChainAnalyzer.analyze_tool_call"
tags:
  - graphify/concept
  - graphify/EXTRACTED
  - community/ToolChainAnalyzeranalyze_tool_call
---

# Approval queue (notify Isaiah via Telegram, wait up to 1 hour)

## Connections
- [[Isaiah decides (approved  rejected  timeout)]] - `calls` [EXTRACTED]
- [[Threat level (NONELOW, MEDIUM, HIGH)]] - `calls` [EXTRACTED]

#graphify/concept #graphify/EXTRACTED #community/ToolChainAnalyzeranalyze_tool_call