# Debt of feature 002

| Source | Finding | Owner |
| --- | --- | --- |
| Contribution review 1 (run 75563c63) D1 | T020 is checked, but its acceptance output is not kept at the run's evidence owner: CI run 51559908098 on 8148b04 ran `QC_ENFORCEMENT=correctness just test-ci` (exit 0, SC-007 line Mathlib d9b52be, v4.37.0); the local `just test` (64 passed) ran on a working tree based on f23568c. | Run 75563c63 evidence; later units record their acceptance output there at their commit. |
| Design review 1 (run 50c79a73) D1 | The shared push check of ai-review-ci runs `test-file` for changed test files before `_contract-push` builds `cas-peer`. In a checkout without a built `cas-peer` a test that starts it fails for that reason and not for an error of the contract. | T011, item 7. Verify private setup supplies the peer before the first selection, including shared push selection. Remove this row only after that acceptance. |
