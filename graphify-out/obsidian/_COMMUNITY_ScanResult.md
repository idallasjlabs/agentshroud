---
type: community
members: 39
---

# ScanResult

**Members:** 39 nodes

## Members
- [[dot-__init__()_185]] - code - gateway/security/skill_guard.py
- [[dot-_line_at()]] - code - gateway/security/skill_guard.py
- [[dot-_scan_opaque_blobs()]] - code - gateway/security/skill_guard.py
- [[dot-extend()]] - code - gateway/security/skill_guard.py
- [[dot-recommendation()]] - code - gateway/security/skill_guard.py
- [[dot-scan_file()]] - code - gateway/security/skill_guard.py
- [[dot-scan_skill_tree()]] - code - gateway/security/skill_guard.py
- [[dot-test_binary_content_is_scanned_not_crash()]] - code - gateway/tests/test_skill_guard.py
- [[dot-test_line_at_out_of_range_returns_empty()]] - code - gateway/tests/test_skill_guard.py
- [[dot-test_scan_rejects_non_string_content()]] - code - gateway/tests/test_skill_guard.py
- [[dot-test_severity_ordering()_1]] - code - gateway/tests/test_skill_guard.py
- [[dot-test_tree_blocks_on_any_critical()]] - code - gateway/tests/test_skill_guard.py
- [[dot-test_tree_flags_on_medium()]] - code - gateway/tests/test_skill_guard.py
- [[A single supply-chain finding within a scanned skill artefact.]] - rationale - gateway/security/skill_guard.py
- [[ALLOW below MEDIUM, FLAG at MEDIUMHIGH, BLOCK at CRITICAL.]] - rationale - gateway/security/skill_guard.py
- [[Aggregated result of scanning a skill file or an entire skill tree.]] - rationale - gateway/security/skill_guard.py
- [[Finding]] - code - gateway/security/skill_guard.py
- [[Flag long opaque base64hex runs as probable obfuscated payloads.]] - rationale - gateway/security/skill_guard.py
- [[IntEnum_3]] - code
- [[Path_52]] - code
- [[Raised when SkillGuard is handed content it cannot scan.]] - rationale - gateway/security/skill_guard.py
- [[Read every manifest entry under source, failing CLOSED on unreadable files.…]] - rationale - gateway/skills/scan.py
- [[Recommendation]] - code - gateway/security/skill_guard.py
- [[Scan every file in a skillMCPagent tree and aggregate findings. ``files``…]] - rationale - gateway/security/skill_guard.py
- [[Scan one skill artefact (``name`` = relative path, ``content`` = text).]] - rationale - gateway/security/skill_guard.py
- [[ScanResult_1]] - code - gateway/security/skill_guard.py
- [[SkillGuard preflight CLI — ``python -m gateway.skills.scan source``…]] - rationale - gateway/skills/scan.py
- [[SkillGuard — skill supply-chain scanning (SCRUM-97). Agents in AgentShroud can…]] - rationale - gateway/security/skill_guard.py
- [[SkillScanError]] - code - gateway/security/skill_guard.py
- [[TestAggregation]] - code - gateway/tests/test_skill_guard.py
- [[ValueError_2]] - code
- [[What the caller should do with the scanned skill.]] - rationale - gateway/security/skill_guard.py
- [[_Rule]] - code - gateway/security/skill_guard.py
- [[_build_tree()]] - code - gateway/skills/scan.py
- [[_c()]] - code - gateway/security/skill_guard.py
- [[_print_findings()]] - code - gateway/skills/scan.py
- [[main()_30]] - code - gateway/skills/scan.py
- [[scan.py]] - code - gateway/skills/scan.py
- [[skill_guard.py]] - code - gateway/security/skill_guard.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/ScanResult
SORT file.name ASC
```

## Connections to other communities
- 18 edges to [[_COMMUNITY_SkillGuard]]
- 6 edges to [[_COMMUNITY_test_skill_guard.py]]
- 3 edges to [[_COMMUNITY_dot-from_source]]
- 2 edges to [[_COMMUNITY_test_soc_realtime_coverage.py]]

## Top bridge nodes
- [[ScanResult_1]] - degree 14, connects to 3 communities
- [[scan.py]] - degree 10, connects to 3 communities
- [[TestAggregation]] - degree 12, connects to 2 communities
- [[skill_guard.py]] - degree 11, connects to 2 communities
- [[Recommendation]] - degree 9, connects to 2 communities
