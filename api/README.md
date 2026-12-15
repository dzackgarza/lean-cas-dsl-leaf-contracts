# Declared computational API

**Planned core contract:** these normative requirements target the sole
`cas-computation/3` release of [feature 002](../specs/002-core-functorial-transport/spec.md).
The migration requires implementation and a compatible published tuple; this
document does not assert that the current executable already implements it.
The v2 residual-method envelope and raw-receiver alternatives are removed.

The checked-in `declared-ports.json` and `extension-ports.json` document
actual public formal declarations at their structural owners. Check their
provenance publicationKind: a declaration-only snapshot does not certify
any supported computational version or released runtime. The reference is
generated from the
`lean-categories` catalogue. It supplies concrete registration addresses and complete
parameterized signatures alongside the generic wire protocol in
[CasContract/Port.lean](../CasContract/Port.lean). It contains no backend implementation,
mathematical definition body, expected answer, or evidence of backend correctness. The kernel
reads the upstream registry directly; it must not read this document to decide meaning.

[`extension-ports.json`](extension-ports.json) publishes the default catalogue together
with the six modules listed in its `provenance.additionalImports`, including finite
orders, two-element subsets, integer square bounds, cyclic quotients and scalar/form
extensions. To reproduce it, use the already built source revisions in its provenance
with the exporter below, repeat `--import` for every listed module, and select a
separate `--output` path. Its recorded revisions identify the producer checkouts;
this publication supplies actual declaration metadata. Only a checked-port
publication supplies admitted versioned computational addresses.

## Mathematical types and representations

The [category-local mathematical APIs](https://github.com/dzackgarza/lean-cas-dsl-leaves/tree/main/specs)
specify mathematical operations and the first supported category versions.
The accepted Lean declarations supply the actual types, not a parallel
collection of scalar or structured result types invented by the protocol.
The [mathematical foundations](https://github.com/dzackgarza/lean-categories/blob/main/FOUNDATIONS.md)
are the authority for the higher-categorical ambient universe, objects, morphisms,
mapping objects, classifier fibres, selected structures and ordinary realizations.
The contract does not restate or define them; an object, point, morphism,
intrinsic construction, selected presentation, invariant and computational
representation remain distinct at their formal owner's declared types.

An admitted signature determines the meaning and accepted encodings of every
argument and result. An integer or other native value can encode many different
mathematical values; the formal declaration fixes its type, dependent endpoints
and comparisons, not the provider's storage. Every operation retains its actual
arity or index object and coherent operation structure. Native routines,
including variadic routines, realize the accepted composition only on their
declared computational domain. Selected structures, intrinsic operations,
presentations, observations and restricted realizations remain distinct; the
formal owner defines their domains, maps and comparisons. Functor actions and
selected constructions retain all their actual typed objects, arrows and
parameters.

Use the generated signatures to bind native CAS values and transport
representations to their selected mathematical types. A handle or
serialized representation keeps that type through subsequent calls.
Register the actual accepted mathematical interfaces, and distinguish
successful mathematical results from invocation failures and undecided
propositions.

[Computational wire examples](wire-examples.md) supplies complete request/reply
framing and parameter order, scalar and matrix forms, infinite subsets and
callables, structured projections, lift fields, malformed cases and ownership.
It contains representation examples, not acceptance assertions or expected answers.

The [whole-domain callable section](wire-examples.md#whole-domain-callable-requests)
specifies the existing common invocation with the original source and its identity
argument. The same public envelopes cover admitted `GroupMorphisms` and
`ModuleMorphisms`, selected monoid operations, and a power object's optional
whole direct-image map. These additions introduce declaration rows and metadata;
they do not introduce a private map-evaluation operation or a new wire constructor.
The [terminal-point invocation section](wire-examples.md#terminal-point-operation-requests)
keeps the nullary operation's actual categorical source argument, and the
[complete-input section](wire-examples.md#complete-expression-inputs-and-returned-data-reuse)
specifies symbolic expression inputs and reuse of actual computational answers.
All nested opaque dependencies retain their live session; a formal description
does not replace returned data or turn it into a portable value.

The [complete method request](wire-examples.md#complete-method-requests) invokes
an already declared primitive with its actual public typed arguments. The
generic kernel evaluates the formal composite that produces those arguments.
Every target-constructor input comes from APIs guaranteed by the declared
source domain or an explicit public typed parameter. Neither an opaque receiver
nor a residual route descriptor supplies missing structure. There is no
inheritance traversal, ancestor payload or stored constructor recipe. Scoped
native handles preserve callable resource lifetime only. The required binding
implementation is tracked by [core feature 002](../specs/002-core-functorial-transport/tasks.md).

[Backend and registration manifests](manifest.md) specifies the complete `leaves.json`
schema, backend command arguments, process environment and input matching rules.

All registered lift rows are retained. A null `computation` and empty `ports` mean
that the row publishes no computational field declaration; they do not remove its
formal lift. The row's `input` spells its derived address; availability is given by
the actual `inputForms` inventory, not by that spelling alone. A published computation contributes its four public projections in
order: `obj`, `hom`, `forward`, `backward`. Each type closes over every parameter
of the original declaration, including the exact source object, base inclusion and
formal instance parameters. The `selection` signature publishes the evidence
family: a request's top-level `parameters` contains all of that declaration's
explicit non-proof data arguments in order, including choices absent from the
underlying action. `sourceCategories` lists the registered categories
whose complete schema is the exact selected edge's declared source, including
explicit nonstructural actions. This metadata does not add resolution edges or
identify categories by carrier equality. Registration uses the exported `operation` and
`input` addresses, not the Lean declaration name.

Object-constructor families have actual generated primitive addresses and
dependent input/result layouts through their existing `ObjectEntry` owner.
The formal `.object ObjectId` computation-reference extension supplies their
checked identity; it does not create a second object registry. The same
exporter and admission relation publish and check those addresses. A constructor
such as the selected finite sum/product or pointed-object constructor cannot
be relabelled as an `OperationEntry` morphism family or `ConstructionEntry`
functor family to fit an old binding. These are feature 002 T001/T002
implementation requirements of the planned release.

`entries` includes every registered row, its public registration metadata and the
signatures/docstrings of all declarations it names. This includes methods and
properties (which reference registered functors/classifiers), named morphisms,
binders, literals, graph/subset forms, element operations and limits/colimits.
For a limit row, `standardization` names the checked comparison from a supplied
diagram to its declared presentation and `dataConstructor` names the complete
dependent constructor whose non-propositional fields are the ordered result
ports. Both signatures are exported when present. No shape name selects a
different hidden constructor or comparison. An object's `components` publishes
its finite arity and indexed projection signatures; these retain the exact
object parameters when a map argument is destructured. A power object's `point`
publishes the chosen point of the terminal source of `truth`. Global points use
that declaration; a leaf copies the request's domain descriptor without assuming
that the terminal source has a particular numeral or representation.

A power object's optional `directImage` declaration is exported with its complete
signature and public documentation through `entries[].declarations`. It supplies
the full map between power objects, while `image` returns the global image subset
of a whole function. The set instance also publishes the ordinary morphism row
`mor.sets.direct_image`, whose registered operation/input address is obtained from
the admission export. No new `powerObjectMap` field spelling is derived from the
optional metadata. Objects with admission or application fields, including the
group and module hom sets, retain those complete signatures in the same entry
records; the actual `#application` addresses are generated by admission.

Operation entries retain their complete owner, surface name, arity and selected
declaration. The surface name alone selects the explicit binding at an owner;
its signature determines the arity and parameters. Public-operation resolution
follows the declared structural functors and stops at the first explicit binding
on each structural path. Retain the complete family of those first bindings;
a farther binding on a stopped path never competes, even when the first binding's
arity is incompatible. This is mathematical selection through public API
composition, not class ancestry or saved-construction traversal. Before execution,
the surviving family must agree or have an explicitly permitted designation;
otherwise the reading is ambiguous. Owner proximity, path length, registration
order and available providers cannot choose a binding. Surviving bindings may agree through
a checked equality of their whole operation families, universally abstracted
over the full source category, selected structures, source object and all
declaration/route parameters before selecting objects or applying operands.
Required endpoint comparisons and original routes remain in that interpretation.
Definitional equality of those complete typed families is discharged by checked
reflexivity; it needs no extra registry row. Otherwise the same full equation
requires an existing accepted comparison, and absence leaves ambiguity.
The [operation-agreement guide](wire-examples.md#agreement-of-composed-public-operations)
states the public rule and its limits. Agreement is interpretation-side evidence,
never a leaf proof field or a priority order for computational registrations.
A leaf implements the operation and selected data supplied by the kernel.

`computationDerivations` publishes the upstream catalogue of proved alternatives for
computing an already fixed mathematical family. Each row retains its stable `id`,
exact `target` and ordered `prerequisites`; a reference includes its owner `kind`,
registered `id`, declaration and complete signature. Each reference's `family` and
`familyType` preserve the checked universe application.
The row retains the target's
`universeParameters` and full `targetType`, the `plan` and `correctness` declaration
signatures, the closed `planApplication`, and its whole-family `correctnessType`.
The exporter checks the original upstream derivation before describing it. Proof
bodies and executable plans are not wire fields supplied by a leaf.
The object-family reference uses the same registered ObjectId owner as a
public constructor. Execution reads the upstream checked Lean body, keeping
its typed prerequisite slots and exact registered public computational heads
after transparent helper expansion. The prefix alone is not an exhaustive
call list. Remaining private/unregistered computational leaves reject before
native invocation; a signature or serialized plan description is not a
substitute for that checked body. Preserve its law-bearing family types and
actual selected objects/maps. Only the resulting genuine primitive calls
cross the native boundary, not a functorial derivation program.

Prerequisite order is the plan's argument order. Neither row order nor that argument
order establishes a preferred implementation. These alternatives describe mathematics
independently of installed leaves. Computational support requires a finite grounded
derivation whose primitive calls have applicable implementations; an unsupported or
ungrounded cycle does not remove the mathematical operation. Derivations retain the
same selected parameters and actual intermediate data as ordinary calls. A leaf
continues to register only the existing operation/input/implementation triple and
may implement a primitive without also registering every operation derived from it.

The additive owner `op.additive_monoids.add`, structural functor
`fun.additive_groups.additive_monoid`, and invertible cell
`cell.additive_groups.carrier` use the existing operation, functor and cell
metadata. Their complete mathematical signatures and exact routes remain
exported. The carrier cell's accepted component body is the identity map;
the common evaluator obtains that actual public map through its checked body.
The cell identifier does not itself admit a native component port. The
[additive wire guide](wire-examples.md#additive-operations-and-their-carrier-comparison)
gives their complete parameters and framing without requiring kernel source.

An object's accepted `functorPresentation` retains its selected functor, argument,
route and identification. The `objectField` selectors `presentation` and
`inversePresentation` expose that identification's `hom` and `inv`, respectively,
at the complete ordered object declaration parameters. A named `refines` row
also exposes `refinement` and `inverseRefinement`: the accepted maps from the
complete structural image `U(X(p))` to the registered base `B(p)` and back.
The original semantic object remains `U(X(p))` when `B(p)` supplies its data.
These arrow descriptors add no operation or registration address; the declared
identification owns their endpoints. Retaining a descriptor does not execute
its map or establish a backend law. [Object-field wire forms](wire-examples.md#registered-object-fields)
give the framing and its Python/Lean helpers.
`categories`, `objects` and `functors` retain registered IDs and public declaration
signatures. Categories also retain their complete category expressions and realizations.
`categoryFamilies` publishes each ordered dependent parameter schema, actual realization,
transport declaration and transport semantics. A registered reindexing functor's `cartesian`
metadata describes its canonical cartesian-lift action and actual base
morphism. A callable native address is published only for an independently
declared primitive admitted at that exact signature. A derived cartesian
action instead uses its checked public-call body in the common evaluator. The
[family-action wire section](wire-examples.md#family-reindexing-and-cartesian-arrows) gives
the three-field cartesian-map descriptor and its ordinary application/result framing.
`constructions` also records each direct construction's surface name,
registered target and full dependent declaration. Complete-request input,
object-action and map-point native addresses require exact independently
declared primitive admission; formal construction metadata alone supplies no
port. Derived actions retain their checked public bodies. `objectActionType`
and `mapActionType` are the
closed types of that exact functor's object and morphism projections, abstracted over
all declaration parameters. They preserve the complete source domain and chosen
category/functor dictionaries; no per-category specialization is invented.
The [direct-construction wire section](wire-examples.md#direct-constructions)
specifies their object requests, map point requests and selected-parameter descriptors. `datatypes` projects the public inductive constructor signatures reachable
from those types, recursively through constructor types. Constructor `fields` retain
Lean's declared order after datatype parameters and indicate proof slots. They are
type reference metadata, not a generated JSON codec. The existing protocol's
primitive encodings remain authoritative: for example, `Fin` and modular scalar
points do not become constructor-field arrays. Proof slots are absent from wire data.
The `resultType` is the same public signature with only its result type head
normalized to expose aliases.

`cells` publishes each registered natural transformation and its component type,
with exact source/target routes and invertibility. A component operation/input
address is native-callable only when separately published as an admitted
primitive. Otherwise the common evaluator obtains the genuine component from
its exact checked public body, preserving the owning cell and selected
endpoints. Its receiver is an actual argument, not an inferred carrier;
inverse orientation is available only when formally registered.

`typeAliases` additionally covers public Type-valued declarations occurring in the
reference. The exporter applies each declaration to its complete generic parameters
and normalizes that type expression, closes it over those parameters, and follows
its referenced datatype constructors. This exposes existing public types hidden by
aliases without evaluating operational computations or proof propositions. An
opaque or unreduced type has `representation: "abstract"` and a null
`normalizedType`; no constructors are guessed. These fields are type reference
metadata, not additional wire encodings. This type-reference metadata export
does not export, reconstruct or certify operational values, constructor bodies
or proofs. That restriction concerns this metadata operation; it does not
restrict the upstream checked derivation publication consumed by the common
evaluator. Those checked bodies remain the authoritative source of derived
public computations, and are not native wire programs.

Wire shapes are fixed by `CasContract/Port.lean`: named objects and ordered
parameters, constructor data slots, callable graphs or owned opaque callables,
`finiteData` and `finiteGraph` inventories, complete Arrow records (including
subobjects and quotients),
`liftInput` requests, direct-construction object and map requests, selected category/functor
dictionaries, complete core comparison data, and `typedMap` replies. The signature fixes the selected
formal types; the protocol fixes their computational encoding. A well-framed wrong
answer remains possible.

Lift requests delivered to a native primitive supply complete declared public
arguments and actual `sourceImage` values. During the current computation the
kernel may resolve its existing typed service references at those dependent
interfaces. It must finish that resolution before native invocation; an image
slot in the delivered request is not a deferred plan or structural-action recipe.
The unchanged leaf-to-kernel deferred request and suspension services remain
available for actual public computations, with their existing reference scopes.
The forward request may supply `comparisonImage` or obtain it from the complete
forward result's public source endpoint at the fixed `U(O)` interface. The
backward request requires that image. Completed `liftStep` and factor contexts
expose both actual images through their declared public interfaces.
Python `lift_images` reads these fields independently of `lift_input`'s ordered
arguments and `lift_parameters`'s ordered evidence parameters. Missing required
images or parameters are malformed: there is no metadata-absent recipe
that reconstructs an image from an action and a remembered source object.
Present fields never prove an action's result or substitute for a public API.
See [the lift wire examples](wire-examples.md) for stage ordering and complete
Arrow versus object image data.

The protocol's managed state follows feature 001 FR-030. There is no in-band
cancellation frame: cancellation, discard, close and worker loss occur at the
protocol boundary. A failed, cancelled, malformed or worker-lost request
publishes no partial result, export, binding or owned reference; earlier valid
state survives; closing or replacing the leaf retires every opaque value,
export and continuation it owned; and a stale, foreign or post-close reference
is unavailable before native access, with no replay on reconnection. These
guarantees cover managed contract state only, not the internal or external side
effects of an untrusted engine. The contract projects accepted formal
declarations and never defines, narrows or reinterprets mathematical meaning;
the common kernel evaluates checked derivations and only genuine independently
admitted primitives with actual typed arguments cross the native boundary. When
a composition uses multiple engines, actual objects, morphisms, comparisons and
defining maps cross only through declared public typed encodings, observations
and admissions at their dependent endpoints; no foreign scoped handle, private
memory or layout, constructor-history replay or provider-specific translation
crosses, and the kernel does not become an engine-specific translator. Acceptance
checks the defining-map and compatibility equations and subsequent map use, not
scalar-only agreement, echoed arguments, handle passing or homogeneous fallback
(feature 001 FR-031; feature 002 T008/C10).

The [constrained-point envelope](wire-examples.md#constrained-points) retains the actual
constructor name, original generalized domain, original data-field type, complete selected
target and original point data, in that order. It is limited to an independently checked
fixed closed nonrecursive one-constructor structure with no indices, exactly one data field
and only proposition-valued remaining fields. The actual formal proof remains in the
checked semantic term; it is never a wire field. Original computational data and opaque
ownership pass through unchanged.

The snapshot records the actual mathematical, protocol and kernel Git revisions
and the existing exporter/admission source digests for reproducibility. Exporting
uses the selected, already built source combination without updating or fetching
`main`. These provenance fields do not change dependency policy or certify a
release. An older snapshot is never relabelled as a new export.

The provenance revisions identify the **producer source**: the clean committed
checkouts actually used when the exporters ran. The later commit containing the
generated snapshot is its **publication revision**. In particular,
`protocolRevision` cannot name that later commit, because committing the snapshot
changes the commit identity. Do not rewrite it to claim a self-referential export.

To publish a reproducible reference, commit and build the selected source tuple,
run the exporter, then commit its unchanged output. Consumers may lock the
snapshot's publication revision. A subsequent dependency-lock or generated-file
commit does not retrospectively change the producer tuple; use the recorded
revisions and source digests to reproduce the export, and the published release
revisions to reproduce the final integration build. Additive mathematical
extension snapshots use the same procedure and a separate output path.

The reusable exporter is [tools/export_declared_ports.lean](../tools/export_declared_ports.lean).
It imports the catalogue and the common category-identity codec, reads the public registry and public
declaration types/docstrings, and writes the path in `CAS_DECLARED_PORTS_OUTPUT`
(default `declared-ports.json`). Run it with `lake env lean` in an environment with
the current upstream catalogue already built. This documentation export does not
run an implementation or acceptance suite.

The declaration export is independent of the successor kernel. From the
built contract checkout, run:

```sh
just export-api
```

The default workspace is this contract. Select the compatible, already
built mathematical checkout and its dependencies with the existing
`--packages` override option when needed. An extension snapshot uses
`--import` for each of its actual catalogue modules and a separate
`--output`. Every actual structural owner has its formal entries in
`categoryInterfaces`, irrespective of whether its computational versions
have been established. In a declaration-only publication, `versions` is
empty; this is a reference to accepted mathematical declarations, not
a claim that an executable interface or backend has been released.

Establish the first concrete typed port descriptions at the contract
boundary from the actual accepted formal declarations and their
selected restrictions and complete dependent result layouts. The contract
does not define mathematical meanings or select a backend. The first
checked Lean client consumes those same typed records; the full surface
kernel is not a prerequisite. A committed publication probe may run in
the contract workspace (for shared port descriptions) or in the compatible
consumer workspace:

```sh
just export-api /path/to/built/workspace --admission-probe /path/to/built/workspace/tools/export_interfaces.lean
```

The optional probe calls CasCatalogue.InterfacePort.publication on the
same resolved port descriptions consumed by Manifest.admit, and writes
the JSON at CAS_ADMISSION_ADDRESSES_OUTPUT. The path above is illustrative:
it must name an actual committed probe. This checked publication supplies
the exact category/version/operation/input relation and typed signatures.
The operations and inputForms arrays are search projections of the
admitted pairs, never a cross-product or an independent authority.
Unknown versions, inputs and operations are not supplied by a formal
declaration alone. Both publication modes record the selected workspace,
mathematics, protocol and dependency revisions, actual toolchain and
exporter digest; the output is atomically replaced only after the
selected exports succeed with unchanged sources.
