# Development feedback for the computational contract

**Status:** required specification; this document does not claim the missing
shared recorder/publication capability is implemented.
**Authority:** the [contract constitution](../../.specify/memory/constitution.md)
RC12–RC19 and the shared [workflow runbook](https://github.com/dzackgarza/ai/blob/7c57ecc7b8669ebaa945657e5e60df0f0761d3fb/spec-kit/workflows/README.md) sections
*Feedback-loop specification* and *Timing history*.
**Task ownership:** the released-contract feature owns the real harness
([feature001 T003](../001-released-contract-v2/tasks.md)) and its first-core
selected-core recorder adoption ([T036](../001-released-contract-v2/tasks.md)),
which completes actual local caller integration before the first preparation or
check. Feature001 T003 reuses that integration and retains the complete
harness acceptance. T035 receives the full-profile followthrough at its actual
planning boundary. This is the repository's sole feedback specification;
product specifications and quickstarts refer here rather than defining another
timing policy or recorder.

## Existing source and required correction

The contract's existing plan selects the actual Lean protocol peer, Python SDK
leaf processes and pytest scenarios. That plan's setup command is `just setup`
(`uv sync --frozen`, `lake build cas-peer`); `just test` invokes
`uv run --frozen pytest tests/contract`. T003 already requires real framed
processes, a log per run and one local timing record per test. Preserve that
entire acceptance. The raw `tests/logs/` and `tests/timing/records.jsonl`
captures are diagnostic inputs and remain untracked.

The inspected shared [hook recorder](https://github.com/dzackgarza/ai-review-ci/blob/6bd914e6a2c7f584deeeb0be93c8eadd45a1c755/scripts/hook-timing.py) writes a
whole-hook duration under the common Git directory, without a source revision
or publication operation. The existing [pytest recorder](https://github.com/dzackgarza/ai-review-ci/blob/6bd914e6a2c7f584deeeb0be93c8eadd45a1c755/tool-artifacts/pytest_plugins/qc_test_history.py)
records HEAD, a dirty boolean and summed test phases. The shared
[README](https://github.com/dzackgarza/ai-review-ci/blob/6bd914e6a2c7f584deeeb0be93c8eadd45a1c755/README.md) explicitly keeps those histories outside Git and
uses expiring CI artifacts. These source capabilities do not establish the
run/input identity, constituent work coverage and fresh-checkout durability
required by the binding runbook. No old local timer is treated as evidence that
the required first-core route already works.

## Required feedback and checks

1. The workflow-owned focused loop uses the released shared exact-file/exact-case selector on
   the real framed peer/SDK path. It rejects absent, empty or ambiguous
   selections; preserves stdout, stderr, exit status and selected inputs; and
   uses the shared 60-second default/process-group timeout. Preparation stays
   outside this loop and the hooks. Preserve the existing complete tier1
   criterion of under five minutes after setup; no new product-runtime target
   or optimization gate is introduced.
2. Staged/outgoing hooks use the existing shared input/base contract and tier
   budgets. CI reports the actual protocol checks it ran. Neither a peer
   scenario nor this repository's result is an oracle for a leaf's mathematical
   answers; independent mathematical acceptance remains at cas-dsl.
3. Before the first actual core feedback invocation, consume the published
   [AI feature000 T001](https://github.com/dzackgarza/ai/blob/main/specs/000-feedback-loop/tasks.md) contract and
   [QC feature000 T009](https://github.com/dzackgarza/ai-review-ci/blob/main/specs/000-feedback-loop/tasks.md) core-ready revision. T009's producer
   prerequisites are QC T001/T002/T003/T006/T008. Separately allocated AI/QC
   implementers complete them using their own existing native fixtures; they
   do not depend on future contract/leaf/CAS implementation. Static planning
   and independent API work may proceed while those producers are implemented.
4. T036 adopts that shared recorder/reader/publication interface at the actual
   `justfile`, `tests/conftest.py`, peer, hook and CI boundaries before the first
   preparation or check; T003 reuses the adopted integration for the full
   protocol harness. Capture every
   actual selected Lean/Lake and Python/uv/pytest feedback run from its first
   execution, including environment preparation, builds, fixture setup,
   construction, primitive/map invocation, returned-map continuation and nested
   public service/engine work. Linked native trials use the existing
   Python/Sage/libgap path, including GAP/CAP preparation and computations.
   Preserve native runner/result ownership. Do not implement a second recorder
   or defer constituent events until a performance problem is diagnosed.
5. Each actual event retains run/parent/child context, source revision and dirty
   input identity, environment/tool versions, selected operation/input,
   duration and outcome under the shared schema. Include failures,
   interruptions and concurrent runs. A parent duration cannot stand in for
   unobserved constituent work; never fabricate measurements or rerun work
   merely to publish its history.
6. Normal authorized workflow publication carries finalized normalized records
   in `records/timing/` at a declared finite evidence cut. A fresh checkout must
   retain those complete events without ignored captures or expired CI
   artifacts. Publication-hook events after that cut remain durable pending
   observations for the next publication. The recorder never commits or
   pushes. Raw transport diagnostics remain separate from normalized history.
7. The complete all-profile shared obligation remains due under
   [QC T010](https://github.com/dzackgarza/ai-review-ci/blob/main/specs/000-feedback-loop/tasks.md) and [AI T002–T003](https://github.com/dzackgarza/ai/blob/main/specs/000-feedback-loop/tasks.md). T035 consumes
   their complete released tuple through the same local owners, preserving
   T003's first-core coverage. Unselected Bun/Rust/Julia/docs-only adapters and
   that full-profile handoff neither wait for nor block cas-dsl T172; the real
   selected-profile T009 capability is required for the first core runs.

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
AI/QC feedback release must provide these capabilities before local use; the
owner directives in ai#102/#119/#120/#134 supersede any earlier direct
focused-check wording. No new evaluator or recorder is owned by this repository.

## Completion evidence and slow-loop triage

The initial receiving task must exercise the actual prepared Lean peer and
Python SDK processes, focused selector, staged/outgoing hooks and current-core
CI on two source/input revisions. Include a real nested call and a failed or
interrupted run. Check preserved native outcomes, constituent context and
fresh-checkout readability at the declared cut. This verifies the complete
selected-core capability and does not close the shared all-profile task.
T036 owns the first-core local adoption at the actual callers; T003 owns the
complete protocol harness; T035 retains full-profile followthrough.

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
