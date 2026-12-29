---
source_file: "docs/diagrams/images/diagram-22-dependency-graph.svg"
type: "concept"
community: "hermes/skills/i-incident-response/SKILL.md"
tags:
  - graphify/concept
  - graphify/EXTRACTED
  - community/hermes/skills/i-incident-response/SKILLmd
---

# agentshroud-bot container (starts after gateway healthy)

## Connections
- [[agentshroud-gateway container (starts first)]] - `calls` [EXTRACTED]
- [[docker-agentshroud image (FROM node22-bookworm-slim)]] - `calls` [EXTRACTED]

#graphify/concept #graphify/EXTRACTED #community/hermes/skills/i-incident-response/SKILLmd