# Core functorial transport through the public contract

**Status:** required implementation, not an implementation-completion claim.
**Priority:** the core milestone precedes substantive category expansion.
**Owners:** this repository supplies bindings and invocation; [lean-categories](https://github.com/dzackgarza/lean-categories/blob/main/specs/010-public-api-functorial-transport/spec.md)
supplies the mathematical APIs and derivations; [cas-dsl](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md#core-transport-gate)
supplies generic interpretation and independent acceptance; [leaves](https://github.com/dzackgarza/lean-cas-dsl-leaves/blob/main/specs/089-core-transport-witnesses/spec.md)
supplies native computations.

## User Scenarios & Testing

These are required observations of the complete core milestone. None alone
authorizes broad downstream implementation or completion of a full category version.

### User Story 1 — Constructor-bearing transport (Priority: P1)

A mathematical user constructs the pointed image of a finite object, maps a
nonidentity arrow, composes maps, and continues with product projections and
pairing through public operations. A contract author supplies only the declared primitives.

**Why this priority:** it demonstrates the mechanism required before downstream mathematics.
**Independent test:** the separate cas-dsl consumer executes the actual object,
arrow, composition and continuation path through the published interfaces.
**Acceptance scenarios:** public source API outputs fill every target constructor
input; a native-produced source works without a saved initializer; a missing
guaranteed source operation cannot be supplied by an ancestry or recipe fallback.

### User Story 2 — Extend the frozen core (Priority: P1)

A separate author supplies a real second native representation, and the formal
owner supplies the diagonal operation and Arrow(FinPointed) source on extension
pins. The trials consume cas-dsl T168's frozen initial baseline. Isolated author
preparation may occur earlier without exposing the extensions to that baseline.

**Why this priority:** the same public mechanism must support new computations
without special forwarding edits to the frozen implementation.
**Independent test:** run the new representation and both extensions through
the unchanged common core and existing primitive bindings.
**Acceptance scenarios:** selected endpoints use formal public comparisons;
no injection is recovered from F(X); no product cone is inferred from an
arbitrary pointed carrier; the two marked points on one carrier remain distinct.

### User Story 3 — Consume the compatible release (Priority: P1)

The cas-dsl implementer pins the actual formal, contract and native revisions
that completed the witness, then implements the existing downstream versions
in their declared dependency order.

**Why this priority:** a published signature or one example cannot release the
larger mathematical work before the complete core behaves correctly.
**Independent test:** run the complete core acceptance on the pinned tuple.
**Acceptance scenarios:** returned maps remain usable through their declared
lifetime; invalid scopes and dependent endpoints reject; the release advertises
only the exact witness restriction and requires T172 before full versions.

### Edge Cases

Empty FinSets, distinct marks on one carrier, non-preserving pointed maps,
nonidentity and composable maps, independent native-produced objects, expired
or foreign scopes, missing implementations, and the fixed coslice's agreeing
carrier routes and disagreeing pointed routes are all required controls.

## Required mechanism

For a declared functor from C to D, every argument of a public D constructor
is produced by a composition of public APIs guaranteed for every object or
arrow of the declared source domain. Fixed parameters selected for the functor
are themselves public typed objects or arrows. An object-dependent extra choice
is not a new hidden argument to a functor declared on all of C; it must be
available from that source's guaranteed public API. Dependent argument types
refer to those same actual results.
The formal owner supplies the object action, arrow action and laws. The kernel
evaluates that composition and the contract invokes its primitive boundaries.
The executable composition is the existing upstream
`CheckedComputationDerivation` (`template : Lean.Expr`, `plan`, `familyType`,
`correctness` and ordered public `prerequisites`), revalidated by
`checkedComputationDerivations`. A constructor name or `FunctorExpr.comp`
alone is not a dependent call body. The common kernel consumes that checked
closure; this repository exports bindings for its genuine primitive boundaries,
not another semantic body table or a residual program for a leaf to execute.
That closure includes ordered prerequisite slots and exact registered public
computational heads after transparent helper expansion, with no remaining
private computational leaf. Preserve law-bearing family types; the prerequisite
prefix alone is not assumed to exhaust the body. Public object-constructor
families use the formal owner's `ObjectEntry` and `.object ObjectId` extension
through the existing exporter/admission. Their actual generated primitive
addresses and dependent layouts cannot be replaced by morphism- or
functor-family registrations.
Preserve the exact tagged `ComputationRef` identity. A Lean declaration head
is not an injective reference key: a method and its attached functor can share
that head. A call is addressed by its exact typed prerequisite/publication
identity, an authoritative reference fixed by the existing typed publication,
or an explicit upstream identity/comparison. A sole current Name match is
insufficient, and adding an alias cannot reinterpret an addressed call.
Reject an unresolved alias before any native
call; name, equal type, priority or an installed provider cannot select it.

There is no inheritance traversal, ancestor payload, remembered constructor
argument list, provenance lookup, residual transport packet, or private source
representation required by a target constructor. A newly returned object has
the same public interface as any other object of its category, regardless of
how it was constructed. If an accessor is unavailable for some objects of C,
the supposed functor on C is not licensed by this interface: supply the missing
public operation at its mathematical owner or state the actual restricted
domain there.

Wire encodings, scoped native handles and live callable values implement
invocation and resource ownership. They give no mathematical operation or
transport rule. A genuine selected basepoint, projection or comparison is an
ordinary public mathematical result, available through its owning API. Its
identity is preserved without accumulating an ancestral data package.

## Concrete witness boundary

The first computation uses the formal owner's finite-set and pointed-set
interfaces, together with the existing finite Core(Sets)/Cardinals regression.
The latter uses the public finite-extent/count API, an actual selected finite
isomorphism with both inverse conditions, a finite-cardinal constructor and
the cardinality action on isomorphisms. It is not an action on arbitrary maps
and does not claim either full existing category version. Free pointing constructs the coproduct with the singleton and
composes its returned singleton injection with the public singleton point as the argument of the pointed-set
constructor. Its arrow action uses the public coproduct map. Forgetting uses
the public underlying-set and underlying-map APIs. Product construction uses
public projections, pairing and their arrow actions. The exact definitions,
identity/composition laws, source restrictions and comparisons are in the
[formal tasks](https://github.com/dzackgarza/lean-categories/blob/main/specs/010-public-api-functorial-transport/tasks.md), T001–T008.

The selected constructions are public parameterized operations. For source
map f:X→X', obtain X and X' through its public domain/codomain APIs and use
the declared sum action S.map(f,id_1) between S(X,1) and S(X',1). No injection
is recovered from the pointed object F(X). The sum's inl/inr and copairing
APIs are at those exact declared parameters. Repeated calls denote the same
selected mathematical construction, with actual native realizations related
by the formal owner's public comparisons rather than matching handles.
Similarly the product APIs P(X,Y), fst/snd, pairing and P.map are parameterized
by X and Y. A pointed product calls them on the public underlying objects;
an arbitrary pointed carrier is not presumed to expose a product cone.

The contract must also support T009's new derived diagonal and T010's
Arrow(FinPointed) source extension by regeneration and ordinary calls. Neither
extension adds a forwarding method, transport-specific schema, new primitive
port for the derived operation, or accommodation in an old leaf.
The initial primitive closure already supplies the generic parameterized arrow
domain/square-component APIs, or checked bodies grounded in its existing
primitives. Only the FinPointed-specific source instance and new derived
operation stay outside the initial public pin; neither later declaration may
hide a new native accessor.

The initial route-comparison control also admits the fixed coslice K↓FinSet
for K={0,1}, using actual public arrows q:K→X and commuting maps. Its
public carrier and evaluations q(0), q(1) feed the two pointed constructors.
The formal owner supplies agreement of the three underlying-set routes and
the failure of agreement between the two pointed routes. The contract carries
actual arrow/projection interfaces; no construction-history record or full
Coslice(Sets) release is needed for this bounded control.

## Requirements

### Functional Requirements

- **CT-01:** Generate complete primitive input/result signatures from the checked
  mathematical declarations, including source and target objects of arrows,
  selected points and the dependency of every constructor argument.
  Public object constructors have genuine generated primitive addresses and
  layouts from their object-family declarations, admitted by the same relation.
- **CT-02:** Invoke the public primitive operation with its declared arguments.
  Generated descriptors describe that signature; they cannot supply missing
  source structure or make a residual route a target constructor argument.
  Remove the source-composite method-envelope execution route, its descriptor
  decoder and the raw-receiver allowance. Under RC8/RC10, migrate both endpoints
  to sole `cas-computation/3`: integer `3` in every existing `protocol` field,
  the new ready/hello/ack contract string, no v1/v2 acceptance or downgrade.
  Other frame fields and unchanged facility-version strings retain their grammar.
  This is planned implementation, not a statement about the current executable.
- **CT-03:** Public results from independently implemented categories compose
  through the same binding. Reject wrong dependent endpoints, invalid scopes
  and wrong operation/input pairs without guessing a conversion.
- **CT-04:** Support native-produced objects without retained initialization
  recipes, and a second representation of the admitted finite domain. Old
  source objects remain usable when a new derived operation is published.
- **CT-05:** Preserve actual maps and selected points through success, failure,
  release and fresh invocation. Lifetime metadata controls resources only.
- **CT-06:** Publish the compatible generated interface and tested contract
  revision after the real checked core computation, then pin it in the consumer.

## Relation to released-contract feature 001

[Feature 001](../001-released-contract-v2/spec.md) owns the existing protocol,
codecs, release obligations and all T001–T022 tasks. This feature adds the
constructor-composition requirement and its cross-repository witness; it does
not duplicate or waive those tasks. Its [plan](plan.md) assigns each existing
obligation once. In particular all advertised protocol facilities remain due,
while the remaining specialized mathematical value domains do not delay the
first core computation.

Complete cas-dsl T172 before prioritizing broad algebra, modules, symbolic
calculus, lattices or geometry. The finite witness is not completion of the
full existing Sets or PointedSets category version.


## Success Criteria

- **SC-001:** The independent consumer satisfies every mandatory case in the
  [core transport contract](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/contracts/functorial-transport.md) using
  actual public calls, including object/map composition and continued map use.
- **SC-002:** The frozen second representation, new derived operation and new
  source category work without new transport machinery, saved construction
  data, a derived-operation primitive port or edits accommodating the trial.
- **SC-003:** The compatible published tuple is pinned by cas-dsl T172; no full
  downstream category version is claimed complete from this witness.

## Assumptions

The selected finite witness and second representation are bounded choices for
demonstrating the user's general mechanism, justified in [research.md](research.md).
The mathematical owner must complete the actual definitions and laws, and the
native/contract owners must implement their interfaces. This specification
does not assume their completion or treat generated declarations as evidence
of native correctness. Existing full-version requirements are preserved.

## Development feedback dependency

The sole [feedback specification](../000-feedback-loop/spec.md) governs the
actual first runs, their existing bounds and their shared durable history.
Consume QC feature000 T009's complete selected-core recorder/publication tuple
before executing core feedback; no ignored parent timer or later all-profile
task substitutes for that capability. The separate mathematical acceptance
still belongs to cas-dsl. Full-profile followthrough uses the same owner and
does not add a product-runtime threshold or a second recorder.
