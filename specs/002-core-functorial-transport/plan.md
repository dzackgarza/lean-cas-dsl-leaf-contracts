# Plan: core public-API composition

**Feature:** [specification](spec.md). **Date:** 2026-12-12.

**Receiving planning source:** `ai-review-ci@5aa3003a798a3e0a1f3f3b40e4c50044805dc5c0`,
`specs/000-feedback-loop/tasks.md`. Initial001 T036 still consumes QC T009.
Full001 T035 consumes T010's complete T001–T012 closure; post-core T012 does
not become an initial-core prerequisite.

## Summary

Implement genuine generated primitive publication and the complete generic v3 binding first. After the separate native implementer supplies the finite primitives, verify real constructor/returned-map conformance, frozen extensions and the complete compatible release.

## Technical context and existing design artifacts

The source baseline uses Lean 4.37.0-rc2, Python >=3.12, Pydantic and pytest, as fixed by `lean-toolchain`, `pyproject.toml` and the lockfiles. Keep the compatible toolchain under 001 T022; do not introduce a separate runtime. The target is the existing Linux research container and framed process connection. The contract is a reusable typed library, generated public interface and protocol peer. Session-owned native values use the existing scope/reference lifetime model, not mathematical provenance storage.

The pointed constructor's mathematical point argument is the public global point x:1→X, exactly as published by formal010 T003/T011. Free pointing supplies inr(X,1):1→S(X,1), equivalently inr(X,1)∘star with star:1→1=id_1. The distinct singleton element unitElt occurs only in public application of a map; it is not an arrow composed with an injection. A realization that uses an element internally must consume the formal public global-element equivalence at its declared boundary; it cannot relabel an element as a map or add a private semantic conversion.

The accepted [research](research.md) supplies the source comparison and design. Reuse [001's data model](../001-released-contract-v2/data-model.md) for frames, scoped values, maps and results, and the operative [public API](../../api/README.md), [manifest](../../api/manifest.md) and [wire contract](../../api/wire-examples.md) for their exact interfaces. These are the actual external contracts; this feature does not create a second field inventory, schema or semantic registry. Its additional relation is the checked public-call body → exact primitive reference → typed current arguments → admitted result boundary specified in [the feature](spec.md).

Use [001's quickstart](../001-released-contract-v2/quickstart.md) for the existing real-peer setup and invocation guide. At implementation candidates, `just setup` prepares the Python environment and builds the peer; `just test` runs the real tier-1 contract suite. Preparation is outside focused commit checks. The existing private `just test-commit`, `just test-push` and `just test-ci` recipes remain the owning gates; tasks below assign narrow working-step boundary, returned-map, failure and release-identity cases to those gates. The complete candidate/common-protocol acceptance is an explicit pre-publication milestone outside focused checkpoint hooks. Passing current source-only checks is not evidence that the proposed protocol3 behavior works.

**Performance and scale targets:** preserve the sole feedback specification's existing focused-loop bound and triage; no new performance limit is introduced. **Scope and constraints:** the complete finite witness and all advertised common protocol facilities; public-only composition, exact dependent endpoints and identities, independent acceptance and the sole planned protocol3 boundary. Full downstream mathematical domains remain separately assigned after the core gate.

## Constitution check

The [constitution](../../.specify/memory/constitution.md) governs the design and each implementation acceptance; there is no requested exception.

| Governing requirement | Concrete obligation |
| --- | --- |
| RC1–RC4: mathematical ownership and generated exact interfaces | T001/T002 consume checked formal bodies and genuine primitive publication; no private data or duplicate registry supplies authority. |
| RC5–RC6: selection independent of providers | Preserve the first-binding stop, complete surviving-family comparison and exact declared designation before dispatch. |
| RC7–RC8: distinct failures and one protocol | T007 implements the complete generic binding; T002/T003 establish its real constructor/map and lifetime conformance. Protocol3 preserves exact framing, actual endpoints and unchanged failure strata; old residual execution forms have no fallback. |
| RC9–RC11: public authoring, joint release and extensions | T004/T005 prove public-only authorship and frozen extension; T006 publishes the fully tested compatible tuple. |
| RC12–RC16: real-process tests, contribution rules and Linux scope | Reuse the actual peer, native processes, focused/milestone gates and existing research container. |
| RC17–RC19: diagnostic and timing ownership | The sole feedback specification governs 001 T036's actual local QC T009 adoption before first preparation/check and its durable history; 001 T035 retains full-profile followthrough without blocking this release. |

The source inspection and accepted design discharge the planning choices. The task acceptance below is still required to establish the implemented behavior; a checked plan is not execution or mathematical proof.

## Implementation owners and dependency order

The [shared core dependency graph at CAS 3330c8ff](https://github.com/dzackgarza/cas-dsl/blob/3330c8ff58dbdf2e736c4fc6a6d47bdd254c6ba2/specs/001-categorical-research-language/core-dependencies.dot) is this candidate's cross-repository ordering source. T001 supplies the initial signatures; T001 and CAS T161 both precede the separate complete binding T007. T008 establishes the actual mixed-engine Sage/CAP boundary before T006 publication. CAS T169 precedes the T006/001 T019 candidate-validation and contract-publication unit; that publication precedes leaves089 T006, then full CAS T172 on released pins. The local rows below preserve the same actual prerequisites.

The cas-dsl coordinator commissions a **separate contract implementer in this repository** for the exact tasks below. That implementer does not author the formal mathematics or the native leaf implementations. Missing definitions go to the named lean-categories tasks; missing native computations go to the named leaves tasks. A cross-repository task is finished only after the receiving task's implementation is committed, its relevant checks pass and the consumer uses that revision.

| Milestone | Local tasks | Exact prerequisite and consumer |
| --- | --- | --- |
| Local selected-core recorder adoption | 001 T036 | Published AI T001/QC T009; complete actual local caller integration before T001/T007 or001 T001/T002 preparation |
| Typed constructor signatures | T001 | Completed001 T036; pin the actual compatible formal010 T011 dependency before import/export; lean-categories T001–T008/T011; consumed by cas-dsl T161 and local T007 |
| Complete generic v3 binding | T007 | Completed001 T036, T001 and cas-dsl T161's fixed independent source; supplies the usable public binding to leaves089 T001–T003 |
| Real constructor conformance | T002 | T001/T007 and completed leaves089 T001–T003; consumed by T003 and cas-dsl T162 |
| Real returned-map conformance | T003 | T002 and completed leaves089 T001–T003; consumed by cas-dsl T162/T164–T166 |
| Public-only second representation | T004 | Usable local T003; leaves 089 T004; the unchanged-baseline trial consumes cas-dsl T168's freeze and is consumed by cas-dsl T169 |
| Extension and resource controls | T005 | Local T003–T004; cas-dsl T168 freeze; pin the compatible formal010 T012 extension while retaining the exact initial T011 baseline; cas-dsl T169–T170 |
| Mixed-engine typed conformance | T008 | Local T001–T005/T007 candidate binding and both actual native producer interfaces (Sage initial and independent GAP/CAP); fixed C10 mixed-engine map continuation; required before T006 publication and cas-dsl T182 final baseline freeze |
| Candidate validation and single contract publication | T006, executing001 T019 | Local T001–T005/T007/T008; formal010 T012; leaves089 T005; completed CAS T162–T168/T169 candidate paths. Then publish the contract, followed by leaves089 T006 and full CAS T172 on released pins |

T007 completes its precise generic protocol/binding obligation using the real process peers, whose scenario/opaque-payload checks do not establish a native mathematical computation. The native implementer then completes leaves089 T001–T003 against that usable binding. Only then do T002/T003 close the real constructor and returned-map acceptance on those actual native primitives; cas-dsl T162 consumes those completed tasks and the same native revision. T008 then establishes the actual mixed-engine Sage/GAP-CAP public transfer boundary on the fixed C10 continuation and consumes leaves089 T004's independent CAP binding. Initial signatures and real native conformance use checked public declarations and ordinary primitive calls. They do not require the not-yet-implemented common evaluator to execute a composite body; that full checked-body acceptance is T005 after the public baseline. No acceptance is waived by this ordering. T019 is the preserved aggregate release obligation executed by T006 in the same complete unit; neither is an earlier-completed prerequisite of the other. `test_core_contract_candidate_identity` is the narrow working-step check of the actual candidate pin/interface and existing component qualifications; it does not execute their acceptance. Outside focused hooks, the pre-publication milestone `tests/contract/test_core_transport.py::test_core_contract_release_candidate` validates the actual candidate constructor/map/representation/extension/mixed-engine paths, all common001 T003–T018/T022 facilities and the exact finite forms. The complete001 T018 SC-003 quickstart must pass without a cas-dsl checkout in a fresh clean checkout of the final whole candidate commit Q. Any later tracked change requires that full qualification on the new final candidate before publication. Publish Q itself once; `test_core_contract_release_identity` requires the remote release's exact immutable whole commit identity to equal that qualified Q. Checking only interface/binding/lock hashes is insufficient, and no later CAS/native publication is needed for this local boundary. T004's working selector is `test_cap_copair_swap_retained_map`: one admitted CAP copairing request [inl∘f,inr] on the already prepared public maps, followed by application of that returned map at inl(a), requiring inl(b) in the exact codomain. S.map remains a checked derived family evaluated by the common evaluator; the focused check adds no native sum-map port. The full `test_public_only_second_author` matrix remains its separate mandatory milestone. Leaves089 T006 next pins that contract and publishes the native witness; CAS T172 then runs every independent C01–C14 check on both released pins. The full end-to-end acceptance stays mandatory at those subsequent owners. T020 and the broader T021 forms remain after T172. An independent author may prepare an extension in isolation before the freeze. Its declarations and implementation stay outside the initial public pin and baseline consumer. T168 gates the unchanged-baseline trial, not the chronology of isolated authoring. The trial retains the original kernel and leaf sources.

## Existing implementation work reused

| Existing owner task | Continuing responsibility | Relationship to this feature |
| --- | --- | --- |
| 001 T036 | Complete selected-core recorder adoption at actual first-use callers | Precedes all initial local preparation/checks; full T003/T035 is not required early |
| 001 T001–T002, T022 | Preserve valid implementation and compatible toolchain | Foundation for all local tasks; no reset of dirty work |
| 001 T003–T013 | Real peers, frames, references, exports, errors, suspension and documentation | Supply common invocation/lifetime behavior used by T002–T005; preserve full advertised acceptance |
| 001 T014–T016 | Generated exact ports, reusable binding and public-only guidance | Implement T001–T004 extensions here in those owners; no second exporter or SDK |
| 001 T018 | Public-only authorship | T004 completes the actual candidate author path |
| 001 T019 | Preserved aggregate first-release obligation | Executed by T006 in one complete candidate-validation/publication unit, with neither completion required earlier |
| 001 T021 | All originally specified value forms | Add the finite witness's required forms first; all remaining forms stay open behind cas-dsl T172 and their actual mathematical prerequisites |
| 001 T017 | Generated actual public language interface/help | Complete after cas-dsl T168 exposes the surface and before local T006; never a prerequisite for the initial candidate call |
| 001 T020 | Later compatible releases | Broad domain expansion remains behind T172 |

## Exact finite clauses before first execution

The tasks here are child obligations of the named existing implementation owners, not a second copy of their status. They supply missing code at those owners and leave the larger original task open until its full acceptance holds.

| Core child | Clauses used before the first real call |
| --- | --- |
| T001 | 001 T005: exact finite category/domain/operation/input admission; T014: checked finite extent/count, finite Core(Sets)/Cardinals, FinSet, singleton/coproduct, pointed and product signatures only |
| T007 | Implements the complete initial generic binding for 001 T004 negotiation/framing, T015 dependent arguments/endpoints, T006 input/result/scope references, T007 callable results/export/discard and T008 atomic failure. Protocol checks precede native conformance. |
| T002 | After the real leaf primitives, establishes constructor/admission conformance for those T004/T015 clauses through the actual native implementation. |
| T003 | After the real leaf primitives, establishes callable/reference/result/failure conformance for those T006–T008 clauses with returned maps. |
| T004 | 001 T016/T018: complete public documentation and public-only finite author path |
| T005 | Extension regeneration and the same invocation/lifetime clauses, without additional mathematical value forms |
| T006 | All advertised protocol facilities in 001 T003–T018, including T017 after cas-dsl T168; compatible image T022; finite constructor/point/map/endpoint forms of T021; T008's mixed-engine C10 evidence. Other named T021 mathematical domains remain after the core gate |

Completing the initial finite clauses is not completing 001 T014 or T021 on their broader domains. The first candidate computation does not wait for the entire protocol test matrix. T006 completes that existing advertised matrix before publication; no smaller protocol dialect or omitted facility is introduced.

The corrected method grammar is incompatible with the published protocol-2 residual-envelope form. T007 implements the migration of the existing Lean/Python endpoints and peer to sole `cas-computation/3` before the native primitive producers; T002 then establishes its full real-native conformance and repairs any boundary defects. T006 publishes their compatible tuple. The initial candidate already uses that new grammar before cas-dsl T168 freezes it. Keep unchanged facility names `scoped-values/2`, `deferred/2`, `suspend-resume/2`, `export-capture-frames/2`, and retain every existing facility acceptance. No old protocol or private transitional form is supported.

## Files and verification

T001 owns the initial `lake-manifest.json` transition to the actual checked T011 revision before generated ObjectId/public signatures are consumed. T005 owns the later compatible T012 lock transition before extension imports/invocation, while preserving T001/CAS T168's immutable initial tuple and frozen consumer/native sources for comparison. Each unit permits the corresponding `lakefile.lean` and `lean-toolchain` changes only if its same compatible tuple requires them; T006 validates both recorded transitions and the final pin without delaying its predecessors' imports.

Reuse `CasContract/Interface.lean`, `CasContract/Port.lean`, `CasContract/Registration.lean`, `python/cas_interfaces.py`, `python/cas_session.py`, `tools/export_declared_ports.lean`, `tools/export_api.py`, the existing `peer/` and `tests/contract/`. Generated `api/` files are regenerated from checked declarations, never edited as a semantic registry. Amend their public guides when the binding changes.

Tests exercise real framed peers and the actual generated binding. The core consumer establishes independent mathematical behavior in cas-dsl; no answer fixture or acceptance expectation is copied into the contract or leaf. Record the exact compatible revision tuple for the release. An independent ChatGPT.com one-shot on rack reviews implementation and cross-repository coherence through chat-on-steroids under the shared workflow.

Initial execution requires completed001 T036, not merely possession of the
external QC release. That unit qualifies its real local integration using
the fixed existing peer fixtures, with its own preparation observed by the
released outer interface; it does not depend on future001 T001/T002 code.
T003 reuses the integration while completing the full v3 harness. Later
T035 follows the complete all-profile AI/QC release, including post-core
Cargo, and does not block this core release. All working-step checks select
the exact owner case on the prepared tuple; full common-protocol, independent
author, extension and released-pin acceptance remain their named milestones.

The T036 publication milestone qualifies focused, staged, outgoing and
current-core CI execution at two distinct source/input revisions, with full
constituent context and a fresh-checkout history comparison before first use.
T005's working check is only `test_free_pointing_nonidentity_action`; its full
extension/component/alias/legacy-form/deferred-service/freeze matrix remains
mandatory at the separate complete milestone. These distinctions preserve
all accepted requirements while keeping the focused feedback route narrow.

### Final baseline qualification dependencies

T008 is the receiving contract conformance task for the actual mixed
Sage/GAP-CAP control. It consumes the complete T001–T005/T007 candidate
and the two actual native interfaces; its independently evaluated evidence
is required by T006 publication. The consumer then performs its final
qualification and T182 freeze. T009 consumes the fresh independently
chosen post-freeze formal construction and category, exercising unchanged
generation and invocation through that exact published contract.
T009 feeds the independent consumer T183/T184; neither T009 nor the
independent choices are a prerequisite of T006/T182. Any required
accommodation invalidates the final baseline and its independent trials.
The independent workflow owns all preparation, focused checks, tests and
review; the public implementer receives only its actual obligations and
opaque feedback under the single shared feedback specification.
