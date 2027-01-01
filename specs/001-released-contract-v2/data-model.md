# Data Model: Core contract, protocol 3 migration

The [public-API composition requirement](../002-core-functorial-transport/spec.md)
governs every encoding here. Records and scoped references represent actual
public typed mathematical arguments/results or invocation controls. They
never carry an ancestral transport package or remembered constructor recipe.
The first core domain includes the finite/pointed constructor and map
interfaces of feature 002, not only a cardinality observation.

The frames are indexed in [contracts/protocol-2.md](contracts/protocol-2.md), and the
requirements of the specification state their exact fields. This file states the entities, their
fields, their validation and their states.

## Managed-state atomicity and lifetime

The protocol's managed scope is the live connection, its opaque values and their owners,
scoped references, exports, continuation tokens, and the kernel's checked session/result
publication. Its guarantee is atomic publication: a successful request publishes its complete
result, exports, checked bindings and owned resource references together; a failed, cancelled,
malformed or interrupted request publishes none of them and leaves earlier valid state intact.
FR-030 fixes the boundary. The protocol has no in-band cancellation frame: cancellation and
worker loss occur by kernel-side abandonment, discarding the request's exports, or closing and
reaping the leaf process. Closing or replacing a connection retires every opaque value, export
and continuation owned by it; stale, foreign or post-close references fail before native
access, and reconnecting never revives them. The guarantee does not assert that an external
engine's private internal or external side effects are rolled back by cancellation, failure or
process termination.

## Manifest (`leaves.json`)

| Entity | Fields (all required) | Validation |
| --- | --- | --- |
| Manifest, format 2 | `backends`, `registrations` | No other field; it stays admitted and makes no claims |
| Manifest, format 3 | `version`, `backends`, `claims`, `inProgress`, `extensions`, `routes`, `answers`, `registrations` | No other field; [docs/claims.md](../../docs/claims.md) and [feature 004](../004-claims/spec.md) define the entries |
| Backend | `name`, `command`, `args` | `name` unique; `args` strings |
| Registration | `operation`, `input`, `backend`, `preferredRoutes`, `category`, `version` | Exact port admitted at the declared category/version; `backend` declared |
| Category identity | Structural category expression below | Exact identity of the generated interface template; version is a nonnegative integer of a published supported domain |
| Preferred route | `name`, `receiver`, `route` | `route` nonempty; a surviving route of `name` on `receiver` |

### Structural category interface identity

The manifest category field identifies a published interface *template*, not a
particular runtime fibre or an engine type. Encode the actual
`CasCatalogue.CategoryExpr` and its arguments, using the identifiers already
published by lean-categories. The old proposed flat pair (kind,id) is
insufficient for constructor applications, refinements and family fibres.
Admission and export group the checked port data by CategoryExpr.syntacticEq, using its structural JSON encoding rather than reprStr as a semantic address.

The closed grammar is the following (each object has exactly the listed
fields; identifiers are nonempty registered strings; arrays are ordered).

| CategoryExpr constructor | Object fields |
| --- | --- |
| atom | {"kind":"atom","id":CategoryId} |
| opaque | {"kind":"opaque","id":CategoryId} |
| construct | {"kind":"construct","id":ConstructorId,"args":[ConstructorArg,...]} |
| familyApp | {"kind":"familyApp","id":CategoryFamilyId,"args":[ParameterExpr,...]} |
| familyTotal | {"kind":"familyTotal","id":CategoryFamilyId} |
| classifierTotal | {"kind":"classifierTotal","id":ClassifierId} |
| refine | {"kind":"refine","base":CategoryExpr,"id":ClassifierId} |

| ConstructorArg | Object fields |
| --- | --- |
| category | {"kind":"category","value":CategoryExpr} |
| object | {"kind":"object","id":ParameterId} |
| functor | {"kind":"functor","id":FunctorId} |

| ParameterExpr | Object fields |
| --- | --- |
| variable | {"kind":"variable","id":ParameterId} |
| apply | {"kind":"apply","id":ParameterOperationId,"args":[ParameterExpr]} |
| apply2 | {"kind":"apply2","id":ParameterOperationId,"args":[ParameterExpr,ParameterExpr]} |
| apply3 | {"kind":"apply3","id":ParameterOperationId,"args":[ParameterExpr,ParameterExpr,ParameterExpr]} |

These constructors mirror the actual mutually inductive types in
[Catalogue/Syntax.lean](https://github.com/dzackgarza/lean-categories/blob/main/LeanCategories/Catalogue/Syntax.lean).
Their identifiers, argument sorts, arity and dependencies are validated against
the actual pinned formal declarations. The decoder may reject malformed
structural syntax without a catalogue; membership in a published interface is
a separate semantic admission. A record whose only evidence is a printed Lean
expression cannot supply an interface identity. Pretty-printing remains an
optional documentation field, never an admission key. A family application
with parameter variables is the template; actual runtime parameter points
and maps are already in the operation-specific argument packet and are not
duplicated in the manifest.

For instance the published named Sets interface has identity
{"kind":"atom","id":"cat.sets"}; the constructor Core(Sets) has a construct
record containing that exact category argument at its actual published
constructor id. The existing category schema may also give a name to a
constructed expression; reuse its actual catalogue expression when exporting
or resolving a category name, not an invented atom representing its spelling.

Each generated categoryInterfaces entry publishes its structured expression,
existing typed member rows with ordered dependent parameters in their
signatures (the categoryFamilies and categoryConstructors records hold the
corresponding family/constructor parameters), and an array of supported
interface versions. The declaration-only publication has an empty version
array at each owner and is independently generated from the accepted
catalogue; no executable interface is inferred from those declarations. Each version has a natural number
and the exact operation/input-form pairs supported by the version's admitted
domain. These are derived from the corresponding version specification
and accepted formal rows, not independent mathematical definitions or
invented operation IDs. A new version may extend the domain without altering
an existing operation's interpretation. The admission step checks that the
manifest category, version, operation and input together are a published
combination. A family-wide input form is admissible only if the published
version actually supplies that domain. Version is not an execution preference,
cannot introduce a second semantic route and cannot make an unsupported
argument valid.

The exact publication projection is CasContract.InterfacePort.publication:
an object with categoryInterfaceVersion = 1 and categoryInterfaces, an array
of objects with expression and versions. Each version has version and ports;
each port has operation, input and signature. Signature is the description
of the already resolved typed callable, including the actual ordered
dependent parameters, domain restriction, result and codec layouts. It is
projected from the same payload that Manifest.admit returns, not separately
maintained or interpreted by the kernel. The metadata exporter attaches
entries at the actual structural owner (with role). The catalogue metadata
and the computational ports are distinct: a declaration is not evidence of
a released port. The kernel does not read generated JSON for admission.

The initial finite category release supplies at least the Sets, Core(Sets) and Cardinals
version domains actually exercised by the direct Lean computation. Add the
other category entries when their own formal interfaces and actual supported
domains exist. A release states only the categories that it exports. The source of
the version of a category is its specification in lean-categories, not the exporter guessing a version from the
number of registered ports.

## Generated category interface (`api/declared-ports.json`, key `categoryInterfaces`)

Field names are those of `categoryInterfaceVersion: 1` (research R8). Each entry MUST hold the
content below.

| Content | Meaning |
| --- | --- |
| Identity | Structural category expression, ordered parameter declarations and the selected interface version/domain |
| Object constructors | Object constructors with complete dependent signatures |
| Morphism constructors | Morphism constructors with endpoints |
| Operations | Operations at their actual domains, with input forms and result layouts |
| Functor actions | Immediate functor object and morphism actions, each with `structural` |
| Dependencies | Parameters, permitted choices, selected structures, comparisons, callable and lazy fields, subsequent uses |

`categoryConstructors` (constructors of categories) and `genericEntries` (families with no fixed
owner) are separate keys.

## Session entities (SDK)

| Entity | Fields | Lifetime |
| --- | --- | --- |
| Proxy | one public reference packet | One gateway frame |
| Gateway frame | request ID, scope ID, capture map | Expires on return, error, cancellation or suspension |
| Export | token, handler, ordered captures | Until `$cas.discard` of its request, its owner connection closing, or EOF |
| Continuation | token, generator, ordered captures | One resume; retired on close or owning connection loss, never reissued |
| Opaque value | owner connection, generation and native resource | Until explicit discard, its request scope ends where applicable, or its connection closes/fails; a stale or foreign reference is unavailable |
| NoImplementation | `operation`, `input` | Value sent to a generator |
| Decision packet | `Option Bool`: `some true`, `some false`, `none` | Value of a decision reply; `none` is the outcome `unknown` |

Request staging is atomic as FR-030 requires: no partial result, export, binding or owned
reference becomes visible on failure, cancellation or loss. Reconnecting starts a distinct
connection generation and never revives an earlier connection's resources.

## Continuation states

`suspended → resume_reserved → resuming → retired` (runtime contract §6). A retired token is
never reissued in its process. Closing the leaf or losing its worker connection retires every
outstanding continuation and opaque resource owned by that connection; a later reference from
another connection is unavailable and is never answered by replay (FR-030).

## Strata

The seven strata of FR-011. The outcome `unknown` of a decision is not a stratum (FR-012).

## Local test records (not committed)

| Record | Fields | Location |
| --- | --- | --- |
| Run log | every frame and SDK log line of the run | `tests/logs/<timestamp>-<rev>.log` |
| Timing record | `run`, `revision`, `environment`, `input`, `setup_s`, `call_s`, `teardown_s` | `tests/timing/records.jsonl` |
