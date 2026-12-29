---
source_file: "gateway/soc/websocket.py"
type: "code"
community: "AgentRegistry"
location: "L35"
tags:
  - graphify/code
  - graphify/INFERRED
  - community/AgentRegistry
---

# SOCWebSocketHandler

## Connections
- [[.__init__()_144]] - `method` [EXTRACTED]
- [[._event_fan_out()]] - `method` [EXTRACTED]
- [[._keepalive_loop()]] - `method` [EXTRACTED]
- [[._send_event()]] - `method` [EXTRACTED]
- [[.run()_10]] - `method` [EXTRACTED]
- [[.test_fan_out_honours_edge_subscription()]] - `calls` [EXTRACTED]
- [[Any_80]] - `uses` [INFERRED]
- [[FakeCaller]] - `uses` [INFERRED]
- [[Manages a single wssoc client connection.]] - `rationale_for` [EXTRACTED]
- [[SOCWebSocketHandler_1]] - `uses` [INFERRED]
- [[SOCWebSocketHandler_2]] - `uses` [INFERRED]
- [[Severity_2]] - `uses` [INFERRED]
- [[SimpleNamespace]] - `uses` [INFERRED]
- [[TestAgentsRegistry]] - `uses` [INFERRED]
- [[TestCoerceToWSEvent]] - `uses` [INFERRED]
- [[TestCoerceToWSEventExtra]] - `uses` [INFERRED]
- [[TestCollectRecentEvents]] - `uses` [INFERRED]
- [[TestDeploymentMode]] - `uses` [INFERRED]
- [[TestEdgeEnroll]] - `uses` [INFERRED]
- [[TestEdgeEventOverWebSocket]] - `uses` [INFERRED]
- [[TestEdgeKill]] - `uses` [INFERRED]
- [[TestEdgeStatus]] - `uses` [INFERRED]
- [[TestEventFanOut]] - `uses` [INFERRED]
- [[TestFromAnomalyAlert]] - `uses` [INFERRED]
- [[TestFromAuditChainEntry]] - `uses` [INFERRED]
- [[TestFromDict]] - `uses` [INFERRED]
- [[TestFromEgressAttempt]] - `uses` [INFERRED]
- [[TestFromPipelineResult]] - `uses` [INFERRED]
- [[TestGetConfigToken]] - `uses` [INFERRED]
- [[TestHandlerRun]] - `uses` [INFERRED]
- [[TestLocalAgentHealthHelper]] - `uses` [INFERRED]
- [[TestMapSeverity]] - `uses` [INFERRED]
- [[TestResolveCaller]] - `uses` [INFERRED]
- [[TestSCLCaller]] - `uses` [INFERRED]
- [[TestSOCWebSocketHandlerImport]] - `uses` [INFERRED]
- [[TestSendEventAndKeepalive]] - `uses` [INFERRED]
- [[TestSubscriptionFilter]] - `uses` [INFERRED]
- [[TestTokenStorePruning]] - `uses` [INFERRED]
- [[TestVerifyBearer]] - `uses` [INFERRED]
- [[TestWSSOCEndpoint]] - `uses` [INFERRED]
- [[WSEvent]] - `uses` [INFERRED]
- [[WSEventType]] - `uses` [INFERRED]
- [[_FakeBus]] - `uses` [INFERRED]
- [[_FakeRBAC_2]] - `uses` [INFERRED]
- [[test_soc_edge.py]] - `imports` [EXTRACTED]
- [[test_soc_realtime_coverage.py]] - `imports` [EXTRACTED]
- [[test_soc_websocket.py]] - `imports` [EXTRACTED]
- [[websocket.py]] - `contains` [EXTRACTED]
- [[ws_soc_endpoint()]] - `calls` [EXTRACTED]

#graphify/code #graphify/INFERRED #community/AgentRegistry