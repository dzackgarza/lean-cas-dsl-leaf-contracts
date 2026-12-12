# Design research: public-API constructor composition

## Source authority and existing owners

The user requires the generic mechanism to work before substantive downstream
mathematics. Every target-constructor argument must be obtained from APIs
guaranteed on the source category; construction history, ancestry and transported
payloads cannot supply missing operations. The receiving formal and native
implementers have their own tasks in lean-categories feature 010 and leaves
feature 089. This is planning for those implementations, not evidence that
the mechanism or its proofs already exist.

The source audit used contract revision
`2bc9fd49c656c3039687f7a6862eb632cbc46ea6`, the original feature 001 spec/plan/tasks,
the constitution, and the public API guides. Existing owners already cover the
checked publication/admission relation, generated category interface, ordinary
requests, typed maps, references, exports, disposal and failure outcomes. They
remain the implementation sites; no new protocol family, engine or transport
registry is needed. See [feature 001](../001-released-contract-v2/plan.md).

## Findings that affect the design

| Source at the audited revision | Required consequence |
| --- | --- |
| [Generated category publication](../../CasContract/Interface.lean) and [exporter](../../tools/export_declared_ports.lean) are existing checked owners | Publish the exact finite primitive signatures there and use the same admission relation; do not create a parallel handwritten inventory. |
| [Port.lean](../../CasContract/Port.lean), `TypedMap` and `ConstructionField` | Preserve real endpoints and callable values. A construction-field projection must use an actual admitted object's public API, including independently constructed objects, rather than a saved constructor-input packet. |
| `LiftImages.decode` allows both images to be absent; `LiftInput.decode` treats missing historical parameters as empty | Remove those legacy branches at their owner. The declaration fixes required source images and parameters; a forward result may supply its own declared public source endpoint. |
| [Python port decoder](../../python/cas_port.py), `lift_images`, `lift_input`, `construction_field`, `created_cone` | Apply the same rule in the native binding and its examples; changing prose without changing these actual branches will not complete the task. |
| [Method and lift guide](../../api/wire-examples.md) describes residual descriptors, a legacy image recipe and complete creation packets | Replace their mathematical authority by ordinary public typed arguments and public object projections. Do not add another compatibility route. |
| [Kernel service](../../api/kernel-service.md) has scoped references and invocation services | Preserve resource identity and lifetime. A handle neither establishes a category nor recovers an absent mathematical field. |

The links above name existing owners; the normative guides are revised with the
specification. Source inspection is not a claim that those implementations pass
the new acceptance.

## Decision: exercise a constructor and its arrow action

Use the formal owner's finite-set/finite-pointed-set free-pointing witness,
forgetting composite, and binary product operations. This explicitly requires
public singleton/coproduct outputs to feed a pointed constructor and public
coproduct maps to feed its arrow constructor. The formal owner must supply the
actual definitions, restrictions, identities, composition laws and comparison
maps; a wire example supplies none of those proofs.

Retain the original finite Core(Sets)/Cardinals regression at its exact domain:
public finite extent/count, actual selected isomorphism with both inverse
conditions, finite-cardinal constructor and cardinality action. That regression
alone does not exercise the newly required constructor-bearing path. Complete
Sets, Core(Sets), Cardinals and PointedSets versions stay downstream of the core.

The initial formal release is feature 010 T011, after T001–T008. The original
baseline uses contract T001–T003 and leaves T001–T003. Cas-dsl T168 freezes it.
Only then do a separate native author add a second representation and the formal
owner add the diagonal and Arrow(FinPointed) extension. The final formal release
is T012. This order avoids requiring an extension result before its baseline.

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

After the frozen trials, contract T006 consumes leaves T005's candidate evidence
and publishes first. Leaves T006 then publishes against that contract. Cas-dsl
T172 pins the compatible revisions and completes core acceptance. No publication
task depends on a later publication it must enable. Every full downstream version
retains its original domain, maps and acceptance after that gate.

The requested task decomposition is the coordination artifact. Existing tools,
checks, issue ownership and source files are reused; no new execution manager,
permanent census validator or independent source of task completion is proposed.
