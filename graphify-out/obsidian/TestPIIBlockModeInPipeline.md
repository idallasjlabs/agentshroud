---
source_file: "gateway/tests/test_pipeline_unit.py"
type: "code"
community: "AgentShroud Security Architecture"
location: "L949"
tags:
  - graphify/code
  - graphify/INFERRED
  - community/AgentShroud_Security_Architecture
---

# TestPIIBlockModeInPipeline

## Connections
- [[._pipeline()]] - `method` [EXTRACTED]
- [[.test_block_clean_message_forwards()]] - `method` [EXTRACTED]
- [[.test_inbound_block()]] - `method` [EXTRACTED]
- [[.test_inbound_redact_unchanged()]] - `method` [EXTRACTED]
- [[.test_outbound_block()]] - `method` [EXTRACTED]
- [[.test_outbound_redact_unchanged()]] - `method` [EXTRACTED]
- [[AuditChain]] - `uses` [INFERRED]
- [[CrossBotTrustLedger]] - `uses` [INFERRED]
- [[EnvelopeSigner_1]] - `uses` [INFERRED]
- [[InjectionAction]] - `uses` [INFERRED]
- [[InstructionEnvelope]] - `uses` [INFERRED]
- [[KeyLeakDetector]] - `uses` [INFERRED]
- [[KeyVault]] - `uses` [INFERRED]
- [[KeyVaultConfig]] - `uses` [INFERRED]
- [[OutboundInfoFilter]] - `uses` [INFERRED]
- [[PIIConfig]] - `uses` [INFERRED]
- [[PIISanitizer]] - `uses` [INFERRED]
- [[PipelineAction]] - `uses` [INFERRED]
- [[SCRUM-202 enforcement_action=block must actually block in the pipeline.]] - `rationale_for` [EXTRACTED]
- [[ScanResult_1]] - `uses` [INFERRED]
- [[SecurityPipeline]] - `uses` [INFERRED]
- [[ThreatAction]] - `uses` [INFERRED]
- [[TrustConfig]] - `uses` [INFERRED]
- [[TrustManager_1]] - `uses` [INFERRED]
- [[test_pipeline_unit.py]] - `contains` [EXTRACTED]

#graphify/code #graphify/INFERRED #community/AgentShroud_Security_Architecture