# Feature Specification: Core contract, protocol 3 migration

> **Task numbers.** A task number of this feature that is not in [tasks.md](tasks.md) is a former task. [replaced-tasks.md](replaced-tasks.md) states which items of the category catalogue hold its content and in which scope they are done, or its successor. The order and the number of the tasks are those of [tasks.md](tasks.md) and not those of this document.

This feature states the requirements of the protocol `cas-computation/3`. They are met by the tasks of several features. The frames, sessions and the first published revision belong to the [core transport feature](../002-core-functorial-transport/spec.md), exact values, described inputs and returned-value transfer to [feature 003](../003-slice-ports/spec.md), and the claims of a manifest to [feature 004](../004-claims/spec.md); these are version 1. The [tasks of this feature](tasks.md) are the milestones v2.13 to v2.15: the timing records, the services that version 1 does not use, and the public documents. The value forms of a category belong to the feature of its version. The table in [plan.md](plan.md#requirements-and-their-tasks) names the owner of each requirement.

**Feature Branch**: `001-released-contract-v2` (work is committed on `main`)
**Created**: 2026-11-25
**Status**: The [original image build T022](https://github.com/dzackgarza/lean-cas-dsl-leaf-contracts/commit/ba1135e40ab2d352a4bb82e19ee4658bdb959256) of v2.13 is complete. The remaining work of v2.13 through v2.15 follows version 1.
Authority: [#1](https://github.com/dzackgarza/lean-cas-dsl-leaf-contracts/issues/1)
**Governing text**: [constitution](../../.specify/memory/constitution.md) (RC1–RC19), the current
[kernel constitution][KC] and [execution contract][KR]. The archived kernel is historical evidence,
not a consumer to implement or a source of current task dependencies. Older C-number and T-number
references in retained protocol requirements below refer to historical provenance, not current gates.

**Input**: the actual mathematical interfaces and category-version domains selected by cas-dsl,
starting with the finite sets and their cardinal numbers. Every specified service of the protocol is
completed here; the ten value forms of issue #14 are tasks of features 006 to 009, at the domains that
need them.

## User Scenarios & Testing *(mandatory)*

### User Story 1 — A leaf author writes a category implementation from this repository alone (Priority: P1)

A public-only author receives this repository, the accepted catalogue and backend resources.
The author reads the category interface of `cat.sets`, writes object and morphism constructors,
operations at their actual domains and immediate functor actions as glue over an established
engine, registers them in `leaves.json`, and runs them through the SDK. The author asks the
kernel for an operation of another category and receives either its result or the
no-implementation outcome, and continues under its own control logic.

**Why this priority**: every computed answer of the programme comes from category
implementations (kernel C22, C23), and an implementation sees nothing but this contract.

**Independent Test**: from a clean checkout of a release commit, with no kernel source on the
host, the quickstart example implementation of a category starts, negotiates, answers a
request, returns a deferred program, suspends, resumes with one result slot and one
`noImplementation` slot, and exports a callable, against the protocol peer.

**Acceptance Scenarios**:

1. **Given** the generated interface, **When** the author calls
   `cas_interfaces.load_interfaces(...).category({"kind": "atom", "id": "cat.sets"})`, **Then** it returns the object and
   morphism constructors, operations at their actual domains, immediate functor actions with
   their structural flags, and complete dependent signatures of `cat.sets`, without reading any
   kernel file.
2. **Given** a generator handler that suspends with two child calls, **When** the peer resumes
   it with a result for the first child and `{"ctor":"noImplementation","args":["<op>","<input>"]}`
   for the second, **Then** the generator receives a proxy and a `NoImplementation` value that
   names that operation and input, and its next reply is admitted.
3. **Given** a handler that returns a reply containing the constructor `noImplementation`,
   **When** the SDK writes the reply, **Then** the SDK raises before writing and no frame is sent.
4. **Given** a manifest of either format with a field `priority`, a missing array of its format or
   an empty route, **When** it is decoded, **Then** decoding fails as malformed and
   names the field.
5. **Given** a registration at a category used by a public method composition, **When** it
   receives a primitive method request, **Then** every declared argument is the actual
   output of a public source API or an explicit public typed parameter. The generic kernel
   evaluates the accepted composition; no residual transport descriptors or construction
   history supply a target constructor's inputs.
6. **Given** a registration of a functor's map action, **When** it receives a request, **Then**
   the request carries the complete source arrow and both already computed image endpoints.

---

### User Story 2 — A kernel engineer checks the kernel against the published contract (Priority: P1)

A kernel engineer checks framing, negotiation, references, export invocation, reply admission,
deferred programs, suspension, discard and outcome mapping of the kernel (kernel T017–T023,
T027) against the published contract. The check uses the protocol peer of this repository or an
empty manifest, and no computed mathematical value (kernel C22).

**Why this priority**: every advertised generic feature must work;
negotiation alone proves none of them (runtime contract §3).

**Independent Test**: the kernel's transport starts `peer/protocol_peer.py` with a scenario file,
and every frame that the kernel sends is compared with the frame that the scenario prescribes.

**Acceptance Scenarios**:

1. **Given** a peer whose `ready` frame lacks `suspend-resume/2`, **When** the kernel negotiates,
   **Then** the outcome is `unavailable` with reason `incompatible_protocol` and no request is sent.
2. **Given** a scenario that replies `suspended` with two children, **When** the kernel resumes,
   **Then** the `$cas.resume` frame has capture slots `0..c-1` and result slots `c..c+n-1` in
   child order, and a child with no eligible realization holds the `noImplementation` slot.
3. **Given** a scenario reply that omits a mandatory field, **When** the kernel admits it,
   **Then** the outcome is `malformed` and nothing of the reply is staged.
4. **Given** a decision request (a predicate or a property), **When** the peer replies with the
   value `some true`, `some false` or `none` of an `Option Bool` packet, **Then** the kernel
   retains a truth value for the first two and the outcome `unknown` for the third, and no stratum
   for any of the three.

---

### User Story 3 — An independent assessor replaces a provider (Priority: P2)

An assessor removes one registration of an operation and installs another provider for the same
operation and input form, on an unchanged question and consumer. The assessor needs the
contract to keep each outcome distinct and to give no route or priority to either provider.

**Why this priority**: provider replacement trials follow functionality (kernel C21), but they
consume this contract unchanged (kernel C12).

**Independent Test**: two manifests that differ only in the backend of one registration are
both admitted; a manifest with both registrations is admitted and the selection outcome is
`ambiguousRealization`.

**Acceptance Scenarios**:

1. **Given** two registrations of one operation at one input form, **When** both are admitted,
   **Then** the contract defines no order, priority or retry between them.
2. **Given** the same two manifests and one request, **When** `cas-peer call` makes the call,
   **Then** the first two give the value of their one backend, and the manifest with both ends
   with `ambiguousRealization`.
3. **Given** a provider that answers well-framed wrong data, **When** the reply is admitted,
   **Then** no stratum names it wrong; the data is retained for independent assessment.

### Edge Cases

| Situation | Required behaviour | Source |
| --- | --- | --- |
| A frame with extra control field | `malformed` | Runtime contract §3, §8 |
| A `ready` frame with an extra feature string | Accepted; the string is ignored | Runtime contract §3 |
| A second resume of one continuation | The leaf answers `error`, which is `unavailable`; the token is one-use | Runtime contract §6 |
| An empty child group in a suspension | `malformed` | Runtime contract §6 |
| A `resultRef` to itself or a later node | `malformed` | `api/kernel-service.md` |
| A child of a `deferredData` program with no realization | The parent request has `noImplementation` naming the child operation | Runtime contract §6; kernel T022 |
| A child failure other than no implementation, or child loss | The suspension chain retires; no substitute result | Runtime contract §6 |
| A failed, cancelled or worker-lost request | No partial result, export or binding is published; earlier valid managed state survives | FR-030; C13 |
| Closing or replacing a leaf connection | Its opaque values, exports and continuations are retired; later or foreign references fail `unavailable` without native access or replay | FR-030; C13 |
| A mixed-engine composition | Actual typed values and public comparisons cross the boundary; foreign handles, private layouts and provider conversion are rejected | FR-031; feature 002 T008/C10 |
| A decision request answered by a value that is not an `Option Bool` packet | `malformed` | FR-012 |
| A `status` other than `ok`, `suspended`, `unsupported` or `error` | `malformed` | Runtime contract §8 |
| A lost reply after a resume is sent | The resume right is consumed; no resend | Runtime contract §6, §7 |

## Requirements *(mandatory)*

### Functional Requirements

- **FR-001 — Framing.** A frame MUST be the ASCII decimal UTF-8 byte length of its payload, a
  newline, and one JSON value. Standard output of a leaf carries frames only; standard error is
  diagnostic. *Kernel consumer: T017.*
- **FR-002 — Negotiation.** A leaf MUST first write exactly
  `{"op":"ready","protocol":3,"contract":"cas-computation/3","features":[...],"backend":...,"backend_version":...}`
  with the features `scoped-values/2`, `deferred/2`, `suspend-resume/2` and
  `export-capture-frames/2`. Extra feature strings are ignored; extra fields are malformed, except the
  field of FR-013 in `hello` and in its acknowledgement. The kernel sends `{"op":"hello","protocol":3,"contract":"cas-computation/3"}` and the leaf
  acknowledges with the same fields and `"status":"ok"`. Before the acknowledgement only
  negotiation or shutdown may occur. Shutdown closes the leaf's input stream and reaps the
  process; it is not an additional framed message. A missing or incompatible negotiation is `unavailable` with
  reason `incompatible_protocol`. No v1/v2 negotiation, legacy field or downgrade exists. Unchanged feature strings retain their own facility versions. *T017.*
- **FR-003 — Requests.** An ordinary request MUST have exactly `protocol`, `request_id`, `op`,
  `input`, `args` and `scope_id`. Request IDs are nonnegative, increase on a connection and are
  never reused. `op` and `input` are admitted published addresses; `args` keeps the complete
  operation-specific grammar. *T017.*
- **FR-004 — Manifest.** A manifest `leaves.json` has format 3 or format 2. A manifest of format 3
  has the field `version` with the value 3 and makes claims; its eight fields, its admission and its
  messages are specified in [docs/claims.md](../../docs/claims.md) and
  [feature 004](../004-claims/spec.md). A manifest without the field `version` has format 2. It stays
  admitted and makes no claims. The rest of this requirement states format 2, and the entries of
  `backends` and `registrations`, which both formats share. A manifest of format 2 MUST have exactly the root arrays `backends` and
  `registrations`. A backend has `name`, `command` and `args`; a registration has `operation`,
  `input`, `backend`, `preferredRoutes`, `category` and `version`. `category` is the structurally encoded category-interface template specified in the data model (the actual CategoryExpr, not a printed Lean expression or an unqualified kind/id pair);
  `version` is a nonnegative integer identifying the published supported domain for that category.
  Check the category/version and exact operation/input port against the same resolved typed Lean data used to generate the interface,
  not against a backend version or arbitrary backend preference. Every field is required; an unknown field is
  malformed. An empty `preferredRoutes` array declares no preference. Each preferred route has
  `name`, `receiver` and a nonempty `route` of structural edge labels; a route that is not a
  surviving route rejects the registration; conflicting admitted
  preferences are not ranked (constitution RC6). The parser reports structural/wire failures as `malformed`;
  a well-formed manifest rejected by semantic admission reports `invalid`, names the invalid
  registration with its `registrations[index]: ` diagnostic, and is admitted all or none: no
  registration of the manifest is admitted (issue #1). *T017, T028.*
- **FR-005 — Exact references.** `inputRef(path)` addresses the original request at a complete
  prepared role by string fields and nonnegative indices. `resultRef(index)` addresses an earlier
  completed node of the same deferred group, never itself, a later node or an out-of-range node.
  `scopeRef(slot)` addresses a kernel-issued slot of the current invocation or resume scope. The
  graph controls are `$cas.project` with `value`, `field` and `$cas.apply` with `value`,
  `arguments`. No raw foreign token crosses a scope. *T018.*
- **FR-006 — Replies and whole-response admission.** A successful immediate reply MUST have
  exactly `protocol`, `request_id`, `status:"ok"`, `value` and `exports`, where `protocol` is 3 as in
  every frame after the opening exchange. Each newly introduced token occurs
  once in `exports` with its ordered captures. The kernel validates the entire joint result,
  scopes, exports and owners before it stages any field; an omitted mandatory field is
  `malformed`, never a default or an inferred choice. Structural admission establishes no law
  and no correctness. *T021.*
- **FR-007 — Export invocation.** `$cas.invoke_export` MUST have exactly `protocol`,
  `request_id`, `op`, `scope_id`, `token`, `captures` and `context`. `captures` is
  `scopeRef(0)…scopeRef(c−1)` in declared capture order. A `published` context has `operation`,
  `input` and the seven-field `apply` packet with the token at its callable position; a
  `dependent` context has `prepared_role`, `parameters`, `bindings`, `arguments`,
  `argument_layouts` and `result_layout`. The SDK binds captures in an invocation-local frame that
  expires on return, error or suspension. *T020.*
- **FR-008 — Discard.** `$cas.discard` MUST have exactly `protocol`, `request_id`, `op` and
  `discard_request_id`; the acknowledgement is
  `{"protocol":3,"request_id":…,"status":"ok","disposed":true}`.
  It revokes only the leases and continuations that the discarded request introduced. *T021.*
- **FR-009 — Deferred programs.** A leaf MAY return `{"ctor":"deferredData","args":[calls,template]}`
  as the `value` of an ordinary reply. Each call has exactly `op`, `input`, `args`, or is a graph
  control. References are backward only. A literal nested `deferredData` is malformed. A child
  whose operation has no eligible realization gives the parent request the `noImplementation`
  outcome that names the child operation. *T022.*
- **FR-010 — Adaptive suspension and resume.** A suspended reply MUST have exactly `protocol`, `request_id`,
  `status:"suspended"`, `continuation`, `captures`, `calls` (finite, nonempty) and `exports`. The
  resume has exactly `protocol`, `request_id`, `op:"$cas.resume"`, `continuation`, `scope_id`,
  `captures` and `results`; capture `i` is slot `i`, child `j` is slot `c+j`. A child with no
  eligible realization holds `{"ctor":"noImplementation","args":["<op>","<input>"]}` with the
  child's `op` and `input`; the chain continues. `noImplementation` is reserved: only the caller
  of a backend (the kernel or `cas-peer call`) writes it, and a leaf reply that contains it is `malformed`. The SDK sends the generator a
  `cas_session.NoImplementation(operation, input)` value at that position. A continuation token
  is one-use. *T023.*
- **FR-011 — Failure strata.** `CasContract.Failure` MUST have exactly the strata `invalid`,
  `semanticAmbiguity`, `noImplementation`, `ambiguousRealization`, `unavailable`, `malformed` and
  `internal`. A leaf `status:"error"` with `kind` and `message` maps to `unavailable`;
  `status:"unsupported"` with the exact `op` maps to `noImplementation` for that operation; an
  exception without a tag in the program of the caller is `internal`; unknown or mismatched statuses, fields,
  scopes or captures are `malformed`. *T027.*
- **FR-012 — Decision replies.** A decision request is a property request, or a request of a
  morphism whose target is the truth-value object $\Omega$ (`obj.sets.truth_values`). The value
  that its reply supplies (directly, or through a deferred program or a resumed suspension) MUST
  be an `Option Bool` packet:
  `{"ctor":"some","args":[{"ctor":"true","args":[]}]}`,
  `{"ctor":"some","args":[{"ctor":"false","args":[]}]}`, or `{"ctor":"none","args":[]}` when the
  leaf cannot establish the answer. The kernel maps `none` to the outcome `unknown`, which is not a
  third truth value (kernel C6) and is distinct from every stratum (kernel C13), so that
  `assert P = unknown` holds on it. No `status` value is added. Any other value of a decision
  reply is `malformed`. *T302, T113.*
- **FR-013 — Routine observations.** The feature `routine-observations/1` is optional. The kernel
  requests it in `hello` only when the leaf advertised it. The request is the additional field
  `"routine_observations": true` of `hello`. The leaf acknowledges it with the same additional field
  and the value `true`. If the leaf did not advertise the feature, neither frame has the field. After
  the request each successful, deferred or suspended
  reply MUST have the field `routines`, a list. An entry has exactly the fields `role`, `module`,
  `qualified_name`, `code_sha256`, `source` and `documentation`. `role` is `"entrypoint"` for the
  handler or `"delegated"` for a call of `invoke_routine`. `module` and `qualified_name` are nonempty
  strings. `code_sha256` is `null` or 64 lowercase hexadecimal digits. `source` is `null` or has exactly
  `path` (a nonempty string), `first_line` (a positive integer), `sha256` (64 lowercase hexadecimal
  digits) and `text` (a nonempty string). `documentation` is `null` or a string. Another entry is
  `malformed`. Without the request the field is absent. Observations are inert data with no authority. *T100.*
- **FR-014 — Generated category-indexed interface.** The exporter MUST publish, for each
  category: object constructors, morphism constructors, operations at their actual domains,
  immediate functor object and morphism actions, and for each the complete ordered dependent
  parameters, permitted choices, selected structures, comparisons, callable and lazy fields,
  result layout and subsequent uses. Constructors of categories stay in a separate list. The
  generated files are never edited by hand. Publish the selected category/family interface version,
  parameters, supported input domains and exact registration addresses; versioning must not alter
  mathematical meaning. The callable publication/admission must distinguish genuine
  independently declared primitives from derived action identities. A recursive action or
  constructor path does not create a native registration; derived bodies evaluate through
  the common checked interpreter into actual primitive arguments. Generated signatures are
  faithful projections of accepted formal declarations; no wire schema, version label,
  codec or backend convention defines, narrows or reinterprets mathematics. A missing
  formal declaration or comparison goes to lean-categories before generation.
  *Kernel T001–T004.*
- **FR-015 — Structural flag.** Each functor row of the generated catalogue MUST carry
  `structural` as a first-class boolean field, read from the lean-categories row, beside its
  source and target. The flag is not only inside `registeredMetadata`. *T028; computational
  milestone order (kernel plan, "Computational milestones").*
- **FR-016 — SDK category helpers.** `cas_interfaces.load_interfaces(path)` MUST give direct
  access to a category's signatures and build its constructor, call and result packets from the
  generated interface, with explicit dependent descriptors where Python types cannot express a
  dependency. It defines no wire codec and chooses no realization. *T028.*
- **FR-017 — Public composition at the method boundary.** A derived method denotes
  the accepted composite of public source operations and the target operation. The common
  kernel evaluates that composite and invokes its declared primitives with actual typed
  arguments. A target constructor receives only inputs producible by APIs guaranteed on the
  source domain and explicit public typed parameters. No residual-action package, ancestor
  payload, remembered initialization fields or raw-receiver compatibility form supplies
  missing arguments. Remove the residual method-envelope form, its decoder/dispatcher
  route and the historical raw receiver allowance. Multiple native implementations of
  an independently declared primitive may share that same interface; there is no
  source-composite transport registration. Feature 002 T001, T002, T004 and T005 with 003 T021 supply the
  constructor/composition obligations and T007–T008 the complete generic binding and
  mixed-engine conformance; within the contract the common consumer evaluates checked
  bodies and only independently admitted primitives with actual typed arguments cross
  the native boundary. *Core feature 002 T001, T002, T004, T005, T007, T008 and feature 003 T021.*
- **FR-018 — Functor map requests.** An independently declared primitive functor map
  request MUST carry the complete source arrow, every ordered public functor parameter and
  both already computed image endpoints; its reply is admitted at those images
  (`api/manifest.md`). A derived map action executes its checked public-call body in the
  common kernel, then supplies actual public arguments to the required primitives. A
  `constructorMap`/`functorAction` expression alone is not a computed image or permission
  for a recursive native transport handler. *Kernel consumers: T042, T061, T322.*
- **FR-019 — Public documents without legacy forms or route heuristics.** The `api/` documents MUST state
  only the forms of protocol 3; they MUST hold no legacy recipe framing, no raw-receiver permission,
  no nearest-binding or route-length rule, no admission condition that needs a computation, no
  undefined "producer receipt" and no restated catalogue mathematics. One condition with a
  computation is excepted: an exact value of [feature 003](../003-slice-ports/spec.md) is admitted only
  in its normal form, for `{"rat": [n, d]}` with positive `d` and greatest common divisor 1, so that
  equal values have equal forms. *T028.*
- **FR-020 — Protocol peer.** The repository MUST publish a protocol peer: a kernel-side driver
  (`.lake/build/bin/cas-peer`) that runs a scenario of prescribed frames against a leaf process, and a
  leaf-side peer (`peer/protocol_peer.py`, `peer/leaves.json`) that replies from a scenario file. A second
  leaf side, `cas-peer serve`, checks in addition what its caller sends (feature 002 T010).
  The driver can also make a call as a caller does (`cas-peer call`): it selects a backend by the claims
  of a manifest, performs deferred programs, answers suspensions and reports the kind of a failure.
  Neither computes a mathematical value. *Kernel checks of T017–T023, T027.*
- **FR-021 — Public-only completeness.** `api/README.md` MUST index every document, generated
  file and SDK module that a leaf author needs, with the setup command of the SDK environment.
  No published file names kernel internals, the acceptance corpus or expected answers. *T028,
  the kernel category tasks.*
- **FR-022 — Releases.** The first published revision is that of
  [feature 002](../002-core-functorial-transport/spec.md) T006. It has the exported requests of version 1,
  the frames and sessions of protocol 3, and the tests with an actual engine: construction, a
  computed cardinal number, a value that is kept and used again, an empty manifest, a malformed reply,
  a lost process, and closing and starting again. The language interface and its help are published by
  cas-dsl (FR-029). T020 of this feature publishes the revision with the services of v2.13 to v2.15.
  A published revision locks the matching revision of lean-categories, the generated interface and the
  dependencies. A later category extends the interface by the contract tasks of its version. An
  incompatible change is released as such and never changes the grammar silently.
- **FR-023 — SDK logging.** The SDK MUST log to standard error each received and sent frame (by
  request ID, `op` and status), each handler start and end, and each export, suspension, resume and
  disposal (constitution RC17).
- **FR-025 — Value forms of category data.** The contract MUST declare, in the `api/` documents
  and the generated interface, the complete form, the validators (layout, dependent roles, scope
  and owner, and no condition that needs a computation), one worked example and one malformed
  example of each data kind of issue #14, generated from the accepted declarations of
  lean-categories and the protocol grammar (constitution RC3):
  - a value of a declared object whose declaration is a native inductive type uses the native
    constructor packets of its layout: $\mathbb{N} \cup \{-\infty\}$ (`obj.sets.degrees`,
    `WithBot ℕ`) is `{"ctor":"some","args":[k]}` or `{"ctor":"none","args":[]}`;
  - a value with no native constructor layout is a registered morphism or inclusion row applied to
    registered points: $p/q$ through `mor.sets.divide` with $q$ admitted to the units, $\sqrt{a}$
    through `mor.sets.real_sqrt`, $\pi$ and $i$ as the points `mor.sets.real_pi` and
    `mor.sets.complex_i`, a real at $\mathbb{C}$ through `incl.sets.reals_complexes`, a Kähler
    differential through `mor.sets.kaehler_from_coordinate`, a matrix through
    `mor.sets.matrix_rows` at the rows built by `mor.sets.tuple_cons` and `mor.sets.tuple_empty`;
  - an infinite subset uses the power-object rows of lean-categories #191; a binder request and
    its bound map use the binder operation of lean-categories #190; the apex and the legs of a
    product with an infinite factor are the registered limit `lim.sets.product` at its parameters,
    with legs named by the shape objects of lean-categories #187; an element operation in the
    arrow position of `apply` uses the operation owners of lean-categories #193;
  - a closed point $1 \to X$ in a morphism position is a morphism packet, and the `compose`
    envelope carries the selected intermediate object of the composite.
  No form is a leaf-chosen encoding (constitution RC1, RC8). *T028, T185; the lean-cas-dsl-leaves category specs.*
- **FR-026 — `main` builds in the research image on the pinned tuple.** `main` MUST build inside
  the research image (`ghcr.io/dzackgarza/sage:develop-lean`) on the toolchain and the Mathlib revision
  of the lean-categories revision that `lakefile.lean` names at a full commit: `lean-toolchain`
  names that toolchain, `lake-manifest.json` names that Mathlib revision, `lake build` passes, and
  `import Mathlib` elaborates through `lake env lean`. Mathlib reaches the workspace through the
  `lean_categories` requirement (research R18). The revision, and with it the toolchain and
  Mathlib, changes only by a task that names the new revision (feature 002 CT-10). *Issue #12;
  cas-dsl T001–T003; cas-dsl roadmap v1.3.*
- **FR-027 — Published locks.** Every revision of this repository that cas-dsl consumes MUST be
  published, compatible with the shared Lean/Mathlib tuple, and pinned in the consumer.
- **FR-028 — Authoritative work.** Recover applicable existing implementation material from the
  historical integration branch and local work into the current development line; preserve valid
  code and resolve conflicting requirements against the current constitution. Do not maintain the
  archived kernel branch as a parallel delivery target.
- **FR-029 — Language interface and help.** cas-dsl owns the names of the language, their help
  texts and their spellings, and publishes them. This repository publishes what they refer to: the
  obligations, the regions and the routes in `api/obligations/`, `api/regions/` and `api/routes/`
  (feature 004). It has no second table of names, and no file of `api/` contains a help text of the
  language. No private kernel paths or acceptance answers are published.
- **FR-030 — Managed-state atomicity, cancellation, stale resources and worker loss.** Each
  request operates on managed checked state. Success atomically publishes its result, exports,
  checked bindings and owned resource references; failure, cancellation, malformed reply or
  interruption discards every partial result, export, binding and staged reference and leaves
  earlier valid state and resources intact. A failed, cancelled or
  lost request publishes no result. The protocol has no in-band cancellation message:
  cancellation and process loss occur by kernel-side abandonment, `$cas.discard` of the
  request's exports, or closing the leaf's input stream and reaping the process. Closing or
  replacing a leaf retires all opaque values, exports and continuation tokens that it owned.
  A stale, foreign or post-close reference is rejected as `unavailable` before native access,
  and reconnecting never revives it. A failed or lost continuation retires its chain; the
  kernel never retries, replays or substitutes a result. These guarantees cover only the
  contract's managed state: an untrusted engine's internal or external side effects are not
  assumed undone by cancellation, failure or process termination. *Kernel consumers: T170,
  T173; core feature 002 T005/T007/T008 and enumeration feature 003 T021 (the original 002 T003).*
- **FR-031 — Cross-engine public transfer.** A composition using more than one
  computational engine passes actual objects, morphisms, comparisons and defining maps
  only through declared public typed encodings, observations and admissions at their
  dependent endpoints. No foreign scoped handle, private memory or layout, saved
  constructor recipe or provider-specific conversion crosses. The kernel evaluates the
  declared public composition and does not become an engine-specific translator. Both
  native owners must actually execute admitted calls and return the retained values;
  acceptance checks the defining-map and compatibility equations and subsequent use of
  returned maps, not scalar-only agreement, echoed arguments, handle passing, two
  homogeneous runs or a single-engine fallback. Core feature 002 T004/T008 and the fixed
  C10 mixed-engine map continuation instantiate this requirement. *Core feature 002
  T004/T008.*
### Key Entities

- **Manifest**: backends and registrations of one leaf package, with preferred routes.
- **Registration**: the exact `(category, version, operation, input, backend)` port and declared route designations.
- **Category interface**: the generated view of one category (FR-014).
- **Frame**: one length-prefixed JSON value on the leaf's standard streams.
- **Scope**: the kernel-issued slots of one invocation or resume.
- **Export**: a provider-local callable with its token and ordered captures.
- **Continuation**: a one-use token of a suspended generator.
- **No-implementation slot**: the reserved resume entry that names a child without realization.
- **Stratum**: one of the seven failure outcomes.
- **Decision packet**: the `Option Bool` value of a decision reply; `none` is the outcome
  `unknown`.
- **Protocol peer**: the scenario-driven counterpart of a leaf or kernel in a contract test.

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: Tier 1 contract tests run in under five minutes on the research container after the
  explicit setup step, and cover every frame kind of FR-002 to FR-013.
- **SC-002**: Each run of the contract tests leaves one raw log under `tests/logs/` and one local
  line per test in `tests/timing/records.jsonl`, with run, revision, environment and input. These files
  remain local. From the first invocation the shared native stage publishes completed
  records in `records/timing/` under [RC18](../../.specify/memory/constitution.md#rc18-timing).
  Milestone v2.13 verifies the full coverage of the [feedback specification](../000-feedback-loop/spec.md).
  No version-one task depends on that qualification.
- **SC-003**: The quickstart category implementation of User Story 1 runs end to end from a
  checkout of the release commit with no lean-cas-dsl checkout on the host.
- **SC-004**: `git grep -n -i "legacy"` over `api/` and `python/` returns no protocol form, and no
  `api/` document contains a rule of FR-019.
- **SC-005**: For each functor row of `api/declared-ports.json`, the field `structural` exists and
  equals the lean-categories row at the pinned revision.
- **SC-006**: The commit that adds `docs/releases/contract-services.md` is on `main` of the remote, and the
  revision of this repository that `lakefile.lean` of cas-dsl names exists on the remote.
- **SC-007**: In a container made from the research image, `lake build` and `lake env lean` with
  `import Mathlib` pass on `main`, and `lake-manifest.json` of `main` names the Mathlib revision
  that the manifest of the pinned lean-categories revision names.

## Assumptions

- The kernel's runtime contract and tasks are the source of the kernel-side behaviour; this
  repository does not implement the kernel. The reading of a manifest and the selection by claims are
  functions of the library `CasContract`, which the kernel and `cas-peer` both use.
- The catalogue exporter is `tools/export_api.py` with the adapters
  `tools/export_declared_ports.lean` and the shared checked publication probe of this
  repository. Generate catalogue data from the pinned actual lean-categories environment; the help
  of the language is generated in cas-dsl (FR-029).
- Reuse the Python SDK for the first Sage-backed leaf; the contract is language-neutral.
  Other leaf engines use their suitable bindings; no mandatory provider language or host runtime.

[KC]: https://github.com/dzackgarza/cas-dsl/blob/main/.specify/memory/constitution.md
[KR]: https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/contracts/execution.md
