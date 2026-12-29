---
type: "relationship"
date: "2026-12-29T16:21:45.699747+00:00"
question: "What is the exact relationship between gen-code-graph.sh and the Obsidian code-architecture vault?"
contributor: "graphify"
---

# Q: What is the exact relationship between gen-code-graph.sh and the Obsidian code-architecture vault?

## Answer

REAL: scripts/gen-code-graph.sh writes .obsidian-vaults/code-architecture/ (modules/, git-log/, adr/). Now stated in a comment (SCRUM-865). It scans $REPO/src, which does not exist, and CLAUDE.md's knowledge map names .obsidian-vaults/agentshroud-code-architecture/; follow-up on SCRUM-865.