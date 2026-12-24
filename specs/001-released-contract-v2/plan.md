# Implementation Plan: Core contract, protocol 3 migration

> **Task numbers.** A task number of this feature that is not in [tasks.md](tasks.md) is a former task. [replaced-tasks.md](replaced-tasks.md) states which items of the category catalogue hold its content and in which scope they are done, or its successor. The order and the number of the tasks are those of [tasks.md](tasks.md) and not those of this document.

[Core transport feature 002](../002-core-functorial-transport/plan.md)
owns the exact core-first child schedule at these implementation owners.
The first real interface must demonstrate source-public-API inputs to target
constructors, including arrow action and composition. Sets cardinality alone
does not establish that mechanism. All downstream mathematical expansion
waits for cas-dsl T172; all existing advertised protocol obligations remain.

**Branch**: see "Source location" | **Date**: 2026-11-25 | **Spec**: [spec.md](spec.md)
**Input**: [spec.md](spec.md); [research.md](research.md); [data-model.md](data-model.md);
[contracts/protocol-2.md](contracts/protocol-2.md); [quickstart.md](quickstart.md)

## Summary

Migrate the existing contract to sole `cas-computation/3`, preserving generated typed category interfaces and
usable native binding. Preserve the fixed recovered protocol-2 inventory from main-line6ea6434/d876665 and compare the named historical sources without inferring ancestry or importing obsolete kernel architecture. Develop the real finite
Sets/Cardinals leaf and direct checked Lean client concurrently with the contract. Freeze the
common interface on that real computation, then extend supported domains using actual
mathematical dependencies. Preserve every advertised protocol facility and issue #14.

## Technical Context

**Language/Version**: Lean 4 (`CasContract`, `peer/Driver.lean`); Python 3.12 or later (SDK).
**Toolchain pins**: one compatible tuple, the toolchain and Mathlib of the pinned accepted
lean-categories revision, built in the research image (FR-026).
**Primary Dependencies**: lean-categories (catalogue rows read by the exporter); `pydantic`
(SDK frame models, locked in `uv.lock`); `pytest` (contract tests, dev dependency).
**Storage**: commit generated public `api/*.json`; retain raw transport logs and local
diagnostic captures outside Git. Under the sole [feedback specification](../000-feedback-loop/spec.md),
T036 adopts QC T009's complete selected-core recorder/publication release at the actual local callers before the first preparation or check; T003 reuses it for the full harness. Normalized history is published in `records/timing/`;
T035 retains full-profile followthrough. Ignored captures alone are insufficient.
**Testing**: `just test` (tier 1, `uv run --frozen pytest tests/contract`), after
`just setup` (`uv sync --frozen`, `lake build cas-peer`).
**Target Platform**: Linux in the research container (constitution RC16).
**Project Type**: library and wire contract.
**Performance Goals**: tier 1 under five minutes after setup (SC-001).
**Constraints**: no kernel source in any published file (RC9); generated files never edited by
hand (RC3).
**Scale/Scope**: the frames of FR-001 to FR-013; the catalogue of the pinned lean-categories
revision.

## Constitution Check

| Article | Plan conformance |
| --- | --- |
| RC1 | No requirement adds a mathematical field; FR-019 removes the route and computation rules that the documents state now. |
| RC2 | FR-014 and FR-016 publish the category as the unit; registrations stay ports. |
| RC3 | Generated files come from `just export-api`; FR-015 changes the exporter, not the JSON; FR-025 generates each value form from accepted declarations and the protocol grammar. |
| RC4 | FR-009, FR-010 give the no-implementation answer in both services by which a leaf asks. |
| RC5, RC6 | FR-004 keeps equal standing and the declared preferred route; no priority field. |
| RC7 | FR-011 fixes seven strata; FR-012 makes `unknown` the `none` value of a decision reply, an outcome of its own. |
| RC8 | Disagreements D1–D3 remove the v1 and legacy forms. |
| RC9 | FR-021 and SC-003 check the public-only path. |
| RC10 | Source location and release follow the locked-state rule; SC-006 checks the pin exists; FR-026 keeps `main` on the toolchain and Mathlib of the pinned lean-categories revision. |
| RC12–RC13 | Contract tests run real processes over real pipes; no mock. |
| RC14 | `CONTRIBUTING.md` holds the lessons of the disagreements below. |
| RC17–RC19 | The sole feedback specification governs T036's actual day-one QC T009 adoption and T035's full-profile followthrough; FR-023 retains separate raw SDK diagnostics. |

These are intended design obligations, not a claim that the implementation has passed them.

## Source location

Use the current contract repository and the successor `cas-dsl`. The old integration branch
is a source of implementation material, not a mandatory delivery line. Recover its applicable
work at T001–T002, resolving conflicts on the current shared compatible Lean/Mathlib tuple (T022).
Generate typed category data from actual accepted lean-categories declarations
before a surface parser is needed for candidate calls. T019 is the preserved
aggregate first-release obligation executed by feature002 T006 in one allocated
unit. The actual candidate leaf and cas-dsl T162–T168/T169 paths establish
constructor/map and frozen extension/representation behavior; feature002 T007
supplies the complete generic v3 binding and T008 establishes the actual
mixed-engine Sage/CAP boundary; public help follows T168. That complete
candidate validation precedes one contract publication.
Leaves089 T006 then pins it and publishes the native witness. Cas-dsl T172 pins
both releases and completes every independent C01–C14 acceptance.

## Requirement map

Each row names the files that change and the generator of each generated file.

| Requirement | Files that change | Generated by |
| --- | --- | --- |
| FR-001, FR-002, FR-003 | `CasContract/Port.lean` (`ReadyV2`, `negotiateV2`, request decoder; delete `Ready`, `readyOf`), `python/cas_port.py`, `python/cas_session.py`, `api/python-sdk.md`, `api/manifest.md` | — |
| FR-004 | `CasContract/Registration.lean`, `CasContract/Interface.lean` (`Manifest.admit`), `CasContract/InterfaceTests.lean` (typed control), `peer/Driver.lean` (`cas-peer manifest`), the checked port supplier generated per R8, `api/manifest.md`, `api/manifest.schema.json` | checked port supplier generated from the pinned catalogue at elaboration time (R8) |
| FR-005 | `CasContract/Port.lean` (reference decoders), `python/cas_session.py` (`Proxy`, `_Gateway`), `api/kernel-service.md` | — |
| FR-006, FR-008 | `CasContract/Port.lean` (reply and discard grammar), `python/cas_session.py` (`reply`, `dispose`), `api/kernel-service.md` | — |
| FR-007 | `CasContract/Port.lean` (`$cas.invoke_export` grammar), `python/cas_session.py` (`_InvokeExport`, frames), `api/python-sdk.md` | — |
| FR-009 | `CasContract/Port.lean` (`DeferredData.decode`), `python/cas_port.py` (`deferred_data`), `api/deferred.schema.json`, `api/kernel-service.md` | — |
| FR-010 | `CasContract/Port.lean` (suspended and resume grammar, reserved `noImplementation`), `python/cas_session.py` (`NoImplementation`, `advance`, reserved-constructor check), `api/python-sdk.md` | — |
| FR-011 | `CasContract/Failure.lean` (add `internal`), `api/kernel-service.md` (failure table) | — |
| FR-012 | `CasContract/Port.lean` (`Option Bool` decision packet), `python/cas_session.py` (decision packet helper), `api/python-sdk.md`, `api/kernel-service.md` | — |
| FR-013 | `python/cas_session.py` (`invoke_routine`), `api/python-sdk.md` | — |
| FR-014, FR-015 | `tools/export_declared_ports.lean`, `CasContract/Interface.lean` and the shared checked publication probe, `tools/export_api.py`, `api/README.md` | `api/declared-ports.json`, `api/extension-ports.json`: `just export-api` with the applicable `--import` and `--output`; add `--admission-probe PATH` in the compatible built workspace for actual checked ports |
| FR-016 | `python/cas_interfaces.py`, `api/python-sdk.md` | — (derives its view from the generated JSON at load time) |
| FR-017, FR-018 | `api/manifest.md`, `api/wire-examples.md`; contract tests in `tests/contract/` | — |
| FR-019 | `api/kernel-service.md`, `api/README.md`, `api/wire-examples.md` | — |
| FR-020 | `peer/Driver.lean`, `lakefile.lean` (executable `cas-peer`), `peer/protocol_peer.py`, `peer/leaves.json`, `peer/README.md` | — |
| FR-021 | `api/README.md`, `README.md` | — |
| FR-022 | `lean-toolchain`, `lake-manifest.json`, `lakefile.lean`, `pyproject.toml`, `uv.lock` | `lake-manifest.json`: `lake update` for the compatible tuple |
| FR-023 | `python/cas_session.py` (logger to standard error) | — |
| FR-026 | `lean-toolchain`, `lake-manifest.json` on `main`, `.github/workflows/ci.yml` for SC-007 | `lake-manifest.json`: `lake update lean_categories` |
| FR-027 | T019 and T020 publish the compatible tested contract; cas-dsl pins each consumed revision | cas-dsl `lake-manifest.json` |
| FR-028 | `.specify/`, `.specify/commands/speckit.*`, `CONTRIBUTING.md`, `AGENTS.md`, `README.md`, `specs/` on the current development line | — |
| FR-029 | `tools/export_api.py`, `api/kernel-service.md`, `api/README.md` | `api/language-interface.json`, `api/language-help.md`: generated from the actual successor public language declarations once those exist (T017), not from the declaration-only exporter |
| FR-025 | `tools/export_declared_ports.lean` (layout of each declared object from its declaration), `api/wire-examples.md`, `api/kernel-service.md`, `python/cas_interfaces.py` (value builders from the generated layouts) | `api/declared-ports.json`: `just export-api` with the actual accepted declaration/layout metadata and checked port publication when available |
| FR-030 | `specs/001-released-contract-v2/{spec,data-model,plan,tasks}.md`, `specs/001-released-contract-v2/contracts/protocol-2.md`, `api/{README,kernel-service,manifest,wire-examples}.md`, and the receiving lifecycle/reference/failure tests through T006–T008 and feature002 T003/T005/T007/T008 | — |
| FR-031 | `specs/001-released-contract-v2/{spec,tasks}.md`, `specs/002-core-functorial-transport/spec.md`, `api/README.md`, `api/kernel-service.md`, `api/wire-examples.md`, and `tests/contract/test_core_transport.py` through feature002 T008 | — |
| Tests (RC12–RC18) | `tests/contract/*.py`, `tests/leaves/*.py`, `tests/scenarios/*.json`, `tests/conftest.py`, `justfile`, `.github/workflows/ci.yml`, `pyproject.toml` | raw local captures: each test run, not tracked; T003 publishes shared normalized core history, T035 completes full-profile followthrough |

## Contract tests

Each test starts real processes and exchanges real frames over pipes (constitution RC13).

| Test file | Leaf process | Peer | Checks |
| --- | --- | --- | --- |
| `test_negotiation.py` | `tests/leaves/immediate.py` (SDK) | `cas-peer` | FR-001, FR-002, FR-003; missing feature gives `incompatible_protocol` |
| `test_manifest.py` | — | `cas-peer manifest` | FR-004 through the public command: valid example and competing providers from the admitted payloads, exact semantic invalid-second-row diagnostic prefix `registrations[1]: ` with no admitted rows, surviving and shadowed preferred routes, typed-identity and schema/category-version/backend negatives |
| `test_references.py` | `tests/leaves/references.py` | `cas-peer` | FR-005 |
| `test_replies_exports.py` | `tests/leaves/exports.py` | `cas-peer` | FR-006, FR-007, FR-008 |
| `test_deferred.py` | `tests/leaves/deferred.py` | `cas-peer` | FR-009 frame grammar and backward references |
| `test_suspension.py` | `tests/leaves/suspending.py` | `cas-peer` | FR-010, including the `noImplementation` slot and the reserved-constructor rejection |
| `test_failures.py` | `tests/leaves/failing.py` | `cas-peer` | FR-011 mapping of `error`, `unsupported` and malformed replies |
| `test_decision.py` | `tests/leaves/predicate.py` | `cas-peer` | FR-012: the three `Option Bool` packets; a Boolean, a string or an unknown `status` is malformed |
| `test_value_forms.py` | `tests/leaves/value_forms.py` | `cas-peer` | FR-025: one accepted and one malformed frame for each data kind of issue #14 |
| `test_routines.py` | `tests/leaves/immediate.py` | `cas-peer` | FR-013 |
| `test_interfaces.py` | `tests/leaves/sets_category.py` | `cas-peer` | FR-014–FR-018 through generated packets of `cat.sets` |
| `test_peer.py` | `peer/protocol_peer.py` | `cas-peer` | FR-020: the leaf-side peer replays its scenario exactly |
| `test_core_transport.py` | Actual registered native witness candidates and their public returned maps | Generated binding and completed candidate client paths | `test_core_contract_release_candidate` checks the full common/finite candidate contract; `test_core_contract_release_identity` verifies the one published contract revision. Leaves089 T006 and CAS T172 separately complete native publication and all released-pin mathematical acceptance. |
| `test_document_examples.py` | `peer/protocol_peer.py` | `cas-peer` | FR-019: each example frame of `api/` is accepted |

`cas-peer` is built from `peer/Driver.lean`, which uses the decoders and `negotiateV2` of
`CasContract.Port`; its `manifest` subcommand decodes and then admits through
`CasContract.Interface.Manifest.admit` with the checked ports and the catalogue route relation. A scenario file lists the frames that the driver sends and the frames or
outcomes that it expects. Neither peer computes mathematics; scenario values are opaque JSON.

## Disagreements with the kernel-side design

These are historical findings against the archived implementation. The current constitutions
and execution contract govern the fixes; historical task references identify provenance only.

| ID | This repository now | Kernel-side design | Edit | Task |
| --- | --- | --- | --- | --- |
| D1 | `main`: v1 `serve(..., protocol=1)` and a `ready` frame with `adapter_version`, `capabilities` (`python/cas_port.py:821-831`); `Ready`, `readyOf` in `CasContract/Port.lean` on both branches | Protocol 3 only in the planned core release, no downgrade (RC8/RC10) | Delete `Ready`, `readyOf`, the `capabilities` field and every v1 frame; migrate the existing `ReadyV2`/`negotiateV2` owners to the sole protocol-3 negotiation; reject v2 instead of preserving a fallback | T004 |
| D2 | Manifest extra fields "are ignored"; `backends`, `registrations`, `preferredRoutes` default to `[]` (`api/manifest.md:34-44`; branch diff) | Unknown fields are malformed (runtime §8); RC8 no defaults | Reject unknown and missing fields in `registrationOf` and the schema | T005 |
| D3 | Legacy recipe framing and raw receiver data (`api/kernel-service.md:119`, `:127-131`; `api/README.md:198-199`; `api/wire-examples.md:497-499`, `:1380-1381`, `:1424`) | No legacy form, no v1 (runtime §3) | Delete the forms, their decoders and examples | T013 |
| D4 | Six strata, no `internal` (`CasContract/Failure.lean:42-48`); failure table names "Computational gap", "Reject the computational request" (`api/kernel-service.md:218-224`) | Seven strata including `internal` (runtime §8) | Add `internal` (material of pull request #6); rewrite the table with stratum names | T008 |
| D5 | A deferred child with no implementation is a "Computational gap" without a named parent outcome (`api/kernel-service.md:222`) | The parent gets `noImplementation` naming the child operation (runtime §6; kernel T022) | State the rule in `api/kernel-service.md` | T009 |
| D6 | No `noImplementation` slot; the SDK sends only proxies to a resumed generator (`cas_session.py` at `a0417b0`) | Reserved slot `{"ctor":"noImplementation","args":["<op>","<input>"]}`; a leaf reply containing it is malformed (runtime §6; kernel T023) | Add `NoImplementation`, the reserved-constructor check and the decoder case | T010 |
| D7 | The example reply of `api/kernel-service.md` on `main` lacks `exports` | A reply has exactly `request_id`, `status`, `value`, `exports` (runtime §4.2) | Add `exports` to every example | T013 |
| D8 | A nearest-binding rule for inherited operations (`api/wire-examples.md:880-881`) | No route by owner or route length; C6 agreement or preferred route (kernel C6) | Delete the rule; link the kernel selection rule that CAT002 cites and FR-004 | T013 |
| D9 | A scalar-literal validator whose conditions include a greatest common divisor (`api/wire-examples.md:807-811`) | The kernel computes nothing (kernel C22) | Admission checks layout, scope and owner; the condition is removed from the wire rule | T013 |
| D10 | An undefined "producer receipt" that establishes execution (`api/kernel-service.md:110-111`; `api/wire-examples.md:1388`) | Receipts are kernel-internal records (runtime §2) | Replace by "the kernel's retained occurrence of the executed action" | T013 |
| D11 | Restated catalogue mathematics pinned to two lean-categories revisions (`api/wire-examples.md:949`, `:1007`) | The interface is generated (kernel C23) | Replace with links to generated rows | T013 |
| D12 | The unit is the port (`README.md:19`; `AGENTS.md:89`); no category view on either published branch | Generated category-indexed interface (kernel C23, T028) | Publish the category view and its SDK helpers | T014, T015 |
| D13 | `structural` only inside `entries[*].registeredMetadata` (research record, scaffolding) | Structural flag retains the declared mathematical distinction; it does not determine a serial work order | Export `structural` as a field of each functor row | T014 |
| D14 | No decision reply grammar for predicates | Kernel T302 gives a predicate or property reply three values, with `unknown` an outcome of its own, and T113 decides equality by a published predicate (kernel C6, C13); the kernel admits a property reply as an `Option Bool` packet | State the `Option Bool` packet for every decision reply (FR-012) | T011 |
| D15 | The kernel branch pins `a0417b0`, which GitHub does not have | A consumer pin must exist (RC10) | Publish the branch | T001 |
| D16 | Ownership table: `lean-cas-dsl-leaves` depends on "nothing" (`AGENTS.md`, table) | A leaf's software dependency on the SDK is actual (kernel C23) | Table row: depends on this contract | T016 |
| D17 | Ten kinds of request and result data have no declared form; the leaf chose encodings (issue #14) | The interface is generated from accepted declarations and the protocol grammar (RC3; kernel C23, FR-125) | Declare each form (FR-025) | T021 |

## Merge and release

1. Complete local recorder adoption T036 on the existing observed baseline and shared T022 tuple, then preserve/reconcile the fixed recovered protocol-2 source (T001–T002), and
   complete and exercise the advertised frames (T003–T013).
2. Generate the initial accepted category interfaces and versioned domains (T014); provide the
   first usable binding and public-only author path (T015–T016, T018). Add the forms of T021
   when their actual domains are needed, including any needed for the first finite workload.
3. With the actual finite Sets/Cardinals and constructor-bearing FinSet/FinPointed
   native candidates, complete FR-022, the core composition controls, feature002
   T007/T008's generic binding and mixed-engine boundary, and cas-dsl
   T162–T168/T169's candidate paths. After T168, generate the public help (T017).
   T019 and its executing child002 T006 form one validation/publication unit:
   run `test_core_contract_release_candidate`, publish the tested contract once,
   then run `test_core_contract_release_identity` against that revision.
   Leaves089 T006 next pins this contract and publishes the native witness;
   cas-dsl T172 pins both releases and runs every mandatory C01–C14 check.
   All original FR-022/FR-027 and SC-006/SC-007 obligations remain at these boundaries.
4. After cas-dsl T172, extend the actual selected domains, complete all ten forms of T021,
   and test/publish compatible revisions as needed (T020). No mandatory second branch,
   artificial patch release, or archived-kernel dependency.

## Project Structure

### Documentation (this feature)

```text
specs/001-released-contract-v2/
├── spec.md
├── plan.md
├── research.md
├── data-model.md
├── quickstart.md
├── contracts/protocol-2.md
├── initial-form-demand.dot
├── checklists/requirements.md
└── tasks.md
```

### Source Code (repository root)

```text
CasContract/{Port,Registration,Failure}.lean
python/{cas_port,cas_session,cas_interfaces}.py
api/{README,manifest,kernel-service,python-sdk,wire-examples}.md
api/{manifest,deferred}.schema.json, api/{declared,extension}-ports.json
tools/{export_api.py,export_declared_ports.lean}
CasContract/Interface.lean
peer/{Driver.lean,protocol_peer.py,leaves.json,README.md}
tests/{conftest.py,contract/,leaves/,scenarios/}
```

**Structure Decision**: one library repository. `peer/` is published for kernel engineers;
`tests/` is this repository's tier 1.

## Complexity Tracking

Use the existing transport and native bindings; do not build a second host or protocol.

## Downstream value-form decomposition

Existing T021 retains the full acceptance of issue14's ten data kinds.
Owner-local T023–T034 divide its independently deliverable scalar, degree,
differential, matrix, subset, binder, product, point and map/application forms.
Their actual formal constructor/map/release children and native version
consumers are linked in [replaced-tasks.md](replaced-tasks.md#value-forms).
All these full downstream children wait for cas-dsl T172. Core feature002
T001/T007 supplies the initial signatures and complete generic binding;
T002/T003 establish the real finite constructor/point/map conformance after
leaves089 T001–T003, and T008 establishes the mixed-engine C10 boundary. That
feature's T006 publication never waits for these broader domains. Each completed child
publishes its compatible revision under T020's existing release policy;
T021/T020 aggregate closure does not block an independently complete form.

### Consumer-specific initial demand source

[initial-form-demand.dot](initial-form-demand.dot) is the machine-readable prerequisite
relation for the initial finite workload. Its selected consumer is the one joint
T019/002 T006 release. An edge points from a prerequisite to its dependent. It adds
no scheduler or completion state: the ordinary task checkboxes and real results at the
named compatible tuple still decide completion. The accepted
[cas-dsl core dependency graph](https://github.com/dzackgarza/cas-dsl/blob/3330c8ff58dbdf2e736c4fc6a6d47bdd254c6ba2/specs/001-categorical-research-language/core-dependencies.dot)
remains the authority for the external core prerequisites it references.

Producer edges carry `relation="layout"`, `binding`, `native` or `conformance`.
Contract and native producers are whole existing assignments. A bounded finite clause is
evidence granularity, not an independently executable task fragment. Form-to-consumer
edges additionally carry `demand_layers`: T015 requires `layout,binding`; T018 requires
`layout,binding,native`; the joint release requires all four layers for each initial
clause. Missing evidence selects the whole named producer at its own ordinary guards.
Completed evidence admits the dependent instead of reselecting its producer.

Every task/producer node names its `repository`, `feature`, `task_ids`,
`assignment_granularity`, `authority_state`, `source_revision` and `source_locator`.
The joint release additionally uses qualified task IDs. A missing
`authority_state` is an admission refusal with its own `authority_source`, never an empty
value resolved by implication. No issue is inferred for feature 002 or native089.

Every form-clause node names its existing `fr025_item`, `obligation_owner`,
`remaining_full_form_owner`, `clause`, `domain`, `formal_layout`, `layout_validator`,
`scope_owner_validator`, `tuple_formal`, `tuple_contract`, `tuple_native`, all four
producer identifiers, all four evidence predicates and `evidence_record`. The initial
clauses are exactly item 7 (finite product apex/legs/mediator), item 8 (global-point
arrows) and item 9 (selected intermediate objects of finite composition). Each must
show its layout predicate, generic binding predicate and applicable accepted and
malformed frame predicates on one compatible tuple. The current initial clauses do not
close T031/T032/T033, T021 or issue #14; T020 and all other T023–T034 obligations remain.

Parse the graph with `dot -Tcanon ... -o /dev/null`, check it with `acyclic -n`, and use
native `gvpr` traversal for prerequisite and attribute inspection. Later dependent
admission must read actual layout and accepted/malformed results at that same tuple,
but only for the selected consumer's declared `demand_layers`. T018's native revision
comes from the native089 producer qualification record, not contract002 T002/T003.
Contract-conformance records bind only the joint release, whose final identity uses the
T018 fresh-checkout qualification record. T015 never requires that later qualification
or any native/conformance record. Accepting this planning source neither executes a
producer nor supplies its result.

## Shared feedback owner

The sole [feedback specification](../000-feedback-loop/spec.md) governs all
local runs. T036 integrates the actual published [QC T009](https://github.com/dzackgarza/ai-review-ci/blob/main/specs/000-feedback-loop/tasks.md) complete selected-core recorder/publication release at the real local callers, with AI T001 and QC's actual producer prerequisites, before the first local preparation/build/check. Its own preparation uses the released outer interface. T001/T002 and feature002 T001/T007/T008 consume this complete local adoption; T003 reuses it and retains the full original harness.
Its normal workflow publication retains setup/build/fixture/construction/nested
events and source/input/environment context from day one. Raw diagnostic
captures remain separate. No producer depends on future consumer code.

T035 retains the complete AI T002–T003 / QC T010 all-profile handoff through
the same recorder and local boundaries. This full-profile engineering follows its actual dependencies, including QC T010's post-core Cargo qualification, and does not block core002 T006 or T172. Cas-dsl T056 consumes its complete result.

## Working checks and complete publication

The exact per-unit selectors in [tasks.md](tasks.md) run on the prepared tuple
through the existing focused gate, with no synchronization, peer build or
full-suite expansion. Their full original acceptance remains at mandatory
preparation/qualification/publication milestones. T021 closes only after all
published T023–T034 children and the complete ten-kind matrix; T020 then
closes the aggregate compatible revisions and required consumer pins. Each
complete form child publishes before its consumer and never waits for those
aggregate closures. T019/002 T006 still owns the separate complete core
release before native089 T006 and CAS T172. T035 consumes full AI/QC
publication, while T036 supplies all first-use selected-core local recording.
