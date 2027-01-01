# Design research: public-API constructor composition

## Source authority and existing owners

The user requires the generic mechanism to work before substantive downstream
mathematics. Every target-constructor argument must be obtained from APIs
guaranteed on the source category; construction history, ancestry and transported
payloads cannot supply missing operations. The proposed receiving assignments
are lean-categories feature 010 and leaves feature 089, with separate formal
and native implementers. Their exact task rows must be instantiated during the
plan stage before publication. This design is not evidence that those tasks,
the mechanism or its proofs are already complete.

The source audit used contract revision
`2bc9fd49c656c3039687f7a6862eb632cbc46ea6`, the original feature 001 spec/plan/tasks,
the constitution, and the public API guides. Existing owners already cover the
checked publication/admission relation, generated category interface, ordinary
requests, typed maps, references, exports, disposal and failure outcomes. They
remain the implementation sites; no parallel protocol family, engine or transport
registry is needed. The incompatible invocation correction requires a sole
new major protocol revision, as specified below. See
[feature 001](../001-released-contract-v2/plan.md).

## Findings that affect the design

| Source at the audited revision | Required consequence |
| --- | --- |
| [Generated category publication](../../CasContract/Interface.lean) and [exporter](../../tools/export_declared_ports.lean) are existing checked owners | Publish the exact finite primitive signatures there and use the same admission relation; do not create a parallel handwritten inventory. |
| [Port.lean](../../CasContract/Port.lean), `TypedMap` and `ConstructionField` | Preserve real endpoints and callable values. A construction-field projection must use an actual admitted object's public API, including independently constructed objects, rather than a saved constructor-input packet. |
| `LiftImages.decode` allows both images to be absent; `LiftInput.decode` treats missing historical parameters as empty | Remove those legacy branches at their owner. The declaration fixes required source images and parameters; a forward result may supply its own declared public source endpoint. |
| [Python port decoder](../../python/cas_port.py), `lift_images`, `lift_input`, `construction_field`, `created_cone` | Apply the same rule in the native binding and its examples; changing prose without changing these actual branches will not complete the task. |
| [Method and lift guide](../../api/wire-examples.md), FR-017, `ConstructionInvocation.decodeMethod` and `method_invocation` require a residual descriptor chain | Delete the route-execution request form and its decoder/dispatcher paths; the common kernel evaluates the accepted public composite and invokes only the independently declared primitive boundaries with their actual arguments. Merely denying the descriptors mathematical authority is insufficient. |
| [Kernel service](../../api/kernel-service.md) has scoped references and invocation services | Preserve resource identity and lifetime. A handle neither establishes a category nor recovers an absent mathematical field. |

The links above name existing owners; the normative guides are revised with the
specification. Source inspection is not a claim that those implementations pass
the new acceptance.

## Exact invocation and compatible-release decision

At the audited source, [FR-017](https://github.com/dzackgarza/lean-cas-dsl-leaf-contracts/blob/2bc9fd49c656c3039687f7a6862eb632cbc46ea6/specs/001-released-contract-v2/spec.md)
and [the method wire guide](https://github.com/dzackgarza/lean-cas-dsl-leaf-contracts/blob/2bc9fd49c656c3039687f7a6862eb632cbc46ea6/api/wire-examples.md#complete-method-requests)
require a `ctor = methodId`, `args = residualActions ++ [methodAction]`,
`receiver` envelope, explicitly allow a source-composite registration to execute
the residual actions, and permit a checked historical raw receiver subset.
The actual owners are `ConstructionInvocation.decodeMethod` in
`CasContract/Port.lean` and `method_invocation` in `python/cas_port.py`.
This design removes that complete method-envelope alternative and the raw
receiver allowance; it does not retain them as an optional fused realization.
The formal derivation is evaluated by the one generic kernel. Each resulting
primitive call uses the existing ordinary request fields `protocol`,
`request_id`, `op`, `input`, `args`, `scope_id`; the admitted signature fixes
the exact ordered dependent mathematical inputs in `args`. There is no
source-composite transport registration or residual-route executor in the leaf.
An independently declared primitive may have multiple admitted native
implementations of its same interface; this does not introduce a route packet.

Ordinary public objects, selected points, typed maps with actual endpoints,
declared callable arguments and scoped references remain. A reference is a
resource-lifetime mechanism. A functor/action parameter that is part of an
independently declared mathematical signature also remains an actual typed
argument; it is not an instruction to replay an object's creation history.
`constructionField(limitId, diagram, constructionObject, k)` remains a public
projection only on an actual admitted construction object. Its diagram is a
public mathematical argument or projection, and its fields exist for independently
constructed objects of that interface. Neither `ConstructionField` nor
`construction_field` may reinterpret `constructionObject` as a packet of saved
initializer arguments. `LiftImages.decode`, `LiftInput.decode`, `lift_images`
and `lift_input` lose the missing-image/parameter legacy branches described
above; absent required public arguments reject rather than recreate a value.

Under RC8 and RC10's one-exact-protocol and release rules, the accepted
feature decision is **`cas-computation/3` as the sole protocol of the planned
core release**. Ready, hello, acknowledgement
and every other frame whose grammar has `protocol` use integer `3`; negotiated contract
strings are `cas-computation/3`. Existing framing, failures, exports, suspension
and lifetime facilities retain their complete requirements. Their independent
feature names (`scoped-values/2`, `deferred/2`, `suspend-resume/2`,
`export-capture-frames/2`) remain because their facility grammars are unchanged.
Neither protocol 1 nor protocol 2 is accepted, and no raw-receiver or residual
method-envelope fallback exists. A version mismatch returns the existing
`unavailable` / `incompatible_protocol` outcome before computation.

Contract feature 002 T007 will implement the generic v3 binding migration and
its T006 will publish one compatible source tuple after T008 establishes the
mixed-engine boundary. T002 and 003 T021 establish conformance on the
migrated owners. Separate cas-dsl T162/T163 and leaves
089 T001–T003 implementers will consume that candidate protocol before the
baseline freezes. Existing feature 001 tasks remain the owners of unchanged
facilities and historical recovery work, translated to protocol 3 at publication.
Its directory and `protocol-2.md` locator remain stable task/source identities,
with an explicit migration notice, not support for an old wire form. This is a
planned migration; no current executable is claimed to negotiate protocol 3.

## Conventional interfaces and minimal adaptation

The following primary interfaces were inspected on 2026-12-12. They are
comparison sources, not dependencies newly added by this plan.

| Existing interface | Relevant documented mechanism | Reuse and owner boundary |
| --- | --- | --- |
| [Sage functors](https://doc.sagemath.org/html/en/reference/categories/sage/categories/functor.html) | Separate object and morphism application; the morphism path obtains source/range objects through the map's public domain/codomain. | Reuse native finite-set/map computations behind the public binding. Sage's Python subclass machinery is an implementation detail, not cas-dsl categorical inheritance or source-API admission. |
| [CAP functors, §§5.4-5–5.4-9](https://homalg-project.github.io/CAP_project/CAP/doc/chap5.html) | Separate object/morphism functions; a morphism function is supplied selected source and range images satisfying the category's equality requirement. | Preserve actual dependent endpoints in ordinary typed invocation; do not infer them from storage handles or send a residual route to obtain them. |
| [Mathlib `Functor`](https://leanprover-community.github.io/mathlib4_docs/Mathlib/CategoryTheory/Functor/Basic.html) | `obj`, dependent `map`, `map_id`, `map_comp`, and composition at both actions. | The separate lean-categories implementer reuses these mathematical notions and proves the specific declarations/laws. The contract neither defines a second notion nor substitutes framing tests for proofs. |
| [Catlab categorical algebra](https://algebraicjulia.github.io/Catlab.jl/latest/apis/categorical_algebra/) and [documented functor interface](https://algebraicjulia.github.io/Catlab.jl/v0.16/apis/categorical_algebra/) | Object/morphism maps with explicit domain/codomain and composite functors; selected cone APIs expose actual apex and legs. | Reuse the public projection pattern for genuine selected constructions. A plain pointed carrier is not a cone, and a returned value need not retain the construction call that made it. |

These interfaces support the same engineering separation: explicit object/map
actions, typed endpoints, public selected-construction operations and ordinary
composition. The formal owner alone supplies the accepted mathematical
derivations and comparison laws. The existing language-neutral request,
generated admission and scoped-reference binding already provide the required
computational boundary. Correcting that boundary is the minimal adaptation;
adding a leaf-side transport interpreter would duplicate the common evaluator.

## Existing executable derivation owner

The formal source already has
[`CheckedComputationDerivation`](https://github.com/dzackgarza/lean-categories/blob/a1cee9e98fb3c5a0365d1179655783e808c33f6d/LeanCategories/Catalogue/Registry/Computation.lean)
with `template : Lean.Expr`, `plan`, `familyType`, `correctness` and an ordered
array of `CheckedComputationPrerequisite`. Each prerequisite retains its
published reference, declaration, family expression and whole dependent type.
The `normalized_computation_derivation` command publishes an ordinary transparent
Lean plan. `checkedComputationDerivations` revalidates the public whole-family
type and the proof that applying that plan to the public families equals the
target, retaining universe parameters. This is the selected single source for
object/map computational bodies. A constructor name or `FunctorExpr.comp`
alone does not encode these dependent calls.

The existing `ComputationRef` covers operation, functor, method, construction
and morphism families but lacks the object-family case needed for public
S/P/pointed object constructors. The formal owner must extend that same
reference with `.object ObjectId`, resolved through the existing `state.objects`
and `ObjectEntry`; this is required upstream implementation, not a new registry
or an already available registration. The ordinary Lean plan remains the body.
S.map and P.map are required derived morphism families built from public
copairing/pairing and composition, not additional native primitive ports.
Existing examples of the mechanism are
[ComputationDerivations.lean](https://github.com/dzackgarza/lean-categories/blob/a1cee9e98fb3c5a0365d1179655783e808c33f6d/LeanCategories/Catalogue/Semantics/Algebra/ComputationDerivations.lean)
and the [consumer contract](https://github.com/dzackgarza/lean-categories/blob/a1cee9e98fb3c5a0365d1179655783e808c33f6d/LeanCategories/Catalogue/Registry/computation-derivations.md).

The inspected checker validates closed expressions, the permitted axiom budget
and use of every declared prerequisite slot. Those checks alone are not claimed
to establish executable closure or completeness of the listed public calls.
The formal and common-kernel implementation tasks must expose and validate the
entire body required by the witness, including dependent intermediate values,
selected endpoint comparisons and every computational prerequisite. An unlisted
private source accessor may not supply a target constructor input. Closure uses
both ordered prerequisite slots and exact registered public computational call
heads exposed by transparent helper expansion; the prefix array is not assumed
exhaustive. The consumer rejects remaining unregistered/private computational
leaves before native invocation and obtains a finite grounded derivation tree
across the admitted alternatives. Law-bearing functor and cone types remain
intact; replacing them by raw functions would lose required laws. Types and
proofs may be erased only after whole-family validation, while selected
mathematical objects, maps and witnesses remain actual values.
The common kernel interprets that checked ordinary Lean body; the contract
generates native bindings for its genuine primitive boundaries and receives
their actual typed arguments. Native leaves do not receive a derivation term
or a route packet to interpret. Reuse and complete this existing owner as needed;
do not create a handwritten parallel recipe table or another expression language.

## Coordinated design sources and phase boundary

Existing coordinated design evidence is the cas-dsl constructor-composition
contract at [`f879679`](https://github.com/dzackgarza/cas-dsl/blob/f879679/specs/001-categorical-research-language/contracts/functorial-transport.md),
the formal owner's research at [`3379efef`](https://github.com/dzackgarza/lean-categories/blob/3379efef/specs/010-public-api-functorial-transport/research.md),
and the native owner's research at [`ccf880754a2586a4c20d76d7049f800e4fab7bbd`](https://github.com/dzackgarza/lean-cas-dsl-leaves/blob/ccf880754a2586a4c20d76d7049f800e4fab7bbd/specs/089-core-transport-witnesses/research.md).
These are coordinated design commits in the respective owner worktrees;
publication follows their native reviews. The latter contains the parameterized
sum/product and fixed-coslice refinements. The complete required interfaces
are specified below independently of future task completion. References to
T001–T013 and cas-dsl T160–T172 denote proposed receiving assignments at this
design stage. The subsequent plan must create and cross-check every actual
owner-local task row, dependency and separate implementer before publication.

## Decision: exercise a constructor and its arrow action

Use the formal owner's finite-set/finite-pointed-set free-pointing witness,
forgetting composite, and binary product operations. This explicitly requires
public singleton/coproduct outputs to feed a pointed constructor and public
coproduct maps to feed its arrow constructor. The formal owner must supply the
actual definitions, restrictions, identities, composition laws and comparison
maps; a wire example supplies none of those proofs.

The selected sum is a public parameterized operation S(X,Y), with public
inl/inr(X,Y) and copair(X,Y,Z,a,b). Its map action is defined by that copairing
with the target injections. F(f) obtains X/X' from f's public domain/codomain
APIs, calls S.map(f,id_1), and supplies its exact endpoints to the pointed-map
constructor. It never recovers injections from the plain pointed object F(X).
Likewise P(X,Y), its projections and pairing are public parameterized APIs;
a pointed product calls them on the public underlying objects. An arbitrary
pointed carrier is not assumed to expose a product cone. Repeated calls name
the same declared mathematical construction; distinct native realizations use
the formal owner's public comparison maps, not matching resource handles.

The initial parallel-route control uses the fixed public coslice K↓FinSet,
K={0,1}. An object exposes its actual q:K→X and carrier X; a morphism exposes
u:X→Y satisfying its declared triangle. Carrier and pointed routes use those
public projections and the two public points of K. Their complete agreement
and disagreement laws belong to formal T007/T008. This adds no native solver
or full Coslice(Sets) version: the same finite-map primitives supply the
values and maps, without a construction-history packet.

Retain the original finite Core(Sets)/Cardinals regression at its exact domain:
public finite extent/count, actual selected isomorphism with both inverse
conditions, finite-cardinal constructor and cardinality action. That regression
alone does not exercise the newly required constructor-bearing path. Complete
Sets, Core(Sets), Cardinals and PointedSets versions stay downstream of the core.

The initial formal release is feature 010 T011, after T001–T008. The original
baseline uses contract 002 T001, T002 and T007, contract 003 T021 and leaves T001–T003. Cas-dsl T168 freezes it.
A separate native author supplies a second representation and the formal owner
supplies diagonal and Arrow(FinPointed) extension declarations on separate
public pins. Their isolated preparation may occur before the freeze, but the
initial baseline must not expose them. The trial consumes T168's unchanged
kernel/old-leaf revision with the extension pin; the final formal release is
T012. This establishes independence without an authoring-chronology restriction.

## Alternatives and reasons

- A remembered initializer or ancestor payload cannot establish the source API
  for an independently produced object, and is expressly excluded by the request.
- A dedicated free-pointing/diagonal native port would bypass the composition
  whose generic execution is being tested. Native providers bind primitives.
- A broad catalogue before the witness would reverse the requested priority.
  Exact finite clauses of existing tasks support the first real computation;
  publication still completes every advertised common protocol facility.
- A second manifest name for the same representation would not test a separately
  implemented public interface. The frozen trial requires a real representation
  change or independent implementation with no core accommodation.
- A separate transport registry, protocol dialect or review system duplicates
  existing owners without providing a required mathematical operation.

## Verification design and release order

The contract owner checks real framing, generated binding, public-only authorship,
returned-callable invocation, selected endpoints, scope release and failures.
Cas-dsl independently checks the constructor-bearing computation and its continued
map uses. Protected expected answers remain outside provider implementation.

After the frozen trials, contract T006 consumes candidate evidence from leaves T005 and CAS T169
and qualifies one commit in a fresh clone. The [run](https://docs.github.com/en/rest/actions/workflow-runs#get-a-workflow-run)
identifies the pushed commit. The [jobs of that attempt](https://docs.github.com/en/rest/actions/workflow-jobs#list-jobs-for-a-workflow-run-attempt)
show whether the identity step actually ran. Keep both results on issue 16.
Committing evidence after the trial would change the revision a caller
gets from T006. Leaves T030 pins the checked T006 commit directly.
Leaves T006 then publishes against that contract. Cas-dsl T182 fixes both revisions in `core-B`. T172 completes core acceptance after the independent trial. No publication
task depends on a later publication it must enable. Every full downstream version
retains its original domain, maps and acceptance after that gate.

The requested task decomposition is the coordination artifact. Existing tools,
checks, issue ownership and source files are reused; no new execution manager,
permanent census validator or independent source of task completion is proposed.
