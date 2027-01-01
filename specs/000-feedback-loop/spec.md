# Development feedback for the computational contract

**Status:** required specification. The native workflow records timing from the first run.
Milestone v2.13 verifies the complete coverage and reader in items 3 to 7.
**Authority:** the [contract constitution](../../.specify/memory/constitution.md)
RC12–RC19 and the shared [workflow runbook](https://github.com/dzackgarza/ai/blob/7c57ecc7b8669ebaa945657e5e60df0f0761d3fb/spec-kit/workflows/README.md) sections
*Feedback-loop specification* and *Timing history*.
**Tasks:** the recorder is qualified by T037, T038, T036, T600, T606 and
T035 of [feature 001](../001-released-contract-v2/tasks.md), milestone v2.13. The tests
before a commit and a push and the recipe for one file are T011 of
[feature 002](../002-core-functorial-transport/tasks.md). This feature has no
task list of its own. This is the only feedback specification of the
repository; product specifications and quickstarts refer here and define no
other timing policy or recorder.

## Present state

The peer program `cas-peer`, the Python programs of `tests/leaves/` and the
scenarios of `tests/scenarios/` exist. `just setup` runs `uv sync --frozen` and
`lake build cas-peer`; `just test` runs `uv run --frozen --no-sync pytest tests/contract`.
A run leaves one raw log under `tests/logs/` and one line per test in
`tests/timing/records.jsonl`. Both are local diagnostic files and are not
committed. They do not contain the parent and child runs, and a fresh clone does
not have them. No old local file is treated as a record in the shared format.

## Required feedback and checks

1. During work a task runs `just test-file FILE` for one Lean or Python file,
   or pytest for one named case. The limit is 60 seconds. A run that reaches
   the limit has no result: it prints this and is neither a success nor a
   failure of the file. Preparation (`just setup`) stays outside this loop and
   outside the hooks. The [commit and push checks](../002-core-functorial-transport/spec.md#development-feedback)
   can recompile the peer and export modules affected by the submitted
   sources within their existing limits. A missing prepared dependency
   stops the check. All contract tests together take less than five minutes
   after the preparation (SC-001 of feature 001).
2. The checks before a commit and a push use the shared input and base contract
   and its time limits. CI reports the protocol checks it ran. No peer
   scenario and no result of this repository decides whether a mathematical
   answer of a leaf is right; the mathematical acceptance belongs to cas-dsl.
3. From the first invocation, retain completed records through the
   native Git stage. Milestone v2.13 qualifies the recorder and the reader of
   [ai-review-ci 000 T009](https://github.com/dzackgarza/ai-review-ci/blob/main/specs/000-feedback-loop/tasks.md)
   and the publication by the native Git stage of
   [ai 000 T004](https://github.com/dzackgarza/ai/blob/main/specs/000-feedback-loop/tasks.md).
   These two tasks are its prerequisites in the task list. They use their own
   fixtures and wait for no task of this repository. Keep ignored raw
   files local. Never backfill missing events or treat older published
   records as proof of a current run. No mathematical task waits for v2.13.
4. From the first invocation, every run of the selected routes is recorded at its
   caller: the recipes of `justfile`, `tests/conftest.py`, the hooks and CI.
   This includes preparation, builds, fixtures and nested processes. The
   processes that a test starts, `cas-peer` and the programs that it starts, are
   recorded by the observer of descendant processes of the same release. The recorder does not change the output or the exit status. This
   repository has no second recorder.
5. A record has the run with its parent and children, the source revision and
   the state of the working tree, the environment and the tool versions, the
   operation and its input, the duration and the result, in the shared
   format. Failed, interrupted and concurrent runs are recorded. The duration
   of a parent does not replace that of a child that was not observed. No
   measurement is made up, and no work is repeated only to publish its history.
6. The commit stage of the workflow copies the finished records into
   `records/timing/`. A fresh clone then has these records without ignored files
   and without expired CI artifacts. Records of the publishing stage itself stay
   pending and are published with the next commit. The recorder never commits or
   pushes.
7. T035 extends the record to the remaining recipes and processes of this
   repository. It uses the same release, ai-review-ci 000 T009. The profiles
   for Bun, Rust, Julia and documents of
   [ai-review-ci 000 T010](https://github.com/dzackgarza/ai-review-ci/blob/main/specs/000-feedback-loop/tasks.md)
   concern no caller of this repository and are not awaited.

## Independent authority over every feedback invocation

The authorized Spec Kit workflow, not the implementation worker, runs the
preparation, exact selected case, staged/outgoing checks, export check and
release gate. The planning and independent acceptance owners supply the
required case and its immutable expectation to the evaluator in its own
workspace. The implementation worker receives the public interface, typed
obligation and opaque diagnostic disposition, never the evaluator's source,
test identity/selection mechanism, expected answer, fixtures, runners or
scoring. The existing workflow/QC isolation and evaluator access controls
must actually enforce this boundary; an instruction not to run a command
is not sufficient. Preserve all original timing events at the workflow-owned
producer, including first preparation, failures and nested calls. The shared
AI/QC feedback release provides these capabilities (ai#102, ai#119, ai#120,
ai#134). No new evaluator or recorder is owned by this repository.

This section concerns the independent acceptance of a computation. The contract
tests under `tests/contract/` and the Lean tests of `CasContract` are part of the
published contract. The task that adds a service writes its tests, and its
worker runs them.

## Completion evidence and slow-loop triage

T600 of feature 001 prepares a history of two revisions with different sources:
one test through pytest, the commit hook, the push hook and the CI recipe,
together with a failed run and an interrupted run. T606 reads the published
records from a fresh clone and checks them. T036 tests a nested run. T035 closes
this feature.

For any observed timing problem, measure first and keep a triage burndown
table before optimizing anything. Its required columns are operation,
cost per call, multiplicative factors, aggregate cost, priority, proposed
remedy and remaining measured cost. Price the work using cost per call and
every actual multiplier: calls, examples, fixtures, repetitions and nested
work. Consider both small costs that compound badly and individually large
costs. Select and revise the work from those measurements, and record the
remaining measured cost after the remedy; a dominant-cost guess or a
focused-loop bound violation alone does not satisfy this rule.
Keep preparation outside focused/hook checks and preserve the mathematical
acceptance. This uses the existing shared records and source requirement,
without a second telemetry system or an invented runtime target.
