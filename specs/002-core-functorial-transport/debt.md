# Debt of feature 002

| Source | Finding | Owner |
| --- | --- | --- |
| Design review 1 (run 75563c63) D1 | records/v1.1.md T020 names the contract role, but T020 updates the lean-categories pin and edits tooling outside `CasContract/` (lean-toolchain, lakefile.lean, lake-manifest.json), which AGENTS.md L88 gives to the integration role. | records/v1.1.md section T020 and AGENTS.md L88, at the next planning edit of feature 002. |
| Analysis 1 (run 75563c63) M1 | The order table of spec.md leaves out T021, T030, T031, T032 and T033; the order table of plan.md leaves out T030 to T033; the dependency table of plan.md differs from tasks.md for T004, T005 and T008. | spec.md section Order and plan.md, at the next planning edit of feature 002. |
| Analysis 1 (run 75563c63) M3 | records/v1.1.md T020 Write 4 lists the linter warnings that the build reports but does not say whether to fix them. | records/v1.1.md section T020, at the next planning edit of feature 002. |
| Analysis 1 (run 75563c63) L2 | records/v1.15.md T003 names the `finsupp` form of 003 T011 only as "coefficient lists". | records/v1.15.md section T003. |
| Analysis 1 (run 75563c63) L3 | tasks.md T030 lists T003 as a prerequisite, but T030 uses nothing that T003 provides. | tasks.md and records of T030. |
| Analysis 1 (run 75563c63) H3, other units | The acceptance lines `just test-ci` of later units in features 002 to 005 exit 0 whatever the build does, because `QC_ENFORCEMENT` defaults to none in ai-review-ci scripts/ci-triage.py; T020 now uses `QC_ENFORCEMENT=correctness just test-ci`. | The private `test-ci` recipe of this repository or each later unit's Accept, at the next planning edit of each feature. |
