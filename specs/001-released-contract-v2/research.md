# Research: Released contract, protocol 2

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

**Category-version encoding decision**: extend each flat registration with `category` (the
structural CategoryExpr identity specified in the data model) and `version` (the nonnegative integer of its published
supported domain). Keep operation/input/backend addresses and route designations unchanged.
An engine can realize several categories and domains, so neither backend version nor operation
identity alone identifies the supported category interface. Grouping registrations in new nested
manifest objects would replace the existing addressing and decoding for no added mathematical
information. Keep the explicit category/version metadata and check it against the generated
interface, without a dispatch rank or backend-directed semantics. This is the intended pre-freeze
schema change: the published snapshot does not yet contain `categoryInterfaces`, and its existing
codec does not accept these fields. Update the owner schema, Lean codec,
bindings, manifests, generated interface and negative admission tests together.

The local exporter actually groups by CategoryExpr.syntacticEq and publishes reprStr expression;
a flat kind/id key was insufficient for parameterized and constructed categories. Encode that
actual inductive syntax structurally as specified in the data model. Do not change its equality
criterion or define another category model.

**Decision**: keep the grouping design of the local worktree: the generated key `categoryInterfaces`
(`categoryInterfaceVersion: 1`) groups complete rows by declared owner; polymorphic families
stay in `genericEntries`; `categoryConstructors` stays separate. `cas_interfaces.load_interfaces`
derives category, constructor, call and result helpers from that JSON at load time. No second
code generator exists.
**Source**: kernel T028 and FR-025; constitution RC3; the existing unpublished work of the local
worktree (`api/README.md` diff, `python/cas_interfaces.py`).
**Reason**: a load-time view of the generated file follows every regeneration with no step
between them.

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

**Decision**: the protocol library, the peer `cas-peer` and the SDK need no Mathlib build. The
modules `CasContract/Port.lean`, `Registration.lean` and `Failure.lean` import only Lean core
(`Lean.Data.Json`, `Lean.Exception`) and each other; `AxiomAudit.lean` imports `CasContract` and
Lean core. The package's `require lean_categories` (`lakefile.lean`) serves only the exporter
adapters `tools/export_declared_ports.lean` and `tools/export_admission_addresses.lean`, which
import `LeanCategories.Catalogue` and must run against the actual pinned mathematical environment (R10). So `lake build
CasContract` and `lake build cas-peer` compile no Mathlib module; Lake still resolves
`lean_categories` and its Mathlib in the workspace manifest.
**Source**: the imports of those files and `lakefile.lean` on `main` and on
`integration/kernel-v1-20261106`, read on 2026-11-25.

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

## R18. `main` on the Mathlib of the research image

**Decision**: `main` follows the research image (FR-026, task T022). `lean-toolchain` names the
toolchain that the image records. Mathlib reaches the workspace through `require lean_categories
... @ "main"`, whose lakefile requires `mathlib` at `master`; `lake update lean_categories` moves
`lake-manifest.json` to the Mathlib revision that lean-categories `main` locks, which follows the
image (lean-categories #142, closed 2026-11-13). The lakefile gets no direct `require mathlib`:
`CasContract` imports Lean core only (R15), and the exporter adapters import Mathlib through
lean-categories.
**Source**: issue #12 and its comment of 2026-11-12 (`import Mathlib` elaborates in the image;
the manifest of `521bc14` names `5d0d3c0c77`, not the head); commits `521bc14` and `ef3771d` (the
manifest follows the lean-categories lock); kernel issue #90 (the Lean repositories of the
programme follow the one Mathlib of the image; a checkout whose pin disagrees fails the image's
check).

