---
source_file: "gateway/tests/test_daily_cve_report.py"
type: "code"
community: "TestLogSanitizer"
location: "L1"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/TestLogSanitizer
---

# test_daily_cve_report.py

## Connections
- [[TestAlreadyCheckedUpstreamToday]] - `contains` [EXTRACTED]
- [[TestAlreadyIngestedGhsaToday]] - `contains` [EXTRACTED]
- [[TestAlreadySentToday]] - `contains` [EXTRACTED]
- [[TestBuildImageTargets]] - `contains` [EXTRACTED]
- [[TestCheckUpstreamCves]] - `contains` [EXTRACTED]
- [[TestCveReportSchedulerRetry]] - `contains` [EXTRACTED]
- [[TestFormatCveReport]] - `contains` [EXTRACTED]
- [[TestFormatUpstreamCveAlert]] - `contains` [EXTRACTED]
- [[TestGhsaIngestScheduler]] - `contains` [EXTRACTED]
- [[TestGhsaIngestSchedulerRetry]] - `contains` [EXTRACTED]
- [[TestPerAgentUpstreamChecks]] - `contains` [EXTRACTED]
- [[TestRunAndSendCveReport]] - `contains` [EXTRACTED]
- [[TestRunAndSendCveReportFailedDeliveryNotMarkedSent]] - `contains` [EXTRACTED]
- [[TestRunAndSendCveReportImageScans]] - `contains` [EXTRACTED]
- [[TestRunUpstreamCveCheck]] - `contains` [EXTRACTED]
- [[TestRunningImageResolution]] - `contains` [EXTRACTED]
- [[TestSendTelegramTruncation]] - `contains` [EXTRACTED]
- [[TestTrivySkipDirs]] - `contains` [EXTRACTED]
- [[TestUpstreamAlertDedup]] - `contains` [EXTRACTED]
- [[TestUpstreamCveCheckSchedulerRetry]] - `contains` [EXTRACTED]
- [[_isolated_alert_state()]] - `contains` [EXTRACTED]
- [[_make_error_report()]] - `contains` [EXTRACTED]
- [[_make_github_advisory()]] - `contains` [EXTRACTED]
- [[_make_report()]] - `contains` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/TestLogSanitizer