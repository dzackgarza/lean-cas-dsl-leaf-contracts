# Kernel-mediated computational services

**Planned core contract:** these normative requirements target the sole
`cas-computation/3` release of [feature 002](../specs/002-core-functorial-transport/spec.md).
The migration requires implementation and a compatible published tuple; this
document does not assert that the current executable already implements it.
The v2 residual-method envelope and raw-receiver alternatives are removed.

A leaf handler may compute through published constructors and operations without
choosing their implementations. It returns a deferred program directly as the
normal successful reply's `value`. The shared kernel service interprets that
program before ordinary computational result decoding. This direction is
leaf-to-kernel: the service asks for ordinary published public computations
with complete typed arguments. It does not carry an upstream checked Lean
derivation body or authorize a native handler to interpret a structural
transport program. The common consumer resolves each selected public
computation and every current reference; only genuine admitted primitive
calls with actual typed arguments are delivered to native implementations.

`deferredData`, `resultRef` and `inputRef` are computational control forms. They create no
mathematical constructor, operation, category, equality or proof. The formal
question remains fixed independently of the program and its results.

## A constructor followed by another published operation

This complete reply requests an existing group construction and then its published
multiplicative-monoid action:

```json
{
  "request_id": 70,
  "status": "ok",
  "value": {
    "ctor": "deferredData",
    "args": [
      [
        {"op": "con.automorphisms", "input": "con.automorphisms#input",
         "args": {"ctor": "con.automorphisms",
                  "args": [{"ctor": "category", "args": ["cat.groups", []]}],
                  "receiver": {"ctor": "coreObject", "args": [
                    {"ctor": "obj.groups.cyclic", "args": [5]}]}}},
        {"op": "fun.groups.monoid", "input": "fun.groups.monoid#input",
         "args": {"ctor": "fun.groups.monoid", "args": [],
                  "receiver": {"ctor": "resultRef", "args": [0]}}}
      ],
      {"ctor": "resultRef", "args": [1]}
    ]
  },
  "exports": []
}
```

This framing example prescribes no computed group or monoid. The final actual
data must satisfy the original call's independently fixed result interface. It
does not establish that the returned construction equals the object originally
requested. A well-framed wrong answer remains possible.

The equivalent Python builders preserve the supplied public arguments:

```python
from cas_port import deferred_call, deferred_data, result_ref

def node(tag, *args):
    return {"ctor": tag, "args": list(args)}

calls = [
    deferred_call("con.automorphisms", "con.automorphisms#input", {
        "ctor": "con.automorphisms",
        "args": [node("category", "cat.groups", [])],
        "receiver": node("coreObject", node("obj.groups.cyclic", 5)),
    }),
    deferred_call("fun.groups.monoid", "fun.groups.monoid#input", {
        "ctor": "fun.groups.monoid", "args": [], "receiver": result_ref(0),
    }),
]
program = deferred_data(calls, result_ref(1))
# A registered handler returns program directly, without a value_data wrapper.
```

Every call has exactly `op`, `input` and `args`. The addresses select a published
interface; they do not select a backend or authorize a leaf to declare the result
type. `args` keeps that interface's existing complete request grammar, including
all selected parameters and endpoints. The kernel derives and checks the full
result interface from the registered declaration and actual request.

## Public interface families

The node grammar covers the existing published operation families. Each keeps its
ordinary request and result contract, with the same checks after reference
resolution.

| Published family | Required retained data |
| --- | --- |
| Object-constructor primitives | Genuine generated ObjectId address and its full dependent arguments/results from the public ObjectEntry declaration; no morphism/functor-family relabelling or constructor-history recovery. |
| Methods | Exact selected primitive operation and its complete declared public arguments, computed by the accepted composite; the declared result interface. No residual transport payload. |
| Properties | Exact registered declaration, selected receiver/form and the property's existing complete request and result interface. |
| Element operations, named morphisms, object applications and binders | Complete `apply` data where prescribed: original generalized domain, argument, whole callable, parameters and endpoints. |
| Functor and direct-construction object/map actions | Actual source object or complete original source arrow, full functor parameters, and both selected image endpoints around a map action. |
| Classifier-forget and constructor-induced actions | Checked-body evaluation in the common kernel, with exact public identities and actual parameters; only resulting independently declared primitive calls cross the native boundary. No recursive action-address invocation. |
| Natural-cell components | A genuine independently declared primitive component uses its exact public signature and actual parameters/endpoints. Derived and constructor-induced components evaluate through checked public-call bodies; constructor paths are formal identities, not native execution programs. |
| Cartesian reindex maps | Registered family action, original base morphism, full parameters and receiver. |
| Presentation comparisons | Selected comparison, direction, complete parameters, actual endpoints and original point data. |
| Ordinary limits and colimits | Full registered diagram constructor and ordered defining maps; complete declared construction result data. |
| Prescribed lift fields and factors | Selected lift/evidence parameters, complete source/action/base data, actual source and comparison images, prior actual outputs and defining/factor maps. |

The [complete method request](wire-examples.md#complete-method-requests)
contains the selected primitive's ordinary declared arguments. The common
kernel executes source public APIs and passes their actual typed outputs to
the public target constructor or operation. Each used source operation must
be guaranteed on the declared domain. Object and arrow actions use those same
public interfaces; their parameters and actual endpoints are never guessed
from the receiver, its class ancestry, initialization history or a carried
transport package. A derived definition needs no extra forwarding port.

The top-level lift `sourceImage` and `comparisonImage` slots may contain the same
typed service references as other operands. The kernel resolves each reference
at the already selected image interface and retains that exact occurrence's
session ownership. A prescribed `sourceImage` resolves to a complete transported
Arrow interface; explicit-object and factor requests use the object image fixed
by the supplied base inclusion. Current service references are resolved by
the kernel before it delivers a primitive request; that request contains the
actual image value at the full selected interface, never an unresolved plan.
The actual public computation supplies the result. No provenance record
supplies mathematical structure. `comparisonImage`
is optional in the forward request. When omitted there, the complete forward
reply supplies its source at the fixed `U(O)` interface, while its target must
match the retained base object. The returned source then becomes the required
comparison image for backward and completed factor contexts.
The selected action and existing outputs fix these formal roles before the data
are read. These metadata slots preserve selected image occurrences; they do not create new
operations, supply inverse laws, or identify mathematical objects through JSON
equality. Missing required arguments are rejected; there is no metadata-absent recipe form
or fallback.

The common consumer evaluates a factor's derived cone/action inputs through
their checked public bodies or current public service calls. It resolves the
results at their actual dependent types before a native primitive consumes
them. A native factor receives all seven ordered arguments and required image
fields as actual typed public values. A factor implementation may itself
return the unchanged leaf-to-kernel deferred service reply, or reuse native
implementation code privately, without installing every internal `U#obj` or
`U#map` as another port. Neither choice supplies an absent source argument,
changes a selected interface, or permits a residual native execution program.

References inside public arguments are resolved at their declared dependent
types. No raw-receiver compatibility form recovers absent parameters. A native
object created outside the DSL constructor must support the same guaranteed
source API before it can be used in the composition.

Use the compatible exported declarations and admission addresses for each concrete
call. A typed object/category descriptor alone is not an executable address.
An object-constructor primitive is executable only at its genuine generated
address and complete layout from the checked ObjectEntry declaration. The
same publication/admission owner supplies that address; no descriptor-name
inference or parallel constructor table is permitted.

This protocol does not claim that every generic kernel path is implemented merely
because constructor or functor examples pass. A required uncovered declaration-to-invocation path remains kernel work. A missing native
implementation remains a computational gap. Neither changes mathematical availability.
The contract owns the faithful projection and admission of the resulting primitive
boundaries, not a second evaluator: the kernel evaluates the complete checked body
including dependent arguments, intermediate results, substitution, projections and
grounded prerequisite closure, rejecting unsupported expression forms, unresolved aliases
or unregistered private computational leaves before native dispatch. Selection of an
operation follows the first explicit bindings on structural paths and their surviving-family
agreement or declared designation, with no provider order, priority or availability rule.
Only genuine admitted primitive calls with actual typed arguments cross the wire; derived
action/component requests and unregistered private leaves are rejected before invocation.

## Typed dependencies and exact endpoints

`input_ref(path)` refers to a caller-retained input occurrence at an exact path
in the original complete request. String steps select object fields and natural
indices select array positions. For example, `input_ref(["args", 2])` denotes
the original source slot of a lift request, and
`input_ref(["args", 4, 0])` denotes its first preceding output. The wire form is
`{"ctor":"inputRef","args":[["args",2]]}`. This uses a separate scope from
the zero-based result indices below; no input occupies a result index.

Only complete typed positions explicitly retained by the request producer are
available. The kernel rejects absent paths, changed complete types, and expired
owners. Arbitrary byte projections and a copied packet do not recover a retained
input. Input references may be used in call arguments and the final result
template wherever the independently fixed complete type permits them. Their
actual supplying session and dependent fields follow the retained occurrence.

For lift requests with positioned inputs, the source, base, selected action,
declared parameter leaves, preceding outputs, and supplied image slots have
their public request paths. The complete source/base and typed-map envelopes
also retain their declared endpoint positions. These references identify the
original inputs; they do not establish laws about their computed values.

Nodes are indexed from zero in array order. A call can reference only earlier
nodes; the final result template may reference any completed node. References can
occur inside ordinary public records, parameter arrays, diagrams and callable
frames. They denote complete results, not arbitrary field projections. Existing
published construction-field and defining-map interfaces remain the way to select
such data.

For example, after the selected public object-action calls at `X` and `Y`
occupy nodes zero and one, a leaf-to-kernel service call can reference those
selected image results. The public map interface must exist in the compatible
publication; its spelling is not a native-port assertion. The kernel evaluates
a derived action's checked body, or invokes its genuine admitted primitive,
only after reference resolution:

```python
from cas_port import map_data

# functor_id, parameters, X, Y and f_data are the independently selected inputs.
FX, FY = result_ref(0), result_ref(1)
map_operation = functor_id + "#map"
map_call = deferred_call(map_operation, functor_id + "#input", node(
    "apply", map_operation, parameters,
    node("map", node(functor_id, *parameters), map_data(X, Y, f_data)),
    FX, FX, FY, node("identity", FX, FX),
))
```

References resolve to actual results **with their typed dependencies**. Copying
only their JSON is insufficient. The kernel checks every referenced value at its
declared role, including parameters and complete endpoints. It retains the actual
typed occurrence and supplying live session. Equal JSON does not merge
independently owned results, and a final result supplied by backend B does not
acquire the returning leaf A's owner.

A template may assemble several results into a complete public record. Separate
opaque dependencies stay separate; they cannot be flattened to one arbitrary
owner or erased to make a later call dispatch. Their next consumption requires an
admitted implementation or representation bridge compatible with those owners.
A complete self-contained result without opaque dependencies remains portable.
New opaque literals supplied by the program's authoring leaf remain owned by that
live connection. A program cannot choose an owner through a serialized field.

A called implementation may itself return a deferred program. The same shared
service resolves it in a fresh reference scope before completing the outer node.
The program is never handed to an unrelated consumer as a recipe. A literal nested
`deferredData` inside a request/result template is malformed; express those
dependencies as nodes or let a called implementation return its own service reply.
`resultRef` is valid only in its own service program.

## Framing, failures and authority

The [JSON Schema](deferred.schema.json), Lean `DeferredData.decode` and Python
`deferred_computation` describe the control structure. The schema cannot express
the dynamic index bound; the decoders additionally enforce backward-only references.
They do not prove registry membership, parameter types, functor laws, result
equality, live-session validity or computational correctness.

| Case | Required treatment |
| --- | --- |
| Missing/extra control fields, self/forward/out-of-range reference or malformed reserved reference | Malformed service program. |
| Unknown or inadmissible operation/input pairing, or wrong parameter/role/endpoint after resolution | Reject the computational request; do not reinterpret the original mathematical question. |
| Valid published request with no implementation or compatible bridge | Computational gap. |
| Foreign, expired, stale or lost opaque owner | Unavailable computation; reject before native access, never replay or revive. |
| Failed, cancelled or worker-lost request | Atomically publish no partial result, export or binding; earlier valid managed state survives; external engine side effects are not assumed undone (feature 001 FR-030). |
| Well-framed but mathematically wrong returned data | Retain as untrusted computational data for independent checking. |

The constructor-centered implementation model lets a producer request existing
target constructors and retain their defining maps and selected comparisons. The
kernel interprets and composes those computations. A leaf need not implement an
interpreter for unrelated categorical recipes.

Native adaptations and optional private imports of other implementations are
permitted. Those choices have no semantic standing. Source isolation is a useful
diagnostic arrangement, not a rule on leaf internals, and optional shared code does
not close a missing generic kernel service.

This executable division reuses established prior art:
[Sage's functor API](https://doc.sagemath.org/html/en/reference/categories/sage/categories/functor.html)
separates object and morphism actions under common application machinery, while
[CAP's functor API](https://homalg-project.github.io/CAP_project/CAP/doc/chap5_mj.html)
supplies selected source and range images around a morphism action. Here formal
definitions and laws remain upstream. The deferred protocol is an engineering
mechanism for invoking existing published computational interfaces.
