# Debt of feature 002

| Source | Finding | Owner |
| --- | --- | --- |
| Design review 1 (run 75563c63) D1 | records/v1.1.md T020 names the contract role, but T020 updates the lean-categories pin and edits tooling outside `CasContract/` (lean-toolchain, lakefile.lean, lake-manifest.json and, since analysis 1, `.github/workflows/ci.yml`), which AGENTS.md L88 gives to the integration role. | records/v1.1.md section T020 and AGENTS.md L88, at the next planning edit of feature 002. |
| Analysis 1 (run 75563c63) M1 | The order table of spec.md leaves out T021, T030, T031, T032 and T033; the order table of plan.md leaves out T030 to T033; the dependency table of plan.md differs from tasks.md for T004, T005 and T008. | spec.md section Order and plan.md, at the next planning edit of feature 002. |
| Analysis 1 (run 75563c63) M3 | records/v1.1.md T020 Write 4 lists the linter warnings that the build reports but does not say whether to fix them. | records/v1.1.md section T020, at the next planning edit of feature 002. |
| Analysis 1 (run 75563c63) L2 | records/v1.15.md T003 names the `finsupp` form of 003 T011 only as "coefficient lists". | records/v1.15.md section T003. |
| Analysis 1 (run 75563c63) L3 | tasks.md T030 lists T003 as a prerequisite, but T030 uses nothing that T003 provides. | tasks.md and records of T030. |
| Analysis 2 (run 75563c63) N5 | The later pin units (002 T021, T031, T032, T033; 003 T012, T013, T020; 004 T007, T008; 005 T003) do not list `lean-toolchain` in their Paths, though `lake update` rewrites it when the new revision's toolchain differs (lean4 v4.37.0 `Resolve.lean`, `updateToolchain`). | Paths of those units, at the next planning edit of each feature. |
| Contribution review 1 (run 75563c63) D1 | T020 is checked, but its acceptance output is not kept at the run's evidence owner: CI run 51559908098 on 8148b04 ran `QC_ENFORCEMENT=correctness just test-ci` (exit 0, SC-007 line Mathlib d9b52be, v4.37.0); the local `just test` (64 passed) ran on a working tree based on f23568c. | Run 75563c63 evidence; later units record their acceptance output there at their commit. |
| Contribution review 1 (run 75563c63) D3 | plan.md T006 cites 001 T022 for the FR-026 build, which T020 does; T020's records omit 001 FR-026 and SC-007 (analysis 3 R2, R3). | Issue #25 (planning corrections). |
