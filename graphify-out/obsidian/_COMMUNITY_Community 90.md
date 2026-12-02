---
type: community
members: 58
---

# Community 90

**Members:** 58 nodes

## Members
- [[ASH-OCLAW-113 auth_bypass partially_mitigated (running 2026.9.8, fixed_in None)]] - concept - docs/security/cve-triage-gaps.md
- [[ASH-OCLAW-230 dos under_review (running 2026.9.8, fixed_in None)]] - concept - docs/security/cve-triage-gaps.md
- [[AgentShroud's stance on one vulnerability class.]] - rationale - scripts/triage-cve-mitigations.py
- [[Any_6]] - code
- [[Best-effort repo-relative path string for display (falls back to str).]] - rationale - scripts/triage-cve-mitigations.py
- [[CLI entry point. Args argv Optional argv override (for tests). Returns…]] - rationale - scripts/triage-cve-mitigations.py
- [[CVE Triage — Gaps & Development Plan (OpenClaw), 891 triaged]] - document - docs/security/cve-triage-gaps.md
- [[CVE gap report built from invocation delta, not registry state]] - concept - reports/upgrade-2026-09-24.md
- [[ClassProfile]] - code - scripts/triage-cve-mitigations.py
- [[Classify an advisory into its vulnerability class from title+description.…]] - rationale - scripts/triage-cve-mitigations.py
- [[Compute resulting-status counts and gap themes from triage results. Args…]] - rationale - scripts/triage-cve-mitigations.py
- [[Coverage]] - code - scripts/triage-cve-mitigations.py
- [[Enum_2]] - code
- [[Fixed taxonomy of advisory vulnerability classes.]] - rationale - scripts/triage-cve-mitigations.py
- [[Parse a dotted numeric version (e.g. ``2026.4.11`` or ``2026.7.1-2``) to a…]] - rationale - scripts/triage-cve-mitigations.py
- [[Path_1]] - code
- [[Per-agent gap report path. This used to be the single constant…]] - rationale - scripts/triage-cve-mitigations.py
- [[Phase 2 — Mitigation-triage engine for upstream agent advisories. Turns…]] - rationale - scripts/triage-cve-mitigations.py
- [[Produce an honest mitigation verdict for a single advisory entry. Combines the…]] - rationale - scripts/triage-cve-mitigations.py
- [[Re-derive a verdict for EVERY entry in agent_id's registry. ``triage_agent``…]] - rationale - scripts/triage-cve-mitigations.py
- [[Read the raw pinned ``OPENCLAW_VERSION`` string from dockerversions.env.…]] - rationale - scripts/triage-cve-mitigations.py
- [[Render a Python list-of-strings literal matching the file's style.]] - rationale - scripts/triage-cve-mitigations.py
- [[Render the gap report markdown (development plan). Args agent_id The agent id…]] - rationale - scripts/triage-cve-mitigations.py
- [[Return the index just past a field value that may span multiple lines. Tracks…]] - rationale - scripts/triage-cve-mitigations.py
- [[Rewrite ``status``  ``mitigation``  ``defense_layers`` in place. For each…]] - rationale - scripts/triage-cve-mitigations.py
- [[The status that will actually be written for a result. Unapplied verdicts fall…]] - rationale - scripts/triage-cve-mitigations.py
- [[The verdict for one advisory.]] - rationale - scripts/triage-cve-mitigations.py
- [[Triage every ``under_review`` entry for agent_id (per-agent isolated). Reads…]] - rationale - scripts/triage-cve-mitigations.py
- [[TriageResult]] - code - scripts/triage-cve-mitigations.py
- [[True when ``fixed_in`` version is = the running image (already patched). Args…]] - rationale - scripts/triage-cve-mitigations.py
- [[VulnClass]] - code - scripts/triage-cve-mitigations.py
- [[Why agent_id cannot be triaged, or None if it can.]] - rationale - scripts/triage-cve-mitigations.py
- [[_AGENT_CVE_REGISTRIES]] - code - gateway/security/agent_cve_registry.py
- [[_HERMES_CVE_REGISTRY]] - code - gateway/security/agent_cve_registry.py
- [[_OPENCLAW_CVE_REGISTRY]] - code - gateway/security/agent_cve_registry.py
- [[_consume_field]] - code - scripts/triage-cve-mitigations.py
- [[_consume_field()]] - code - scripts/triage-cve-mitigations.py
- [[_nl()]] - code - scripts/triage-cve-mitigations.py
- [[_py_list_literal()]] - code - scripts/triage-cve-mitigations.py
- [[_read_running_version_str()]] - code - scripts/triage-cve-mitigations.py
- [[_rel()]] - code - scripts/triage-cve-mitigations.py
- [[classify()]] - code - scripts/triage-cve-mitigations.py
- [[final_status()]] - code - scripts/triage-cve-mitigations.py
- [[gap_report_path()]] - code - scripts/triage-cve-mitigations.py
- [[is_source_fixed()]] - code - scripts/triage-cve-mitigations.py
- [[main()]] - code - scripts/triage-cve-mitigations.py
- [[parse_version()]] - code - scripts/triage-cve-mitigations.py
- [[render_gap_report()]] - code - scripts/triage-cve-mitigations.py
- [[rewrite_registry_text()]] - code - scripts/triage-cve-mitigations.py
- [[str_1]] - code
- [[summarize()]] - code - scripts/triage-cve-mitigations.py
- [[test_no_entry_id_looks_like_a_cve]] - code - gateway/tests/test_agent_cve_registry.py
- [[test_real_registry_plan_is_internally_consistent]] - code - gateway/tests/test_auto_remediate_cves.py
- [[triage-cve-mitigations.py]] - code - scripts/triage-cve-mitigations.py
- [[triage_agent()]] - code - scripts/triage-cve-mitigations.py
- [[triage_agent_full()]] - code - scripts/triage-cve-mitigations.py
- [[triage_entry()]] - code - scripts/triage-cve-mitigations.py
- [[untriageable_reason()]] - code - scripts/triage-cve-mitigations.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Community_90
SORT file.name ASC
```

## Connections to other communities
- 4 edges to [[_COMMUNITY_Community 108]]
- 2 edges to [[_COMMUNITY_Community 64]]
- 2 edges to [[_COMMUNITY_Community 113]]
- 2 edges to [[_COMMUNITY_Community 86]]

## Top bridge nodes
- [[triage-cve-mitigations.py]] - degree 27, connects to 3 communities
- [[CVE gap report built from invocation delta, not registry state]] - degree 4, connects to 2 communities
- [[triage_agent_full()]] - degree 7, connects to 1 community
- [[triage_agent()]] - degree 6, connects to 1 community
- [[is_source_fixed()]] - degree 5, connects to 1 community