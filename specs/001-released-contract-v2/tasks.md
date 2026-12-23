# Tasks for [Core contract, protocol 3 migration](https://github.com/dzackgarza/lean-cas-dsl-leaf-contracts/issues/1)

This file is an [itree v1 task document](https://github.com/dzackgarza/itree/blob/e32c566/src/itree/tasks.py). The `prerequisites` of each record are the tasks of this repository that precede it: the tasks that its description names as inputs or as earlier work, and the tasks that precede it through a task of another repository in the [checked core dependency graph](https://github.com/dzackgarza/cas-dsl/blob/a733e94c91436a0536306de3338f32952aab20d6/specs/001-categorical-research-language/core-dependencies.dot). Prerequisites at other repositories stay in the description and in that graph, except the two providers routed by the local routing tasks below: T037 routes [ai feature000 T004](https://github.com/dzackgarza/ai/issues/84) and T038 routes [ai-review-ci feature000 T009](https://github.com/dzackgarza/ai-review-ci/issues/573); each routing task is listed by its bare local ID in the prerequisites of the task that consumes its delivered result. Run `speckit-flow assign dzackgarza/lean-cas-dsl-leaf-contracts` in this checkout: it gives the first ready unit and its start command.

**Input**: [spec.md](spec.md), [plan.md](plan.md), [research.md](research.md),
[data-model.md](data-model.md), [contracts/protocol-2.md](contracts/protocol-2.md),
[quickstart.md](quickstart.md).

## Execution order

Before any selected-core clause of T001–T002 or a later task, and before its
first setup/build/check, consume the actual [QC feature000 T009](https://github.com/dzackgarza/ai-review-ci/blob/main/specs/000-feedback-loop/tasks.md)
selected-core recorder/publication release and [AI T001](https://github.com/dzackgarza/ai/blob/main/specs/000-feedback-loop/tasks.md)
contract under the sole [feedback specification](../000-feedback-loop/spec.md).
This includes source-recovery and reconciliation checks used by core002 T001.
Complete actual local adoption T036 before those first uses. T003 reuses
that integration and retains the entire later harness acceptance; its full
consumer result is not an entry prerequisite. Full-profile followthrough
remains T035 after its actual complete AI/QC producers.

The [core children](../002-core-functorial-transport/tasks.md) execute first
and identify exact finite clauses of these existing owners. They do not
duplicate ownership or mark these larger tasks complete. The constructor-
bearing witness, source-only API composition, object/arrow actions and
extension trials must complete through cas-dsl [T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md#core-transport-gate)
before broad value-domain and downstream category work is prioritized.
The first candidate call uses the finite clauses in that child plan; the
published protocol still completes every advertised facility.


Task IDs are stable, not a total order. Follow the actual dependencies of the first selected
category interfaces and the advertised protocol. Work with the current cas-dsl T001–T004 and the
actual mathematical and computational owners. The contract and the initial checked direct Lean
client and real leaf develop together. Neither a completed generic kernel nor the surface DSL
nor advanced category data forms are prerequisites to the first real finite computation.
Historical consumer identifiers in individual tasks below refer to the archived workload
requirements, not active dependencies. All original substantive protocol checks remain due.

Each frame task changes the Lean codec, the native binding, public documentation and applicable
real-process tests together. Run contract tests after `just setup`; preserve existing valid code.
Use the current shared compatible tuple and publish the tested release before dependent work.

## Phase 1: Setup


## Executable entry and check boundaries

Before the first selected-core local preparation, build, test or computation,
complete T036 against the fixed existing baseline and the actual published
AI T001/QC T009 tuple. T036 integrates that released recorder at this
repository's actual callers; merely having an external release is insufficient.
Its own preparation uses the released outer command interface from the start.
T001/T002 and feature002 T001/T007 consume this completed local integration.
T003 later completes the entire protocol harness using it; neither full T003
nor the all-profile T035 is an entry prerequisite.

Every working-step command below names a file and exact case on the already
prepared compatible tuple. `--no-sync` forbids environment synchronization in
that command. The existing `just test-commit` hook selects the affected exact
case; it must not expand a named case into a whole file, setup, peer build or
full acceptance matrix. The sole feedback specification supplies the bound
and complete cost/multiplicity/aggregate-cost/remedy triage. Preparation, full
suites, fresh-checkout qualification and publication are separately mandatory
at their named milestone. An aggregate selector does not become a focused
check merely because it has one name. No selected-case result substitutes for
the full task acceptance below. Existing T022 remains completed at its recorded
tuple; requalification is due only when that tuple actually changes.

<!-- itree-task-document:v1:start -->
### Unit 1: T036

Paths: justfile, tests/conftest.py, .github/workflows/ci.yml, tests/contract/test_timing_publication.py, tests/contract/test_peer.py, tests/contract/test_negotiation.py, README.md, :(glob)records/timing/**

**Focused working-step check:** `uv run --frozen --no-sync pytest -q tests/contract/test_timing_publication.py::test_selected_core_nested_success_failure`, selected by the existing `just test-commit` gate after observed ordinary preparation.

- [ ] T036 id = "T036"
    order = 0
    prerequisites = ["T022","T037","T038"]
    requirements = []
    evidence = {"pending":"Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Integrate the complete released selected-core recorder at this repository's actual first-use callers. A separately allocated contract implementer consumes [AI000 T001](https://github.com/dzackgarza/ai/blob/main/specs/000-feedback-loop/tasks.md) and [QC000 T009](https://github.com/dzackgarza/ai-review-ci/blob/main/specs/000-feedback-loop/tasks.md)'s published compatible command/native-event, reader and durable-publication interface, including its complete selected Python/Lean/hook coverage. Adopt that implementation in `tests/conftest.py`, ordinary `just setup`, exact focused tests and existing hook/CI entry points; replace the local timer as an authority, retaining raw diagnostics separately. No second recorder, runner, store, schema or autonomous commit is introduced. **Entry:** the fixed baseline2bc9fd49 already contains the real peer and SDK fixtures. Invoke the published outer command interface before this unit's own first setup/build/check, so preparing the local adoption is observed from its actual start. T001/T002's future recovery changes and the full T003 protocol harness are not prerequisites. **Fixed focused control:** an actual parent invokes one successful tiny child and one child exiting3 through the shared interface. Require monotonic observed intervals, exact actual outcomes, run/parent/child and source/input/environment identities, and both nested records. Deliberate record-delivery failure must fail complete-history acceptance while retaining the observed native exit3; unexecuted work is unexecuted. **Complete local milestone:** through the newly adopted real callers, observe ordinary uv preparation and `lake build cas-peer`, then the existing `test_sdk_leaf_immediate` and UTF-8 roundtrip selectors. Include actual fixture/construction/nested events and a failed and interrupted run. At each of two distinct source/input revisions, execute the exact focused route, the unchanged staged hook, the outgoing hook and the current-core CI route through these actual callers. Retain each route's actual success/failure/interruption and every constituent preparation, build, fixture, construction and nested record with its released run/parent/process, source/input/environment and monotonic context. The full two-revision by four-route qualification is mandatory here before any first-use consumer; it is not deferred to T003 or T035. Publish normalized history to `records/timing/` in the normal authorized workflow at a finite evidence cut. From a fresh checkout the existing reader must recover and compare both complete revision tuples and all four routes without ignored local files or expired CI artifacts. Preserve later publication-hook events as durable pending records. This complete selected-core capability is published before its consumers start; it does not claim full QC T010/all-profile or T003 harness completion. **After:** actual published AI000 T001/QC000 T009 and the existing compatible T022 preparation tuple. **Consumers:** local T001/T002, feature002 T001/T007 and later T003. T035 retains all-profile integration. **Publication:** unchanged `just test-push`, then `tests/contract/test_timing_publication.py::test_selected_core_history_publication` against the actual published revision and normalized history; this fresh-checkout/publication check is a milestone, not a working-step run."
    acceptance = "The complete requirement in the description."

### Unit 2: T001

Paths: :(glob)CasContract/**, :(glob)python/**, :(glob)peer/**, :(glob)tools/**, :(glob)tests/**, :(glob)api/**, pyproject.toml, uv.lock, justfile, lakefile.lean, lake-manifest.json, lean-toolchain, :(glob)records/timing/**

**Focused working-step check:** `uv run --frozen --no-sync pytest -q tests/contract/test_peer.py::test_sdk_leaf_immediate tests/contract/test_negotiation.py::test_utf8_byte_lengths_and_increasing_request_ids`, selected by the existing `just test-commit` gate.

**Complete milestone:** all acceptance and full checks in this task remain mandatory outside focused checkpoint hooks; then run the unchanged `just test-push` gate. Producer publication precedes the separate consumer pin/check and never requires that consumer to finish first.

- [ ] T001 id = "T001"
    order = 1
    prerequisites = ["T036","T022"]
    requirements = []
    evidence = {"pending":"Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Preserve and reconcile the complete fixed recovered implementation on the current contract line. The actual recovery inputs are main-line [6ea643400bdfd11532923fb3aad1736555bc0c41](https://github.com/dzackgarza/lean-cas-dsl-leaf-contracts/commit/6ea643400bdfd11532923fb3aad1736555bc0c41) and [d8766655bc710952d05760f32a3c5f17a723126b](https://github.com/dzackgarza/lean-cas-dsl-leaf-contracts/commit/d8766655bc710952d05760f32a3c5f17a723126b), including d876's outstanding-local archive SHA256 `bd78d1389e68d5610fb5070ad22c100eff4a48c5e900bda5e812317b5b89b27f`. Compare historical a0417b0/dcb9a15/3d265fe/db5fd5d as source inputs; they are not ancestors of captured main2bc9fd49 and must not be blindly merged. Preserve another workstream's dirty work. The fixed inventory is `CasContract/Port.lean`, `python/{cas_port,cas_session,cas_interfaces}.py`, `pyproject.toml`, `uv.lock`, `justfile`, `lakefile.lean`, `peer/`, `tests/{conftest.py,contract,leaves,scenarios}`. Keep main's actual `CategoryIdentity`, `Registration`, `Interface` and their two Lean tests. Retain the later423e353 manifest-test correction. The d876→2bc comparison of that runtime/harness inventory differs only in that corrected test; any further recovery change must identify the actual compared blob and required behavior in the existing native work/recovery record. Do not create another recovery registry or resurrect archived kernel imports. **Fixed executable acceptance:** the real SDK scenario preserves opaque text `opaque SDK input ℤ😀`, scope `scope-0-ℤ😀`, request0, one exact reply and no negotiation stratum. The real roundtrip preserves `ℤ😀`, `later request — café`, byte lengths and request IDs `[0,7]` exactly, with two replies. At the recovery milestone run the complete existing peer/negotiation/manifest suite on the observed prepared tuple, including scenario tracing and zero-computation negotiation negatives. Historical a041's commit-body claim of thirteen tests is not an existing test suite. **Acceptance:** the complete retained implementation and its actual recovery record are in a published revision with the fixed controls passing. Later incompatible v3 grammar/removals belong to feature002 T007 and their conformance children; the original suspension/export/map obligations stay at T006–T012. An echo scenario is not their full qualification. **After:** completed T036, actual AI T001/QC T009 and the compatible T022 tuple, before this task's first preparation, source-recovery check, setup or build. The baseline fixtures used by T036 already exist at2bc9fd49; T036 does not require this task's future implementation."
    acceptance = "The complete requirement in the description."

### Unit 3: T002

Paths: AGENTS.md, README.md, CONTRIBUTING.md, .specify/memory/constitution.md, :(glob)specs/001-released-contract-v2/**, :(glob)api/**, :(glob)CasContract/**, :(glob)python/**, :(glob)records/timing/**, tests/contract/test_manifest.py

**Focused working-step check:** `uv run --frozen --no-sync pytest -q tests/contract/test_manifest.py::test_documented_manifest tests/contract/test_manifest.py::test_bad_second_registration_admits_nothing tests/contract/test_manifest.py::test_malformed_document_is_not_semantic`, selected by the existing `just test-commit` gate.

**Complete milestone:** all acceptance and full checks in this task remain mandatory outside focused checkpoint hooks; then run the unchanged `just test-push` gate. Producer publication precedes the separate consumer pin/check and never requires that consumer to finish first.

- [ ] T002 id = "T002"
    order = 2
    prerequisites = ["T001","T036"]
    requirements = ["FR-028"]
    evidence = {"pending":"Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Reconcile the complete recovered source, constitution, public specification and plan (FR-028), preserving the current typed admission owners. **After:** T001 and T036. The exact baseline behavior is protocol2 with the current six `Failure.Stratum` constructors; feature002 T007 supplies sole3 migration, feature002 T008 supplies the mixed-engine conformance boundary, and local T008 supplies `internal`. Identify those required changes at those actual owners, without claiming they already work or making this source reconciliation depend on their completion. **Fixed checks:** the documented manifest roundtrips exactly; the existing invalid second row yields `invalid`, `registrations=[]` and its row index; truncated JSON yields `malformed` and no admitted rows. At the full reconciliation milestone run `lake env lean CasContract/RegistrationTests.lean` and `lake env lean CasContract/InterfaceTests.lean` after observed ordinary preparation. Preserve all twelve CategoryExpr roundtrips, exact typed category/version/operation/input admission, both competing providers in either order, duplicate-port rejection and generated exact-pair payloads. Invoke the actual `tools/export_api.py --output` option on a private comparison path: without an admission probe require `publicationKind=\"declarations\"`, `categoryInterfaceVersion=1`, `categoryInterfaces=[]`; with the genuine checked probe retain its exact nonempty checked signatures, source-lock before/after validation and atomic replacement. There is no invented `--check` flag. Scan actual Lean import/require declarations in `CasContract`, `peer`, `tools` and `lakefile.lean`: no CasCompiler/CasRuntime/CasKernel/CasSurface or archived lean-cas-dsl dependency may remain. Do not restore the obsolete `export_admission_addresses.lean` kernel dependency. **Acceptance:** published recovered source passes those exact baseline behavior/type/export checks, and every later required migration is assigned to its real implementation/release owner. When T007 migrates the peer scenarios, retain all framing/order/stratum assertions with the intended sole3 grammar; do not retain a v2 fallback to satisfy an old fixture. Source reconciliation does not close future common-protocol or native mathematical conformance."
    acceptance = "The complete requirement in the description."

### Unit 4: T022

Paths: lean-toolchain, lake-manifest.json, .github/workflows/ci.yml, :(glob)records/timing/**

**Preserved completed unit:** retain the original completion state. Its full
image/toolchain check below is the required preparation/requalification
milestone when the actual shared tuple changes, not a repeated focused
working-step test. The ordinary commit/push hooks remain unchanged.

- [x] T022 id = "T022"
    order = 3
    prerequisites = []
    requirements = ["FR-026","SC-007"]
    evidence = {"resolved":[{"kind":"commit","repository":"dzackgarza/lean-cas-dsl-leaf-contracts","sha":"ba1135e40ab2d352a4bb82e19ee4658bdb959256","url":"https://github.com/dzackgarza/lean-cas-dsl-leaf-contracts/commit/ba1135e40ab2d352a4bb82e19ee4658bdb959256"}]}
    goals = []
    description = "Move `main` to the Mathlib revision and the toolchain that the research image records (FR-026; research R18; issue #12). On `main`, set `lean-toolchain` to the toolchain of the image and run `lake update lean_categories`; repair in this repository each module that the new Mathlib breaks, with its statement unchanged; close #12 with a comment that names the commit. **Files**: `lean-toolchain`, `lake-manifest.json`, `.github/workflows/ci.yml`, the modules that the update breaks. **Full tuple milestone**: in a container made from the image, `lake build` passes and `lake env lean` elaborates a file whose only line is `import Mathlib` (SC-007). **Acceptance**: `lake-manifest.json` names the Mathlib revision that the image records. **Consumer**: shared research image and cas-dsl T001–T003. **After**: none."
    acceptance = "The complete requirement in the description."

## Phase 2: Foundational

### Unit 5: T003

Paths: pyproject.toml, uv.lock, justfile, .github/workflows/ci.yml, lakefile.lean, peer/Driver.lean, peer/protocol_peer.py, peer/leaves.json, peer/README.md, tests/conftest.py, tests/leaves/immediate.py, tests/contract/test_peer.py, :(glob)records/timing/**, specs/000-feedback-loop/spec.md

**Focused working-step check:** `uv run --frozen --no-sync pytest -q tests/contract/test_peer.py::test_sdk_leaf_immediate`, selected by the existing `just test-commit` gate.

**Complete milestone:** all acceptance and full checks in this task remain mandatory outside focused checkpoint hooks; then run the unchanged `just test-push` gate. Producer publication precedes the separate consumer pin/check and never requires that consumer to finish first.

- [ ] T003 id = "T003"
    order = 4
    prerequisites = ["T002","T036","dzackgarza/lean-cas-dsl-leaf-contracts#16:T007"]
    requirements = ["FR-020","SC-001","SC-002"]
    evidence = {"pending":"Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Build the tier 1 harness and both protocol peers at negotiation (FR-020; research R11, R16). Add `pytest` as a dev dependency (`uv add --dev pytest`); add recipes `setup` (`uv sync --frozen`, `lake build cas-peer`) and `test` (`uv run --frozen pytest tests/contract`) to `justfile`, and run `test` in `test-push` and in CI after `setup`. Write `peer/Driver.lean` (executable `cas-peer` in `lakefile.lean`, importing only `CasContract.Port` and `CasContract.Failure`): `cas-peer run SCENARIO -- LEAF_COMMAND` starts the leaf, runs the sole protocol-3 negotiation, sends each scenario frame and compares each reply or outcome, exiting nonzero at the first difference; `cas-peer manifest PATH` decodes a manifest. Write `peer/protocol_peer.py` and `peer/leaves.json`: an SDK leaf whose replies come from the scenario file given as its argument. Write `tests/leaves/immediate.py`, an SDK leaf that negotiates and answers one immediate request. At `tests/conftest.py`, integrate the released shared recorder and preserve the raw diagnostic view `tests/logs/<UTC>-<rev>.log` plus one record per test in `tests/timing/records.jsonl` (research R12), without implementing a second timer. The shared normalized history below remains the durable publication route, reusing the completed T036 integration. **Files**: `pyproject.toml`, `uv.lock`, `justfile`, `.github/workflows/ci.yml`, `lakefile.lean`, `peer/Driver.lean`, `peer/protocol_peer.py`, `peer/leaves.json`, `peer/README.md`, `tests/conftest.py`, `tests/leaves/immediate.py`, `tests/contract/test_peer.py`, `tests/logs/`, `tests/timing/records.jsonl`. **Full milestone check**: `just setup && just test` runs a test that negotiates between `cas-peer` and `tests/leaves/immediate.py` and a test in which `cas-peer` drives `peer/protocol_peer.py` through its scenario. **Acceptance**: the run writes one log and one timing record per test and finishes in under five minutes (SC-001, SC-002); these raw local logs and timing captures stay outside Git. Follow the sole [feedback specification](../000-feedback-loop/spec.md). Before the first actual setup/build/check, consume the complete selected-core [QC feature000 T009](https://github.com/dzackgarza/ai-review-ci/blob/main/specs/000-feedback-loop/tasks.md) release and its [AI T001](https://github.com/dzackgarza/ai/blob/main/specs/000-feedback-loop/tasks.md) contract. Their separate implementers supply the recorder, native event coverage, reader and durable publication; this worker integrates that actual tuple into the existing harness, focused selector, hooks and CI. Reuse the shared exact-file/exact-case focused interface and default 60-second bound; preparation stays outside focused/hook checks. Preserve the real Lean/Lake and Python/uv/pytest setup/build/fixture/construction/nested events, current public service/map continuations, outcomes and run/source/input/environment context from day one. Publish normalized `records/timing/` through the normal authorized workflow at a finite cut; later publication-hook events remain durable pending, and no recorder commits/pushes. Check two source/input revisions, a real nested call, failure/interruption and fresh-checkout readability without ignored captures. T035 completes all-profile followthrough using this same route. **Consumer:** core002's real candidate checks and cas-dsl's protocol-peer checks. **After:** T002, T036, feature002 T007's complete generic v3 binding and the actual QC T009 core-ready tuple (QC T001/T002/T003/T006/T008 plus AI T001). These producers use existing native fixture callers and do not wait for this harness."
    acceptance = "The complete requirement in the description."

## Phase 3: User Story 2 and User Story 1 — the protocol frames


T036 owns initial executable recorder adoption before this harness work. Reuse
that integration at `tests/conftest.py`, preparation, focused and hook/CI
callers; do not add a local recorder. This task still completes every original
real peer/frame, setup, tier-1, failure, nested and fresh-checkout obligation.
The full `just setup && just test` run is its preparation/full-harness
milestone, never the focused working-step command.

### Unit 6: T004

Paths: CasContract/Port.lean, python/cas_port.py, python/cas_session.py, api/python-sdk.md, api/manifest.md, api/wire-examples.md, tests/contract/test_negotiation.py, tests/leaves/immediate.py, :(glob)tests/scenarios/negotiation-*.json, :(glob)records/timing/**

**Focused working-step check:** `uv run --frozen --no-sync pytest -q tests/contract/test_negotiation.py::test_utf8_byte_lengths_and_increasing_request_ids`, selected by the existing `just test-commit` gate.

**Complete milestone:** all acceptance and full checks in this task remain mandatory outside focused checkpoint hooks; then run the unchanged `just test-push` gate. Producer publication precedes the separate consumer pin/check and never requires that consumer to finish first.

- [ ] T004 id = "T004"
    order = 5
    prerequisites = ["T003","dzackgarza/lean-cas-dsl-leaf-contracts#16:T007"]
    requirements = ["FR-001","FR-002","FR-003"]
    evidence = {"pending":"Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "[US2] Framing and negotiation (FR-001, FR-002, FR-003; disagreement D1). Delete `Ready`, `readyOf`, the `capabilities` field and every v1 frame and argument from `CasContract/Port.lean`, `python/cas_port.py` and the documents. The actual generic protocol-3 migration is implemented by feature002 T007 and qualified by T002/T003; this task retains and verifies the negotiation grammar, monotone request IDs and public documentation with no v2 decoder or fallback. State the request grammar and monotone request IDs. **Files**: `CasContract/Port.lean`, `python/cas_port.py`, `python/cas_session.py`, `api/python-sdk.md`, `api/manifest.md`, `api/wire-examples.md`, `tests/contract/test_negotiation.py`, `tests/leaves/immediate.py`, `tests/scenarios/negotiation-*.json`. **Full milestone check**: `uv run --frozen pytest tests/contract/test_negotiation.py`, then `git grep -n \"readyOf\\|adapter_version\\|capabilities\" -- CasContract python api` prints nothing. **Acceptance**: the tests show a complete negotiation; a `ready` frame without `suspend-resume/2` gives `unavailable` with `incompatible_protocol` and no request; an extra feature string is accepted; an extra field is malformed. **Consumer**: kernel T017. **After**: T003 and feature002 T007's protocol-3 migration (with T002/T003 qualification for the native boundary)."
    acceptance = "The complete requirement in the description."
### Unit 7: T005

Paths: peer/Driver.lean, CasContract/Interface.lean, CasContract/InterfaceTests.lean, research.md, CasContract/Registration.lean, api/manifest.md, api/manifest.schema.json, tests/contract/test_manifest.py, :(glob)tests/scenarios/manifest-*.json, tests/scenarios/two-providers.json, :(glob)records/timing/**

**Focused working-step check:** `uv run --frozen --no-sync pytest -q tests/contract/test_manifest.py::test_bad_second_registration_admits_nothing`, selected by the existing `just test-commit` gate.

**Complete milestone:** all acceptance and full checks in this task remain mandatory outside focused checkpoint hooks; then run the unchanged `just test-push` gate. Producer publication precedes the separate consumer pin/check and never requires that consumer to finish first.

- [ ] T005 id = "T005"
    order = 6
    prerequisites = ["T004"]
    requirements = ["FR-004"]
    evidence = {"pending":"Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "[US1] [US3] Manifest (FR-004; D2; issue #1). Make `backends`, `registrations`, `args`, `preferredRoutes`, `category` and `version` required; implement the typed category-version metadata and admit each exact quadruple with Manifest.admit on the checked port payloads, using the existing route resolver (FR-004), reject every unknown field, keep the nonempty-route rule, and keep all-or-none admission of a manifest. Add the manifest of User Story 3, two registrations of one operation at one input form with different backends. **Canonical fields** (data model, lines 12-15): `Backend.name` is unique and each `Registration.backend` names a declared backend (`data-model.md:12-13`); a registration's `operation`, `input`, `category` and `version` are one exact port admitted at the declared category/version, where the version is a nonnegative integer of a published supported domain (`data-model.md:13-14`); `PreferredRoute.route` is nonempty and a surviving route of `name` on `receiver` (`data-model.md:15`). **Source decisions**: `research.md` R8, \"T005 typed supplier\" — the payload is `meth.cardinality` resolved through `fun.sets.cardinality : Core(Sets) ⥤ Disc(Card)` with its checked input object; the supported versions are `obj.sets.fin@1` and `obj.sets.integers@2`; a preferred route resolves its receiver identifier to the registered category expression and each ordered label to a typed `EdgeRef` before `isFirstOperationBindingRoute`. **Work surfaces**: `cas-peer manifest PATH` in `peer/Driver.lean` decodes the document and then calls the shared typed `Manifest.admit` (`CasContract/Interface.lean`) with the checked port supplier and the real route resolver; a command that stops at `Manifest.parse` and echoes the input does not satisfy this task. The typed admission returns the resolved payloads, and the command prints those, keeping the `invalid` (reached semantic) and `malformed` (document/wire) strata distinct with `registrations: []` on rejection. The local typed control in `CasContract/InterfaceTests.lean` carries the actual resolved functor-action payload together with its checked input object, and the category-local ports `obj.sets.fin@1` and `obj.sets.integers@2`; a `Name × Name` payload or an `obj.sets.fin` row at version 0 is replaced, not retained. **Proof obligations**: independent admission of the valid first row; every competing-provider pair admitted in either input order without ranking; the schema-valid semantically invalid second row rejected at its exact index with no admitted prefix; a surviving preferred route and a shadowed one — `·` on `cat.groups` along `fun.groups.monoid` survives, while the same name on `cat.rings` along `fun.rings.multiplicative_monoid` is rejected because `cat.rings` binds `·` directly; and malformed, unknown or non-serving typed route identities (unknown functor, classifier or constructor, a label that is not an edge of the current expression, an unknown receiver identifier) rejected rather than only an empty route. Keep the existing schema, category, version and backend negatives. **Files**: `peer/Driver.lean`, `CasContract/Interface.lean`, `CasContract/InterfaceTests.lean`, the checked port supplier generated per `research.md` R8, `CasContract/Registration.lean`, `api/manifest.md`, `api/manifest.schema.json`, `tests/contract/test_manifest.py`, `tests/scenarios/manifest-*.json`, `tests/scenarios/two-providers.json`. **Full milestone check**: `uv run --frozen pytest tests/contract/test_manifest.py`, plus the typed control `lake env lean CasContract/InterfaceTests.lean` after `lake build cas-peer`. **Acceptance**: `cas-peer manifest` accepts the example of `api/manifest.md` and `tests/scenarios/two-providers.json` with both registrations and no order between them; it rejects a field `priority`, a missing `registrations`, an empty `route`, and a manifest whose second registration is invalid, naming the field or row and admitting none of its registrations (issue #1); missing, unknown or inconsistent category/version also rejects all rows. **Consumer**: kernel T017, kernel T028. **After**: T004."
    acceptance = "The complete requirement in the description."
### Unit 8: T006

Paths: CasContract/Port.lean, python/cas_session.py, api/kernel-service.md, api/python-sdk.md, tests/contract/test_references.py, tests/leaves/references.py, :(glob)tests/scenarios/references-*.json, :(glob)records/timing/**

**Focused working-step check:** `uv run --frozen --no-sync pytest -q tests/contract/test_references.py::test_backward_reference_and_expired_scope`, selected by the existing `just test-commit` gate.

**Complete milestone:** all acceptance and full checks in this task remain mandatory outside focused checkpoint hooks; then run the unchanged `just test-push` gate. Producer publication precedes the separate consumer pin/check and never requires that consumer to finish first.

Implement the named case with a valid backward resultRef resolved unchanged, then a foreign/expired/closed-owner scope rejected before native access; the full milestone additionally covers self, forward, out-of-range and negative indices.

- [ ] T006 id = "T006"
    order = 7
    prerequisites = ["T004"]
    requirements = ["FR-005","FR-030"]
    evidence = {"pending":"Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "[US2] Exact references and graph controls (FR-005, FR-030). Complete the decoders of `inputRef`, `resultRef`, `scopeRef`, `$cas.project` and `$cas.apply` and the SDK `Proxy` and gateway checks. Reject references to a stale, foreign or post-close owner before native access and never revive a reference by reconnecting. **Files**: `CasContract/Port.lean`, `python/cas_session.py`, `api/kernel-service.md`, `api/python-sdk.md`, `tests/contract/test_references.py`, `tests/leaves/references.py`, `tests/scenarios/references-*.json`. **Full milestone check**: `uv run --frozen pytest tests/contract/test_references.py`. **Acceptance**: a self, forward or out-of-range `resultRef`, a negative `inputRef` index and a `scopeRef` of an expired, foreign or closed-connection frame are rejected, and valid references pass unchanged; no stale resource is recovered by replay. **Consumer**: kernel T018, T170. **After**: T004."
    acceptance = "The complete requirement in the description."
### Unit 9: T007

Paths: CasContract/Port.lean, python/cas_session.py, api/kernel-service.md, api/python-sdk.md, tests/contract/test_replies_exports.py, tests/leaves/exports.py, :(glob)tests/scenarios/exports-*.json, :(glob)records/timing/**

**Focused working-step check:** `uv run --frozen --no-sync pytest -q tests/contract/test_replies_exports.py::test_two_captures_fresh_frames_and_discard`, selected by the existing `just test-commit` gate.

**Complete milestone:** all acceptance and full checks in this task remain mandatory outside focused checkpoint hooks; then run the unchanged `just test-push` gate. Producer publication precedes the separate consumer pin/check and never requires that consumer to finish first.

Implement the named case with exactly two captures, two invocations in fresh frames, discard of one request and a later revoked-token unavailable result; the full milestone retains duplicate-token, missing-exports, failure/cancellation atomicity and worker-close retirement controls.

- [ ] T007 id = "T007"
    order = 8
    prerequisites = ["T006"]
    requirements = ["FR-006","FR-007","FR-008","FR-030"]
    evidence = {"pending":"Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "[US2] Replies, exports, export invocation and discard (FR-006, FR-007, FR-008, FR-030). Fix the exact `ok` reply with `exports`; one export entry per new token; the `$cas.invoke_export` grammar with the capture prefix and the `published` and `dependent` contexts; invocation-local frames; `$cas.discard` and its acknowledgement. Failure, cancellation or worker close publishes no partial export/result and retires only the owned resources without replay. **Files**: `CasContract/Port.lean`, `python/cas_session.py`, `api/kernel-service.md`, `api/python-sdk.md`, `tests/contract/test_replies_exports.py`, `tests/leaves/exports.py`, `tests/scenarios/exports-*.json`. **Full milestone check**: `uv run --frozen pytest tests/contract/test_replies_exports.py`. **Acceptance**: an export with two captures is invoked twice with fresh frames; a duplicate token entry is malformed; a reply without `exports` is malformed; discard revokes only the tokens of its request and a later invocation of a revoked token fails as `unavailable`; cancellation/failure publishes no partial state, and closing the leaf retires its exports without reconnecting/reviving them. **Consumer**: kernel T021, kernel T020, T170. **After**: T006."
    acceptance = "The complete requirement in the description."
### Unit 10: T008

Paths: CasContract/Failure.lean, CasContract/Port.lean, api/kernel-service.md, tests/contract/test_failures.py, tests/leaves/failing.py, :(glob)tests/scenarios/failures-*.json, :(glob)records/timing/**

**Focused working-step check:** `uv run --frozen --no-sync pytest -q tests/contract/test_failures.py::test_stratum_and_opaque_payload_boundary`, selected by the existing `just test-commit` gate.

**Complete milestone:** all acceptance and full checks in this task remain mandatory outside focused checkpoint hooks; then run the unchanged `just test-push` gate. Producer publication precedes the separate consumer pin/check and never requires that consumer to finish first.

Implement the named case with a real internal error frame, unsupported naming a different operation rejected as malformed, and a well-framed opaque payload admitted unchanged; the full milestone reaches every one of the seven strata and verifies failure publishes no partial handle or partial result while earlier valid state survives (FR-030).

- [ ] T008 id = "T008"
    order = 9
    prerequisites = ["T007"]
    requirements = ["FR-011","FR-030"]
    evidence = {"pending":"Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "[US2] [US3] Failure strata (FR-011, FR-030; D4; pull request #6). Add `internal` to `CasContract/Failure.lean`; map `error`, `unsupported` and malformed replies; preserve atomic managed state on error and worker loss; rewrite the failure table of `api/kernel-service.md` with stratum names; close pull request #6 with a comment that names the commit that carries its stratum. **Files**: `CasContract/Failure.lean`, `CasContract/Port.lean`, `api/kernel-service.md`, `tests/contract/test_failures.py`, `tests/leaves/failing.py`, `tests/scenarios/failures-*.json`. **Full milestone check**: `uv run --frozen pytest tests/contract/test_failures.py`. **Acceptance**: each of the seven strata is reached from a real frame or an empty registration set; `unsupported` naming a different `op` is malformed; a well-framed reply with arbitrary opaque data is admitted and no stratum names it (User Story 3, scenario 2); failure, cancellation or process loss publishes no partial state, leaves earlier valid state intact, retires the dead connection's references as unavailable without replay, and does not claim to undo external engine side effects. **Consumer**: kernel T027, T170. **After**: T007."
    acceptance = "The complete requirement in the description."
### Unit 11: T009

Paths: CasContract/Port.lean, python/cas_port.py, api/deferred.schema.json, api/kernel-service.md, tests/contract/test_deferred.py, tests/leaves/deferred.py, :(glob)tests/scenarios/deferred-*.json, :(glob)records/timing/**

**Focused working-step check:** `uv run --frozen --no-sync pytest -q tests/contract/test_deferred.py::test_two_node_backward_reference`, selected by the existing `just test-commit` gate.

**Complete milestone:** all acceptance and full checks in this task remain mandatory outside focused checkpoint hooks; then run the unchanged `just test-push` gate. Producer publication precedes the separate consumer pin/check and never requires that consumer to finish first.

Implement the named case with two exact primitive nodes and resultRef(0) in node two; the full milestone additionally rejects forward references and nested literal deferredData and checks the missing-child outcome.

- [ ] T009 id = "T009"
    order = 10
    prerequisites = ["T008"]
    requirements = ["FR-009"]
    evidence = {"pending":"Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "[US1] Deferred programs (FR-009; D5). State and decode `deferredData` with backward references, reject a nested literal `deferredData`, and state that a child with no eligible realization gives the parent the `noImplementation` outcome naming the child operation. **Files**: `CasContract/Port.lean`, `python/cas_port.py`, `api/deferred.schema.json`, `api/kernel-service.md`, `tests/contract/test_deferred.py`, `tests/leaves/deferred.py`, `tests/scenarios/deferred-*.json`. **Full milestone check**: `uv run --frozen pytest tests/contract/test_deferred.py`. **Acceptance**: a two-node program with `resultRef(0)` in the second call is accepted, and a nested `deferredData` and a forward reference are rejected. **Consumer**: kernel T022. **After**: T008."
    acceptance = "The complete requirement in the description."
### Unit 12: T010

Paths: CasContract/Port.lean, python/cas_session.py, api/python-sdk.md, api/kernel-service.md, tests/contract/test_suspension.py, tests/leaves/suspending.py, :(glob)tests/scenarios/suspension-*.json, :(glob)records/timing/**

**Focused working-step check:** `uv run --frozen --no-sync pytest -q tests/contract/test_suspension.py::test_second_resume_and_no_implementation_slot`, selected by the existing `just test-commit` gate.

**Complete milestone:** all acceptance and full checks in this task remain mandatory outside focused checkpoint hooks; then run the unchanged `just test-push` gate. Producer publication precedes the separate consumer pin/check and never requires that consumer to finish first.

Implement the named case with the actual two-child suspension, one proxy and NoImplementation("op.x","in.x"), a new second token and consumed-token rejection. Retain empty-group and illegal leaf noImplementation frame rejection in the full milestone.

- [ ] T010 id = "T010"
    order = 11
    prerequisites = ["T009"]
    requirements = ["FR-010"]
    evidence = {"pending":"Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "[US1] Adaptive suspension and the `noImplementation` slot (FR-010; D6; research R5). Add `cas_session.NoImplementation`, send it to the generator at its slot, reject a leaf reply that contains the constructor `noImplementation` before it is written, admit the constructor in the Lean decoder only in `$cas.resume` `results`, and keep one-use tokens and repeated suspension. **Files**: `CasContract/Port.lean`, `python/cas_session.py`, `api/python-sdk.md`, `api/kernel-service.md`, `tests/contract/test_suspension.py`, `tests/leaves/suspending.py`, `tests/scenarios/suspension-*.json`. **Full milestone check**: `uv run --frozen pytest tests/contract/test_suspension.py`. **Acceptance**: a generator that suspends with two children receives a proxy and a `NoImplementation(\"op.x\",\"in.x\")`, then suspends again with a new token and returns; a second resume of a consumed token is malformed; an empty child group is malformed; a reply containing `noImplementation` raises in the SDK and no frame is written. **Consumer**: kernel T023. **After**: T009."
    acceptance = "The complete requirement in the description."
### Unit 13: T011

Paths: CasContract/Port.lean, python/cas_session.py, api/python-sdk.md, api/kernel-service.md, tests/contract/test_decision.py, tests/leaves/predicate.py, :(glob)tests/scenarios/decision-*.json, :(glob)records/timing/**

**Focused working-step check:** `uv run --frozen --no-sync pytest -q tests/contract/test_decision.py::test_option_bool_outcomes`, selected by the existing `just test-commit` gate.

**Complete milestone:** all acceptance and full checks in this task remain mandatory outside focused checkpoint hooks; then run the unchanged `just test-push` gate. Producer publication precedes the separate consumer pin/check and never requires that consumer to finish first.

Implement the named case with some true, some false and none preserving two truths and unknown without a stratum; reject a raw JSON Boolean and status:"unknown". The full milestone retains every wrong-value/role variant.

- [ ] T011 id = "T011"
    order = 12
    prerequisites = ["T010"]
    requirements = ["FR-012"]
    evidence = {"pending":"Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "[US2] Decision replies (FR-012; D14; research R6). Decode and encode the `Option Bool` decision packet as the value of every decision reply (property requests and morphisms into $\\Omega$), map `none` to the outcome `unknown` with no stratum, add the SDK helper `cas_session.decision`, and keep the leaf statuses `ok`, `suspended`, `unsupported` and `error`. **Files**: `CasContract/Port.lean`, `python/cas_session.py`, `api/python-sdk.md`, `api/kernel-service.md`, `tests/contract/test_decision.py`, `tests/leaves/predicate.py`, `tests/scenarios/decision-*.json`. **Full milestone check**: `uv run --frozen pytest tests/contract/test_decision.py`. **Acceptance**: the packets `some true`, `some false` and `none` decode to two truth values and the outcome `unknown`; a JSON boolean, a string and a reply with `status:\"unknown\"` are malformed. **Consumer**: kernel T302, kernel T113. **After**: T010."
    acceptance = "The complete requirement in the description."
### Unit 14: T012

Paths: python/cas_session.py, api/python-sdk.md, tests/contract/test_routines.py, :(glob)records/timing/**

**Focused working-step check:** `uv run --frozen --no-sync pytest -q tests/contract/test_routines.py::test_negotiated_entrypoint_and_delegation`, selected by the existing `just test-commit` gate.

**Complete milestone:** all acceptance and full checks in this task remain mandatory outside focused checkpoint hooks; then run the unchanged `just test-push` gate. Producer publication precedes the separate consumer pin/check and never requires that consumer to finish first.

Implement the named case with one entrypoint and one delegated observation under negotiation, then the same base hello with no routines field and one stderr line per actual frame. Preserve every handler/export/suspend/resume/dispose observation in the milestone.

- [ ] T012 id = "T012"
    order = 13
    prerequisites = ["T011"]
    requirements = ["FR-013","FR-023"]
    evidence = {"pending":"Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "[US1] Routine observations and SDK logging (FR-013, FR-023). Keep `routine-observations/1` and `invoke_routine`; add the standard-error logger of every frame, handler, export, suspension, resume and disposal. **Files**: `python/cas_session.py`, `api/python-sdk.md`, `tests/contract/test_routines.py`. **Full milestone check**: `uv run --frozen pytest tests/contract/test_routines.py`. **Acceptance**: a negotiated reply has one `entrypoint` and one `delegated` record, a base hello has no `routines` field, and the run log has one log line per frame. **Consumer**: kernel T100. **After**: T011."
    acceptance = "The complete requirement in the description."
### Unit 15: T013

Paths: api/kernel-service.md, api/README.md, api/wire-examples.md, api/manifest.md, tests/contract/test_document_examples.py, :(glob)tests/scenarios/document-examples-*.json, :(glob)records/timing/**

**Focused working-step check:** `uv run --frozen --no-sync pytest -q tests/contract/test_document_examples.py::test_current_primitive_and_returned_map_examples`, selected by the existing `just test-commit` gate.

**Complete milestone:** all acceptance and full checks in this task remain mandatory outside focused checkpoint hooks; then run the unchanged `just test-push` gate. Producer publication precedes the separate consumer pin/check and never requires that consumer to finish first.

Implement the named case by replaying one actual generated primitive request and its returned-map continuation from the operative documents through the real peer; every public example and both SC-004 commands remain mandatory at the full milestone.

- [ ] T013 id = "T013"
    order = 14
    prerequisites = ["T012"]
    requirements = ["FR-017","FR-018","FR-019","FR-004","SC-004"]
    evidence = {"pending":"Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "[US1] Public documents (FR-017, FR-018, FR-019; D3, D7–D11). Delete the legacy recipe framing, the raw-receiver permission and the three legacy wire forms; add `exports` to every example reply; delete the nearest-binding rule and link the kernel selection rule that CAT002 cites and FR-004; remove the greatest common divisor condition from the scalar-literal admission rule; replace \"producer receipt\" by the kernel's retained occurrence of the executed action; replace restated catalogue mathematics by links to generated rows; state FR-017 and FR-018 with one example each. Write the test that replays each example frame of these documents through `cas-peer`. **Files**: `api/kernel-service.md`, `api/README.md`, `api/wire-examples.md`, `api/manifest.md`, `tests/contract/test_document_examples.py`, `tests/scenarios/document-examples-*.json`. **Full milestone check**: `uv run --frozen pytest tests/contract/test_document_examples.py`, then the two commands of SC-004. **Acceptance**: each example frame of these documents is accepted by `cas-peer` when a scenario replays it, and SC-004 holds. **Consumer**: kernel T028, kernel T042, kernel T061, kernel T322. **After**: T012."
    acceptance = "The complete requirement in the description."

## Phase 4: User Story 1 — the generated category interface

### Unit 16: T014

Paths: tools/export_declared_ports.lean, CasContract/Interface.lean, tools/export_api.py, api/README.md, api/declared-ports.json, api/extension-ports.json, :(glob)records/timing/**, tests/contract/test_manifest.py

**Focused working-step check:** `uv run --frozen --no-sync pytest -q tests/contract/test_manifest.py::test_generated_publication_matches_admitted_pair`, selected by the existing `just test-commit` gate.

**Complete milestone:** all acceptance and full checks in this task remain mandatory outside focused checkpoint hooks; then run the unchanged `just test-push` gate. Producer publication precedes the separate consumer pin/check and never requires that consumer to finish first.

Implement the named case against the generated checked publication: one exact admitted operation/input pair roundtrips, a cross-pair and wrong version reject, and the actual structural flag matches its pinned declaration. The complete exporter/category/provenance checks below remain the milestone.

- [ ] T014 id = "T014"
    order = 15
    prerequisites = ["T013"]
    requirements = ["FR-014","FR-015","SC-005"]
    evidence = {"pending":"Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "[US1] Exporter: category view and structural flag (FR-014, FR-015; D12, D13; research R8, R9). Publish the actual typed catalogue at its structural owners directly from the built contract checkout, without requiring a successor kernel. Establish shared concrete port descriptions and use InterfacePort.publication on exactly the checked ports admitted by Manifest.admit for the checked publication; do not enumerate independent operation/form sets. Complete `categoryInterfaces` with object and morphism constructors, operations at their domains, immediate functor actions and dependencies; write `structural` on each functor row and functor action; generate the category-version domains and typed registration addresses from the pinned accepted declarations and selected public interfaces; commit generated output. **Files**: `tools/export_declared_ports.lean`, `CasContract/Interface.lean` and the shared checked publication probe, `tools/export_api.py`, `api/README.md`; generated `api/declared-ports.json`, `api/extension-ports.json`. **Full milestone check**: `jq` over `api/declared-ports.json`: every row of `functors` has a boolean `structural` equal to its lean-categories row at the pinned revision (SC-005), and the `cat.sets` entry exposes its actual catalogue members; the first released version exposes only its exact specified domain. The Core(Sets) entry owns the cardinality functor action. Check exported port keys against the actual admission relation, including wrong version, wrong owner and mismatched operation/form negatives. **Acceptance**: the provenance of the generated files names the locked revisions. **Consumer**: kernel T028; computational milestone order (kernel plan). **After**: T013."
    acceptance = "The complete requirement in the description."
### Unit 17: T021

Paths: tools/export_declared_ports.lean, tools/export_api.py, api/wire-examples.md, api/kernel-service.md, api/README.md, python/cas_interfaces.py, tests/contract/test_value_forms.py, tests/leaves/value_forms.py, :(glob)tests/scenarios/value-forms-*.json, api/declared-ports.json, :(glob)records/timing/**

**Focused working-step check:** `uv run --frozen --no-sync pytest -q tests/contract/test_value_forms.py::test_ten_kind_publication_identity`, selected by the existing `just test-commit` gate.

**Complete milestone:** all acceptance and full checks in this task remain mandatory outside focused checkpoint hooks; then run the unchanged `just test-push` gate. Producer publication precedes the separate consumer pin/check and never requires that consumer to finish first.

Implement the named identity case by reading the actual generated interface and the completed T023–T034 publication tuples for the ten original kinds; a missing kind or stale form/dependency identity fails. No new completion registry is created. The entire test_value_forms.py suite and every accepted/malformed real-frame pair remain the mandatory ten-kind milestone.

- [ ] T021 id = "T021"
    order = 16
    prerequisites = ["T014","T023","T024","T025","T026","T027","T028","T029","T030","T031","T032","T033","T034"]
    requirements = ["FR-025"]
    evidence = {"pending":"Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "[US1] Value forms of category data (FR-025; D17; research R17; issue #14). Declare in `api/wire-examples.md` and `api/kernel-service.md`, and generate in `api/declared-ports.json`, the form, validators, one worked example and one malformed example of each data kind of #14: native constructor values for `obj.sets.degrees`; registered rows applied to registered points for non-integral rationals, irrational reals, complex numbers, Kähler differentials and matrices; the power-object rows of lean-categories #191 for infinite subsets; the binder operation of #190 for binder requests; the registered limit with shape-object legs of #187 for a product with an infinite factor; the operation owners of #193 for an element operation in `apply`; a genuine morphism value for a closed point in a morphism position; the selected intermediate object in `compose`. Close #14 with a comment that names the commit. **Files**: `tools/export_declared_ports.lean`, `tools/export_api.py`, `api/wire-examples.md`, `api/kernel-service.md`, `api/README.md`, `python/cas_interfaces.py`, `tests/contract/test_value_forms.py`, `tests/leaves/value_forms.py`, `tests/scenarios/value-forms-*.json`; generated `api/declared-ports.json`. **Full milestone check**: `uv run --frozen pytest tests/contract/test_value_forms.py`, then `git grep -n \"leaf-chosen\\|leaf's choice\" api/` prints nothing. **Acceptance**: for each of the ten kinds, one accepted and one malformed frame pass through `cas-peer`, and the accepted frame is built by `cas_interfaces` from the generated layout. **Children and complete closure:** T023–T034 below are the actual receiving implementation tasks for all ten numbered kinds in issue #14, splitting scalar and binder domains so earlier consumers do not wait for later analytic domains. T021 closes only when every child and its original full ten-kind acceptance is complete. The earlier core finite constructor/point/map clauses remain owned by feature002 T001–T003/T007–T008 and are not blocked by these post-core children. Reuse their valid implementation; do not claim that it completes a broader child domain. The core v3 release advertises its exact supported interfaces/domains. Later forms use the existing declared interface-version/extension mechanism when compatible; an incompatible grammar change requires another major protocol with coordinated endpoints under RC8/RC10, without a fallback dialect. **After:** T014 and every completed, published T023–T034 child for aggregate closure; each child's exact formal producer below replaces the former whole-feature prerequisite. Existing formal001 T005 (#193), T013 (#191), T027 (#190) and T031 (#187) remain source/reuse owners, not blanket prerequisites. **Consumer:** the exact leaf version/task rows linked by T023–T034 and their corresponding cas-dsl parents. No dependency is inferred from a nonexistent leaf plan column. All ten forms and every original accepted/malformed frame obligation remain required for #14."
    acceptance = "The complete requirement in the description."
### Unit 18: T015

Paths: python/cas_interfaces.py, api/python-sdk.md, tests/contract/test_interfaces.py, tests/leaves/sets_category.py, tests/scenarios/sets-category.json, :(glob)records/timing/**

**Focused working-step check:** `uv run --frozen --no-sync pytest -q tests/contract/test_interfaces.py::test_dependent_endpoints_and_cross_pair_rejection`, selected by the existing `just test-commit` gate.

**Complete milestone:** all acceptance and full checks in this task remain mandatory outside focused checkpoint hooks; then run the unchanged `just test-push` gate. Producer publication precedes the separate consumer pin/check and never requires that consumer to finish first.

Implement the named case with actual declared constructor arguments and both image endpoints; wrong version and a cross-paired operation/input reject before dispatch. The complete public helper/quickstart acceptance remains mandatory.

- [ ] T015 id = "T015"
    order = 17
    prerequisites = ["T014","dzackgarza/lean-cas-dsl-leaf-contracts#16:T007"]
    requirements = ["FR-016","FR-017","FR-018"]
    evidence = {"pending":"Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "[US1] SDK category helpers (FR-016; D12). Complete `cas_interfaces.load_interfaces` with category, constructor, call and result access, and explicit dependent descriptors; write `tests/leaves/sets_category.py`, an implementation of `cat.sets` operations that builds every request and reply with these helpers and returns opaque scenario data. **Files**: `python/cas_interfaces.py`, `api/python-sdk.md`, `tests/contract/test_interfaces.py`, `tests/leaves/sets_category.py`, `tests/scenarios/sets-category.json`. **Full milestone check**: `uv run --frozen pytest tests/contract/test_interfaces.py` and the User Story 1 command of the [quickstart](quickstart.md). **Acceptance**: the method boundary consumes actual declared arguments produced by public source APIs under FR-017, without a residual route payload or saved constructor recipe; a map request carries both actual image endpoints (FR-018). **Consumer**: kernel T028, kernel T042, kernel T061, kernel T322, the kernel category tasks. **After**: T014 and feature002 T007's actual initial finite generated forms. For each later form, consume its specific completed T023–T034 child before first use; the initial SDK does not wait for all T021. Resolve calls using the actual structural expression, selected version and exact operation/input pair in its ports array; independent operations/inputForms projections are documentation/search aids only. Update the load-time SDK accordingly, including tests for wrong version and cross-pair rejection. Do not key expressions by reprStr or treat different versions as implementation priorities."
    acceptance = "The complete requirement in the description."
### Unit 19: T016

Paths: api/README.md, README.md, AGENTS.md, :(glob)records/timing/**, tests/contract/test_document_examples.py

**Focused working-step check:** `uv run --frozen --no-sync pytest -q tests/contract/test_document_examples.py::test_author_index_resolves_used_public_inputs`, selected by the existing `just test-commit` gate.

**Complete milestone:** all acceptance and full checks in this task remain mandatory outside focused checkpoint hooks; then run the unchanged `just test-push` gate. Producer publication precedes the separate consumer pin/check and never requires that consumer to finish first.

Implement the named source-level case by enumerating actual python imports and api file reads used by the public leaf fixtures and resolving their api/README links; a deliberately removed required link must fail. The full public-only author run remains T018.

- [ ] T016 id = "T016"
    order = 18
    prerequisites = ["T015"]
    requirements = ["FR-021"]
    evidence = {"pending":"Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "[US1] Author guidance (FR-021; D16). Index in `api/README.md` every document, generated file, SDK module and setup command that a leaf author needs; state in `README.md` and `AGENTS.md` the category implementation as the unit, registrations as ports, the leaf's control logic (kernel C22), permitted private reuse, and the absence of leaf mathematical, proof and acceptance authority; set the ownership row of `lean-cas-dsl-leaves` to depend on this contract. **Files**: `api/README.md`, `README.md`, `AGENTS.md`. **Full milestone check**: for each module of `python/` that a file of `tests/leaves/` imports and each file of `api/` that it reads, `grep` finds its link in `api/README.md`. **Acceptance**: a public-only author finds every needed file from `api/README.md`. **Consumer**: kernel T028, the kernel category tasks. **After**: T015."
    acceptance = "The complete requirement in the description."
### Unit 20: T017

Paths: tools/export_api.py, api/language-interface.json, api/language-help.md, api/kernel-service.md, api/README.md, :(glob)records/timing/**, tests/contract/test_document_examples.py

**Focused working-step check:** `uv run --frozen --no-sync pytest -q tests/contract/test_document_examples.py::test_generated_language_help_identity`, selected by the existing `just test-commit` gate.

**Complete milestone:** all acceptance and full checks in this task remain mandatory outside focused checkpoint hooks; then run the unchanged `just test-push` gate. Producer publication precedes the separate consumer pin/check and never requires that consumer to finish first.

Implement test_generated_language_help_identity in tests/contract/test_document_examples.py. Check the four actual public links and the generated interface/source identity for data-only and preferred-route entries; a stale identity or private path fails. Full regeneration from the actual CAS T168 declarations and all public help content remain a milestone. Add this exact test owner to the unit Paths.

- [ ] T017 id = "T017"
    order = 19
    prerequisites = ["T016","dzackgarza/lean-cas-dsl-leaf-contracts#16:T003"]
    requirements = ["FR-029"]
    evidence = {"pending":"Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "[US1] Publish generated public language interface and help (FR-029; R10), including data-only and preferred-route interfaces. Reuse actual cas-dsl surface-language declarations when available, not a dependency on the archived command. Generate `api/language-interface.json` and `api/language-help.md` and link both from `api/kernel-service.md` and `api/README.md`. **Acceptance**: regenerate both files from the actual surface declarations; both describe the actual public interface, all four links resolve, and neither contains private paths or acceptance answers. **After**: T016 and the actual surface interface from cas-dsl T168. Complete before feature002 T006 and cas-dsl T172; no initial candidate call waits for this help publication."
    acceptance = "The complete requirement in the description."
### Unit 21: T018

Paths: :(glob)tests/leaves/**, :(glob)tests/contract/**, :(glob)tests/scenarios/**, api/README.md, specs/001-released-contract-v2/quickstart.md, :(glob)records/timing/**

**Focused working-step check:** `uv run --frozen --no-sync pytest -q tests/contract/test_document_examples.py::test_public_only_finite_call`, selected by the existing `just test-commit` gate.

**Complete milestone:** all acceptance and full checks in this task remain mandatory outside focused checkpoint hooks; then run the unchanged `just test-push` gate. Producer publication precedes the separate consumer pin/check and never requires that consumer to finish first.

Implement the named case on an already prepared public-only installation: perform one generated finite constructor call and a returned map continuation without kernel-source imports. The complete fresh-checkout quickstart is the separate SC-003 milestone; it is not run on every edit.

- [ ] T018 id = "T018"
    order = 20
    prerequisites = ["T016","dzackgarza/lean-cas-dsl-leaf-contracts#16:T007"]
    requirements = ["SC-003"]
    evidence = {"pending":"Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "[US1] Public-only run (SC-003). Run the category quickstart in a fresh checkout with no kernel source. **Full milestone check**: every applicable quickstart command passes with the compatible checked candidate native binding and generated interface. Record the exact whole candidate commit Q, clean checkout, locked compatible runtime inputs and complete command/results in the existing qualification record. The release unit must use this same fully qualified Q; any later source commit requires this full qualification on the new final candidate before publication. No cas-dsl checkout or protected acceptance source is present. **After**: T016, feature002 T007's complete initial finite forms and leaves089 T001–T003's actual candidate primitives. It does not wait for post-core T021 children or the independent second author in002 T004. Peer tests establish the protocol, not mathematical correctness."
    acceptance = "The complete requirement in the description."

## Phase 5: Releases

### Unit 22: T019

Paths: lean-toolchain, lake-manifest.json, :(glob)api/**, README.md, :(glob)specs/001-released-contract-v2/**, specs/002-core-functorial-transport/tasks.md, tests/contract/test_core_transport.py, :(glob)records/timing/**

**One release unit:** T019 is the preserved aggregate first-release obligation;
[feature002 T006](../002-core-functorial-transport/tasks.md) is its executing
child. Allocate their combined scope to the same contract implementer and
execute one candidate validation and one contract publication. Neither task
requires the other's earlier completion. Record both from that same complete
result; do not run a second publication.

**Commit check:** `just test-commit` and the narrow
`uv run --frozen --no-sync pytest tests/contract/test_core_transport.py::test_core_contract_candidate_identity`
defined in the linked executing child; it checks actual pins/interface and
existing component-qualification identity without re-running their acceptance.
**Pre-publication milestone:** execute the complete unchanged
`uv run --frozen pytest tests/contract/test_core_transport.py::test_core_contract_release_candidate`
and all required FR-022/common/finite checks outside focused checkpoint hooks.
Require T018's complete SC-003 fresh-checkout quickstart qualification to name
this exact final whole contract commit Q. If T017, any source, documentation,
manifest, lock or other tracked file changed after that qualification, run the
complete unchanged T018 check on the new final Q before publication.
**Milestone push check:** `just test-push`, followed by
`uv run --frozen pytest tests/contract/test_core_transport.py::test_core_contract_release_identity`
against the exact published contract revision.

- [ ] T019 id = "T019"
    order = 21
    prerequisites = ["T001","T002","T003","T004","T005","T006","T007","T008","T009","T010","T011","T012","T013","T014","T015","T016","T017","T018","T022","dzackgarza/lean-cas-dsl-leaf-contracts#16:T005","dzackgarza/lean-cas-dsl-leaf-contracts#16:T008"]
    requirements = ["FR-022","SC-006","SC-007","FR-027"]
    evidence = {"pending":"Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Freeze and publish the first actual typed contract (FR-022, SC-006), through the same complete unit as feature002 T006. Consume the completed constructor-composition children002 T001–T005/T007/T008 and the actual finite Sets/Cardinals and constructor-bearing FinSet/FinPointed native candidates. Use cas-dsl T162–T168/T169's completed candidate computations and unchanged-source trials, with their exact initial/extension formal pins and compatible candidate bindings. Execute every FR-022 acceptance case, all advertised common protocol tests and the exact finite forms required by the core. Generate the interface from the actual checked declarations; finish T017's public help after T168. Publish the tested contract revision once, with locked compatible dependencies. Recheck SC-007 on that tuple if the image or lock changed since its last successful run. Publish Q itself. The publication-identity check resolves the remote release to the exact same immutable whole commit Q qualified by T018 and the complete candidate check, rather than checking only interfaces, binding and locks. A different commit fails even if those three artifacts match; no later CAS/native release is needed for this local qualification. **After:** T001–T018, T022, the exact finite constructor/point/map/endpoint clauses of T021, and the named real candidate leaf/client checks. Feature002 T006 is the executing child in this same unit, not an earlier-completion prerequisite. **Complete end-to-end continuation:** the separate leaves089 T006 implementer then pins this published contract and publishes the native witness. The separate cas-dsl T172 implementer pins both released revisions and completes every mandatory C01–C14 acceptance, including the real constructor-bearing computation and returned-map continuation (FR-027). Those requirements remain mandatory at their actual subsequent owners; contract publication alone does not complete the core. T020 and the broader T021 forms retain their full post-T172 scope."
    acceptance = "The complete requirement in the description."

### Unit 23: T020

Paths: lean-toolchain, lake-manifest.json, :(glob)api/**, :(glob)CasContract/**, :(glob)python/**, :(glob)tests/**, README.md, :(glob)specs/001-released-contract-v2/**, :(glob)records/timing/**

**Focused working-step check:** `uv run --frozen --no-sync pytest -q tests/contract/test_value_forms.py::test_published_domain_tuple_identity`, selected by the existing `just test-commit` gate.

**Complete milestone:** all acceptance and full checks in this task remain mandatory outside focused checkpoint hooks; then run the unchanged `just test-push` gate. Producer publication precedes the separate consumer pin/check and never requires that consumer to finish first.

Implement the named identity case against the actual published contract/domain/interface/dependency tuple and completed T021 qualification; a stale revision or mismatched generated digest fails. It must not rerun the full form matrix. Full required tests, SC-007 on changed locks/image and each actual consumer pin remain the complete release milestone.

- [ ] T020 id = "T020"
    order = 22
    prerequisites = ["T019","T021"]
    requirements = ["SC-007","FR-027"]
    evidence = {"pending":"Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "After cas-dsl T172, complete the remaining demanded forms and publish compatible contract revisions as needed; run all required tests on the shared tuple, recheck SC-007 whenever the image or lock changes, and pin the tested published revision in each consuming cas-dsl revision (FR-027). **After**: T019, complete T021 with all T023–T034 children and their actual published revisions, and the completed compatible consumer pins required by FR-027 for this aggregate. Individual children publish independently before their consumers; no child waits for T020 aggregate completion. T017 completes after cas-dsl T168 and before the core release T019/feature002 T006. No automatic patch release."
    acceptance = "The complete requirement in the description."

## Phase 6: Complete downstream value-form children

These tasks are assigned to a separate contract implementer. Each consumes the
actual checked declarations from its separate lean-categories implementer and
publishes a compatible revision for the named native implementer. Existing
working generic forms may satisfy a task only after its complete generated-layout
and real-frame acceptance is verified; no category-specific SDK is invented.
Every task below is after cas-dsl T172. None is a prerequisite of the initial
core release in feature002 T006 or the earlier finite clauses of T021.

### Unit 24: T023

Paths: tools/export_declared_ports.lean, tools/export_api.py, python/cas_interfaces.py, api/wire-examples.md, api/kernel-service.md, api/README.md, api/declared-ports.json, tests/contract/test_value_forms.py, tests/leaves/value_forms.py, :(glob)tests/scenarios/value-forms-*.json, lean-toolchain, lake-manifest.json, README.md, :(glob)records/timing/**

**Exact boundary case to implement:** `tests/contract/test_value_forms.py::test_rational_point_form`.

Round-trip the generated mor.sets.divide form with its selected rational field, numerator point and actual unit-typed denominator. Reject a raw zero point in the unit slot, a missing selected field and a foreign scope. This checks declared role/type admission; it does not compute a quotient. Use generated signatures and the real protocol peers; these are complete wire/admission checks, not native mathematical conformance or a prerequisite on the later native consumer.

**Focused working-step check:** `uv run --frozen --no-sync pytest -q tests/contract/test_value_forms.py::test_rational_point_form`, selected by the existing `just test-commit` gate.

**Complete milestone:** all acceptance and full checks in this task remain mandatory outside focused checkpoint hooks; then run the unchanged `just test-push` gate. Producer publication precedes the separate consumer pin/check and never requires that consumer to finish first.

- [ ] T023 id = "T023"
    order = 23
    prerequisites = ["T019","dzackgarza/lean-cas-dsl-leaf-contracts#16:T009"]
    requirements = []
    evidence = {"pending":"Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "[US1] Non-integral rational points (T021; issue14 item 1 (rational)). Generate the registered rational-point form through mor.sets.divide on its actual units/division domain. Preserve numerator, denominator, selected field and the complete public point/map roles; do not infer a scalar type from a printed numeral or admit division at zero. **Formal implementer:** [001-catalogue-inputs-for-the-cas T371/T372/T373](https://github.com/dzackgarza/lean-categories/blob/main/specs/001-catalogue-inputs-for-the-cas/tasks.md); [009-algebraic-category-catalogue T045/T046/T047](https://github.com/dzackgarza/lean-categories/blob/main/specs/009-algebraic-category-catalogue/tasks.md). Consume all constructor/map/law-release children for these exact required domains, not their broader reused parent features. **After:** cas-dsl T172, the exact formal producers just linked. **Files**: `tools/export_declared_ports.lean`, `tools/export_api.py`, `python/cas_interfaces.py`, `api/wire-examples.md`, `api/kernel-service.md`, `api/README.md`, `api/declared-ports.json`, `tests/contract/test_value_forms.py`, `tests/leaves/value_forms.py`, `tests/scenarios/value-forms-*.json`, `lean-toolchain`, `lake-manifest.json`, `README.md`. **Full form milestone:** execute every accepted and malformed frame for this form through real `cas-peer`, with the named exact boundary case as one required control. Re-run its changed common-protocol dependencies and publish the qualified generated interface/binding/lock tuple. The whole `tests/contract/test_value_forms.py` suite belongs to T021's ten-kind aggregate; it is not this working-step command. **Acceptance:** publish the generated complete dependent request/reply layout, role/type/scope/owner validators, one worked example and one malformed example; build the accepted frame through `cas_interfaces` from that same layout. Admission does not run a mathematical computation. Preserve actual public values, maps and parameters; a leaf encoding or creation recipe is not authority. Publish the tested compatible contract revision under the existing T020 release policy, retaining unchanged common-protocol acceptance and dependency pins. This child does not wait for T020's final aggregate closure or an unrelated later form. **Native consumers:** [001-sets@2 T007/T008/T009](https://github.com/dzackgarza/lean-cas-dsl-leaves/blob/main/specs/001-sets/tasks.md#version-2); [023-fields@0 T001/T002/T003](https://github.com/dzackgarza/lean-cas-dsl-leaves/blob/main/specs/023-fields/tasks.md#version-0); they consume that published revision. **Additional exact native receivers:** [025-modules-r T010/T011/T012](https://github.com/dzackgarza/lean-cas-dsl-leaves/blob/main/specs/025-modules-r/tasks.md), [021-commutative-monoids T007/T008/T009](https://github.com/dzackgarza/lean-cas-dsl-leaves/blob/main/specs/021-commutative-monoids/tasks.md). Their separate native implementers consume this completed compatible form at the first actual public input; they do not implement contract-owner code."
    acceptance = "The complete requirement in the description."

### Unit 25: T024

Paths: tools/export_declared_ports.lean, tools/export_api.py, python/cas_interfaces.py, api/wire-examples.md, api/kernel-service.md, api/README.md, api/declared-ports.json, tests/contract/test_value_forms.py, tests/leaves/value_forms.py, :(glob)tests/scenarios/value-forms-*.json, lean-toolchain, lake-manifest.json, README.md, :(glob)records/timing/**

**Exact boundary case to implement:** `tests/contract/test_value_forms.py::test_exact_real_complex_forms`.

Build the generated real_sqrt, complex_i and reals_complexes forms with their actual selected inclusion and dependent endpoints. Reject a decimal string in an exact declared-value role and an inclusion with the wrong source or target. Preserve the accepted frame through both codecs. Use generated signatures and the real protocol peers; these are complete wire/admission checks, not native mathematical conformance or a prerequisite on the later native consumer.

**Focused working-step check:** `uv run --frozen --no-sync pytest -q tests/contract/test_value_forms.py::test_exact_real_complex_forms`, selected by the existing `just test-commit` gate.

**Complete milestone:** all acceptance and full checks in this task remain mandatory outside focused checkpoint hooks; then run the unchanged `just test-push` gate. Producer publication precedes the separate consumer pin/check and never requires that consumer to finish first.

- [ ] T024 id = "T024"
    order = 24
    prerequisites = ["T032","T019","dzackgarza/lean-cas-dsl-leaf-contracts#16:T009"]
    requirements = []
    evidence = {"pending":"Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "[US1] Exact real and complex points (T021; issue14 item 1 (real and complex)). Generate registered real_sqrt, complex_i and reals_complexes inclusion applications at their actual public types. Preserve selected inclusions and map endpoints; arbitrary native complex tuples or decimal strings are not a replacement for a registered public value. Analytic pi belongs to T030, so this task does not wait for the analytic domain. **Formal implementer:** [001-catalogue-inputs-for-the-cas T377/T378/T379](https://github.com/dzackgarza/lean-categories/blob/main/specs/001-catalogue-inputs-for-the-cas/tasks.md); [009-algebraic-category-catalogue T051/T052/T053](https://github.com/dzackgarza/lean-categories/blob/main/specs/009-algebraic-category-catalogue/tasks.md). Consume all constructor/map/law-release children for these exact required domains, not their broader reused parent features. **After:** cas-dsl T172, the exact formal producers just linked, plus T032. **Files**: `tools/export_declared_ports.lean`, `tools/export_api.py`, `python/cas_interfaces.py`, `api/wire-examples.md`, `api/kernel-service.md`, `api/README.md`, `api/declared-ports.json`, `tests/contract/test_value_forms.py`, `tests/leaves/value_forms.py`, `tests/scenarios/value-forms-*.json`, `lean-toolchain`, `lake-manifest.json`, `README.md`. **Full form milestone:** execute every accepted and malformed frame for this form through real `cas-peer`, with the named exact boundary case as one required control. Re-run its changed common-protocol dependencies and publish the qualified generated interface/binding/lock tuple. The whole `tests/contract/test_value_forms.py` suite belongs to T021's ten-kind aggregate; it is not this working-step command. **Acceptance:** publish the generated complete dependent request/reply layout, role/type/scope/owner validators, one worked example and one malformed example; build the accepted frame through `cas_interfaces` from that same layout. Admission does not run a mathematical computation. Preserve actual public values, maps and parameters; a leaf encoding or creation recipe is not authority. Publish the tested compatible contract revision under the existing T020 release policy, retaining unchanged common-protocol acceptance and dependency pins. This child does not wait for T020's final aggregate closure or an unrelated later form. **Native consumers:** [001-sets@4 T013/T014/T015](https://github.com/dzackgarza/lean-cas-dsl-leaves/blob/main/specs/001-sets/tasks.md#version-4); [023-fields@2 T007/T008/T009](https://github.com/dzackgarza/lean-cas-dsl-leaves/blob/main/specs/023-fields/tasks.md#version-2); they consume that published revision."
    acceptance = "The complete requirement in the description."

### Unit 26: T025

Paths: tools/export_declared_ports.lean, tools/export_api.py, python/cas_interfaces.py, api/wire-examples.md, api/kernel-service.md, api/README.md, api/declared-ports.json, tests/contract/test_value_forms.py, tests/leaves/value_forms.py, :(glob)tests/scenarios/value-forms-*.json, lean-toolchain, lake-manifest.json, README.md, :(glob)records/timing/**

**Exact boundary case to implement:** `tests/contract/test_value_forms.py::test_degree_constructor_forms`.

Round-trip both registered WithBot Nat constructors at the polynomial_degree result interface. Reject a wrong constructor arity or a non-Nat value in the natural constructor. The test validates the published layout, without claiming to compute any polynomial degree. Use generated signatures and the real protocol peers; these are complete wire/admission checks, not native mathematical conformance or a prerequisite on the later native consumer.

**Focused working-step check:** `uv run --frozen --no-sync pytest -q tests/contract/test_value_forms.py::test_degree_constructor_forms`, selected by the existing `just test-commit` gate.

**Complete milestone:** all acceptance and full checks in this task remain mandatory outside focused checkpoint hooks; then run the unchanged `just test-push` gate. Producer publication precedes the separate consumer pin/check and never requires that consumer to finish first.

- [ ] T025 id = "T025"
    order = 25
    prerequisites = ["T019","dzackgarza/lean-cas-dsl-leaf-contracts#16:T009"]
    requirements = []
    evidence = {"pending":"Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "[US1] Bottom-valued polynomial degree (T021; issue14 item 2). Generate the native inductive constructor layout of obj.sets.degrees = WithBot Nat, including bottom and the natural inclusion. Build the actual polynomial_degree result through that generated layout; validate constructor arity and natural argument type, without requiring a computation to admit the layout. **Formal implementer:** [001-catalogue-inputs-for-the-cas T374/T375/T376](https://github.com/dzackgarza/lean-categories/blob/main/specs/001-catalogue-inputs-for-the-cas/tasks.md). Consume all constructor/map/law-release children for these exact required domains, not their broader reused parent features. **After:** cas-dsl T172, the exact formal producers just linked. **Files**: `tools/export_declared_ports.lean`, `tools/export_api.py`, `python/cas_interfaces.py`, `api/wire-examples.md`, `api/kernel-service.md`, `api/README.md`, `api/declared-ports.json`, `tests/contract/test_value_forms.py`, `tests/leaves/value_forms.py`, `tests/scenarios/value-forms-*.json`, `lean-toolchain`, `lake-manifest.json`, `README.md`. **Full form milestone:** execute every accepted and malformed frame for this form through real `cas-peer`, with the named exact boundary case as one required control. Re-run its changed common-protocol dependencies and publish the qualified generated interface/binding/lock tuple. The whole `tests/contract/test_value_forms.py` suite belongs to T021's ten-kind aggregate; it is not this working-step command. **Acceptance:** publish the generated complete dependent request/reply layout, role/type/scope/owner validators, one worked example and one malformed example; build the accepted frame through `cas_interfaces` from that same layout. Admission does not run a mathematical computation. Preserve actual public values, maps and parameters; a leaf encoding or creation recipe is not authority. Publish the tested compatible contract revision under the existing T020 release policy, retaining unchanged common-protocol acceptance and dependency pins. This child does not wait for T020's final aggregate closure or an unrelated later form. **Native consumers:** [001-sets@3 T010/T011/T012](https://github.com/dzackgarza/lean-cas-dsl-leaves/blob/main/specs/001-sets/tasks.md#version-3); they consume that published revision."
    acceptance = "The complete requirement in the description."

### Unit 27: T026

Paths: tools/export_declared_ports.lean, tools/export_api.py, python/cas_interfaces.py, api/wire-examples.md, api/kernel-service.md, api/README.md, api/declared-ports.json, tests/contract/test_value_forms.py, tests/leaves/value_forms.py, :(glob)tests/scenarios/value-forms-*.json, lean-toolchain, lake-manifest.json, README.md, :(glob)records/timing/**

**Exact boundary case to implement:** `tests/contract/test_value_forms.py::test_differential_coordinate_forms`.

Preserve the selected coefficient ring, polynomial object, coordinate point and coordinate-comparison maps in the kaehler_from_coordinate and kaehler_dx forms. Reject a substituted coefficient object or a comparison map with incompatible dependent endpoints. Use generated signatures and the real protocol peers; these are complete wire/admission checks, not native mathematical conformance or a prerequisite on the later native consumer.

**Focused working-step check:** `uv run --frozen --no-sync pytest -q tests/contract/test_value_forms.py::test_differential_coordinate_forms`, selected by the existing `just test-commit` gate.

**Complete milestone:** all acceptance and full checks in this task remain mandatory outside focused checkpoint hooks; then run the unchanged `just test-push` gate. Producer publication precedes the separate consumer pin/check and never requires that consumer to finish first.

- [ ] T026 id = "T026"
    order = 26
    prerequisites = ["T023","T032","T019","dzackgarza/lean-cas-dsl-leaf-contracts#16:T009"]
    requirements = []
    evidence = {"pending":"Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "[US1] Kähler differential values (T021; issue14 item 3). Generate the actual registered kaehler_from_coordinate/kaehler_dx point and coordinate-comparison forms at the selected coefficient ring and polynomial object. Preserve the defining maps and dependent parameters; no leaf-selected polynomial/derivative encoding substitutes for the declared differential object. **Formal implementer:** [001-catalogue-inputs-for-the-cas T380/T381/T382](https://github.com/dzackgarza/lean-categories/blob/main/specs/001-catalogue-inputs-for-the-cas/tasks.md). Consume all constructor/map/law-release children for these exact required domains, not their broader reused parent features. **After:** cas-dsl T172, the exact formal producers just linked, plus T023, T032. **Files**: `tools/export_declared_ports.lean`, `tools/export_api.py`, `python/cas_interfaces.py`, `api/wire-examples.md`, `api/kernel-service.md`, `api/README.md`, `api/declared-ports.json`, `tests/contract/test_value_forms.py`, `tests/leaves/value_forms.py`, `tests/scenarios/value-forms-*.json`, `lean-toolchain`, `lake-manifest.json`, `README.md`. **Full form milestone:** execute every accepted and malformed frame for this form through real `cas-peer`, with the named exact boundary case as one required control. Re-run its changed common-protocol dependencies and publish the qualified generated interface/binding/lock tuple. The whole `tests/contract/test_value_forms.py` suite belongs to T021's ten-kind aggregate; it is not this working-step command. **Acceptance:** publish the generated complete dependent request/reply layout, role/type/scope/owner validators, one worked example and one malformed example; build the accepted frame through `cas_interfaces` from that same layout. Admission does not run a mathematical computation. Preserve actual public values, maps and parameters; a leaf encoding or creation recipe is not authority. Publish the tested compatible contract revision under the existing T020 release policy, retaining unchanged common-protocol acceptance and dependency pins. This child does not wait for T020's final aggregate closure or an unrelated later form. **Native consumers:** [001-sets@5 T016/T017/T018](https://github.com/dzackgarza/lean-cas-dsl-leaves/blob/main/specs/001-sets/tasks.md#version-5); they consume that published revision."
    acceptance = "The complete requirement in the description."

### Unit 28: T027

Paths: tools/export_declared_ports.lean, tools/export_api.py, python/cas_interfaces.py, api/wire-examples.md, api/kernel-service.md, api/README.md, api/declared-ports.json, tests/contract/test_value_forms.py, tests/leaves/value_forms.py, :(glob)tests/scenarios/value-forms-*.json, lean-toolchain, lake-manifest.json, README.md, :(glob)records/timing/**

**Exact boundary case to implement:** `tests/contract/test_value_forms.py::test_matrix_row_forms`.

Round-trip the matrices, matrix_rows and companion_matrix result layouts with both finite index objects, coefficient object and typed row/entry callables. Reject a missing index, a wrong coefficient object and a row callable with a mismatched selected domain, even at equal cardinality. Use generated signatures and the real protocol peers; these are complete wire/admission checks, not native mathematical conformance or a prerequisite on the later native consumer.

**Focused working-step check:** `uv run --frozen --no-sync pytest -q tests/contract/test_value_forms.py::test_matrix_row_forms`, selected by the existing `just test-commit` gate.

**Complete milestone:** all acceptance and full checks in this task remain mandatory outside focused checkpoint hooks; then run the unchanged `just test-push` gate. Producer publication precedes the separate consumer pin/check and never requires that consumer to finish first.

- [ ] T027 id = "T027"
    order = 27
    prerequisites = ["T023","T019","dzackgarza/lean-cas-dsl-leaf-contracts#16:T009"]
    requirements = []
    evidence = {"pending":"Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "[US1] Matrix values and row maps (T021; issue14 item 4). Generate the actual obj.sets.matrices and matrix_rows dependent layouts, preserving both finite index objects, selected coefficient object, and row/entry callables. Exercise companion_matrix output through this public interface; nested graph shapes alone do not infer missing index or coefficient objects. **Formal implementer:** [001-catalogue-inputs-for-the-cas T374/T375/T376](https://github.com/dzackgarza/lean-categories/blob/main/specs/001-catalogue-inputs-for-the-cas/tasks.md). Consume all constructor/map/law-release children for these exact required domains, not their broader reused parent features. **After:** cas-dsl T172, the exact formal producers just linked, plus T023. **Files**: `tools/export_declared_ports.lean`, `tools/export_api.py`, `python/cas_interfaces.py`, `api/wire-examples.md`, `api/kernel-service.md`, `api/README.md`, `api/declared-ports.json`, `tests/contract/test_value_forms.py`, `tests/leaves/value_forms.py`, `tests/scenarios/value-forms-*.json`, `lean-toolchain`, `lake-manifest.json`, `README.md`. **Full form milestone:** execute every accepted and malformed frame for this form through real `cas-peer`, with the named exact boundary case as one required control. Re-run its changed common-protocol dependencies and publish the qualified generated interface/binding/lock tuple. The whole `tests/contract/test_value_forms.py` suite belongs to T021's ten-kind aggregate; it is not this working-step command. **Acceptance:** publish the generated complete dependent request/reply layout, role/type/scope/owner validators, one worked example and one malformed example; build the accepted frame through `cas_interfaces` from that same layout. Admission does not run a mathematical computation. Preserve actual public values, maps and parameters; a leaf encoding or creation recipe is not authority. Publish the tested compatible contract revision under the existing T020 release policy, retaining unchanged common-protocol acceptance and dependency pins. This child does not wait for T020's final aggregate closure or an unrelated later form. **Native consumers:** [001-sets@3 T010/T011/T012](https://github.com/dzackgarza/lean-cas-dsl-leaves/blob/main/specs/001-sets/tasks.md#version-3); they consume that published revision. **Additional exact native receivers:** [025-modules-r T010/T011/T012](https://github.com/dzackgarza/lean-cas-dsl-leaves/blob/main/specs/025-modules-r/tasks.md). Their separate native implementers consume this completed compatible form at the first actual public input; they do not implement contract-owner code."
    acceptance = "The complete requirement in the description."

### Unit 29: T028

Paths: tools/export_declared_ports.lean, tools/export_api.py, python/cas_interfaces.py, api/wire-examples.md, api/kernel-service.md, api/README.md, api/declared-ports.json, tests/contract/test_value_forms.py, tests/leaves/value_forms.py, :(glob)tests/scenarios/value-forms-*.json, lean-toolchain, lake-manifest.json, README.md, :(glob)records/timing/**

**Exact boundary case to implement:** `tests/contract/test_value_forms.py::test_infinite_subset_forms`.

Build the registered power-object transpose/image/subset forms with their actual defining map and selected domain/codomain. Reject an enumeration envelope or an untyped matrix-application recipe offered in that public subset role. Admission must neither enumerate the subset nor compute an image. Use generated signatures and the real protocol peers; these are complete wire/admission checks, not native mathematical conformance or a prerequisite on the later native consumer.

**Focused working-step check:** `uv run --frozen --no-sync pytest -q tests/contract/test_value_forms.py::test_infinite_subset_forms`, selected by the existing `just test-commit` gate.

**Complete milestone:** all acceptance and full checks in this task remain mandatory outside focused checkpoint hooks; then run the unchanged `just test-push` gate. Producer publication precedes the separate consumer pin/check and never requires that consumer to finish first.

- [ ] T028 id = "T028"
    order = 28
    prerequisites = ["T027","T019","dzackgarza/lean-cas-dsl-leaf-contracts#16:T009"]
    requirements = []
    evidence = {"pending":"Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "[US1] Infinite subsets and spans (T021; issue14 item 5). Generate the actual public power-object transpose/image/subset forms for rational kernels and spans, including the selected domain/codomain and defining map. Reuse the accepted power-object owner required by issue14 item5, rather than treating an enumeration or private matrix-application packet as an infinite subset. **Formal implementer:** [009-algebraic-category-catalogue T177/T178/T179](https://github.com/dzackgarza/lean-categories/blob/main/specs/009-algebraic-category-catalogue/tasks.md). Consume all three complete constructor/action/publication children for the complete selected rational kernel/image/span public subset forms. The full original form acceptance below remains binding; this is an exact producer dependency, not completion of the broader Sets version. **After:** cas-dsl T172, the exact formal producers just linked, plus T027. **Files**: `tools/export_declared_ports.lean`, `tools/export_api.py`, `python/cas_interfaces.py`, `api/wire-examples.md`, `api/kernel-service.md`, `api/README.md`, `api/declared-ports.json`, `tests/contract/test_value_forms.py`, `tests/leaves/value_forms.py`, `tests/scenarios/value-forms-*.json`, `lean-toolchain`, `lake-manifest.json`, `README.md`. **Full form milestone:** execute every accepted and malformed frame for this form through real `cas-peer`, with the named exact boundary case as one required control. Re-run its changed common-protocol dependencies and publish the qualified generated interface/binding/lock tuple. The whole `tests/contract/test_value_forms.py` suite belongs to T021's ten-kind aggregate; it is not this working-step command. **Acceptance:** publish the generated complete dependent request/reply layout, role/type/scope/owner validators, one worked example and one malformed example; build the accepted frame through `cas_interfaces` from that same layout. Admission does not run a mathematical computation. Preserve actual public values, maps and parameters; a leaf encoding or creation recipe is not authority. Publish the tested compatible contract revision under the existing T020 release policy, retaining unchanged common-protocol acceptance and dependency pins. This child does not wait for T020's final aggregate closure or an unrelated later form. **Native consumers:** [001-sets@3 T010/T011/T012](https://github.com/dzackgarza/lean-cas-dsl-leaves/blob/main/specs/001-sets/tasks.md#version-3); they consume that published revision. **Additional exact native receivers:** [025-modules-r T013/T014/T015](https://github.com/dzackgarza/lean-cas-dsl-leaves/blob/main/specs/025-modules-r/tasks.md). Their separate native implementers consume this completed compatible form at the first actual public input; they do not implement contract-owner code."
    acceptance = "The complete requirement in the description."

### Unit 30: T029

Paths: tools/export_declared_ports.lean, tools/export_api.py, python/cas_interfaces.py, api/wire-examples.md, api/kernel-service.md, api/README.md, api/declared-ports.json, tests/contract/test_value_forms.py, tests/leaves/value_forms.py, :(glob)tests/scenarios/value-forms-*.json, lean-toolchain, lake-manifest.json, README.md, :(glob)records/timing/**

**Exact boundary case to implement:** `tests/contract/test_value_forms.py::test_finite_binder_forms`.

Drive both finite_sum and finite_product request forms through the peers with their actual bound maps, selected index/bound objects and declared parameters. Reject an incorrect binder scope, a missing parameter or an operation/input mismatch. Preserve callable ownership on the accepted frames. Use generated signatures and the real protocol peers; these are complete wire/admission checks, not native mathematical conformance or a prerequisite on the later native consumer.

**Focused working-step check:** `uv run --frozen --no-sync pytest -q tests/contract/test_value_forms.py::test_finite_binder_forms`, selected by the existing `just test-commit` gate.

**Complete milestone:** all acceptance and full checks in this task remain mandatory outside focused checkpoint hooks; then run the unchanged `just test-push` gate. Producer publication precedes the separate consumer pin/check and never requires that consumer to finish first.

- [ ] T029 id = "T029"
    order = 29
    prerequisites = ["T019","dzackgarza/lean-cas-dsl-leaf-contracts#16:T009"]
    requirements = []
    evidence = {"pending":"Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "[US1] Finite binder requests (T021; issue14 item 6 (finite binders)). Generate complete finite_sum and finite_product binder requests with their bound maps, selected bounds/index objects and declared parameters. The common apply role and scope of the bound map must be explicit; preserve the actual published binder signature. This independently usable finite clause does not wait for T030. **Formal implementer:** [005-catalogue-foundation-and-release T198/T199/T200](https://github.com/dzackgarza/lean-categories/blob/main/specs/005-catalogue-foundation-and-release/tasks.md). Consume all three complete constructor/action/publication children for the complete finite ordered/commutative fold and binder public forms. The full original form acceptance below remains binding; this is an exact producer dependency, not completion of the broader Sets version. **After:** cas-dsl T172, the exact formal producers just linked. **Files**: `tools/export_declared_ports.lean`, `tools/export_api.py`, `python/cas_interfaces.py`, `api/wire-examples.md`, `api/kernel-service.md`, `api/README.md`, `api/declared-ports.json`, `tests/contract/test_value_forms.py`, `tests/leaves/value_forms.py`, `tests/scenarios/value-forms-*.json`, `lean-toolchain`, `lake-manifest.json`, `README.md`. **Full form milestone:** execute every accepted and malformed frame for this form through real `cas-peer`, with the named exact boundary case as one required control. Re-run its changed common-protocol dependencies and publish the qualified generated interface/binding/lock tuple. The whole `tests/contract/test_value_forms.py` suite belongs to T021's ten-kind aggregate; it is not this working-step command. **Acceptance:** publish the generated complete dependent request/reply layout, role/type/scope/owner validators, one worked example and one malformed example; build the accepted frame through `cas_interfaces` from that same layout. Admission does not run a mathematical computation. Preserve actual public values, maps and parameters; a leaf encoding or creation recipe is not authority. Publish the tested compatible contract revision under the existing T020 release policy, retaining unchanged common-protocol acceptance and dependency pins. This child does not wait for T020's final aggregate closure or an unrelated later form. **Native consumers:** [001-sets@3 T010/T011/T012](https://github.com/dzackgarza/lean-cas-dsl-leaves/blob/main/specs/001-sets/tasks.md#version-3); they consume that published revision. **Additional exact native receivers:** [021-commutative-monoids T004/T005/T006](https://github.com/dzackgarza/lean-cas-dsl-leaves/blob/main/specs/021-commutative-monoids/tasks.md). Their separate native implementers consume this completed compatible form at the first actual public input; they do not implement contract-owner code."
    acceptance = "The complete requirement in the description."

### Unit 31: T030

Paths: tools/export_declared_ports.lean, tools/export_api.py, python/cas_interfaces.py, api/wire-examples.md, api/kernel-service.md, api/README.md, api/declared-ports.json, tests/contract/test_value_forms.py, tests/leaves/value_forms.py, :(glob)tests/scenarios/value-forms-*.json, lean-toolchain, lake-manifest.json, README.md, :(glob)records/timing/**

**Exact boundary case to implement:** `tests/contract/test_value_forms.py::test_analytic_binder_forms`.

Drive real_pi, integral, limit and limit_at_infinity forms with a declared R→R callable, the required bounds/approach parameters and admitted domain. Reject a finite sample-table substitute, wrong endpoints and an expired callable. Exercise a later valid continuation without claiming a numerical answer. Use generated signatures and the real protocol peers; these are complete wire/admission checks, not native mathematical conformance or a prerequisite on the later native consumer.

**Focused working-step check:** `uv run --frozen --no-sync pytest -q tests/contract/test_value_forms.py::test_analytic_binder_forms`, selected by the existing `just test-commit` gate.

**Complete milestone:** all acceptance and full checks in this task remain mandatory outside focused checkpoint hooks; then run the unchanged `just test-push` gate. Producer publication precedes the separate consumer pin/check and never requires that consumer to finish first.

- [ ] T030 id = "T030"
    order = 30
    prerequisites = ["T024","T029","T032","T019","dzackgarza/lean-cas-dsl-leaf-contracts#16:T009"]
    requirements = []
    evidence = {"pending":"Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "[US1] Analytic points and binder callables (T021; issue14 item 1 and 6 (analytic)). Generate registered real_pi point applications and complete integral, limit and limit_at_infinity binder requests, including an actual callable R→R, bounds/approach parameters, exact endpoints, declared partial domain and continuation lifetime. Retain the complete binder family; a finite sample table or printed expression is not a total callable. **Formal implementer:** [001-catalogue-inputs-for-the-cas T380/T381/T382](https://github.com/dzackgarza/lean-categories/blob/main/specs/001-catalogue-inputs-for-the-cas/tasks.md). Consume all constructor/map/law-release children for these exact required domains, not their broader reused parent features. **After:** cas-dsl T172, the exact formal producers just linked, plus T024, T029, T032. **Files**: `tools/export_declared_ports.lean`, `tools/export_api.py`, `python/cas_interfaces.py`, `api/wire-examples.md`, `api/kernel-service.md`, `api/README.md`, `api/declared-ports.json`, `tests/contract/test_value_forms.py`, `tests/leaves/value_forms.py`, `tests/scenarios/value-forms-*.json`, `lean-toolchain`, `lake-manifest.json`, `README.md`. **Full form milestone:** execute every accepted and malformed frame for this form through real `cas-peer`, with the named exact boundary case as one required control. Re-run its changed common-protocol dependencies and publish the qualified generated interface/binding/lock tuple. The whole `tests/contract/test_value_forms.py` suite belongs to T021's ten-kind aggregate; it is not this working-step command. **Acceptance:** publish the generated complete dependent request/reply layout, role/type/scope/owner validators, one worked example and one malformed example; build the accepted frame through `cas_interfaces` from that same layout. Admission does not run a mathematical computation. Preserve actual public values, maps and parameters; a leaf encoding or creation recipe is not authority. Publish the tested compatible contract revision under the existing T020 release policy, retaining unchanged common-protocol acceptance and dependency pins. This child does not wait for T020's final aggregate closure or an unrelated later form. **Native consumers:** [001-sets@5 T016/T017/T018](https://github.com/dzackgarza/lean-cas-dsl-leaves/blob/main/specs/001-sets/tasks.md#version-5); they consume that published revision."
    acceptance = "The complete requirement in the description."

### Unit 32: T031

Paths: tools/export_declared_ports.lean, tools/export_api.py, python/cas_interfaces.py, api/wire-examples.md, api/kernel-service.md, api/README.md, api/declared-ports.json, tests/contract/test_value_forms.py, tests/leaves/value_forms.py, :(glob)tests/scenarios/value-forms-*.json, lean-toolchain, lake-manifest.json, README.md, :(glob)records/timing/**

**Exact boundary case to implement:** `tests/contract/test_value_forms.py::test_infinite_factor_product_forms`.

Round-trip the selected Fin(2)×Z limit interface, including its actual apex, shape-indexed projection maps and mediator inputs/results. Reject a missing factor, an unowned guessed leg address and a projection with the wrong endpoint. No mathematical cone is inferred from a carrier alone. Use generated signatures and the real protocol peers; these are complete wire/admission checks, not native mathematical conformance or a prerequisite on the later native consumer.

**Focused working-step check:** `uv run --frozen --no-sync pytest -q tests/contract/test_value_forms.py::test_infinite_factor_product_forms`, selected by the existing `just test-commit` gate.

**Complete milestone:** all acceptance and full checks in this task remain mandatory outside focused checkpoint hooks; then run the unchanged `just test-push` gate. Producer publication precedes the separate consumer pin/check and never requires that consumer to finish first.

- [ ] T031 id = "T031"
    order = 31
    prerequisites = ["T019","dzackgarza/lean-cas-dsl-leaf-contracts#16:T009"]
    requirements = []
    evidence = {"pending":"Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "[US1] Products with an infinite factor (T021; issue14 item 7). Generate the selected registered limit form for products such as Fin(2)×Z, with actual apex, shape-object-indexed projection legs and mediator input/result interfaces. Preserve their dependent endpoints and returned-callable ownership; no arbitrary connection token or standalone guessed leg address is admitted. **Formal implementer:** [001-catalogue-inputs-for-the-cas T371/T372/T373](https://github.com/dzackgarza/lean-categories/blob/main/specs/001-catalogue-inputs-for-the-cas/tasks.md). Consume all constructor/map/law-release children for these exact required domains, not their broader reused parent features. **After:** cas-dsl T172, the exact formal producers just linked. **Files**: `tools/export_declared_ports.lean`, `tools/export_api.py`, `python/cas_interfaces.py`, `api/wire-examples.md`, `api/kernel-service.md`, `api/README.md`, `api/declared-ports.json`, `tests/contract/test_value_forms.py`, `tests/leaves/value_forms.py`, `tests/scenarios/value-forms-*.json`, `lean-toolchain`, `lake-manifest.json`, `README.md`. **Full form milestone:** execute every accepted and malformed frame for this form through real `cas-peer`, with the named exact boundary case as one required control. Re-run its changed common-protocol dependencies and publish the qualified generated interface/binding/lock tuple. The whole `tests/contract/test_value_forms.py` suite belongs to T021's ten-kind aggregate; it is not this working-step command. **Acceptance:** publish the generated complete dependent request/reply layout, role/type/scope/owner validators, one worked example and one malformed example; build the accepted frame through `cas_interfaces` from that same layout. Admission does not run a mathematical computation. Preserve actual public values, maps and parameters; a leaf encoding or creation recipe is not authority. Publish the tested compatible contract revision under the existing T020 release policy, retaining unchanged common-protocol acceptance and dependency pins. This child does not wait for T020's final aggregate closure or an unrelated later form. **Native consumers:** [001-sets@2 T007/T008/T009](https://github.com/dzackgarza/lean-cas-dsl-leaves/blob/main/specs/001-sets/tasks.md#version-2); they consume that published revision."
    acceptance = "The complete requirement in the description."

### Unit 33: T032

Paths: tools/export_declared_ports.lean, tools/export_api.py, python/cas_interfaces.py, api/wire-examples.md, api/kernel-service.md, api/README.md, api/declared-ports.json, tests/contract/test_value_forms.py, tests/leaves/value_forms.py, :(glob)tests/scenarios/value-forms-*.json, lean-toolchain, lake-manifest.json, README.md, :(glob)records/timing/**

**Exact boundary case to implement:** `tests/contract/test_value_forms.py::test_closed_point_morphism_roles`.

Admit an actual public point p:1→X in a declared morphism input with a compatible f:X→Y or mediator component. Preserve the selected X and the complete public map roles. Reject a bare element envelope and a mismatched intermediate object before a native call. Use generated signatures and the real protocol peers; these are complete wire/admission checks, not native mathematical conformance or a prerequisite on the later native consumer.

**Focused working-step check:** `uv run --frozen --no-sync pytest -q tests/contract/test_value_forms.py::test_closed_point_morphism_roles`, selected by the existing `just test-commit` gate.

**Complete milestone:** all acceptance and full checks in this task remain mandatory outside focused checkpoint hooks; then run the unchanged `just test-push` gate. Producer publication precedes the separate consumer pin/check and never requires that consumer to finish first.

- [ ] T032 id = "T032"
    order = 32
    prerequisites = ["T023","T019","dzackgarza/lean-cas-dsl-leaf-contracts#16:T009"]
    requirements = []
    evidence = {"pending":"Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "[US1] Closed points in morphism positions (T021; issue14 item 8). Extend the already validated core finite point/map boundary to the full advertised closed-point roles in composition and mediator components. Resolve each point through its actual public morphism signature, with selected source/target objects; a bare element envelope does not become a morphism merely because its carrier looks compatible. **Formal implementer:** [001-catalogue-inputs-for-the-cas T371/T372/T373](https://github.com/dzackgarza/lean-categories/blob/main/specs/001-catalogue-inputs-for-the-cas/tasks.md). Consume all constructor/map/law-release children for these exact required domains, not their broader reused parent features. **After:** cas-dsl T172, the exact formal producers just linked, plus T023. **Files**: `tools/export_declared_ports.lean`, `tools/export_api.py`, `python/cas_interfaces.py`, `api/wire-examples.md`, `api/kernel-service.md`, `api/README.md`, `api/declared-ports.json`, `tests/contract/test_value_forms.py`, `tests/leaves/value_forms.py`, `tests/scenarios/value-forms-*.json`, `lean-toolchain`, `lake-manifest.json`, `README.md`. **Full form milestone:** execute every accepted and malformed frame for this form through real `cas-peer`, with the named exact boundary case as one required control. Re-run its changed common-protocol dependencies and publish the qualified generated interface/binding/lock tuple. The whole `tests/contract/test_value_forms.py` suite belongs to T021's ten-kind aggregate; it is not this working-step command. **Acceptance:** publish the generated complete dependent request/reply layout, role/type/scope/owner validators, one worked example and one malformed example; build the accepted frame through `cas_interfaces` from that same layout. Admission does not run a mathematical computation. Preserve actual public values, maps and parameters; a leaf encoding or creation recipe is not authority. Publish the tested compatible contract revision under the existing T020 release policy, retaining unchanged common-protocol acceptance and dependency pins. This child does not wait for T020's final aggregate closure or an unrelated later form. **Native consumers:** [001-sets@2 T007/T008/T009](https://github.com/dzackgarza/lean-cas-dsl-leaves/blob/main/specs/001-sets/tasks.md#version-2); they consume that published revision. **Additional exact native receivers:** [025-modules-r T010/T011/T012](https://github.com/dzackgarza/lean-cas-dsl-leaves/blob/main/specs/025-modules-r/tasks.md), [021-commutative-monoids T004/T005/T006/T007/T008/T009](https://github.com/dzackgarza/lean-cas-dsl-leaves/blob/main/specs/021-commutative-monoids/tasks.md). Their separate native implementers consume this completed compatible form at the first actual public input; they do not implement contract-owner code."
    acceptance = "The complete requirement in the description."

### Unit 34: T033

Paths: tools/export_declared_ports.lean, tools/export_api.py, python/cas_interfaces.py, api/wire-examples.md, api/kernel-service.md, api/README.md, api/declared-ports.json, tests/contract/test_value_forms.py, tests/leaves/value_forms.py, :(glob)tests/scenarios/value-forms-*.json, lean-toolchain, lake-manifest.json, README.md, :(glob)records/timing/**

**Exact boundary case to implement:** `tests/contract/test_value_forms.py::test_selected_group_intermediates`.

Preserve the actual selected intermediate group and both incident maps in the composition layout for two unlabelled group maps. Reject a missing group or a different selected group offered only because its carrier matches. Also admit the public closed-point form in the group-map role. Use generated signatures and the real protocol peers; these are complete wire/admission checks, not native mathematical conformance or a prerequisite on the later native consumer.

**Focused working-step check:** `uv run --frozen --no-sync pytest -q tests/contract/test_value_forms.py::test_selected_group_intermediates`, selected by the existing `just test-commit` gate.

**Complete milestone:** all acceptance and full checks in this task remain mandatory outside focused checkpoint hooks; then run the unchanged `just test-push` gate. Producer publication precedes the separate consumer pin/check and never requires that consumer to finish first.

- [ ] T033 id = "T033"
    order = 33
    prerequisites = ["T032","T019","dzackgarza/lean-cas-dsl-leaf-contracts#16:T009"]
    requirements = []
    evidence = {"pending":"Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "[US1] Selected intermediate group objects (T021; issue14 item 9). Generate composite-map input/result layouts that retain the actual selected intermediate group and both incident maps at their full public interfaces. Exercise composition of two unlabelled group maps; equal underlying carriers or serialized function graphs may not reconstruct the missing group object. Verify the same public closed-point-in-morphism form on group map applications here; the generic T032 form is reused, not made to depend on Groups@0. **Formal implementer:** [009-algebraic-category-catalogue T015/T016/T017](https://github.com/dzackgarza/lean-categories/blob/main/specs/009-algebraic-category-catalogue/tasks.md). Consume all constructor/map/law-release children for these exact required domains, not their broader reused parent features. **After:** cas-dsl T172, the exact formal producers just linked, plus T032. **Files**: `tools/export_declared_ports.lean`, `tools/export_api.py`, `python/cas_interfaces.py`, `api/wire-examples.md`, `api/kernel-service.md`, `api/README.md`, `api/declared-ports.json`, `tests/contract/test_value_forms.py`, `tests/leaves/value_forms.py`, `tests/scenarios/value-forms-*.json`, `lean-toolchain`, `lake-manifest.json`, `README.md`. **Full form milestone:** execute every accepted and malformed frame for this form through real `cas-peer`, with the named exact boundary case as one required control. Re-run its changed common-protocol dependencies and publish the qualified generated interface/binding/lock tuple. The whole `tests/contract/test_value_forms.py` suite belongs to T021's ten-kind aggregate; it is not this working-step command. **Acceptance:** publish the generated complete dependent request/reply layout, role/type/scope/owner validators, one worked example and one malformed example; build the accepted frame through `cas_interfaces` from that same layout. Admission does not run a mathematical computation. Preserve actual public values, maps and parameters; a leaf encoding or creation recipe is not authority. Publish the tested compatible contract revision under the existing T020 release policy, retaining unchanged common-protocol acceptance and dependency pins. This child does not wait for T020's final aggregate closure or an unrelated later form. **Native consumers:** [013-groups@0 T001/T002/T003](https://github.com/dzackgarza/lean-cas-dsl-leaves/blob/main/specs/013-groups/tasks.md#version-0); they consume that published revision. **Additional exact native receivers:** [025-modules-r T010/T011/T012](https://github.com/dzackgarza/lean-cas-dsl-leaves/blob/main/specs/025-modules-r/tasks.md). Their separate native implementers consume this completed compatible form at the first actual public input; they do not implement contract-owner code."
    acceptance = "The complete requirement in the description."

### Unit 35: T034

Paths: tools/export_declared_ports.lean, tools/export_api.py, python/cas_interfaces.py, api/wire-examples.md, api/kernel-service.md, api/README.md, api/declared-ports.json, tests/contract/test_value_forms.py, tests/leaves/value_forms.py, :(glob)tests/scenarios/value-forms-*.json, lean-toolchain, lake-manifest.json, README.md, :(glob)records/timing/**

**Exact boundary case to implement:** `tests/contract/test_value_forms.py::test_ring_operation_apply_roles`.

Build the application forms for registered ring addition, multiplication, negation and power using their exact checked operation IDs, selected ring and complete typed arguments. Reject wrong arity, a foreign ring operand and a raw-receiver or inferred-identity substitute before dispatch. Use generated signatures and the real protocol peers; these are complete wire/admission checks, not native mathematical conformance or a prerequisite on the later native consumer.

**Focused working-step check:** `uv run --frozen --no-sync pytest -q tests/contract/test_value_forms.py::test_ring_operation_apply_roles`, selected by the existing `just test-commit` gate.

**Complete milestone:** all acceptance and full checks in this task remain mandatory outside focused checkpoint hooks; then run the unchanged `just test-push` gate. Producer publication precedes the separate consumer pin/check and never requires that consumer to finish first.

- [ ] T034 id = "T034"
    order = 34
    prerequisites = ["T019","dzackgarza/lean-cas-dsl-leaf-contracts#16:T009"]
    requirements = []
    evidence = {"pending":"Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "[US1] Element operations in apply (T021; issue14 item 10). Generate the complete application roles of registered op.rings.add, op.rings.mul, op.rings.neg and op.rings.pow at their actual operation owners. An element operation in the arrow role is accepted only through its checked published signature and complete arguments; no ad hoc direct handler or inferred operation identity supplies missing structure. **Formal implementer:** [009-algebraic-category-catalogue T021/T022/T023](https://github.com/dzackgarza/lean-categories/blob/main/specs/009-algebraic-category-catalogue/tasks.md). Consume all constructor/map/law-release children for these exact required domains, not their broader reused parent features. **After:** cas-dsl T172, the exact formal producers just linked. **Files**: `tools/export_declared_ports.lean`, `tools/export_api.py`, `python/cas_interfaces.py`, `api/wire-examples.md`, `api/kernel-service.md`, `api/README.md`, `api/declared-ports.json`, `tests/contract/test_value_forms.py`, `tests/leaves/value_forms.py`, `tests/scenarios/value-forms-*.json`, `lean-toolchain`, `lake-manifest.json`, `README.md`. **Full form milestone:** execute every accepted and malformed frame for this form through real `cas-peer`, with the named exact boundary case as one required control. Re-run its changed common-protocol dependencies and publish the qualified generated interface/binding/lock tuple. The whole `tests/contract/test_value_forms.py` suite belongs to T021's ten-kind aggregate; it is not this working-step command. **Acceptance:** publish the generated complete dependent request/reply layout, role/type/scope/owner validators, one worked example and one malformed example; build the accepted frame through `cas_interfaces` from that same layout. Admission does not run a mathematical computation. Preserve actual public values, maps and parameters; a leaf encoding or creation recipe is not authority. Publish the tested compatible contract revision under the existing T020 release policy, retaining unchanged common-protocol acceptance and dependency pins. This child does not wait for T020's final aggregate closure or an unrelated later form. **Native consumers:** [020-rings@0 T001/T002/T003](https://github.com/dzackgarza/lean-cas-dsl-leaves/blob/main/specs/020-rings/tasks.md#version-0); they consume that published revision."
    acceptance = "The complete requirement in the description."

## Phase 7: Shared feedback-history integration

The sole [feedback specification](../000-feedback-loop/spec.md) governs this
full-profile followthrough. T036 supplies the complete local selected-core integration before the first
actual checks, and T003 reuses it. This full-profile followthrough waits for
its actual AI/QC producers, including QC T010's post-core Cargo qualification;
it does not block feature002 T006 or cas-dsl T172. A separate contract implementer
consumes the same shared AI/QC implementation without creating another recorder.

### Unit 36: T035

Paths: justfile, tests/conftest.py, .github/workflows/ci.yml, records/timing/, specs/001-released-contract-v2/spec.md, specs/001-released-contract-v2/quickstart.md, README.md, :(glob)records/timing/**, specs/000-feedback-loop/spec.md, tests/contract/test_timing_publication.py

**Focused working-step check:** `uv run --frozen --no-sync pytest -q tests/contract/test_timing_publication.py::test_current_tuple_nested_failure_identity`, selected by the existing `just test-commit` gate.

**Complete milestone:** all acceptance and full checks in this task remain mandatory outside focused checkpoint hooks; then run the unchanged `just test-push` gate. Producer publication precedes the separate consumer pin/check and never requires that consumer to finish first.

Implement the named focused case using the released shared interface and current compatible tuple: one tiny successful child and one exit-3 child nested under a parent preserve actual outcome, source/input/environment and run/parent/child identities. It does not run setup, build, CI or the all-profile matrix. The full existing focused/protocol/hook/CI, setup/build/construction, interruption and fresh-checkout publication acceptance below is a separate mandatory milestone.

- [ ] T035 id = "T035"
    order = 35
    prerequisites = ["T003","T017","dzackgarza/lean-cas-dsl-leaf-contracts#16:T009"]
    requirements = []
    evidence = {"pending":"Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Adopt the complete shared timing recorder and publication route in the existing contract feedback owners. **After:** local T003's real protocol harness, [ai feature000 T001–T003](https://github.com/dzackgarza/ai/blob/main/specs/000-feedback-loop/tasks.md) and [ai-review-ci feature000 T001–T012](https://github.com/dzackgarza/ai-review-ci/blob/main/specs/000-feedback-loop/tasks.md). Separate ai and ai-review-ci implementers publish the complete shared contract, recorder/reader, native-profile coverage and fresh-checkout handoff there. Consume their exact released revisions through the existing `justfile`, `tests/conftest.py`, hook and CI boundaries. Retain T003's real process/frame tests, raw diagnostic captures, selectors and native outcomes. Record all actual exercised tests, setup, builds, fixtures, constructions and nested computations, including Lean/Lake and Python work, through the same public recorder. Private preparation remains outside focused/hook checks. **Files**: `justfile`, `tests/conftest.py`, `.github/workflows/ci.yml`, `records/timing/`, `specs/000-feedback-loop/spec.md`, `specs/001-released-contract-v2/spec.md`, `specs/001-released-contract-v2/quickstart.md`, `README.md`. **Full milestone:** run the actual existing focused, protocol, hook and CI paths on their intended inputs; include a failed/interrupted run and a real nested setup/build/construction run, without replacing a native runner or changing its outcome. **Acceptance:** each event retains run/parent/child identity, source revision and dirty input, environment/tool versions, operation/input, duration and result. Publish normalized history in `records/timing/` through the ordinary authorized workflow at a declared evidence cut; a fresh checkout can compare the complete recorded runs without ignored local files or expired artifacts. Preserve later publication-hook observations as durable pending records and never rerun measurements merely to publish them. Raw transport logs and local capture files remain separate and untracked. No recorder commits or pushes autonomously. **Consumer:** cas-dsl feature001 T056's full delivery integration; its separate implementer consumes this published contract/AI/QC revision tuple. Completion requires the whole shared history acceptance, not only a parent timer or the original pytest JSONL."
    acceptance = "The complete requirement in the description."

### Unit 37: T037

Paths: (none in this repository)

**Focused working-step check:** `rev=$(gh api repos/dzackgarza/ai/commits/main --jq .sha); gh api "repos/dzackgarza/ai/contents/specs/000-feedback-loop/tasks.md?ref=$rev" --jq .content | base64 -d | grep -F -- '- [x] T004 id = "T004"'` — prints the delivered ai feature000 T004 record at dzackgarza/ai `main`; record `rev` as this task's evidence.

**Acceptance**: [ai feature000 T004](https://github.com/dzackgarza/ai/issues/84), the native Git checkpoint that publishes the finalized timing records of a repository with `speckit.nativeGit`, is delivered on dzackgarza/ai main, and its revision is this task's evidence.

- [ ] T037 id = "T037"
    order = 36
    prerequisites = []
    requirements = []
    evidence = {"pending":"Published ai feature000 T004 revision on dzackgarza/ai main."}
    goals = []
    description = "Route [ai feature000 T004](https://github.com/dzackgarza/ai/issues/84), the native Git checkpoint that publishes the finalized timing records of a repository with `speckit.nativeGit`, to its implementer. T036 consumes it before its first selected-core feedback invocation can record and publish. Accepted on the delivered result: ai T004 is delivered on dzackgarza/ai main, and that revision is this task's evidence."
    acceptance = "The complete requirement in the description."

### Unit 38: T038

Paths: (none in this repository)

**Focused working-step check:** `rev=$(gh api repos/dzackgarza/ai-review-ci/commits/main --jq .sha); gh api "repos/dzackgarza/ai-review-ci/contents/specs/000-feedback-loop/tasks.md?ref=$rev" --jq .content | base64 -d | grep -F -- '- [x] T009 id = "T009"'` — prints the delivered ai-review-ci feature000 T009 record at dzackgarza/ai-review-ci `main`; record `rev` as this task's evidence.

**Acceptance**: [ai-review-ci feature000 T009](https://github.com/dzackgarza/ai-review-ci/issues/573), the released shared publication and current-core recorder tuple, is delivered on dzackgarza/ai-review-ci main, and its revision is this task's evidence.

- [ ] T038 id = "T038"
    order = 37
    prerequisites = []
    requirements = []
    evidence = {"pending":"Published ai-review-ci feature000 T009 revision on dzackgarza/ai-review-ci main."}
    goals = []
    description = "Route [ai-review-ci feature000 T009](https://github.com/dzackgarza/ai-review-ci/issues/573), the released shared publication and current-core recorder tuple, to its implementer. T036 consumes its published compatible command/native-event, reader and durable-publication interface before its first selected-core feedback invocation. Accepted on the delivered result: QC T009 is delivered on dzackgarza/ai-review-ci main, and that revision is this task's evidence."
    acceptance = "The complete requirement in the description."

<!-- itree-task-document:v1:end -->

## Dependencies and consumers

T003–T013 implement the common advertised protocol, with the actual local dependencies in their
rows. T014–T016 supply the first generated interface and native binding. T021 is governed by its
actual typed domains, not an unconditional prerequisite for all earlier interfaces. T018 tests
public-only authorship. T019 is the joint contract/first category release, not a kernel-first
readiness gate. All historical consumer requirements remain due at the actual category versions
and cas-dsl mechanisms that use them.
