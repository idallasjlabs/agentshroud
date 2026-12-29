---
type: "relationship"
date: "2026-12-29T16:21:46.012510+00:00"
question: "What is the exact relationship between AgentShroud Security Architecture and NFKC Normalization?"
contributor: "graphify"
---

# Q: What is the exact relationship between AgentShroud Security Architecture and NFKC Normalization?

## Answer

REAL, and the doc was wrong: security-architecture.md Layer 2 said NFC, but gateway/security/input_normalizer.py:42 uses NFKC (also a2a_policy.py:171). Doc corrected to NFKC with a glossary link (SCRUM-865).