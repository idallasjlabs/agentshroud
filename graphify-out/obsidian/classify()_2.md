---
source_file: "gateway/tools/multi_host_test.py"
type: "code"
community: "Community 399"
location: "L117"
tags:
  - graphify/code
  - graphify/INFERRED
  - community/Community_399
---

# classify()

## Connections
- [[.test_255_is_unreachable()]] - `calls` [EXTRACTED]
- [[.test_any_error_since_boot_blocks_regardless_of_successes()]] - `calls` [INFERRED]
- [[.test_below_threshold_not_soaked()]] - `calls` [INFERRED]
- [[.test_empty_heartbeat_file_skip_alone_is_not_soaked()]] - `calls` [INFERRED]
- [[.test_empty_heartbeat_file_skip_does_not_mask_a_real_error()]] - `calls` [INFERRED]
- [[.test_empty_heartbeat_file_skip_is_benign_not_blocking()]] - `calls` [INFERRED]
- [[.test_empty_job_list()]] - `calls` [INFERRED]
- [[.test_missing_state_key_does_not_crash()]] - `calls` [INFERRED]
- [[.test_no_runs_since_boot_not_soaked()]] - `calls` [INFERRED]
- [[.test_nonzero_is_fail()]] - `calls` [EXTRACTED]
- [[.test_one_success_since_boot_meets_default_threshold()]] - `calls` [INFERRED]
- [[.test_other_skipped_status_counts_as_not_ok()]] - `calls` [INFERRED]
- [[.test_runs_before_boot_are_ignored()]] - `calls` [INFERRED]
- [[.test_zero_is_pass()]] - `calls` [EXTRACTED]
- [[HostStatus]] - `references` [EXTRACTED]
- [[Map a runner exit code to a HostStatus.]] - `rationale_for` [EXTRACTED]
- [[multi_host_test.py]] - `contains` [EXTRACTED]
- [[run_multi_host()]] - `calls` [EXTRACTED]
- [[test_multi_host_test.py]] - `imports` [EXTRACTED]

#graphify/code #graphify/INFERRED #community/Community_399