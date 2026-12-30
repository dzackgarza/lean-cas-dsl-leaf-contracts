# Plan: core public-API composition

**Feature:** [specification](spec.md). **Date:** 2026-12-12.

The [structured plan](plan.json) defines task order, prerequisites and budgets. Its [rendered task list](tasks.md) links to the implementation and acceptance records.

## Summary

Implement genuine generated primitive publication and the complete generic v3 binding first. Check the binding with a leaf in this repository that computes finite sets, add the reference leaf, and then verify returned-map conformance, the second engine, the extensions and the complete compatible release with the engine leaves.

## Technical context and existing design artifacts

The repository uses the Lean toolchain of the lean-categories revision that `lakefile.lean` names (CT-10), Python >=3.12, Pydantic and pytest, as fixed by `lean-toolchain`, `pyproject.toml` and the lockfiles. The revision of lean-categories is fixed in `lakefile.lean` and changes only by a task that names the new one. No separate runtime is introduced. The target is the existing Linux research container and framed process connection. The contract is a reusable typed library, generated public interface and protocol peer. Session-owned native values use the existing scope/reference lifetime model, not mathematical provenance storage.

The pointed constructor's mathematical point argument is the public global point x:1→X, exactly as published by formal010 T003/T011. Free pointing supplies inr(X,1):1→S(X,1), equivalently inr(X,1)∘star with star:1→1=id_1. The distinct singleton element unitElt occurs only in public application of a map; it is not an arrow composed with an injection. A realization that uses an element internally must consume the formal public global-element equivalence at its declared boundary; it cannot relabel an element as a map or add a private semantic conversion.

The accepted [research](research.md) supplies the source comparison and design. Reuse [001's data model](../001-released-contract-v2/data-model.md) for frames, scoped values, maps and results, and the operative [public API](../../api/README.md), [manifest](../../api/manifest.md) and [wire contract](../../api/wire-examples.md) for their exact interfaces. These are the actual external contracts; this feature does not create a second field inventory, schema or semantic registry. Its additional relation is the checked public-call body → exact primitive reference → typed current arguments → admitted result boundary specified in [the feature](spec.md).

Use [001's quickstart](../001-released-contract-v2/quickstart.md) for the real peer. T020 supplies the pinned build and T022 fixes the generated version domains. At T034 the workflow prepares the locked Python environment separately. Only `test-file FILE [CASE]` stays public. Under [T034 Write 1](records/v1.1.md), the repository diagnoses a missing or empty file and a file it cannot check. It delegates exact Python selections under `tests/` to the [shared runner](https://github.com/dzackgarza/ai-review-ci/blob/e806356a4c2594aa8b28101983a5b739648203dd/src/ai_review_ci/focused_test.py#L133-L188). Pass `--python .venv/bin/python` explicitly. This [selects the prepared pytest interpreter](https://github.com/dzackgarza/ai-review-ci/blob/e806356a4c2594aa8b28101983a5b739648203dd/src/ai_review_ci/focused_test.py#L195-L199) even if the caller configured a different interpreter. T035 forwards the caller’s level to the shared CI check, defaults to correctness and returns the check’s status. T011 adds the same runner’s Lean branch on prepared imports and the protocol and export checks. No other selector or test harness is needed.

The [native preparation step](https://github.com/dzackgarza/ai/blob/64e9fbd0cc815df7b41b62d66e5e7f41788fea40/spec-kit/workflows/formal/Stage.lean#L1273-L1317) uses the bound declaration, `just _prepare-python` for T034, T037 and T038 and `just setup` for T011, T001, T007 and T002. The latter builds the entire `CasContract` library and the actual peer before first use, including before the shared push selection. Before selection, `prepareFocused` copies `unit` and `tasks` from this run's binding, resolves the declaration in the committed task list and appends its command and exit to `focused-preparation.jsonl`. The single-task bindings give `["T034"]`, `["T037"]` and `["T038"]` for cold Python preparation and one of `["T011"]`, `["T001"]`, `["T007"]` or `["T002"]` for setup. Keep the successful records with their own runs. In the workflow’s cold-clone trial the first selected negotiation case must pass with the prepared peer. Neither selector nor hook invokes setup. The private commit tier reports a timeout as no result. Only a successful complete push check establishes the protocol and export result. The common protocol and independent mathematical qualification remain separate.

For T034 and T035 compare the entire working tree outside `specs` with the [revision recorded when the unit binds](https://github.com/dzackgarza/ai/blob/fe095379/spec-kit/workflows/formal/Stage.lean#L1836-L1891) and check the index too. Both counts use the original file and line expectations. This keeps the unstaged comparison without asking the [native validator](https://github.com/dzackgarza/ai/blob/fe095379/spec-kit/workflows/formal/Observe.lean#L381-L397) to read the future commit.

**Performance and scale targets:** preserve the sole feedback specification's existing focused-loop bound and triage; no new performance limit is introduced. **Scope and constraints:** the complete finite witness and all advertised common protocol facilities; public-only composition, exact dependent endpoints and identities, independent acceptance and the sole planned protocol3 boundary. Full downstream mathematical domains remain separately assigned after the core gate.

## Constitution check

The [constitution](../../.specify/memory/constitution.md) governs the design and each implementation acceptance; there is no requested exception.

| Governing requirement | Concrete obligation |
| --- | --- |
| RC1–RC4: mathematical ownership and generated exact interfaces | T001/T002 consume checked formal bodies and genuine primitive publication; no private data or duplicate registry supplies authority. |
| RC5–RC6: selection independent of providers | Preserve the first-binding stop, complete surviving-family comparison and exact declared designation before dispatch. |
| RC7–RC8: distinct failures and one protocol | T007 implements the complete generic binding; T002 and 003 T021 establish its real constructor/map and lifetime conformance. Protocol3 preserves exact framing, actual endpoints and unchanged failure strata; old residual execution forms have no fallback. |
| RC9–RC11: public authoring, joint release and extensions | T004/T005 prove public-only authorship and frozen extension; T006 publishes the fully tested compatible tuple. |
| RC12–RC16: real-process tests, contribution rules and Linux scope | Reuse the actual peer, native processes, focused/milestone gates and existing research container. |
| RC17–RC19: diagnostic and timing ownership | The feedback specification governs the time limits of the local recipes; a run that reaches its limit prints "No result" and is no evidence. The native Git stage retains timing from the first run. Version 2 owns full qualification in feature 001. |

The source inspection and accepted design discharge the planning choices. The task acceptance below is still required to establish the implemented behavior; a checked plan is not execution or mathematical proof.

## Implementation owners and dependency order

The [shared core dependency graph at CAS 3330c8ff](https://github.com/dzackgarza/cas-dsl/blob/3330c8ff58dbdf2e736c4fc6a6d47bdd254c6ba2/specs/001-categorical-research-language/core-dependencies.dot) is this candidate's cross-repository ordering source. T001 supplies the initial signatures and precedes the separate complete binding T007. T008 establishes the actual mixed-engine Sage/CAP boundary before T006 publication. After CAS T169, T006 qualifies and publishes the contract, including the work of 001 T019. Leaves 089 T030 pins the contract and audits the three manifests before Leaves 089 T006 publishes the backends. CAS T172 uses both releases. Where that graph or this text and the task records differ in order, the records hold.

The cas-dsl coordinator commissions a **separate contract implementer in this repository** for the exact tasks below. That implementer does not author the formal mathematics or the native leaf implementations. Missing definitions go to the named lean-categories tasks; missing native computations go to the named leaves tasks. A cross-repository task is finished only after the receiving task's implementation is committed, its relevant checks pass and the consumer uses that revision.

| Responsibility | Tasks | Exact prerequisite and consumer |
| --- | --- | --- |
| Toolchain and local recipes | T020, T022, T034, T037, T038, T035, T011 | T011 supplies the export check to T023 |
| Published toolchain | T023 | [lean-categories bd18721e](https://github.com/dzackgarza/lean-categories/commit/bd18721e4bb472eea6586ab3360c2271fe678bdd), already published and [checked](https://github.com/dzackgarza/lean-categories/actions/runs/52504763908). T021 consumes the lock. |
| Pin of the initial interface | T021 | T023 and T011; lean-categories 010 T011, whose pushed revision is pinned; consumed by T001 |
| Typed constructor signatures | T001 | T021; consumed by local T007 and cas-dsl T161 |
| Complete generic v3 binding | T007 | T001; supplies the public binding to local T002 and leaves089 T001–T003 |
| Real constructor conformance | T002 | T007; checked with the computing leaf `tests/leaves/finite_sets.py` of this repository; consumed by T010, 003 T021 and cas-dsl T162. The engine leaf runs the same requests in leaves089 T001–T003 |
| Reference leaf | T010 | T002; `cas-peer serve`; consumed by the tests of cas-dsl and by 003 T021 |
| Returned maps, lifetime and transfer | 003 T021 (original T003) | T002, T007, T010 and 003 T011; consumed by leaves091 T032 and 089 T004 |
| Public-only second representation | T030, T004 | 003 T021 and the 089 T011 revision of the GAP and mixed manifests pinned by T030. The consumer is cas-dsl T169. |
| Extension and resource controls | T031, T005, T039 | T008, 003 T011 and lean-categories 011 T019, which includes the extensions published by 010 T022. T005 needs T031 and cas-dsl 001 T168. T039 checks rational rankings and coordinates on that same interface. The common kernel evaluates checked bodies. The initial interface of 010 T011 stays unchanged. Consumed by cas-dsl T179, T180 and T171 |
| Mixed-engine typed conformance | T008 | T004 and both actual native producer interfaces (Sage initial and independent GAP/CAP); fixed C10 mixed-engine map continuation; required before T006 publication and cas-dsl T182 final baseline freeze |
| Candidate validation and single contract publication | T032 and T006. T006 executes 001 T019. | T032 consumes T005, T008, T039 and formal 010 T012. T006 qualifies that revision with the candidate results of leaves 089 T005 and CAS T162–T169. Publish the contract. Leaves 089 T030 pins it and audits all three manifests before Leaves 089 T006 publishes. CAS T172 uses the released pins. |

T007 completes its precise generic protocol/binding obligation using the real process peers, whose scenario/opaque-payload checks do not establish a native mathematical computation. T002 checks typed constructor calls with a leaf of this repository that computes finite sets, sums, products and points with Python lists. The native implementer then completes leaves089 T001–T003 against that binding and runs the same requests on the engine, and 003 T021 completes the returned-map acceptance. T008 then establishes the actual mixed-engine Sage/GAP-CAP public transfer boundary on the fixed C10 continuation and consumes leaves089 T004's independent CAP binding. Initial signatures and real native conformance use checked public declarations and ordinary primitive calls. They do not require the not-yet-implemented common evaluator to execute a composite body; that full checked-body acceptance is T005 after the public baseline. No acceptance is waived by this ordering. T019 is the preserved aggregate release obligation executed by T006 in the same complete unit; neither is an earlier-completed prerequisite of the other. `test_core_contract_candidate_identity` is the narrow working-step check of the actual candidate pin/interface and existing component qualifications; it does not execute their acceptance.

At T006 the pre-publication test
`tests/qualification/test_core_release.py::test_core_contract_release_candidate`
checks the candidate constructors, maps, representations, extensions,
mixed-engine paths, exact finite forms and every 001 FR-022 facility.
Run every version-one command of the 001 quickstart in a fresh, clean
checkout of the complete candidate Q without a cas-dsl checkout. At
001 T020 require the complete T018 SC-003 quickstart including the
services from v2.13 through v2.15. See the [T006 release
checks](records/v1.18.md). Any later tracked change requires that full qualification on the new final candidate before publication. Publish Q itself once; `test_core_contract_release_identity` requires the remote release's exact immutable whole commit identity to equal that qualified Q. Checking only interface/binding/lock hashes is insufficient, and no later CAS/native publication is needed for this local boundary. T004's working selector is `test_cap_copair_swap_retained_map`: one admitted CAP copairing request [inl∘f,inr] on the already prepared public maps, followed by application of that returned map at inl(a), requiring inl(b) in the exact codomain. S.map remains a checked derived family evaluated by the common evaluator; the focused check adds no native sum-map port. The full `test_public_only_second_author` matrix must pass in v1.16 and at qualification of Q. Leaves 089 T030 pins the contract and checks the Sage, GAP and mixed manifests. Leaves 089 T006 then publishes the native witness. CAS T172 runs every independent C01–C14 check on both released pins. The full end-to-end acceptance stays mandatory at those subsequent owners. 001 T020 and the broader 001 T021 forms remain after T172. An independent author may prepare an extension in isolation before the freeze. Its declarations and implementation stay outside the initial public pin and baseline consumer. T168 gates the unchanged-baseline trial, not the chronology of isolated authoring. The trial retains the original kernel and leaf sources.

## Order

Each row describes what a caller or author can do on the resulting revision. See [v1.1](records/v1.1.md) and [v1.2](records/v1.2.md) for the work on the authoring environment. [003 T021](../003-slice-ports/tasks.md) supplies returned values before the second backend can use them.

| Milestone | Tasks | Content |
| --- | --- | --- |
| v1.2 | T020, T022, T034, T037, T038, T035, T011, T023 | Generated domains, focused and local checks, stale export refusal, and toolchain migration form one authoring environment. |
| v1.3 | T021, T001, T007, T002, T010 | Public requests for finite and pointed sets, the protocol, and the reference leaf work together. |
| v1.16 | T030, T004, T008 | A second backend from the public files, and one computation on two engines. |
| v1.17 | T031, T005, T039 | The public interface admits the diagonal and arrow constructions and ranked rational numbers through its existing requests. T039 carries the original 003 T004 obligation. |
| v1.18a | T032, T006 | A leaf author can install the core from public files. CAS uses that revision to freeze `core-B`. |
| v1.18b | T033, T009 | C16 and C17 are chosen against `core-B`. Their export and wire scenarios must work with its unchanged contract. |

## Existing implementation work reused

The numbers of feature 001 below T022 in this table are those of its former task list. [Its replaced tasks](../001-released-contract-v2/replaced-tasks.md) name the present task of each one.

| Existing owner task | Continuing responsibility | Relationship to this feature |
| --- | --- | --- |
| 001 T035–T038, T600, T606 (T003 of the former list) | Timing records of the local runs | Version 2 of the project; no task of this feature waits for them |
| 001 T001–T002, T022 | Preserve valid implementation and compatible toolchain | Foundation for all local tasks; no reset of dirty work |
| 001 T003–T013 | Real peers, frames, references, exports, errors, suspension and documentation | Supply common invocation/lifetime behavior used by T002, 003 T021, T004 and T005; preserve full advertised acceptance |
| 001 T014–T016 | Generated exact ports, reusable binding and public-only guidance | Implement the extensions of T001, T002, 003 T021 and T004 here in those owners; no second exporter or SDK |
| 001 T018 | Public-only authorship | T004 completes the actual candidate author path |
| 001 T019 | Preserved aggregate first-release obligation | Executed by T006 in one complete candidate-validation/publication unit, with neither completion required earlier |
| 001 T021 | All originally specified value forms | Add the finite witness's required forms first; all remaining forms stay open behind cas-dsl T172 and their actual mathematical prerequisites |
| [001 T017](../001-released-contract-v2/replaced-tasks.md#tasks-with-a-successor) | Public obligations, regions and routes | T006 publishes the data of 004 T004 and T009. cas-dsl publishes the spellings, names and help ([FR-029](../001-released-contract-v2/spec.md#requirements-mandatory)). |
| 001 T020 | Later compatible releases | Broad domain expansion remains behind T172 |

The [successor table](https://github.com/dzackgarza/lean-cas-dsl-leaf-contracts/blob/6939a18c821e9b4fefc7ba67dec76b755b08ce73/specs/001-released-contract-v2/replaced-tasks.md#L24-L40)
assigns the two sides of the former T017. Its [historical record](https://github.com/dzackgarza/lean-cas-dsl-leaf-contracts/blob/6939a18c821e9b4fefc7ba67dec76b755b08ce73/specs/001-released-contract-v2/replaced-tasks.md#L119-L128)
names two generated language files and four links. The active [FR-029](https://github.com/dzackgarza/lean-cas-dsl-leaf-contracts/blob/6939a18c821e9b4fefc7ba67dec76b755b08ce73/specs/001-released-contract-v2/spec.md#L350-L354)
forbids a second table of names and any language help in this repository's
`api/`. The [001 plan](https://github.com/dzackgarza/lean-cas-dsl-leaf-contracts/blob/6939a18c821e9b4fefc7ba67dec76b755b08ce73/specs/001-released-contract-v2/plan.md#L150)
gives language publication to cas-dsl. [Kernel T168](https://github.com/dzackgarza/cas-dsl/blob/618af73de11c818457d2d49fb503768ff6b8e537/specs/001-categorical-research-language/records/v1.15.md#L379-L401)
freezes the kernel. It supplies no help generator. T006 therefore checks the
actual data that the language can refer to. It makes no claim that the kernel
has published help. A missing public obligation, region or route fails the
contract release. A missing spelling or help text belongs to [cas-dsl#2](https://github.com/dzackgarza/cas-dsl/issues/2).

The T032 pin already requires [T039](tasks.md), which carries the original 003 T004 obligation.
Through 003 T011 and T020 it consumes [004 T009](../004-claims/records/v1.12.md#t009-show-every-pair-of-routes-and-admit-the-answers-of-a-leaf)
and [004 T004](../004-claims/records/v1.11.md#t004-export-obligations-and-regions-for-leaf-authors).
These produce the routes and the obligation and region pages respectively.

## Exact finite clauses before first execution

The tasks here are child obligations of the named existing implementation owners, not a second copy of their status. They supply missing code at those owners and leave the larger original task open until its full acceptance holds.

| Core child | Clauses used before the first real call |
| --- | --- |
| T001 | 001 T005: exact finite category/domain/operation/input admission; T014: checked finite extent/count, finite Core(Sets)/Cardinals, FinSet, singleton/coproduct, pointed and product signatures only |
| T007 | Implements the complete initial generic binding for 001 T004 negotiation/framing, T015 dependent arguments/endpoints, T006 input/result/scope references, T007 callable results/export/discard and T008 atomic failure. Protocol checks precede native conformance. |
| T002 | Establishes constructor/admission conformance for those T004/T015 clauses through a leaf of this repository that computes finite sets; the engine leaf repeats the requests in leaves089. |
| 003 T021 (original T003) | After the real leaf primitives, establishes callable/reference/result/failure conformance for those T006–T008 clauses with returned maps. |
| T004 | 001 T016/T018: complete public documentation and public-only finite author path |
| T005 | Extension regeneration and the same invocation/lifetime clauses, without additional mathematical value forms |
| T006 | All version-one protocol facilities in [001 FR-022](../001-released-contract-v2/spec.md#functional-requirements), including the contract part of T017 defined above; the FR-026 build in the research image on the pinned tuple (002 T020); finite constructor/point/map/endpoint forms of T021; T008's mixed-engine C10 evidence. Other named T021 mathematical domains remain after the core gate |

Completing the initial finite clauses is not completing 001 T014 or T021 on their broader domains. The first candidate computation does not wait for the entire protocol test matrix. T006 completes the entire version-one matrix before publication. The commands for the later services of v2.13 through v2.15 must pass at 001 T020. They depend on the first release.

[T007](records/v1.3.md#t007-speak-cas-computation3-and-manage-kept-values-in-both-bindings)
moves the existing strict call models and reference grammar into the
dependency-neutral Python codec. Static helpers and live gateway checks
share one ordered decoder and template traversal. The gateway retains
ownership admission. The tests compare the same ordinary and graph
packets through both paths and check the distinct failure conditions.
[Feature 001](../001-released-contract-v2/tasks.md) T009, T010 and
T605 consume that codec for the later service obligations, including
`noImplementation`. Preserve all independent tests and the one protocol.

The corrected method grammar is incompatible with the published protocol-2 residual-envelope form. T007 implements the migration of the existing Lean/Python endpoints and peer to sole `cas-computation/3` before the native primitive producers; T002 removes the former call forms and checks the binding with a computing leaf. T006 publishes their compatible tuple. The initial candidate already uses that new grammar before cas-dsl T168 freezes it. Keep unchanged facility names `scoped-values/2`, `deferred/2`, `suspend-resume/2`, `export-capture-frames/2`, and retain every existing facility acceptance. No old protocol or private transitional form is supported.

## Files and verification

T021 owns the initial `lake-manifest.json` transition to the actual checked T011 revision before generated ObjectId/public signatures are consumed. T031 owns the later transition to the revision with the extensions, before T005 invokes them, while preserving T001/CAS T168's immutable initial tuple and frozen consumer/native sources for comparison. T006 checks the recorded transitions and the final pin without delaying its predecessors' imports.

The [structured plan](plan.json) retains the individual task budgets from
[the published task list](https://github.com/dzackgarza/lean-cas-dsl-leaf-contracts/blob/0647809ef0e7ff0b9a5d9a3bf5ab9b3625a57cfa/specs/002-core-functorial-transport/tasks.md).
T003 and its 3-hour budget now belong to 003 T021. The 2-hour rational traversal from 003 T004 is T039 in U25 here. The other units retain their identifiers, checks and paths. Spec Kit renders
[tasks.md](tasks.md) from the plan. The headers keep the eight half-hour and two
1.5-hour limits. The plan sums the hours of each milestone and names
the preparation step for U03, U23, U24, U05, U08, U09 and U10. The workflow prepares
T011, T001, T007 and T002 with `just setup` before each first check. The
execution record and the independent verdict are separate. The
[decision on T034 and its returns](https://github.com/dzackgarza/lean-cas-dsl-leaf-contracts/issues/16#issuecomment-8179820079)
remains open.

T023 selects the published revision `bd18721e4bb472eea6586ab3360c2271fe678bdd`.
[The formal owner](https://github.com/dzackgarza/lean-categories/issues/272#issuecomment-8047744046)
moved Mathlib again in [359297cd](https://github.com/dzackgarza/lean-categories/commit/359297cd7f5df200d04e144cb88f07ffa107dee4)
after the first move at 34d4f87f. The selected descendant keeps Lean
`leanprover/lean4:v4.38.0-rc2` and uses Mathlib
`61e98f632101feebd747533ec2eaa116c1c7bd25`. Both locks are already
available. T023 needs no future formal publication. The separate
T021 transition still requires 010 T011.

For every revision change in T021, T031, T032 and T033 follow CT-10. Set the named commit in `lakefile.lean` and match its `lean-toolchain` when it differs. Run `lake update lean_categories` to generate `lake-manifest.json`, then `lake exe cache get` before the build or `just export-api`. Stage the generated lock with the pin. The workflow runs the export, checks freshness and commits the unit. T020 and T023 keep their toolchain changes.

Reuse `CasContract/Interface.lean`, `CasContract/Port.lean`, `CasContract/Registration.lean`, `python/cas_interfaces.py`, `python/cas_session.py`, `tools/export_declared_ports.lean`, `tools/export_api.py`, the existing `peer/` and `tests/contract/`. Generated `api/` files are regenerated from checked declarations, never edited as a semantic registry. Amend their public guides when the binding changes.

Tests exercise real framed peers and the actual generated binding. The core consumer establishes independent mathematical behavior in cas-dsl; no answer fixture or acceptance expectation is copied into the contract or leaf. Record the exact compatible revision tuple for the release. A reviewer who did not write the change reviews implementation and cross-repository coherence under the shared workflow.

All six T005 cases remain mandatory for the milestone. The outgoing
gate that [T031](records/v1.17.md) installs in `justfile` requires the evaluator's complete result for the exact candidate
in addition to ordinary contract tests. An absent result stops the push.

### Caller for the six T005 checks

T031 supplies the registry pin, the export and the private recipe
that prepares the session in a separate integration workspace. The [local chain](tasks.md#unit-u16-t031)
is T031 → T008 → T004 → T030. Then [089 T011 → T004](https://github.com/dzackgarza/lean-cas-dsl-leaves/blob/6a92649fc0b8227099c5b67116c9c5170a96e859/specs/089-core-transport-witnesses/tasks.md#L227-L248)
requires [cas-dsl T221 → T220 → T168](https://github.com/dzackgarza/cas-dsl/blob/618af73de11c818457d2d49fb503768ff6b8e537/specs/001-categorical-research-language/records/v1.16.md#L167-L207).
[T168](https://github.com/dzackgarza/cas-dsl/blob/618af73de11c818457d2d49fb503768ff6b8e537/specs/001-categorical-research-language/records/v1.15.md#L379-L401)
freezes the kernel as `core-baseline-A`. It includes [T163](https://github.com/dzackgarza/cas-dsl/blob/618af73de11c818457d2d49fb503768ff6b8e537/specs/001-categorical-research-language/records/v1.5.md#L315-L339),
which substitutes the checked definition and passes the term to T206.
T005 names both T031 and cas-dsl 001 T168 directly. It can run before
either the language pin of T224 or the qualification of T169.

For [T005](records/v1.17.md#t005-export-the-diagonal-and-the-arrow-category-without-a-new-request)
the integration host runs the planned `just _prepare-extension` step
outside the contract and author workspaces. Resolve the task commit
from the T168 evidence and compare the peeled tag before use. Reject
a mismatch. Start from that clean detached checkout. Apply the
change described below and run `lake build cas-elaborator` in this
separate checkout of cas-dsl `core-baseline-A` with the registry revision of T031 (011 T019). Only the
dependency pin and its lock change in that checkout. This is the [same pin
operation](https://github.com/dzackgarza/cas-dsl/blob/618af73de11c818457d2d49fb503768ff6b8e537/specs/001-categorical-research-language/records/v1.17.md#L24-L46)
that publishes those declarations in the language. Check the changed paths and lock against T031. Record both
input revisions and the executable digest with preparation.

The evaluator runs on a clean detached checkout of the T005 commit.
Its workflow supplies the absolute path of the external language worktree
in `CAS_DSL_CHECKOUT`. The private T031 recipe builds there. In a separate
step the evaluator checks the digest of
`$CAS_DSL_CHECKOUT/.lake/build/bin/cas-elaborator` and prepends its bin
directory to PATH for the mandatory T005 selection. This step does not
inherit any environment change from the preparation process. The
selection runs on the contract candidate, with its own peer and the
locked Python environment, on the integration host. Keep the result
with its input revisions and frame log in the independent task evidence
for the T031 push check. No kernel files
or suite inputs enter the contract workspace. The workflow verifies
the executable digest and input identities again before qualification.
A mismatch or an absent binary fails the selection.
The tests use their own cells and a manifest M for the reference process
`cas-peer serve` of [T010](records/v1.3.md) with the lifetime rules of [003 T021](../003-slice-ports/tasks.md). They inspect its frame log.
The [session interface](https://github.com/dzackgarza/cas-dsl/blob/618af73de11c818457d2d49fb503768ff6b8e537/specs/001-categorical-research-language/records/v1.15.md#L24-L33)
lets the test cancel, close and restart the process in the same session.
The evaluator checks values, messages and lifetime. The kernel alone
interprets the bodies (CT-07). The evaluator explicitly selects the two
files in the T005 record. It verifies one additive case and five session
cases against their six exact names and the candidate inputs. None is
optional. Ordinary `pytest tests/contract` and clean-clone qualification
exercise the public export, the peer and the codecs without this executable.
The case files contain only independent protocol inputs and expectations.
Only the language owner can establish the mathematical corpus results.

### Final baseline qualification dependencies

T008 is the receiving contract conformance task for the actual mixed
Sage/GAP-CAP control. T004 supplies its public author path after 003 T021 and
T030. The input to [T030](records/v1.16.md) is the revision publishing
[`leaves.gap.json` and `leaves.mixed.json`](https://github.com/dzackgarza/lean-cas-dsl-leaves/blob/9777c111998ed7c86c879b2b657c28323a5acc3a/specs/089-core-transport-witnesses/records/v1.16.md#L50-L68).
T030 records that revision in `tests/leaves.pin`. The checkout comparison
in its acceptance verifies the revision supplying both manifests. T004
uses that checkout. The mixed tests use existing
pointing, product and map operations. They precede the extensions in T031
and T005. T032 requires T005, T008, T039 and lean-categories 010 T012.
[T006](records/v1.18.md#t006-publish-the-contract-revision-of-the-core) requires T032. Before the fresh-clone check the integrator verifies the results on the held commits for leaves 089 T005 and CAS T169. Record their exact revisions and initial and extension pins with Q. Reject a missing result, a mismatched pin or a changed input. CAS T182 checks the same results against the published contract Q and leaves 089 T006 before freezing the combination. T006’s third Write item assigns the former T017 data check
to `test_core_contract_candidate_identity`, then runs
`test_core_contract_release_candidate` on Q at the private push check and
`test_core_contract_release_identity` in push CI against that qualified
Q and remote main. The task checkpoint verifies the staged release files
and the local identity controls. Only the native commit creates Q.
The three release cases live in `tests/qualification/test_core_release.py`.
The workflow selects them explicitly at the T006 checkpoints described
in the record. Ordinary contract runs on a successor check the current
API and peer without requiring the earlier pin.

The T006 publisher checks the hosted job and step at convergence and
retains the native and hosted results on [issue 16](https://github.com/dzackgarza/lean-cas-dsl-leaf-contracts/issues/16).
A failed or absent result leaves v1.18a incomplete. Consumers use the
T006 commit itself after that check. Those checks are in the
[release unit](tasks.md#unit-u19-t006). The
[release boundary](../001-released-contract-v2/spec.md#functional-requirements)
of 001 FR-022 distinguishes the version-one contract from the later services
release. Preserve the complete matrix for each advertised revision. The
[001 ledger](../001-released-contract-v2/tasks.md) assigns deferred programs
and suspensions to its T009 and T010 and their release to T020. Making those
version-two units predecessors of T006 would create a cycle through 005 T001,
005 T003, 005 T002, 002 T009 and T033. No version-two result can stand in
for a version-one command or qualify a different Q.
T006 qualifies and publishes the core tuple. [Leaves 089 T030](https://github.com/dzackgarza/lean-cas-dsl-leaves/blob/155a929abee089ae734096f410620450021c798a/specs/089-core-transport-witnesses/records/v1.18.md#t030-pin-the-published-contract-of-the-core)
copies Q into `contract.pin` and audits the Sage, GAP and mixed manifests
before Leaves 089 T006 publishes the backends. CAS then performs its final
qualification and T182 freeze. T009 consumes the fresh independently
chosen post-freeze formal construction and category, exercising unchanged
generation and invocation through that exact published contract.
T183 fixes the independent sources on the held `suite-1.11` commit. Before T033 changes the export the integrator verifies this input and records the commit as specified in [T033](records/v1.18.md#t033-pin-the-mathematics-chosen-after-the-freeze). T033 also requires the published T006 and lean-categories 010 T017. T009 exports those additions
for T184. Only T006 is required for the baseline among these contract tasks. Any required
accommodation invalidates the final baseline and its independent trials.
The independent workflow owns all preparation, focused checks, tests and
review; the public implementer receives only its actual obligations and
opaque feedback under the single shared feedback specification.
