# Core functorial transport through the public contract

**Status:** required implementation, not an implementation-completion claim.
**Priority:** the core milestone precedes substantive category expansion.
**Owners:** this repository supplies bindings and invocation; [lean-categories](https://github.com/dzackgarza/lean-categories/blob/main/specs/010-public-api-functorial-transport/spec.md)
supplies the mathematical APIs and derivations; [cas-dsl](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/records/v1.18.md#t172-record-the-finished-core)
supplies generic interpretation and independent acceptance; [leaves](https://github.com/dzackgarza/lean-cas-dsl-leaves/blob/main/specs/089-core-transport-witnesses/spec.md)
supplies native computations.
Authority: [#16](https://github.com/dzackgarza/lean-cas-dsl-leaf-contracts/issues/16)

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

The contract owns the faithful projection and admission of primitive boundaries,
not a second evaluator or mathematical authority. The common kernel evaluates
the complete checked body, with dependent arguments, intermediate results,
substitution, projections and grounded prerequisite closure; it rejects an
unsupported expression form, unresolved alias or cycle, or remaining
private/unregistered computational leaf before native dispatch, without any
operation-specific kernel case. The contract publishes/admits the genuine
primitive signature and invocation boundary and rejects derived forwarding or
obsolete native requests. Operation selection follows the first explicit
bindings on structural paths and their surviving-family agreement or declared
designation; manifest order, backend name, cost, path length and installed
availability never choose a binding. Generated signatures, encodings and schemas
are faithful projections of accepted formal declarations and never define,
narrow or reinterpret mathematics; a missing declaration or comparison goes to
lean-categories before generation.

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

The contract must also support formal feature 010 T009's new derived diagonal and
the Arrow(FinPointed) source extension of T010 and T608 by regeneration and ordinary calls. Neither
extension adds a forwarding method, transport-specific schema, new primitive
port for the derived operation, or accommodation in an old leaf.
The initial primitives for arrows are those of arrows of sets. An arrow of pointed
sets needs none: its two constructors and the five operations that return a part
are derived, and their bodies only put maps together or return one of them. The
consumer keeps these maps, so no request carries an arrow of pointed sets or a
square. The FinPointed-specific source instance and the new derived operation stay
outside the initial public pin; neither may hide a new native accessor.

The initial route-comparison control also admits the fixed coslice K↓FinSet
for K={0,1}, using actual public arrows q:K→X and commuting maps. Its
public carrier and evaluations q(0), q(1) feed the two pointed constructors.
The formal owner supplies agreement of the three underlying-set routes and
the failure of agreement between the two pointed routes. The contract carries
actual arrow/projection interfaces; no construction-history record or full
Coslice(Sets) release is needed for this bounded control.

## Final compatible baseline and independent extensions

The exact active candidate protocol is sole `cas-computation/3`; the
historical feature001 v2 source is a migration input, not an alternate
accepted wire form. The common typed contract remains generated from the
actual published formal interface. Every dependent input and result,
including selected object, morphism, admission, comparison and returned
defining map, has its formal source; a packet must not replace a mathematical
argument by an engine-specific constructor receipt or assertion.

The fixed cross-engine control is the consumer's
[C10 mixed-engine map continuation](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/contracts/functorial-transport.md#c10-mixed-engine-map-continuation).
On the frozen T168 core with the independent second provider, Sage produces
the public finite-set objects $S(X,1),S(Y,1)$, marks $s_X,s_Y$ and
$S(f,\operatorname{id}_1)$ for the fixed C02 objects $X=\{a,b\}$,
$Y=\{0,1,2\}$ and $f(a)=0,f(b)=1$. CAP's public pointed constructor and
pointed-arrow constructor consume those actual typed outputs in the same
session; obtain $U(F(f))$ and its selected endpoints from the public forgetful
action and consume that returned map in Sage's finite-map evaluation. Where
realizations differ, use the declared public comparisons
$a_X:S(X,1)\xrightarrow{\sim}U(F(X))$ and
$a_Y:S(Y,1)\xrightarrow{\sim}U(F(Y))$, check both inverse equations, the mark
equations $a_X\circ s_X=\operatorname{mark}(F(X))$ and
$a_Y\circ s_Y=\operatorname{mark}(F(Y))$, and the commuting square
$U(F(f))\circ a_X=a_Y\circ S(f,\operatorname{id}_1)$; then apply the retained
map through the ordinary public API at the three fixed public points. Data
cross engines only through declared public typed encodings, observations and
admissions at the actual dependent interfaces. Never pass a foreign scoped
handle as local, copy private layouts, save or replay constructor recipes,
recompute the pointed result in the source engine, or fall back to a single
engine or parallel homogeneous runs. Observe actual admitted calls and
returned-value use across both registered native owners. Reject wrong
owners/endpoints, stale references, malformed returns and incompatible
versions without private conversion or fallback. The independent consumer
owns C10's mathematical verdict; this contract owner establishes the public
binding, comparison layout and transfer boundary, not a new native primitive
or provider-specific transport algorithm.

The fixed C11/C12 extension witnesses remain mandatory. The contract
owner supplies the complete tested release before the common final
baseline freeze B. After B, independent authorities choose the new
derived construction and new source category of C16/C17. The existing
generation and binding mechanism consumes the genuine newly published
formal rows without altering frozen contract source or codecs. A
newly generated consumer-specific projection is not a contract-source
accommodation edit. A failure that requires changing the frozen contract
invalidates B and both independent trials: requalify the corrected
baseline, freeze again, then choose fresh independent trials. The actual
combined native computations and dependent continuation, not a schema
comparison alone, establish extensibility; independent mathematical
acceptance remains the consumer's authority.

## Requirements

### Functional Requirements

- **CT-01:** Generate complete primitive input/result signatures from the checked
  mathematical declarations, including source and target objects of arrows,
  selected points and the dependency of every constructor argument.
  Public object constructors have genuine generated primitive addresses and
  layouts from their object-family declarations, admitted by the same relation.
  Generated signatures are faithful projections of accepted formal declarations;
  no wire schema, version label, codec or backend convention defines, narrows or
  reinterprets mathematical meaning. A missing formal declaration or comparison
  goes to lean-categories before generation.
- **CT-02:** Invoke the public primitive operation with its declared arguments.
  Generated descriptors describe that signature; they cannot supply missing
  source structure or make a residual route a target constructor argument.
  Remove the source-composite method-envelope execution route, its descriptor
  decoder and the raw-receiver allowance. Under RC8/RC10, migrate both endpoints
  to sole `cas-computation/3`: integer `3` in every existing `protocol` field,
  the new ready/hello/ack contract string, no v1/v2 acceptance or downgrade.
  Other frame fields and unchanged facility-version strings retain their grammar.
  The [control payload requirement](https://github.com/dzackgarza/lean-cas-dsl-leaf-contracts/issues/16)
  applies to existing public helpers and live peers. Use one strict grammar
  for ordinary, project and apply calls, one decoder for ordered programs
  and one recursive walk of templates. Reserved result, input and scope
  references have context-specific meanings. Preserve native strings,
  integer indices, paths, typed data and explicit capture order. Only
  earlier results can be referenced by a call. Syntax grants no resource
  access. The live gateway admits the actual occurrences against the
  current frame, leases and exports. Mathematical admission stays with
  the independent consumer. Keep the transport decision of
  [#15](https://github.com/dzackgarza/lean-cas-dsl-leaf-contracts/issues/15)
  independent of this payload grammar.
  This is planned implementation, not a statement about the current executable.
- **CT-03:** Public results from independently implemented categories compose
  through the same binding. Reject wrong dependent endpoints, invalid scopes,
  stale or foreign resources and wrong operation/input pairs without guessing
  a conversion, retrying or replaying lost work.
- **CT-04:** Support native-produced objects without retained initialization
  recipes, and a second representation of the admitted finite domain. Old
  source objects remain usable when a new derived operation is published.
- **CT-05:** Preserve actual maps and selected points through success, failure,
  cancellation, release, close/restart and fresh invocation. Managed state is
  atomic as feature 001 FR-030 requires; lifetime metadata controls resources
  only, and external engine side effects are not assumed undone.
- **CT-06:** Publish the compatible generated interface and tested contract
  revision after the real checked core computation, including T008's actual
  mixed-engine conformance, then pin it in the consumer.
- **CT-07 — Evaluator and selection boundary.** This contract projects accepted
  formal declarations; it neither interprets a checked derivation nor selects
  mathematics. The common kernel evaluates the complete checked body, with its
  dependent arguments, intermediate results, substitution, projections and
  finite grounded prerequisite closure. It rejects an unsupported expression
  form, unresolved alias or cycle, or remaining private/unregistered
  computational leaf before native dispatch, and delivers only a genuine
  admitted primitive call with actual typed arguments. This repository
  publishes and admits those primitive boundaries and rejects obsolete or
  forwarding-only native requests. Operation selection follows the first
  explicit bindings on structural paths and their surviving-family agreement or
  declared designation; provider order, priority, path length and availability
  never choose a binding. The evaluator transition, executable fragment,
  grounding/termination hypotheses and the semantic-safety and conditional-
  correctness theorems remain kernel and formal obligations (cas-dsl
  T161–T170/T056), not contract-side definitions.
- **CT-08 — Lifetime and cross-engine transfer boundary.** Managed result,
  export, binding and resource state follows feature 001 FR-030 and the data
  model: atomic publication, no partial state on failure/cancellation/worker
  loss, stale/foreign rejection before native access, no replay, and no claim
  to undo external engine side effects. Actual objects, morphisms and defining
  maps cross engine boundaries only through declared public typed observations,
  comparisons and admissions with actual endpoints; no private handle, memory,
  layout or constructor history crosses. The fixed C10 mixed-engine map
  continuation in the final-baseline section is the required acceptance
  control.

- **CT-09 — Reference leaf.** `cas-peer serve SCENARIO` is the leaf side of a
  recorded dialogue. It answers a caller that follows the contract and stops with
  a stated reason at a wrong negotiation, an undeclared operation or input, a
  released value and a repeated refused request. It needs no computer algebra
  system, and its answers are not evidence for the mathematics of an engine.

- **CT-10 — One toolchain and one Mathlib.** The contract library `CasContract`,
  the executable `cas-peer` and `AxiomAudit` build with the Lean toolchain and
  the Mathlib revision of the lean-categories revision that `lakefile.lean`
  names. `lakefile.lean` requires `lean_categories` at a full 40-hex commit, never
  at a branch, so the manifest cannot move to another Mathlib at the next
  `lake update`; the revision changes only by a task that names the new one. A
  revision change runs `lake update lean_categories`, which re-resolves only that
  dependency and what it brings in, and then `lake exe cache get` before the
  build, because Lake changes a resolved dependency only through `lake update`
  and Mathlib otherwise builds from source (Lake README, section "Adding
  Dependencies", lean4 a51ccb8d23b0a62ac85e171f60ac65e896a2f9db
  `src/lake/README.md`; `reuseManifest` in `src/lake/Lake/Load/Resolve.lean` of
  lean4 v4.37.0, which keeps a manifest entry only when it is neither inherited
  nor named in the update; Mathlib README lines 58 and 106-107, mathlib4
  b9095a9f31018f31a400966fcb15703a24e3623b). A source file changes with the
  revision only where the build reports an error, a deprecated name or a linter
  warning; no present wire form, public declaration name or scenario changes. At
  the completed T020 build (formerly v1.1a) the revision is lean-categories
  9411e36fc12f88821f7fba2804f69616d6590661, whose toolchain is
  `leanprover/lean4:v4.37.0` and whose Mathlib is
  d9b52be35d67acc443d5524b8c8766ce6c777716, and the manifest holds no
  `BrauerGroup` or `checkdecls` package. T023 uses lean-categories at
  `bd18721e4bb472eea6586ab3360c2271fe678bdd`, a descendant of
  `34d4f87fdf366a124e34d8a47cecada9380013b6`. It uses `leanprover/lean4:v4.38.0-rc2`
  and Mathlib `61e98f632101feebd747533ec2eaa116c1c7bd25`.
  The CI step of T020 serves two requirements of feature 001: FR-026, the build of
  `main` in the research image on the pinned tuple, and its check SC-007.
  A branch require was rejected because it lets the manifest drift from the
  formalization's Mathlib; vendoring was rejected because the pin solves the
  problem without it.

## Relation to released-contract feature 001

Task numbers are local to a feature. [002 T034, T037, T038 and T035](records/v1.1.md)
supply the focused Python selector and the local CI enforcement level.
[001 T023–T034](../001-released-contract-v2/replaced-tasks.md#value-forms)
are the original value-form records. The contract task of the first
category that needs each form now supplies its decoder and cases.
[001 T035](../001-released-contract-v2/tasks.md#unit-u07-t035) belongs to
the timing recorder in v2.13 with 001 T037, T038, T036, T600 and T606.
That milestone precedes no task here.

[Feature 001](../001-released-contract-v2/spec.md) retains its protocol,
codec and release obligations. This feature adds constructor composition
and its cross-repository witness. The [plan](plan.md) assigns each
existing obligation once. Specialized value domains remain due at their
first use and do not delay the first core computation.

Complete cas-dsl T172 before prioritizing broad algebra, modules, symbolic
calculus, lattices or geometry. The finite witness is not completion of the
full existing Sets or PointedSets category version.

## Order

The milestones have the same numbers in all repositories of the project. A letter after the number marks the parts that this repository pushes separately. The record of each task is in `records/<milestone>.md`.

| Milestone | Tasks | Content |
| --- | --- | --- |
| v1.1 | T020, T022, T034, T037, T038, T035, T011, T023 | Generated domains, local scenario and export checks, and the current formal toolchain. |
| v1.3 | T021, T001, T007, T002, T010 | Finite and pointed-set requests through the public reference leaf. |
| v1.16 | T030, T004, T008 | A second backend from the public files, and one computation on two engines. |
| v1.17 | T031, T005, T039 | New constructions and ranked rationals use the public interface without a private protocol. T039 carries the original 003 T004 obligation. |
| v1.18a | T032, T006 | Install the qualified core from its public files. |
| v1.18b | T033, T009 | Export C16 and C17 chosen after the freeze with that same contract. |

[003 T021](../003-slice-ports/tasks.md) supplies the returned-map, lifetime and transfer cases of CT-02, CT-05 and CT-08 before v1.16. T039 in v1.17 checks the rational traversal using the existing value and coordinate forms of [003 FR-001 to FR-008](../003-slice-ports/spec.md#requirements).

## Success Criteria

- **SC-001:** The independent consumer satisfies every mandatory case in the
  [core transport contract](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/contracts/functorial-transport.md) using
  actual public calls, including object/map composition, C10's mixed-engine
  Sage/CAP constructor and returned-map continuation with its public comparison
  equations, and continued map use.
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

## Checking a returned selector

An author who fixes selection can ask for the same case again. A
reviewer must be able to tell which source the author selected and
which change each result supports. Under the [selector restriction](https://github.com/dzackgarza/lean-cas-dsl-leaf-contracts/issues/25#issuecomment-8141284300)
the file must stay under `tests/`. Preserve the [ordinary pytest
selection](https://docs.pytest.org/en/stable/how-to/usage.html#specifying-which-tests-to-run)
for an exact case in that file. An alternate relative spelling can
name that file. A path leaving the directory cannot. Preserve the
assertion and status. Neither a timeout nor an empty selection proves
the edit correct.

On review, distinguish the author's input from the workflow's output.
For [T034](https://github.com/dzackgarza/lean-cas-dsl-leaf-contracts/issues/16#issuecomment-8175292397)
keep both original comparisons of the working and staged changes. They
allow exactly 24 added lines outside the specification, seven in
`README.md` and seventeen in `justfile`. Do not exclude the timing
directory from either check. Retain the nine probes, selection without
the package manager, JUnit result and recipe listing.

Under [RC18](https://github.com/dzackgarza/lean-cas-dsl-leaf-contracts/blob/5919f2b33b17de61a072c444cf7649268f5b6ba4/.specify/memory/constitution.md#L373-L381)
the workflow [publishes the observations](../000-feedback-loop/spec.md)
after acceptance. Recording begins with the first invocation. Inspect each
published commit against its own parent. Account for every file.
Only the workflow outputs listed below the table are additional paths.
Extra or missing files and bytes that differ from that commit fail the
comparison. Any other path under `records/timing/` in an authored change
also fails it.

| Selector change | Authored change outside the specification | Published timing files |
| --- | --- | ---: |
| [T034](https://github.com/dzackgarza/lean-cas-dsl-leaf-contracts/commit/4519afb30875a2ab378cb91a72248ecbdb2b239b) | The original 24 lines | 10 |
| [T037](https://github.com/dzackgarza/lean-cas-dsl-leaf-contracts/commit/e1c445e4036104ecf5d81142cc95965c4411b1d5) | Reject two escapes in `justfile` | 4 |
| [T038](https://github.com/dzackgarza/lean-cas-dsl-leaf-contracts/commit/4c642f92140bf8ba86a961e9cd9b9513a255bbe2) | Preserve three spellings in `justfile` | 5 |

The published timing files, all in `records/timing/`:

- T034 at `4519afb`:
  - `20261229T051533360783Z-1fcd0aebca952e85.jsonl`
  - `20261229T051534840848Z-bf34b5662f01fea1.jsonl`
  - `20261229T051616533105Z-bb1ab9de2a13a265.jsonl`
  - `20261229T051617627205Z-7589af6e2154afc4.jsonl`
  - `20261229T051619232394Z-f150f0ede5b86ef6.jsonl`
  - `20261229T051620800344Z-8bf148d9660b9db5.jsonl`
  - `20261229T051622092161Z-beaee267b6c74164.jsonl`
  - `20261229T051623029243Z-a2ae79d6fef872b9.jsonl`
  - `20261229T051624177102Z-af92abf7512e51d3.jsonl`
  - `20261229T051625000279Z-b1adfbbba9b59f6c.jsonl`
- T037 at `e1c445e`:
  - `20261229T055403990404Z-a198909e966472e2.jsonl`
  - `20261229T055404658805Z-ceac63b0edc3e509.jsonl`
  - `20261229T055812931983Z-9372d6c7284c5973.jsonl`
  - `20261229T055853589810Z-1e78125e34ce9a54.jsonl`
- T038 at `4c642f9`:
  - `20261229T075244031073Z-0e1582f19bb7d802.jsonl`
  - `20261229T075835454894Z-bf1cbbbf243e151f.jsonl`
  - `20261229T075903857349Z-7d9bc822ae380443.jsonl`
  - `20261229T075904676742Z-4a874e5cef1d3254.jsonl`
  - `20261229T075905410722Z-72882585e8955a51.jsonl`

Keep the [first](https://github.com/dzackgarza/lean-cas-dsl-leaf-contracts/issues/16#issuecomment-8176126448)
and [second](https://github.com/dzackgarza/lean-cas-dsl-leaf-contracts/issues/16#issuecomment-8178799536)
corrections separate, each with its own budget, trial and review.
The [original CI entry point](https://github.com/dzackgarza/lean-cas-dsl-leaf-contracts/blob/e9cb2ac1478e6ea115f7901b1e00b00aace6bd6e/justfile#L14-L16)
already called the shared check. T035 changes its enforcement level
without consuming the selector. Keep the published order T034, T037,
T038, T035, T011. T011 needs the corrected selector and CI behavior.
Any holding finding on a required result still prevents its use.

The [release decision](https://github.com/dzackgarza/lean-cas-dsl-leaf-contracts/issues/16#issuecomment-8218453318)
distinguishes a held input from a published dependent. T006 must check
the actual held results from leaves 089 T005 and cas-dsl 001 T169.
T033 must check the held result from cas-dsl 001 T183. Requiring
publication first would make those callers wait for the release they
exercise. Keep their [receipt and release checks](records/v1.18.md).
This amendment grants no approval to publish a contract.

## Development feedback

The [feedback specification](../000-feedback-loop/spec.md) governs the local
checks. A contract author uses `just --list` to find `test-file FILE [CASE]`.
The [correction in #25](https://github.com/dzackgarza/lean-cas-dsl-leaf-contracts/issues/25)
preserves two ways to check an edit.

- After changing negotiation, run
  `just test-file tests/contract/test_peer.py test_sdk_leaf_immediate`.
  The selected test checks the step count and negotiated stratum with the
  real peer. Omit the case to run both examples in the file, including
  the [hello exchange](https://github.com/dzackgarza/lean-cas-dsl-leaf-contracts/blob/9fed23f58e71abc82f15f65e26c83808f152dc4f/tests/contract/test_peer.py#L4-L27).
  For a Python test under `tests/`, preserve the native pytest assertions,
  output and exit status. The [shared selector](https://github.com/dzackgarza/ai-review-ci/blob/e806356a4c2594aa8b28101983a5b739648203dd/README.md#L188-L212)
  accepts one literal file and an optional exact case. A pattern, a second
  file or a selection with no tests fails.
- After changing a registration, run
  `just test-file CasContract/RegistrationTests.lean`. The [shared Lean check](https://github.com/dzackgarza/ai-review-ci/blob/e806356a4c2594aa8b28101983a5b739648203dd/src/ai_review_ci/local_lean.py#L276-L302)
  elaborates one source with its package options and prepared imports.
  The [Lean recipe](https://github.com/dzackgarza/ai-review-ci/blob/e806356a4c2594aa8b28101983a5b739648203dd/justfiles/lean.just#L6-L8)
  runs `python3 "$HOME/ai-review-ci/scripts/test-focus.py" --runner lean --file FILE`.
  The [dispatcher](https://github.com/dzackgarza/ai-review-ci/blob/e806356a4c2594aa8b28101983a5b739648203dd/src/ai_review_ci/focused_test.py#L133-L188)
  calls `local_lean.focused_command` to select `lake --no-build --no-cache lean FILE`.
  T011 Write 7 follows the [28 December clarification of correction 1](https://github.com/dzackgarza/lean-cas-dsl-leaf-contracts/issues/25#issuecomment-8141284300).
  “The shared Lean selector runs Lake with builds and cache downloads
  disabled against prepared imports.” Private setup builds the imports first. The shared runner enforces the 60 second limit and
  returns Lean's diagnostics and status. A case argument is invalid.

Accept relative paths, including a leading `./`, and absolute paths.
Check both the normalized supplied path and the resolved target. Both
must stay under this checkout for Lean and under its `tests/` for
Python. A path outside the allowed tree, a symlink that leaves it or
a change of source language through a symlink is unsupported. Pass the
original file argument and any valid case unchanged to the shared check.

A missing or empty file or a directory produces
`test-file: FILE is missing or empty`. An unsupported file produces
`test-file: no check for FILE`. Both messages use the supplied path and
exit status 2. Correct the selection or the reported error and repeat the
same check. Its one 60 second limit covers the selected run. A timeout
returns 124 and reports no result. For Lean the message is
`No result: FILE (60 s of 60 s)`. A timeout establishes neither success
nor a defect in the file.

The [clarification of correction 1](https://github.com/dzackgarza/lean-cas-dsl-leaf-contracts/issues/25#issuecomment-8141284300)
applies to Python tests that start the real peer as well as to Lean.
The workflow prepares the locked interpreter for T034. For T011 its
private [setup](records/v1.1.md#t011-run-the-contract-tests-and-the-export-check-in-the-local-tiers) builds
the library and peer together with `lake build CasContract cas-peer`.
Every check that needs either runs after this preparation.
A fresh checkout with a change to the negotiation example has no peer.
T011 verifies the missing peer, runs private `setup` in that clone, then
requires the executable before the [shared push selection](https://github.com/dzackgarza/ai-review-ci/blob/e806356a4c2594aa8b28101983a5b739648203dd/src/ai_review_ci/local_feedback.py#L236-L278).
The push output must identify a fresh pass of that example with this peer.
Private setup runs outside the selectors and hooks. Neither branch of
`test-file` installs dependencies, builds targets or downloads caches.
Missing inputs stop the check. During a commit or push the workflow
updates the peer and export modules affected by the submitted sources.
This incremental build uses the prepared, locked dependencies. It cannot
install a missing dependency or fetch a cache. It counts toward the
time limit of the check that needs the result. Under [R78](https://github.com/dzackgarza/cas-dsl/blob/618af73de11c818457d2d49fb503768ff6b8e537/docs/owner-requirements.md#L211)
and the [global recipe rule](https://github.com/dzackgarza/ai/blob/ca142615b38ae05593fcaf46bd38aea40c0c3dc5/opencode/skills/justfile/SKILL.md#L98-L114),
`setup`, `generate-domains` and `test` belong to their private triggers. Keeping
builds outside the selector avoids a second wait on every edit, and the
author can rerun the same assertion after preparation. The private
`test-commit` reports no result and exits 124 if either the contract
tests or the export reaches its own 60 second limit. The commit stops
until each applicable check completes successfully. Full
protocol and export checks run before a push and in CI. A selected check
cannot certify a mathematical answer. In feature 002, T035 passes the CI
enforcement level to the private local CI check so that a blocking failure
also fails locally. T011 depends on that check. The native Git stage retains timing from the first run. Full qualification belongs
to [feature 001, milestone v2.13](../001-released-contract-v2/tasks.md).
Its T037, T038, T036, T600, T606 and T035 belong to version 2. Feature 002
has no dependency on those six tasks.

## Publishing a contract change

Under [issue 26](https://github.com/dzackgarza/lean-cas-dsl-leaf-contracts/issues/26),
the author stages a source change and advances the task. T011's private
workflow regenerates both API exports from that working tree. When either
differs, the step stops with the regenerated files available for inspection.
HEAD has not moved. The author stages those files and resumes the step.
The workflow publishes one commit with the changed sources and both exports.

The workflow alone runs `check-export`. Mark it `[private]` so that
`just --list` omits it. Keep its exact name for both tiers and the
workflow's fixed [publication trial](https://github.com/dzackgarza/lean-cas-dsl-leaf-contracts/blob/c50acdd7bc64eb91558c191cfc67a1e471163088/specs/002-core-functorial-transport/records/v1.1.md#L479-L525).
The Development section tells authors how to inspect and stage a change.
It does not tell them to invoke this recipe.

After regenerating both files the workflow compares the whole of
`api/` with the Git index and also rejects untracked files there.
With nothing staged, the index has HEAD's committed bytes. After the
trial's single commit, compare the new regeneration with exactly that
pair. A change to provenance alone must fail.

Verify the dependency revisions in each export against the selected
workspace's `lake-manifest.json`. Fetch each pushed revision from its
recorded URL in a separate checkout and compare the fetched object ID
with the lock and the matching `dependencies` entry. Use the same
`lean_categories` object for `mathematicsRevision`. Local dependency
sources must be clean and at those revisions. The two exports of this
repository omit a self entry. For a sibling workspace, the
`cas_leaf_contracts` entry must name the revision that `git rev-parse HEAD`
gives for the exporter checkout. The export reads the working tree of the
selected workspace, committed or not. No commit or publication has to come
before it.

The author can reproduce every recorded revision or digest from a pushed
dependency or a committed input. Including the containing commit's own
revision would change the result after publication. Compare both files
in full, including provenance, with the same regeneration before and
after the commit. The [publication trial](records/v1.1.md#t011-run-the-contract-tests-and-the-export-check-in-the-local-tiers)
checks both the refusal of a stale export and the single resulting commit.

The value of `toolchain` in each export is the single line of the selected
workspace's `lean-toolchain`, without its newline. T011 must replace the
compiler banner in the [exporter](../../tools/export_api.py) and explain
this comparison in the public guide.

For the [core release](records/v1.18.md#t006-publish-the-contract-revision-of-the-core),
T006 owns the entire qualification and publication of one commit Q.
A leaf author installs Q only after the fresh-clone results, the main
push and the successful hosted identity check on issue 16 all identify
that commit. A checked box or a second commit with the same generated
files cannot substitute for those results.
Leaves 089 T030 pins Q and audits all three manifests against it before
Leaves 089 T006 publishes their claims.
