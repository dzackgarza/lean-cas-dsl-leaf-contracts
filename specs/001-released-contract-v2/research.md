# Research: Released contract, protocol 2

**Historical source decisions.** This file preserves the original protocol-2
research and source locators. The accepted [core transport design](../002-core-functorial-transport/research.md)
supersedes R2's version choice and any residual-method or construction-history
interpretation: the planned sole release is `cas-computation/3`, with genuine
generated public primitive constructor addresses and actual dependent API
arguments. The [current specification](spec.md) and [core specification](../002-core-functorial-transport/spec.md)
state the required future behavior; no implementation completion is asserted.
R12's local raw captures remain historical inputs. The sole
[feedback specification](../000-feedback-loop/spec.md) applies the stronger
shared day-one/durable-history rule to current SC-002: existing T036 adopts
the complete selected-core producer at actual local callers before first
checks; T003 reuses it for the full harness; T035 retains full-profile
followthrough. No ignored local log is a publication claim.
All ten original R17 value-form obligations remain due. T021 and proposed
contract children T023–T034 must receive their exact formal/native dependencies
and complete owner-local decomposition in [tasks.md](tasks.md) at the following
planning gate. This specification does not claim those new task rows already
exist. The old task references below
remain source history rather than current whole-feature prerequisites.

Each entry states a decision, its source and its reason. Source state read on 2026-11-25:
this repository `main` `ef3771d`, integration branch head `dcb9a15` and local commit `a0417b0`;
the local worktree `v1-integration-20261106/lean-cas-dsl-leaf-contracts` (14 modified paths and
the untracked `python/cas_interfaces.py`); lean-cas-dsl `main` and its feature
`001-categorical-research-language`.

## R1. Where the work lands

**Decision**: recover the useful protocol-2 material from `a0417b0`, the historical integration
branch and local changes at the current contract owner, using one shared compatible Lean/Mathlib
tuple. The old branch/release ordering was selected to serve the old kernel's pins; that consumer
is now archived. There is no reason to port or complete that kernel before releasing this contract.
**Source**: current [cas-dsl constitution](https://github.com/dzackgarza/cas-dsl/blob/main/.specify/memory/constitution.md)
and its execution contract; RC10. The current direct Lean client and first real leaf are joint
consumers of the initial freeze.

## R2. One protocol

**Decision**: `cas-computation/2` exactly as in the runtime contract §3–§7. The v1 `Ready`
structure, `readyOf`, `capabilities`, `adapter_version` and the v1 `serve` signature are deleted.
**Source**: runtime contract §3 ("no automatic v1 downgrade"); constitution RC8.

## R3. Routine observations

**Decision**: keep the optional feature `routine-observations/1` of `a0417b0` unchanged.
**Source**: kernel T100 (the invoked routine as inert retained data through the SDK).

## R4. Manifest strictness

**Decision**: `backends`, `registrations`, and in each registration `preferredRoutes`, are
required arrays; every unknown field is malformed; a preferred route has a nonempty `route`.
**Source**: constitution RC8; runtime contract §3 (no field outside the grammar gains authority);
the decoder of `a0417b0` (rejects an empty route).
**Reason**: an ignored field such as `priority` hides an author's error; a default hides a
missing declaration.

## R5. The no-implementation slot in the SDK

**Decision**: `cas_session.NoImplementation` is a frozen value with `operation` and `input`. The
SDK sends it to the generator at the slot position in place of a `Proxy`. Before a reply is
written, the SDK walks its JSON and raises `ValueError` at any object whose `ctor` is
`noImplementation`. The Lean decoder admits that constructor only in the `results` of
`$cas.resume`.
**Source**: runtime contract §6; kernel T023; kernel C22.

## R6. Decision replies

**Decision**: a decision request is a property request or a request of a morphism into $\Omega$
(`obj.sets.truth_values`). The value of its reply is an `Option Bool` packet: `some true`, `some
false`, or `none` when the leaf cannot establish the answer. The kernel reports `none` as the
outcome `unknown`, distinct from every stratum; `assert P = unknown` holds on it. No `status`
value is added. In Python a handler returns `cas_session.decision(True)`, `decision(False)` or
`decision(None)`.
**Source**: kernel C6 (unknown is an inability, not a third truth value) and C13 (outcomes stay
distinct); kernel `tasks.md`, T302 (a predicate or property reply is true, false or unknown;
`unknown` is an outcome of its own; `assert P = unknown` holds when the provider answers that it
cannot decide), T113 (equality of retained values is a demand of a published predicate) and the
section "Upstream tasks" ("The three-valued reply of a decision is a shape of the reply in the
contract and the kernel (T302)"); kernel runtime contract §8
(the leaf statuses are `ok`, `suspended`, `unsupported` and `error`; an unknown status is
malformed); the kernel branch at `6808bc0` admits a property reply as the `Option Bool` packet
(`CasRuntime/Literal.lean:156-177`, `CasRuntime/PreparedRequest.lean:709-714`).
**Rejected**: a `status:"unknown"` frame mapped to `unavailable`. It adds a status that runtime
§8 does not have, and it merges the inability to establish an answer with process loss and engine
failure, which C13 keeps distinct.

## R7. Failure strata

**Decision**: seven strata: the six of `CasContract/Failure.lean` and `internal`, carried from
pull request #6 (`contract/semantic-ambiguity`). The failure table of `api/kernel-service.md`
uses the stratum names.
**Source**: runtime contract §8; constitution RC7.

## R8. Category-indexed interface

**Decision.** Keep the flat manifest registration and encode the actual
CategoryExpr with its constructor/family arguments. Registration includes the
computational version number. A receiver of surface notation may differ from
the owner of the actual callable: for example meth.cardinality resolves to the
action of fun.sets.cardinality, whose source is Core(Sets). Do not register the
receiver method as a second computation.

A formal catalogue is not by itself a versioned computational interface.
Enumerating existing operation and form names independently admits a cross
product, including mathematically invalid pairs and unsupported domains.
A version annotation on a category alone also cannot distinguish finite
extent cardinality from unrestricted cardinality on arbitrary sets. The
category specification determines the intended domains; the mathematical
owner supplies the actual restrictions and comparisons. For instance, a
finite symbolic subset supplies its actual Finset Symbols point and its
finite extent with the inclusion into Symbols, whereas Symbols itself is
infinite. The cardinality port at Core(Sets) applies to that finite extent.

**Implementation.** The generic Lean resolver retains the checked operation
family, input restriction and dependent result/layout, adding its category,
version and exact operation/input addresses to that same record.
CasContract.InterfacePort is the common typed wrapper. Manifest.admit checks
all registrations against the exact quadruple and returns the resolved
payloads atomically. The existing mathematical route resolver checks any
explicit preferred route in that context. The successor exports the same
checked ports using InterfacePort.publication; the declaration exporter
supplies the actual structural owners and full mathematical signatures.
The old archive-only address-enumeration probe is retired. The existing
export-api command independently publishes the accepted formal declarations
from the built contract checkout. The first concrete port descriptions
are established at the shared contract boundary and used by the direct
Lean client; a committed probe of the same descriptions supplies the
optional checked-port publication. No built surface kernel is required.
Both modes retain pinned source provenance and atomic output replacement. No parallel
version registry, guessed address cross product, JSON authority, or
backend-provided domain test is introduced.

The generated categoryInterfaces array groups every accepted formal
entry at its structural owner, and, when supplied, the shared checked
ports by the structural category expression and version. A declaration-only
snapshot has empty versions, not guessed support. Each port has its exact
operation, input and checked signature. The formal entry metadata includes
all accepted mathematics at the corresponding owner, including operations
not yet computationally realized. A version is published only with its
complete specified computational domain; a later supported version retains
earlier ports, and registration versions do not rank overlapping providers.
The load-time SDK view consumes the same structured expression and port
rows. Regenerate the declaration snapshot during interface specification.
The actual checked-port publication and the first real Lean/leaf call
are required for T019, not prerequisites to publishing declarations.

### T005 typed supplier: exact derivation and version domains

The port supplier is generated from the pinned catalogue, but its typed payload and its version
domain each have exactly one owner, and neither is a literal supplied by a test or a produced
table.

**Payload.** The cardinality presentation is a method, not an operation. `meth.cardinality` is a
`MethodEntry` (`LeanCategories/Catalogue/Registry/Entry.lean:62-71`) with `name := "cardinality"`,
`owner := Foundation.Sets`, `functor := FunctorId.setsCardinality` and `shape := .isoInvariant`
(`LeanCategories/Catalogue/Semantics/Foundation/Cardinality.lean:154-156`). Its functor is
`fun.sets.cardinality` (`Cardinality.lean:41`), registered with source `Constructed.CoreSets` and
target `Foundation.Cardinality.Cardinals`, declaration
`CasCatalogue.Foundation.Cardinality.setsCardinality` and its realization
(`Cardinality.lean:143-148`). The actual callable is
`setsCardinality : coreSetsCategory ⥤ cardinalsCategory`, i.e. `Core(Sets) ⥤ Disc(Card)`
(`Cardinality.lean:82-83`). The port payload is that resolved functor action together with the
checked input object (`ObjectEntry`, `Entry.lean:172-224`), not a pair of declaration names.
`OperationEntry` (`Entry.lean:366-379`) is one typed source among several: `MethodEntry`,
`FunctorEntry` (`Entry.lean:518-533`) and `ObjectEntry` are equally typed, and no `cardinality`
`OperationEntry` is to be added to the catalogue or synthesized in this repository.

**Versions.** Each input form's supported domain is read from its category-local specification,
not from the exporter and not from a test literal. For the initial finite release, `obj.sets.fin`
is supported at Sets version 1 and `obj.sets.integers` at Sets version 2, per
`dzackgarza/lean-cas-dsl-leaves@d6917c52` `specs/001-sets/spec.md`: the `@0` and `@1` rows at
lines 42 and 55 with the Version 1 section at 134-138 ("Extend version 0 to `Fin(n)` ..."), and
the `@2` row at line 68 with the Version 2 section at 140-144. The same specification states the
port boundary at lines 122 and 124: `Fin(n)`, the terminal and truth objects and the power-object
classifiers are formal prerequisites at `@0`; cardinality belongs to Core(Sets) and its input is
the actual finite extent presentation, and no unrestricted cardinality port is claimed. The
declaration-only `api/declared-ports.json` publishes empty `versions` arrays for every category
interface and cannot be the version source. A version literal in a test is not evidence of the
published domain: the test follows the decision, not the reverse.

**Routes.** A preferred route is registration data: `PreferredRoute` carries `name`, `receiver`
and `route` as strings (`CasContract/Registration.lean:18-22`), and its decoder only checks the
JSON types and a nonempty route (`Registration.lean:78-86`). Semantic route checking therefore
begins with an explicit conversion decision at the public boundary, not with a string comparison:

1. `receiver` is the identifier of a registered named category. It resolves to that entry's exact
   `CategoryExpr` (`NamedCategoryEntry`, `Entry.lean:482-493`); an unknown identifier rejects the
   registration.
2. every ordered `route` label decodes to an `EdgeRef` (`Entry.lean:43-49`), retaining all three
   forms: `functor id` for a registered functor, `classifierForget id` for a registered classifier,
   and `constructMap ctor inner` for a registered constructor applied to a recursively decoded
   inner label. Every identity must exist in the semantic state (`functor?`, `classifier?`,
   `constructor?`); an unknown or malformed identity rejects.
3. each decoded step must name an actual structural edge leaving the current expression
   (`SemanticState.edgesFrom`); otherwise the registration rejects. The walk supplies the route
   target and the ordered `StructuralEdge`s.
4. `SemanticState.isFirstOperationBindingRoute` (`Semantic.lean:1800-1806`) then checks the
   resulting `Route`; it applies `routeEdges?` (`Semantic.lean:1781-1789`) itself to revalidate the
   steps, and requires a nonempty `operationBindings` entry at the target (`Semantic.lean:207-213`)
   with none at any proper prefix. No second resolver, no label-string comparison and no
   conversion role for `routeEdges?` is introduced.

`fun.sets.cardinality` is an operation address, not a route name: there is no `cardinality`
operation binding, so a route named `cardinality` can never survive. The separating examples are:

- positive: `fun.groups.monoid` is `FunctorId.groupsMonoid` (`Ports.lean:48`), with
  `GroupsMonoidExpr : FunctorExpr Groups Monoids` (`Ports.lean:62`), the callable
  `groupsMonoid : Groups ⟶ Monoids` (`Ports.lean:78`) and the structural registration
  `{ source := Groups, target := Monoids, structural := true }` (`Ports.lean:145-149`). The target
  binds `·` as `op.monoids.mul` (`MonoidOperations.lean:84-86`), and a group inherits the monoid
  operations through that forgetful functor (`MonoidOperations.lean:27`).
- shadow negative: `cat.rings` binds `·` directly, and every rings→monoids route is rejected while
  that binding stands (`OperationBindingTests.lean:29-36`).

A generated table of functor names is not this relation.

**Boundary.** T005 stays contract-local: it adds no `Symbols@0` prerequisite, does not assert
cas-dsl's publication atomicity, and does not claim consumer acceptance. Its target and
acceptance (the public `cas-peer manifest` cases of tasks.md T005) are unchanged.

## R9. Structural flag

**Decision**: `tools/export_declared_ports.lean` writes `structural` (boolean) on each row of the
key `functors` and on each immediate functor action of a category interface, read from the
field `structural` of the lean-categories functor row.
**Source**: research record "scaffolding" (field at `LeanCategories/Catalogue/Registry/Entry.lean:519`;
exported only inside `registeredMetadata` by `tools/export_declared_ports.lean:103-115`); kernel
plan, "Computational milestones" (historical evidence; not a total implementation order).

## R10. Language interface and help

**Decision**: preserve the public interface/help exports of the previous plan, but generate them
from the actual successor surface-language interface when that exists. The old command
`#cas_export_interface` in `CasTools/InterfaceExport.lean` was an archived implementation choice,
not a prerequisite for exporting typed category data. Export that data directly from the pinned
accepted mathematical catalogue. Keep the public-only generated documentation and actual
preferred-route interface. Do not invent a parser or reconstitute the old kernel to run an exporter.

## R11. Protocol peer

**Decision**: two peers. `cas-peer` (Lean, `peer/Driver.lean`) drives a leaf process from a
scenario with the codecs of `CasContract.Port`; it tests the SDK and the example leaves.
`peer/protocol_peer.py` (SDK) answers a kernel from a scenario file named in `peer/leaves.json`;
kernel engineers use it for kernel T017–T023 and T027. Scenario values are opaque JSON.
**Source**: kernel C22 ("a protocol peer or an empty set of registrations"); constitution RC13.

## R12. Test harness, logs and timing

**Decision**: `pytest` as a dev dependency in `pyproject.toml`, run by
`uv run --frozen pytest tests/contract`. `tests/conftest.py` writes one log per run to
`tests/logs/<UTC timestamp>-<short revision>.log` and appends one JSON line per test to
`tests/timing/records.jsonl` with `run`, `revision`, `environment` (Python, Lean, host),
`input` (test and scenario), and `setup_s`, `call_s`, `teardown_s`. Both are local diagnostics, not tracked artifacts. Retain useful summaries of observed costs only.
**Source**: constitution RC17, RC18; kernel FR-043.

## R13. Release

**Decision**: freeze the common typed protocol at the actual first finite Sets/Cardinals computation
through the real Lean client and native leaf. Reuse the existing length-framed stdio protocol and
Lean process handles; do not introduce a separate host or duplicate SDK. Test the advertised common
protocol facilities, lifecycle and actual continuation before publishing and pinning the release.
Later compatible category-domain additions do not require a new transport; incompatible changes
require an explicit release. The old forced `v2.0.0` at kernel F / `v2.0.1` after T352 sequence is
superseded. A tag alone does not establish a freeze.
**Source**: RC10 and current cas-dsl execution contract; user-directed contract-first development.

## R14. Where tier 1 runs

**Decision**: `just test` runs tier 1; `just test-push` runs it before a push, after the static
scans; CI runs it after `just setup`.
**Source**: constitution RC15 (commit checks fast; long runs at milestones).

## R15. `CasContract` builds without Mathlib

**Decision:** framing and byte transport remain Lean-core mechanisms; the
manifest's structural category identity uses the actual catalogue syntax
through CasContract.CategoryIdentity and Registration. Therefore the typed
contract imports the pinned formal catalogue syntax, not an independent
category model. Build the compatible formal dependency before generating
the public declarations or checking the typed codec. The language-neutral
wire implementation does not need to embed Lean or Mathlib in a backend.

## R16. The kernel has its own protocol peers

**Decision**: the kernel checks of kernel T017–T023 and T027 may use the kernel's own protocol
peers or `peer/protocol_peer.py` of this repository; both are protocol peers under kernel C22.
This repository's peers are the counterpart of its own contract tests and a published peer for
kernel engineers; they are not a precondition of a kernel task other than through the frames of
T003–T013.
**Source**: the kernel branch at `6808bc0` holds protocol peers in `scripts/probes/`
(`protocol_v2_peer.py`, `kernel_session_peer.py`, `kernel_predicate_peer.py`,
`kernel_suspension_peer.py` and others); kernel `tasks.md`, T027 (no peer of `scripts/probes/`
has a fault mode, and T027 ports the fault peer) and T127 (a kernel check with
`kernel_session_peer.py` and with the empty manifest);
kernel C22 ("a protocol peer or an empty set of registrations").

## R17. Value forms of category data

**Decision**: FR-025 declares the forms of issue #14 from the declarations of lean-categories and
the protocol grammar. A declared object whose declaration is a native inductive type uses its
native constructor packets, as the `Option Bool` packet of R6 does. Every other value is a
registered morphism or inclusion row applied to registered points. Four kinds use an upstream
declaration that has its issue and its task, which the workstream of T021 finishes first in
lean-categories, as a formalization author: subsets (#191, lean-categories 001 T013),
binders (#190, T027), product legs (#187, T031) and element operations (#193, T005). The requirement is the actual accepted declaration for each demanded domain, not the existence
of an issue. All ten forms remain due; only their actual dependencies precede a category workload.
**Source**: issue #14 (evidence with the lean-categories rows at `3bc32d03`); constitution RC1,
RC3, RC8; kernel spec FR-125; lean-cas-dsl-leaves `DEFECTS.md`, last three sections.

## R18. `main` on the Mathlib of the pinned lean-categories revision

**Decision**: `main` builds in the research image on the toolchain and the Mathlib of the
lean-categories revision that `lakefile.lean` names at a full commit (FR-026; feature 002 CT-10,
task T020). Mathlib reaches the workspace through `require lean_categories ... @ "<commit>"`;
`lake update lean_categories` moves `lake-manifest.json` to the Mathlib revision that this
lean-categories revision locks, and `lake exe cache get` fetches its build. The revision changes
only by a task that names the new one. The lakefile gets no direct `require mathlib`: the typed
category codec imports the formal catalogue syntax (R15), and the declaration exporter imports the
actual catalogue through lean-categories. CI runs `just test-ci` in the image on that pinned tuple,
as lean-categories 9411e36fc12f88821f7fba2804f69616d6590661 `.github/workflows/ci.yml` does.
**Source**: issue #12; cas-dsl roadmap v1.3 (one Lean toolchain in all repositories); feature 002
records/v1.1.md section T020; lean-categories 9411e36 `lean-toolchain` and `lake-manifest.json`.
**Rejected**: following the image's toolchain and Mathlib through `@ "main"`, because the manifest
then moves with every image and with lean-categories `main`, and the formalization and the contract
no longer share one Mathlib.
