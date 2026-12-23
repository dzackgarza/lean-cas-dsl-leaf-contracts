# Tasks for [core public-API composition](https://github.com/dzackgarza/lean-cas-dsl-leaf-contracts/issues/16)

This file is an [itree v1 task document](https://github.com/dzackgarza/itree/blob/e32c566/src/itree/tasks.py). The `prerequisites` of each record are the tasks of this repository that precede it: the tasks that its description names as inputs or as earlier work, and the tasks that precede it through a task of another repository in the [checked core dependency graph](https://github.com/dzackgarza/cas-dsl/blob/a733e94c91436a0536306de3338f32952aab20d6/specs/001-categorical-research-language/core-dependencies.dot). Prerequisites at other repositories stay in the description and in that graph. Run `speckit-flow assign dzackgarza/lean-cas-dsl-leaf-contracts` in this checkout: it gives the first ready unit and its start command.

**Implementation owner:** a separately commissioned implementer in
lean-cas-dsl-leaf-contracts. These unchecked tasks require code, real boundary
checks and committed integration; writing this plan does not complete them.
Use the existing implementation owners in [plan.md](plan.md).

Before any unit's first local preparation/import/export/build/check, complete
[001 T036](../001-released-contract-v2/tasks.md) using the actual published
AI000 T001/QC000 T009 selected-core tuple under the sole
[feedback specification](../000-feedback-loop/spec.md). T036 integrates the
recorder at the actual local callers and qualifies it on the already existing
baseline fixtures. Its own preparation uses the released outer interface
from its start. The external producer has no dependency on future contract
code. Full001 T003/T035 acceptance is not this entry prerequisite. No first
observation is deferred; all-profile followthrough remains at its later owner.

<!-- itree-task-document:v1:start -->
### Unit 1: T001

Paths: lake-manifest.json, lakefile.lean, lean-toolchain, CasContract/Interface.lean, CasContract/Registration.lean, CasContract/InterfaceTests.lean, CasContract/RegistrationTests.lean, tools/export_declared_ports.lean, tools/export_api.py, :(glob)api/*.json, :(glob)tests/contract/**, :(glob)records/timing/**, tests/contract/test_core_transport.py

**Exact semantic case to implement:** `tests/contract/test_core_transport.py::test_exact_object_reference_publication`.

Generate and admit the exact ObjectId primitive family for Pointed.mk and the parameterized S/P constructors with dependent input/result types. Check that wrong owner, interface version, operation/input pairing and dependent endpoint reject. Preserve the distinct exact meth.cardinality and fun.sets.cardinality references despite their shared Lean declaration head; no reverse-name lookup or extra registry may determine their addresses.

At the actual initial T011 dependency pin, assert the generated exact references and ordered dependent signatures for: finite extent/count (the extent's points belong to its actual public carrier and the count has the finite-cardinal result type); selected finite isomorphism (forward f:X→Y, inverse g:Y→X, both inverse-equation admission obligations, with neither endpoint replaceable by an unrelated equicardinal object); finite-cardinal construction and the isomorphism-cardinality action (the latter's source and target are the public counts of X and Y); and generic Arrow object-domain/codomain and square-component access (a square from a:A→B to a′:A′→B′ has left A→A′ and right B→B′ with the declared commuting-square admission). Check every actual generated reference against its authoritative tagged T011 publication, not a reverse declaration-name lookup. Reject an attempted isomorphism lacking either declared inverse-equation obligation, exchanged square endpoints, an unbound carrier and a cardinality action given an arbitrary non-isomorphism at typed admission. These are publication/admission checks in the existing Lean/export test owners; native numerical equations follow T002/T003 and are not asserted from inert peer replies.

**Focused working-step check:** `uv run --frozen --no-sync pytest -q tests/contract/test_core_transport.py::test_exact_object_reference_publication`, selected by the existing `just test-commit` gate on the already prepared tuple. Complete owner acceptance below remains mandatory at its milestone; no setup/build or full matrix enters this focused command.
**Milestone push check:** `just test-push`; T006 additionally runs its exact candidate and contract-publication checks below.

**First-use prerequisite:** completed [001 T036](../001-released-contract-v2/tasks.md), including its real local recorder integration and published selected-core history route, before this unit's first preparation/import/export/build/check. The external QC release alone is insufficient; full001 T003/T035 is not an entry prerequisite.

- [ ] T001 id = "T001"
    order = 0
    prerequisites = ["dzackgarza/lean-cas-dsl-leaf-contracts#1:T036"]
    requirements = []
    evidence = {"pending":"Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "[US1] Generate the finite-source, finite extent/count, selected finite isomorphism (both inverse conditions), finite-cardinal constructor and isomorphism-cardinality action signatures, together with singleton/coproduct, pointed constructor, underlying-object/map and parameterized product primitive signatures from lean-categories 010 T001–T008 and T011. Extend the checked publication and admission relation together in `CasContract/Interface.lean` and `tools/export_declared_ports.lean`. Consume formal T001's new `.object ObjectId` reference through its existing `ObjectEntry` owner and checked T011 export. Generate actual primitive addresses and dependent argument/result layouts for `Pointed.mk`, S(X,Y) and P(X,Y) there. Do not relabel object families as `OperationEntry` morphism families or `ConstructionEntry` functor families to fit an old exporter. The admission relation must recognize these same generated object-constructor signatures, not a parallel signature table. In particular Pointed.mk takes X:FinSet and the public global point x:1→X; its selected-point accessor returns that same typed arrow. Free pointing supplies inr(X,1), equivalently inr(X,1)∘star for star=id_1. The distinct singleton element unitElt is used only by public application. Any element-taking realization consumes the formally published global-element equivalence h↦app(h,unitElt), with its public inverse and both inverse laws; no private conversion changes the argument type. **Acceptance:** every public constructor argument has its actual dependent type and a public producer; wrong owner/version/operation-input pairs reject; no independent handwritten transport registry is introduced. **After:** the checked formal 010 T001–T008/T011 declarations and the compatible existing contract source (001 T001–T002 preserve/reconcile that source). This unit owns the initial `lake-manifest.json` transition to the exact published T011 dependency revision before importing the new ObjectId/public families or regenerating interfaces. Change `lakefile.lean` or `lean-toolchain` only when that same compatible checked tuple requires it. Record the actual initial dependency and generated-interface revisions for CAS T168's frozen baseline; later T006 is not the owner of this prerequisite transition. **Consumer:** cas-dsl T161–T163; leaves 089 T001–T003. The sum interface names S(X,Y), inl/inr(X,Y), copair(X,Y,Z,a,b) and the derived S.map at exact endpoints; the product interface names P(X,Y), fst/snd(X,Y), pair(Z,X,Y,a,b) and P.map. Obtain a map's source/target by public API before applying these parameterized constructions. Neither F(X) nor an arbitrary pointed carrier is treated as a saved sum/product cone. Include the fixed K↓FinSet public object-arrow, morphism and projection signatures of formal T007/T008 for cas-dsl C14. Its q and commuting map are actual mathematical arrows, not a saved constructor packet. The separating control uses K=S(1,1), its public points i0/i1, X=S(K,1), q=inl(K,1), z=inr(K,1), and e=[q,q∘i0] through the same singleton, sum and copairing APIs. It introduces no fixture-only address or hidden enumeration primitive. Initial closure also includes the already generic parameterized arrow category's domain and square-component accessors, or checked bodies grounded in initial primitives. The later FinPointed source instance is absent from the initial public pin; T010 must not introduce a hidden new native accessor after the baseline freezes. Consume the checked upstream `CheckedComputationDerivation` closure through the common kernel, with its ordered public prerequisites and complete object/map family types. Generate native ports only for genuine primitives; a named declaration alone does not supply an executable dependent call body. The common consumer derives closure from ordered prerequisite slots and registered public call heads after transparent helper expansion, rejecting remaining private/unregistered computational leaves before invocation. Preserve law-bearing functor/cone types and selected objects/maps; the prerequisite prefix is not assumed to enumerate every computational call. Preserve formal T001/T011's exact tagged `ComputationRef` identity through checked export and admission. A method and its attached functor may share one Lean declaration head; never collapse their distinct reference IDs or infer an address by reversing that head. Use the exact typed slot/publication identity or an upstream identity/comparison fixed by the existing typed publication, never a sole current Name match. Adding an alias cannot reinterpret an addressed call. An unresolved alias is rejected by the common consumer before invocation, without a second table. This task publishes the exact checked signatures and primitive reference layouts. The common evaluator's actual body-closure execution is tested at T005 after that evaluator exists, not as a prerequisite of its own inputs."
    acceptance = "The complete requirement in the description."

### Unit 2: T007

Paths: CasContract/Port.lean, CasContract/Failure.lean, CasContract/Interface.lean, CasContract/Registration.lean, python/cas_port.py, python/cas_session.py, python/cas_interfaces.py, peer/Driver.lean, peer/protocol_peer.py, tools/export_declared_ports.lean, tools/export_api.py, :(glob)api/**, :(glob)tests/contract/**, :(glob)tests/scenarios/**, :(glob)records/timing/**, tests/contract/test_core_transport.py

**Exact semantic case to implement:** `tests/contract/test_core_transport.py::test_v3_generic_binding_contract`.

Run the existing real peer processes over the generated exact v3 invocation, returned-callable/reference, result, discard and failure forms. Assert preservation of declared frame fields and scoped ownership, reject v1/v2 and canonical removed forms before dispatch, and check atomic failure, cancellation via discard/abandonment, stale-resource rejection and worker-loss retirement with a later fresh request (feature 001 FR-030). The peers may carry opaque payloads for these protocol assertions. This exact check establishes the generic binding; it does not assert a finite constructor, function value or mathematical equation from an echoed/scenario-fed reply.

**Focused working-step check:** `uv run --frozen --no-sync pytest -q tests/contract/test_core_transport.py::test_v3_generic_binding_contract`, selected by the existing `just test-commit` gate on the already prepared tuple. Complete owner acceptance below remains mandatory at its milestone; no setup/build or full matrix enters this focused command.
**Milestone push check:** `just test-push`; T006 additionally runs its exact candidate and contract-publication checks below.

**First-use prerequisite:** completed [001 T036](../001-released-contract-v2/tasks.md), including its real local recorder integration and published selected-core history route, before this unit's first preparation/import/export/build/check. The external QC release alone is insufficient; full001 T003/T035 is not an entry prerequisite.

- [ ] T007 id = "T007"
    order = 1
    prerequisites = ["T001","dzackgarza/lean-cas-dsl-leaf-contracts#1:T036"]
    requirements = ["FR-030"]
    evidence = {"pending":"Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "[US1] Implement the complete generic sole-v3 binding needed by the initial finite witness, using T001's genuine generated primitive signatures. Own the Lean/Python codec, negotiation, ordinary invocation, scoped reference, callable, result/export/discard and atomic-failure implementation specified in T002/T003 below, including the exact old-form removals, generated wire directions, cancellation/discard and worker-loss retirement of feature 001 FR-030. Preserve genuine public higher-order parameters and current deferred services at their actual signatures; no residual derivation program crosses the wire. **After:** T001 and cas-dsl T161's fixed independent source revision. The binding implementer receives no protected source contents or answers. **Acceptance:** the existing actual peer processes round-trip each required generated argument/result/reference form, reject incompatible versions and canonical obsolete requests, preserve declared frame/scope/failure behavior, publish managed state atomically on success/failure/cancellation and retire owned resources on close or worker loss without replay. Tests may use the peers' inert payloads to establish these protocol properties, but must make no native mathematical conformance claim from an echo or scenario-fed response. This task supplies a complete usable public binding; real constructor and returned-map correctness remain the full distinct T002/T003 obligations. **Consumer:** leaves089 T001–T003, then local T002/T003 and cas-dsl T162."
    acceptance = "The complete requirement in the description."

### Unit 3: T002

Paths: CasContract/Port.lean, CasContract/Interface.lean, CasContract/Registration.lean, python/cas_port.py, python/cas_session.py, python/cas_interfaces.py, peer/Driver.lean, peer/protocol_peer.py, tools/export_declared_ports.lean, tools/export_api.py, :(glob)api/**, :(glob)tests/contract/**, :(glob)tests/scenarios/**, :(glob)records/timing/**, tests/contract/test_core_transport.py

**Exact semantic case to implement:** `tests/contract/test_core_transport.py::test_real_v3_constructor_admission`.

Use the real initial native leaf to pass the public S(X,1) object and global point inr(X,1):1→S(X,1) to the generated Pointed.mk signature in a framed v3 request. Read its public result fields, reject the point with a wrong source or target and reject v1/v2 before computation. Canonical old raw-receiver, residual method/action/component/lift requests must reject before native dispatch even when their old fields and identities are otherwise valid.

**Focused working-step check:** `uv run --frozen --no-sync pytest -q tests/contract/test_core_transport.py::test_real_v3_constructor_admission`, selected by the existing `just test-commit` gate on the already prepared tuple. Complete owner acceptance below remains mandatory at its milestone; no setup/build or full matrix enters this focused command.
**Milestone push check:** `just test-push`; T006 additionally runs its exact candidate and contract-publication checks below.

- [ ] T002 id = "T002"
    order = 2
    prerequisites = ["T001","T007"]
    requirements = ["FR-017"]
    evidence = {"pending":"Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "[US1] Establish real native conformance of generated calls consuming only the actual declared public arguments. Reconcile 001 FR-017 and T015's method-call path in `python/cas_interfaces.py`, `python/cas_port.py`, `CasContract/Port.lean` and public examples: remove `ConstructionInvocation.decodeMethod`, `method_invocation` and the corresponding source-composite residual-route execution path; replace the method envelope with ordinary primitive `op`/`input`/`args` invocation at its generated dependent signature. Remove the recursive derived-action native surface as well: `ConstructionInvocation.decodeAction` and the native-dispatch uses of `checkActionIdentity`, `actionAddress`, `actionIdentity` and `descriptorActionIdentity` in `CasContract/Port.lean`; Python `action_address`, `action_identity`, `_action_identity`, `_descriptor_action_identity`, `action_invocation` and `action_map_invocation` must not construct or admit a residual transport call. Reconcile constructor-path `ConstructedCellComponent` encode/decode, `component_address(..., constructors)` and `constructed_cell_component` on the same basis: retain inert formal identities if used by their actual owner, but remove automatic recursive native address/admission and path execution. Preserve genuine independently declared primitive components and public category/functor parameters at their actual types. Regenerate `tools/export_declared_ports.lean`'s `cellConstructors` directions while preserving the mathematical comparison/action signatures. The audited exporter has no `edgeActions` producer; remove the documentation's promised automatic inventory rather than inventing an implementation to delete. Derived actions and components execute through checked upstream bodies into genuine primitive calls; new exact component families must be published at their mathematical owner, not inferred from a constructor path. Reconcile every operation/input inventory and whole-callable example, including cartesian actions, direct constructions and cells: descriptive formal metadata does not automatically admit a primitive port. Resolve structured projections and comparisons in the common consumer, then pass actual public maps/images to native calls. A cone's apex or leg comes from its public field API even when the object was constructed independently; the projected value does not carry creation history or unrelated leg owners. Preserve admitted ordinary symbolic mathematical values, genuine public higher-order arguments, leaf-to-kernel deferred requests and suspension. Current service references resolve at their actual dependent types before a native primitive consumes an argument; no unresolved plan supplies an image or a missing public source argument. Remove any placeholder object-constructor address: the Lean/Python generated binding must invoke the genuine `ObjectId` primitive addresses and layouts published by T001, with their dependent carrier/point/endpoint inputs. No checked derivation program crosses this wire. Remove the raw-receiver allowance instead of retaining an optional fallback. Migrate the existing Lean/Python negotiation owners, including `python/cas_session.py`, `peer/Driver.lean` and `peer/protocol_peer.py`, to sole `cas-computation/3`, using integer `3` in each existing protocol field and the new ready/hello/ack string. Reject v1/v2 before computation as `unavailable`/`incompatible_protocol`; preserve unchanged facility grammars and names. Remove the metadata-absent lift recipe fallback that reconstructs `functorAction(action, object)` and the omitted-parameter compatibility branches in `LiftImages.decode`, `LiftInput.decode`, `lift_images` and `lift_input`, including completed `LiftFactorInput` / `lift_factor_input` contexts whose actual source/comparison image fields are required alongside the seven ordered arguments. Reconcile `Backend.ConstructionField`/`construction_field` with a projection of an actual admitted construction object through its public API; an independently constructed cone must work without its creation arguments or construction history. Keep the complete actual arrow and its image endpoints where their declared type requires them. Repeated parameterized sum/product calls preserve the checked selected endpoints using the formal public comparisons; no handle identity or remembered injection supplies them. **Acceptance:** a real framed constructor call accepts public API outputs with correct dependencies; it rejects mismatched endpoints and needs no original constructor recipe or parent payload; actual mixed-v2/v3 negotiation rejects, and no residual-method or raw-receiver request is admitted. **After:** T001, the complete generic binding T007, and completed leaves089 T001–T003 at the tested candidate revision. T007 owns the generic implementation changes described above; this task must exercise and, where necessary, repair that implementation against the real native primitives. This child supplies the exact 001 T004 negotiation/request, T005 finite-port admission and T015 generated-call clauses listed in the plan; it does not wait for all unrelated category interfaces. **Consumer:** cas-dsl T162, T165. Invoke the exact generated primitive reference selected by the checked body; do not choose between method/functor aliases by declaration name, equal signature, registration priority or which native implementation is installed. Check that formal010 T008/T011's initial exact-slot reference retains its selected primitive address at this boundary. The common evaluator's actual unaddressed shared-head rejection is the later T005 integration control, after that evaluator exists; it is not a prerequisite to this binding. Direct constructor conformance here assembles inputs through ordinary public primitive calls. T005 retains the full checked composite-action and component execution acceptance after the public baseline. The actual source pair is `.method ⟨\"meth.cardinality\"⟩` and `.functor FunctorId.setsCardinality` (`fun.sets.cardinality`), whose common Lean head is `CasCatalogue.Foundation.Cardinality.setsCardinality`. Preserve the explicitly addressed whole lawful Functor slot; the same unaddressed constant cannot select a reference by name or type."
    acceptance = "The complete requirement in the description."

### Unit 4: T003

Paths: CasContract/Port.lean, CasContract/Failure.lean, python/cas_port.py, python/cas_session.py, :(glob)tests/contract/**, :(glob)tests/leaves/**, :(glob)tests/scenarios/**, :(glob)records/timing/**, tests/contract/test_core_transport.py

**Exact semantic case to implement:** `tests/contract/test_core_transport.py::test_returned_maps_and_scope_atomicity`.

With the real initial leaf, obtain sum injections and a copairing, then invoke them in a separate request and check both copair equations at their actual endpoints; do the dual product check. Distinct selected points remain distinct. A foreign or expired scoped reference must fail before native access; a failed request exports no partial handle/result and a later fresh valid request still succeeds.

**Focused working-step check:** `uv run --frozen --no-sync pytest -q tests/contract/test_core_transport.py::test_returned_maps_and_scope_atomicity`, selected by the existing `just test-commit` gate on the already prepared tuple. Complete owner acceptance below remains mandatory at its milestone; no setup/build or full matrix enters this focused command.
**Milestone push check:** `just test-push`; T006 additionally runs its exact candidate and contract-publication checks below.

- [ ] T003 id = "T003"
    order = 3
    prerequisites = ["T002","T007"]
    requirements = ["FR-030"]
    evidence = {"pending":"Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "[US1] Establish real returned-map, lifetime and atomic managed-state conformance of the reusable access, callable invocation and result/lifetime handling implemented by T007 for the finite witness. Return and later invoke actual injections, projections, copairings, pairings and underlying maps at their selected endpoints. **Acceptance:** real peers use a returned map in a later request; independent selected points on one carrier remain distinct; invalid foreign or expired scopes reject; failure, cancellation via `$cas.discard`/kernel abandonment and worker loss by closing/reaping the leaf publish no incomplete result, export or binding; earlier valid managed state survives; references owned by the closed connection become unavailable without native access or replay; reconnecting starts a fresh generation and never revives them; no external-engine side-effect rollback is claimed (feature 001 FR-030). No handle lookup infers a category or missing operation. **After:** T002, T007 and completed leaves089 T001–T003 at the same tested native revision. This child supplies the 001 T006 scope/reference, T007 result/export/discard and T008 failure clauses listed in the plan, plus FR-030's cancellation, stale-resource and worker-loss boundary; suspension is not required before the first ordinary call. **Consumer:** leaves 089 T004, cas-dsl T162/T164–T166 and T170."
    acceptance = "The complete requirement in the description."

### Unit 5: T004

Paths: :(glob)api/**, python/cas_interfaces.py, :(glob)tests/leaves/**, :(glob)tests/scenarios/**, :(glob)records/timing/**, tests/contract/test_core_transport.py

**Complete milestone case:** `tests/contract/test_core_transport.py::test_public_only_second_author`.

**Exact focused case to implement:** `tests/contract/test_core_transport.py::test_cap_copair_swap_retained_map`. Preparation supplies the actual public finite object X={a,b}, its swap f:X→X, the singleton 1, the coproduct S(X,1), its injections inl:X→S(X,1) and inr:1→S(X,1), and the already composed map inl∘f:X→S(X,1) through the released API. On the prepared independent CAP binding, make one admitted primitive copairing request [inl∘f,inr]:S(X,1)→S(X,1). Apply that returned native map at the already supplied public point inl(a), and require inl(b) at the exact published codomain. This is the public copairing primitive; S.map remains a checked derived family and is never registered or forwarded as an extra CAP port. Preserve the returned map and its actual owner throughout the continuation. Fixture construction and the complete author/inverse/leg/point matrix remain separate milestone work. The fixed result follows from copairing's defining equation [g,h]∘inl=g and f(a)=b; it is independently stated from the public laws, not copied from protected CAS answers.

Give a separate author only the accepted declarations, generated binding and public guide. The resulting independent CAP binding must pass the same actual Pointed.mk and returned sum/product-map calls without source/target adapters. Check both inverse equations and every required map/leg/point comparison using public selected maps, at the frozen consumer revision.

**Focused working-step check:** `uv run --frozen --no-sync pytest -q tests/contract/test_core_transport.py::test_cap_copair_swap_retained_map`, selected by the existing `just test-commit` gate on the already prepared tuple. Complete owner acceptance below remains mandatory at its milestone; no setup/build or full matrix enters this focused command.
**Complete milestone command:** `uv run --frozen pytest -q tests/contract/test_core_transport.py::test_public_only_second_author` retains the entire independent author/substitution/inverse/map/leg/point acceptance.
**Milestone push check:** `just test-push`; T006 additionally runs its exact candidate and contract-publication checks below.

- [ ] T004 id = "T004"
    order = 4
    prerequisites = ["T003","dzackgarza/lean-cas-dsl-leaf-contracts#1:T016","dzackgarza/lean-cas-dsl-leaf-contracts#1:T018"]
    requirements = []
    evidence = {"pending":"Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "[US2] Complete the public-only author path for native-produced finite objects and a second representation. Extend `api/README.md`, the existing generated interface and SDK examples without kernel source or acceptance values. **Acceptance:** a separate leaf implementer completes leaves 089 T001–T004 using those public inputs; the same constructor signatures accept API outputs from both representations without a representation-specific source/target adapter or remembered initialization fields. Supply the public typed encodings/layouts and actual public comparison maps with both inverse equations for the declared sum/pointed/forgetful interfaces so output from either representation can be consumed through the existing public boundary; T008 exercises the full mixed-engine C10 continuation, and this task adds no provider-specific transport algorithm or extra native port. **After:** T003, completed leaves089 T004's independent native binding at its tested candidate, cas-dsl T168's frozen baseline and 001 T016/T018's common author path. **Consumer:** cas-dsl T169. The earlier baseline consumes T001–T003/T007; it does not wait for this frozen-core extension trial. Isolated author preparation may occur earlier; its implementation must stay outside the initial public pin and baseline until the unchanged-source trial."
    acceptance = "The complete requirement in the description."

### Unit 6: T005

Paths: lake-manifest.json, lakefile.lean, lean-toolchain, CasContract/Interface.lean, tools/export_declared_ports.lean, tools/export_api.py, :(glob)api/*.json, :(glob)tests/contract/**, :(glob)tests/scenarios/**, :(glob)records/timing/**, tests/contract/test_core_transport.py

**Exact focused case to implement:** `tests/contract/test_core_transport.py::test_free_pointing_nonidentity_action`.

On the prepared checked tuple, construct X={a,b}, Y={c,d} and the public
nonidentity map f:X→Y with f(a)=d=f(b). Invoke its checked free-pointing
map F(f):F(X)→F(Y). At the three public injection points require
F(f)(inl(a))=inl(d)=F(f)(inl(b)) and F(f)(inr(*))=inr(*), with the exact
selected endpoints. This one derived-action control is the working check;
it does not rebuild or execute the extension, alias or service matrix.

**Complete extension/control milestone:** run
`tests/contract/test_core_transport.py::test_checked_derived_action_and_component`
on the qualified extension tuple outside focused hooks, including every
scenario below. No component of this complete acceptance is omitted.

Run F(f) for a nonidentity finite map and the exact arrowIdentityComparison FinPointed component through the checked evaluator into initial primitives. Check the point-preservation and identity-square component equations. The exact-reference alias slot succeeds, while its unaddressed shared-head control and canonical old recursive/component/lift forms reject before invocation. Also resolve a genuine current deferred service to actual public values and call the native primitive with those resolved values; rejection of every deferred value would fail this positive control.

Invoke the actual newly published diagonal on the pointed object A=({0,a},0). Check its source A, target Ppt(A,A), selected point, both projection composites fst∘δ_A=id_A=snd∘δ_A, and their application at both public points. For the source extension use pointed B={0,b,c}, A′={0,d}, B′={0,e}, with h:A→B sending a↦b, h′:A′→B′ sending d↦e, u:A→A′ sending a↦d and v:B→B′ sending b,c↦e; every map sends 0↦0. These give a nonidentity commuting square v∘h=h′∘u. Invoke D through its exact checked body and assert D(h)=δ_A:A→Ppt(A,A), D(u,v)=(u,Ppt.map(u,u)) at the exact endpoints, and Ppt.map(u,u)∘δ_A=δ_A′∘u on both points. Invoke the independently published identity-comparison component at h and assert both actual identity legs. Compare the frozen initial consumer and old native source revisions and primitive-address set before/after exposing the extension pin: no source edit, new forwarding port, new native primitive or representation-specific accommodation may supply either extension. These public cases belong to this contract owner; no protected CAS fixture, expected answer or completed downstream T169 is an input.

**Focused working-step check:** `uv run --frozen --no-sync pytest -q tests/contract/test_core_transport.py::test_free_pointing_nonidentity_action`, selected by the existing `just test-commit` gate on the already prepared tuple. Complete owner acceptance below remains mandatory at its milestone; no setup/build or full matrix enters this focused command.
**Milestone push check:** `just test-push`; T006 additionally runs its exact candidate and contract-publication checks below.

- [ ] T005 id = "T005"
    order = 5
    prerequisites = ["T004"]
    requirements = ["FR-030"]
    evidence = {"pending":"Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "[US2] Exercise the existing contract across the formal owner's diagonal extension (010 T009), Arrow(FinPointed) source extension (010 T010), and loss/release/fresh-call controls, including FR-030 cancellation and worker retirement. **Acceptance:** regeneration exposes the accepted signatures; old leaf bindings need no forwarding port or accommodation; callable scopes, failures, cancellation and worker loss retain their declared meaning and no lost work is replayed; replacing a provider does not alter accepted mathematical signatures. **After:** T004, cas-dsl T168's frozen baseline, checked 010 T009/T010 extension declarations and their final T012 formal release. This extends the initial T011 publication; it is not a prerequisite for initial T001–T004 candidate execution. This unit owns the actual `lake-manifest.json` transition to the compatible published T012 extension revision before its imports, regeneration and invocations; include `lakefile.lean`/`lean-toolchain` only if that checked tuple requires them. Retain T001/CAS T168's exact initial dependency pin, generated interface and frozen consumer/native source revisions as the unchanged baseline. Record the extension pin separately and compare the permitted declaration exposure; do not rewrite the old baseline or defer this transition to T006. **Consumer:** cas-dsl T169–T170. The new operation supplies its existing checked Lean public-call derivation and ordered prerequisites, not merely a name or a handwritten wire recipe. Preserve formal010 T008/T011's actual method/functor alias controls: the exact-reference slot succeeds at its declared boundary; the unaddressed shared-head case rejects before any native call. The common consumer owns this rejection, while this task supplies distinct exact exported identities and real framed evidence that no provider/name heuristic bypasses it. Exercise the nontrivial free-pointing action and formal010 T010/T012's exact component family for `arrowIdentityComparison FinPointed` through the same checked evaluator. At f this is the actual identity square with identity maps on f's public endpoints; its newly registered MorphismId/body uses initial T001/T011 generic square/identity APIs and retains the owning comparison. No such new registration is claimed at the old source pin. Reject the old recursive `action:` and constructor-path `component:` native requests before invocation, including canonical, otherwise well-formed old requests with matching registered identities and parameters. Also reject the otherwise well-formed old lift forms that omit now-required images or evidence parameters, unresolved structural projection/comparison recipes, and unresolved service references delivered as native mathematical inputs. Malformed-only negative examples do not discharge these controls. Passing a renamed residual envelope does not satisfy this task. Prove the positive current-service path resolves actual public values before native consumption, and independently constructed cones expose the same actual projection maps. Preserve ordinary admitted symbolic callable values, leaf-to-kernel deferred replies, suspension and legitimate private implementation reuse. A genuine independently declared primitive with an actual public category/functor parameter remains admissible at its exact generated signature. The common evaluator boundary is verified here: a derived family executes its checked body into genuine primitive calls, while unsupported expression forms, unresolved aliases, cycles and unregistered private computational leaves reject before native invocation; no operation-specific kernel case or second expression language is introduced. Selection follows the first explicit bindings on structural paths and their surviving-family agreement or declared designation, with no provider order, priority or availability rule."
    acceptance = "The complete requirement in the description."

### Unit 7: T008

Actual mixed-engine typed conformance before final publication.

Paths: CasContract/Interface.lean, CasContract/Port.lean, python/cas_port.py, python/cas_session.py, python/cas_interfaces.py, tools/export_declared_ports.lean, tools/export_api.py, :(glob)api/**, :(glob)records/timing/**, tests/contract/test_core_transport.py, :(glob)tests/contract/**, :(glob)tests/leaves/**, :(glob)tests/scenarios/**

**Exact semantic case to implement:** `tests/contract/test_core_transport.py::test_mixed_engine_c10_map_continuation`.

On the prepared candidate tuple with the independently implemented CAP binding, execute the consumer's fixed C10 mixed-engine map continuation through actual framed requests: construct the public finite objects $X=\{a,b\}$, $Y=\{0,1,2\}$, map $f(a)=0,f(b)=1$, $S(X,1)$, $S(Y,1)$, marks $s_X,s_Y$ and $S(f,\operatorname{id}_1)$ through registered Sage finite-set primitives; deliver those actual typed outputs to registered CAP pointed-object and pointed-arrow primitive calls; obtain the returned $U(F(f))$ through the public forgetful interface and feed that actual typed map to Sage's finite-map evaluation. Where the realizations differ, carry the declared public comparisons $a_X:S(X,1)\to U(F(X))$ and $a_Y:S(Y,1)\to U(F(Y))$ with both inverse equations, check the mark and commuting-square equations from feature 002's specification, and apply the retained map at the three fixed public points. Record actual calls/results at both native owners. Reject wrong owners/endpoints, stale/foreign references, wrong operation/input pairs, malformed returns and incompatible versions without accepting a foreign handle, private layout, constructor-recipe replay, engine-specific conversion or fallback to parallel homogeneous runs. The peers' inert scenario payloads may check framing/rejection, but no echoed or scripted value is mixed-engine conformance evidence.

**Focused working-step check:** `uv run --frozen --no-sync pytest -q tests/contract/test_core_transport.py::test_mixed_engine_c10_map_continuation` on the prepared candidate tuple, selected by the existing `just test-commit` gate. Complete owner acceptance below remains mandatory at its milestone; no setup/build or full matrix enters this focused command.
**Milestone push check:** `just test-push`; T006 additionally runs its exact candidate and contract-publication checks below.

- [ ] T008 id = "T008"
    order = 6
    prerequisites = ["T001","T002","T003","T004","T005","T007"]
    requirements = []
    evidence = {"pending":"Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "[US3] Establish the complete mixed-engine public invocation and result continuation specified in the final-compatible-baseline section and CT-08. Exercise actual Sage and GAP/CAP producers and consumers on the fixed C10 mixed-engine map continuation, retaining the objects, maps, parameters, defining equations, comparisons, scopes and exact addresses on every call. Require both listed public comparisons with both inverse equations, the mark equations, the commuting square and the three fixed point images, and finish the returned-map continuation through the public API. Ensure the two native boundaries are crossed by the actual dependent values from both registered owners, not just two homogeneous runs or an echoed argument. Reject wrong owners/endpoints, stale references, malformed returns, private conversion and incompatible versions, including no fallback dialect. Use only the existing typed source operations, public comparisons and binding encodings: no foreign scoped handle, private memory/layout, saved constructor recipe, source-engine recomputation or provider-specific translation is permitted; the kernel does not become an engine translator. The contract evaluator owns the real boundary tests; the consumer owns C10's mathematical questions and verdict. **After:** T001–T005 and T007's actual candidate binding and both native producer interfaces (completed leaves089 T004 and its independent CAP binding). **Before:** T006 final publication and cas-dsl T182 final baseline freeze. Existing T006 release acceptance incorporates T008's actual evidence."
    acceptance = "The complete requirement in the description."

### Unit 8: T006

Paths: lean-toolchain, lake-manifest.json, :(glob)api/**, README.md, specs/001-released-contract-v2/tasks.md, :(glob)specs/002-core-functorial-transport/**, :(glob)records/timing/**, tests/contract/test_core_transport.py

**One release unit:** this task executes the existing001 T019 aggregate
first-release obligation. Allocate both linked scopes together and close them
from one complete candidate validation and one contract publication; neither
requires the other's earlier completion.

**Exact semantic cases to implement:**

- `tests/contract/test_core_transport.py::test_core_contract_candidate_identity`:
  the focused working-step check reads the actual candidate's locked formal
  pin, generated interface identity, binding revision and existing completed
  component qualifications from T001–T005/T007–T008 and CAS's candidate paths.
  It checks that these identify this candidate and the declared
  initial/extension tuple; changing one pin, interface digest or qualified
  native manifest must reject. This narrow identity check does not re-execute
  those components or the common-protocol matrix and does not assert aggregate
  release acceptance.
- `tests/contract/test_core_transport.py::test_core_contract_release_candidate`:
  execute the named real constructor, returned-map, mixed-engine C10,
  public-only second-author and extension controls against the actual checked
  contract/native candidates. Require the completed cas-dsl
  T162–T168/T169 candidate paths to identify their exact initial/extension
  formal pins, candidate bindings and required frozen-source comparisons. Keep
  those independent mathematical checks at the cas-dsl owner. Include every
  advertised common-protocol facility in001 T003–T018/T022, the precise finite
  constructor/point/map/endpoint clauses of T021, and generated public help
  T017. Run the complete candidate checks before contract publication; do not
  require a completed T019/T006 or a later native publication as their input.
  Require the complete SC-003 quickstart at001 T018 on a fresh clean public-only
  checkout of this final whole candidate commit Q, with every applicable
  command and the compatible native binding passing without a cas-dsl checkout.
  Its existing qualification record names Q and the complete runtime tuple. If
  any tracked source changed after that check, fully qualify the new final Q
  before publication. The advertised supported domains must match the actually
  qualified finite interfaces.
- `tests/contract/test_core_transport.py::test_core_contract_release_identity`:
  after the ordinary contract publication, resolve its actual published
  revision and require its exact immutable whole commit identity to equal Q
  from the complete candidate and T018 public-only quickstart qualification.
  Equality of only the generated interface, binding and dependency artifacts
  is insufficient. Any other commit fails, even if those artifacts match.
  This read-back verifies the entire qualified published checkout without
  repeating its full acceptance in the focused loop.
  Record the real contract revision and compatible upstream formal pins for
  the native publisher. This is the contract's publication check; the native
  release and full independent C01–C14 check follow at leaves089 T006 and
  cas-dsl T172.

**Commit check:** `just test-commit` and the focused
`uv run --frozen --no-sync pytest -q tests/contract/test_core_transport.py::test_core_contract_candidate_identity`.
**Pre-publication milestone:** execute the complete unchanged
`uv run --frozen pytest tests/contract/test_core_transport.py::test_core_contract_release_candidate`
and every required component qualification outside focused checkpoint hooks.
A single aggregate selector is still broad acceptance, not a focused check.
**Milestone push check:** `just test-push`, then
`uv run --frozen pytest tests/contract/test_core_transport.py::test_core_contract_release_identity`
on the published revision.

- [ ] T006 id = "T006"
    order = 7
    prerequisites = ["T001","T002","T003","T004","T005","T007","T008","dzackgarza/lean-cas-dsl-leaf-contracts#1:T003","dzackgarza/lean-cas-dsl-leaf-contracts#1:T004","dzackgarza/lean-cas-dsl-leaf-contracts#1:T005","dzackgarza/lean-cas-dsl-leaf-contracts#1:T006","dzackgarza/lean-cas-dsl-leaf-contracts#1:T007","dzackgarza/lean-cas-dsl-leaf-contracts#1:T008","dzackgarza/lean-cas-dsl-leaf-contracts#1:T009","dzackgarza/lean-cas-dsl-leaf-contracts#1:T010","dzackgarza/lean-cas-dsl-leaf-contracts#1:T011","dzackgarza/lean-cas-dsl-leaf-contracts#1:T012","dzackgarza/lean-cas-dsl-leaf-contracts#1:T013","dzackgarza/lean-cas-dsl-leaf-contracts#1:T014","dzackgarza/lean-cas-dsl-leaf-contracts#1:T015","dzackgarza/lean-cas-dsl-leaf-contracts#1:T016","dzackgarza/lean-cas-dsl-leaf-contracts#1:T017","dzackgarza/lean-cas-dsl-leaf-contracts#1:T018","dzackgarza/lean-cas-dsl-leaf-contracts#1:T022"]
    requirements = ["SC-003"]
    evidence = {"pending":"Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "[US3] After T008's actual mixed-engine conformance, complete the001 T019/T006 release unit and publish the tested compatible contract once. Integrate the actual leaves089 T001–T005 candidates, completed cas-dsl T162–T168/T169 candidate computations/trials and formal010 T012. Complete all advertised common protocol and exact finite-domain obligations. T017 supplies the actual public language interface/help after cas-dsl T168 and before this publication. **Acceptance:** the focused identity check, complete pre-publication candidate acceptance and post-publication identity check pass at their stated boundaries. The published sole `cas-computation/3` revision is exactly the whole commit Q qualified by the full candidate and SC-003 public-only fresh-checkout runs, including its generated interfaces, working bindings and locked dependencies. Record001 T019's aggregate completion from this same execution/publication. **After:** local T001–T005/T007/T008;001 T003–T018/T022 for the advertised common protocol; the exact finite constructor/point/map/endpoint clauses of T021; formal010 T012; leaves089 T005 and T008's mixed-engine evidence; and the completed cas-dsl T162–T168/T169 candidate paths. The broader001 T020/T021 obligations remain after T172. **Subsequent mandatory owners:** leaves089 T006 pins this contract and publishes the native witness; cas-dsl T172 then pins both published revisions and runs all C01–C14 independently, including actual constructor, returned-map and C10 mixed-engine continuations. Contract conformance does not close that mathematical gate."
    acceptance = "The complete requirement in the description."

### Unit 9: T009

Frozen interface extension conformance.

Paths: :(glob)tests/contract/**, :(glob)tests/scenarios/**, :(glob)specs/002-core-functorial-transport/**, :(glob)records/timing/**

- [ ] T009 id = "T009"
    order = 8
    prerequisites = ["T006","T008"]
    requirements = []
    evidence = {"pending":"Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "[US3] After cas-dsl T182 freezes the exact final compatible baseline, consume the independently chosen C16 and C17 formal inputs through the unchanged published contract generation and invocation mechanism. Check both complete dependent projections, including actual structural actions and result continuations. The new choice and independent mathematical acceptance are supplied by their separate authorities; the contract implementer cannot select them or inspect their protected acceptance. No accommodation change to the frozen contract or codec is permitted. A discovered incompatibility must invalidate the freeze and lead to corrected qualification and fresh independent choices. **After:** T006/T008 and cas-dsl T182. **Consumer:** cas-dsl T183/T184. This is not a prerequisite of the earlier fixed C11/C12 witnesses and does not replace their acceptance."
    acceptance = "The complete requirement in the description."
<!-- itree-task-document:v1:end -->

## External task locations

- [Formal feature 010 tasks](https://github.com/dzackgarza/lean-categories/blob/main/specs/010-public-api-functorial-transport/tasks.md).
- [Native witness feature 089 tasks](https://github.com/dzackgarza/lean-cas-dsl-leaves/blob/main/specs/089-core-transport-witnesses/tasks.md).
- [Cas-dsl core tasks T160–T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md#core-transport-gate).

After the core gate, 001 T020/T021 continue their complete original domains.
Neither skeleton coverage nor a generated signature marks those tasks done.
