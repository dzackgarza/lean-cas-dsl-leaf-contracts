# lean-cas-dsl-leaf-contracts Constitution

This repository publishes the one typed, language-neutral computational contract
between the generic Lean kernel and independent category implementations. A leaf
implements a category or parameterized category family; each registration is a
port of that interface, and one engine may realize several categories.

The [cas-dsl kernel constitution][K] is the common programme constitution and governs the
programme, including every feature and replacement implementation of this contract.
The programme-wide and owner-local specification boundaries are set out under
Cross-repository specification ownership below. The mathematical authority is lean-categories,
the kernel is cas-dsl, and category implementations are supplied by the leaves. The contract
owner releases the manifest, invocation and data protocol, failure strata, generated interfaces
and typed language bindings. A leaf is written against that public contract and the accepted
mathematical declarations, not kernel source or independent acceptance tests. Article
identifiers remain stable. References to the archived kernel's C-numbered articles record
historical source requirements; the common kernel constitution governs their interpretation.

## Core Principles

### Core qualification and public-API composition

Establish and qualify the generic architecture, actual public composition,
independent extensibility and provider independence before broad downstream
implementation. The active feature, plan and acceptance contract fix the
required qualifying witness, release gate and prerequisite order; those
requirements remain binding and must not be weakened or bypassed. Preparing
the contract with the first real category witness co-develops with the
contract; it does not require completing a broad category library first.

For F:C→D, every input of a public D constructor is an output of public APIs
guaranteed on C, composed with ordinary public typed parameters. The accepted
definition supplies object and arrow actions and their laws. No inheritance,
ancestral data packet, saved constructor recipe or provenance lookup supplies
mathematical structure. Genuine selected objects, points and maps remain
available through their public category APIs. Encodings and scoped handles
serve invocation and resource lifetime only. This rule applies to every
category/version and every generated binding, not only the first example.
### RC1. The contract confers no mathematical authority

The contract fixes how a computation is invoked, encoded and returned. It defines no category,
operation, law, domain, result type, membership, inheritance, mathematical identity or
correctness criterion. Which operations and input forms exist, and what they denote, is the
catalogue of lean-categories; this repository reads that catalogue and declares none
(`AGENTS.md`, "No mathematics"; K:C1, K:C2).

- A wire field MUST NOT carry a proof, certificate, checker, denotation, membership claim,
  category declaration or acceptance grant (`api/README.md`, agreement and proof-body rules).
- Control forms (`deferredData`, `inputRef`, `resultRef`, `scopeRef`, `$cas.*` operations)
  create no constructor, operation, category, equality or proof (`api/kernel-service.md`).
- An unrecognized address creates no operation or form (`api/manifest.md`).

### RC2. A registration is a claim, and a registration is a port

A registration `(category, version, operation, input, backend)` claims that a backend implements an already
accepted operation at an admitted input form. Admission checks conformance; it does not
certify correctness (`AGENTS.md`, "Registration is a computational claim"; K:C2).

The category version records an implemented computational domain, not a
mathematical type, an alternative declaration or a dispatch priority.
Annotate the actual checked port at its existing source/owner, including
the exact input restriction and dependent result. Admission and the generated
reference are projections of the same resolved Lean port data. The manifest,
its wire values and the exported documentation cannot establish mathematical
admission. If a form is broader than the supported domain, first expose its
actual checked restriction; a version label cannot narrow an arbitrary form.

A registration is an invocation port. Registering ports alone does not deliver a category
implementation. The unit of public responsibility is the category implementation: the
admitted object and morphism constructors, the operations at their actual domains and the
immediate functor actions of a category, with their complete dependent inputs and results
(K:C23). Implementations MAY share engines, sessions or private code; such reuse carries no
mathematical authority (`api/manifest.md`; K:C22).

### RC3. The category implementation interface is generated

The published category implementation interface MUST be generated from the accepted
declarations of lean-categories and the released protocol grammar. It MUST NOT be maintained
by hand. Generated files are produced by the exporter (`just export-api`) and are committed
unchanged; a generated file is documentation and a computational interface, never a semantic
registry that the kernel reads to decide meaning (`api/README.md`; K:C23; kernel FR-025).
Generated signatures, encodings and wire schemas are faithful projections of accepted formal
declarations. They do not invent, narrow, strengthen or reinterpret mathematical objects,
domains, dependent results or comparisons. A missing mathematical interface or comparison is
established at lean-categories before the contract is generated.

The generated interface gives a leaf author the category version, its
constructors, maps, operations at their declared domains, structural functor
actions, exact registration addresses, and complete dependent input and result
signatures. A new accepted declaration reaches authors through regeneration.

The category-local mathematical API specifications state the required
declarations and supported domains by category version. Generate their
realized input and result signatures from the accepted mathematical
declarations, retaining actual category/family parameters and selected
objects. The mathematical foundation is the higher-categorical universe,
points and mapping objects, classifier fibres, and coherent operadic
operations of lean-categories FOUNDATIONS.md and the kernel constitution.
Ordinary categorical signatures are selected realizations, not an
independent mathematical ontology.

Retain the actual arity or index object and its declared operation
structure. A fixed binary map does not imply a variadic operation.
Every mathematical operation, its admitted domain, actual dependent result,
and all comparison maps belong to the accepted formal owner. Selected
structures, intrinsic operations, coordinate presentations, and explicitly
restricted computational realizations remain distinct in the generated
interface; neither protocol encoding nor a version label changes them.
The category-version specifications name the required formal rows and
computational restrictions. The protocol's only authority here is the
faithful projection of those typed obligations into public invocation and
result signatures; it does not restate operation-specific mathematical
definitions.

Native-language types and encodings represent the actual mathematical
points, objects, maps, parameters and dependent constructions.
Preserve their types, actual maps and distinctions from invocation
outcomes. Missing mathematical interfaces and comparisons are
established at lean-categories before the typed contract is generated.

The public binding makes these interfaces implementable directly in existing
CAS software. It supplies reusable codecs, dispatch to registered handlers,
scoped native-value handles, invocation and release, and error replies. The
leaf author imports the engine and binding, associates each declared port
with the corresponding engine routine, and registers the category version.
Handlers adapt the declared inputs to native engine values, invoke existing
computations and return the actual declared data and maps. A native result
may remain in the leaf and be supplied to subsequent calls by its handle.
Use the engine's natural language and the same published protocol.

The contract is typed independently of the implementation languages of
providers. Reuse language bindings in their natural languages, including the
existing Python binding for Sage. Where ordinary CAS calls require extensive
new glue, simplify the reusable interface and binding so that every category
implementation benefits. A Sage finite-set leaf should essentially connect
the declared extent and cardinality to Sage's own set constructor and
cardinality operation. This is the intended author experience.

### RC4. The kernel resolves; leaves compute

Every declared computational obligation is computed by a leaf. The common Lean
kernel selects the exact mathematical question and realization, or reports the
declared missing-implementation outcome. Authorized formal discharge of a
proposition is not a leaf computation. A leaf owns the control logic of its
implementation and may compute internally, reuse another leaf's code directly,
or ask the kernel through the released contract. Deferred and adaptive requests
preserve the same authority boundary and report the actual result or missing
operation.

### RC5. Realization selection has no priority

At one selected operation and input form, zero eligible registrations give the
no-implementation outcome, one gives the call and several give implementation ambiguity.
Exact-form and category-wide registrations have equal standing. Manifest order, backend name,
cost, priority, installed order and retry-until-success MUST NOT select a registration
(`api/manifest.md`, "Matching and overlap"; K: realization-selection policy). A failed or
consumed occurrence is not retried (K: retry policy).

### RC6. A declared preferred route is registration data

A registration MAY declare preferred routes (K:C6). A preferred route names which surviving
binding a surface name denotes on an object of a receiver category. It asserts no agreement
between bindings and is not a mathematical claim. A route that is not a surviving route
rejects the registration. Conflicting admitted preferences are not ranked; the reading stays
ambiguous.

### RC7. Failure strata stay distinct

The strata are `invalid`, `semanticAmbiguity`, `noImplementation`, `ambiguousRealization`,
`unavailable`, `malformed` and `internal` (K:C13; kernel runtime contract §8). No retry,
fallback, restart or cache hit merges them. A leaf reply cannot declare semantic invalidity or
ambiguity. A well-shaped wrong answer is not a stratum; independent assessment judges it.

An `unknown` answer to a decision (a predicate or a property) is an inability to establish the
result, not a third truth value (K:C6). On the wire it is the value `none` of the decision reply,
whose value is an `Option Bool` packet. The kernel reports it as the outcome `unknown`, which is
distinct from every stratum and from every other outcome (K:C13; kernel T302, T113).

### RC8. One exact released protocol

The active released-contract feature and its approved plan specify exactly one
major protocol for a release, with its exact version, framing, negotiation and
frame grammar. No concrete protocol version, contract string, grammar or
facility version is fixed by this constitution; changing or selecting one is an
ordinary feature and contract decision. Unknown control fields and unknown
manifest fields are malformed. A missing required field is malformed and is
never given a default. The contract holds no legacy wire form, no downgrade
path and no compatibility shim. A breaking change is a new major protocol
version.

### RC9. A public-only author needs nothing else

A leaf author receives the released contract, the accepted catalogue and backend resources. A
leaf author does not receive kernel source, internal handoffs, the acceptance corpus, protected
expectations or prior outcomes (K: "Independent authorship and permitted inputs"). Every
published document, generated file and SDK interface MUST let such an author write, build and
run a category implementation without those excluded inputs. A need for private kernel machinery is a finding against the contract or kernel. A leaf
composes existing CAS routines and uses established algorithms for missing
computations; the binding makes this work local to the mathematical adapter.

### RC10. Freeze the typed interface first; release exact source states

Establish the common kernel–leaf interface at the beginning of development
with an actual first category implementation. Before dependent category versions
rely on it, publish and pin the tested protocol, typed invocation and data
interfaces, failure/lifetime behavior, compatible mathematical declarations and
dependency tuple. Use real typed Lean calls to the real leaf for the initial
candidate; surface elaboration is not a prerequisite of that first call.
The active core feature specifies the additional qualifying witness, public
interface/help and frozen extension trials required before the final core
release. A category version names its actual mathematical interface
and required inputs. New categories use the existing contract, not a new wire
dialect. The normative contract is typed; language bindings expose it in the native
languages of their users. A language-specific SDK implements that same
protocol and supplies its reusable mechanics.

A release is a tagged commit whose manifest locks the dependency revisions and
whose generated interfaces were produced from that locked state. Consumers pin
an actual published compatible release. An incompatible correction requires an
explicit new protocol version, not parallel private forms or a legacy fallback.
No permanent freeze of the category catalogue, seal, or approval service is
required. A failed export leaves the previous valid snapshot intact.

### RC11. Independent extensions compose through this contract

A new producer's construction is usable by an existing consumer through
the released contract, without private representation knowledge. Actual
objects, morphisms and defining maps cross engine boundaries only through
their declared public typed observations and admissions, with scoped
references preserved; neither engine reads another engine's private values.
A frozen extension trial admits no accommodation edit to this contract.
Fixed witnesses remain required. After final baseline freeze, independent
owners choose both a new derived construction and a new source category
with a genuine structural action into an existing category. A deficiency
invalidates that baseline's independent-extension evidence: repair the
candidate, qualify and freeze it again, and obtain fresh independent
choices. A repeated fixed witness does not replace those choices.

## Engineering Defaults

### RC12. Test tiers

Tier 1 is the smallest set of tests that establishes the specified behaviour through the happy
paths and the branches that matter. Its total run time is seconds or minutes; a slow tier 1 is a
defect to repair when found. Higher tiers add the long tail: examples, permutations, edge cases
and unusual combinations (K:C24).

This repository tests its own product: the actual released typed codecs and language bindings. The permanent
mathematical acceptance suite stays with cas-dsl; nothing here contains or names it, and
no test here is acceptance evidence for a leaf's answers (`AGENTS.md`; K: independent-harness
policy).

### RC13. Test design

A test exercises externally observable, end-to-end behaviour through a real user story of the
specification. A contract test runs a real leaf process that speaks the real protocol against a
real protocol peer built from this repository's codecs. Mocks, fakes, tests of internal units
and tests that bypass the framed connection are not used. A test does not supply the behaviour
whose existence it checks (K:C19, K:C24).

### RC14. Contribution lessons

`CONTRIBUTING.md` records lessons from past mistakes as policies with stable alphanumeric
identifiers, grouped by category. Each policy covers a general class of contribution and, where
possible, shows a defective contribution beside its replacement.

### RC15. Feedback cadence

Minimize actual feedback cost without weakening acceptance. The sole feedback
specification and the authorized native Spec Kit/QC workflow own all
preparation, focused checks, staged/outgoing hooks, broader checks, release and
independent evaluation at their declared boundaries. The implementer cannot
execute, author, choose, inspect or modify evaluator tests, expected results,
runners, fixtures or scoring, including by alternate commands or workspace
access. Only opaque authorized diagnostics are returned to the implementer.
Independent planning, test authorship and evaluator authority remain separate.
Preserve first-use recording of every constituent event and the complete tier
and timing obligations in the owning feedback feature; no manual focused-check
exception is permitted.

### RC16. Platform scope

The contract supports one platform: Linux with the research container's toolchain. Another
platform is added only on explicit request.

### RC17. Logging

Diagnostics use standard error, never the protocol channel. Raw transport logs
and local diagnostic captures stay outside Git. The sole
[feedback specification](../../specs/000-feedback-loop/spec.md) governs the
focused loop, preserved diagnostics and normalized durable history. Reuse the
shared implementation; do not create local telemetry or archival machinery.

### RC18. Timing

Record every exercised test, setup, build,
fixture, construction and nested computation with its run, source/input,
environment, duration and outcome. Consume the shared recorder and publication
route required by the sole feedback specification. That specification owns the
current receiving tasks, publication locations and evidence-cut procedure.
Ignored raw captures alone do not satisfy this requirement, and the recorder
never commits or pushes. The native workflow publishes finished records from the
first invocation. Record missing coverage as missing. Never reconstruct an event.
Milestone v2.13 qualifies the full reader and the repository-specific coverage.

### RC19. Timing triage

For any observed timing problem, measure first and maintain the shared
runbook's triage burndown table before optimizing: operation, cost per call,
every real multiplicative factor, aggregate cost, priority, proposed remedy
and remaining measured cost. Address compounding small costs and objectively
large individual costs according to that measured table. Preserve independent
mathematical acceptance; introduce no invented runtime target. The sole
feedback specification owns the operational procedure.

## Cross-repository specification ownership

The CAS-DSL programme has one common architecture and several owner-local
governing documents. Local policy never amends another owner's mathematics,
the common architecture or another owner's independent acceptance. A conflict
returns to the owner of the affected requirement for an explicit, justified
correction; no owner resolves it by editing its own promise.

| Owner | Governing or artifact scope |
| --- | --- |
| cas-dsl common constitution | Enduring architecture and purpose of the entire programme: mathematical purity and independent authority, generic compositional transport, selected data and semantics, separate authorship/acceptance, interoperability, proof and correctness obligations, common engineering standards and artifact maintenance. It does not fix operations, releases, algorithms or work schedules. |
| cas-dsl feature specifications, literal DSL and acceptance contracts | Complete user-facing mathematical workload, exact readings and independently fixed expectations, checked generic runtime behavior, end-to-end continuations, extension/substitution and integration acceptance. They state the mathematical requirement and cite its formal and category owners; they do not create a competing mathematical definition or prescribe a leaf algorithm. Kernel plans, research, data model, execution contracts and tasks own the generic implementation and coordinated dependency/release order. |
| lean-categories constitution, FOUNDATIONS.md and mathematical specifications | Local durable mathematical authority, source fidelity, reuse, independent authorship, proof standards and publication. Foundations, accepted specifications and checked declarations own mathematical objects, operations, hypotheses, laws, classifier fibres, functors, comparison maps, derivations and adequate realizations independently of native software. A CAS request, leaf specification or protocol field cannot change this meaning. |
| This repository's constitution and specifications | Contract-owner local durable interface ownership: one typed language-neutral contract, generated projection of accepted declarations, exact invocation/selection boundary, and independence of leaf authors. Feature specifications and public API/contract artifacts own concrete wire grammar, protocol version, codecs, handles, lifetime/failure behavior, binding and conformance; research, plan and tasks own implementations and releases. Generated signatures derive from lean-categories; no manually maintained competing mathematical registry is permitted. |
| lean-cas-dsl-leaves common guidance and category specifications | The leaf repository adopts the common cas-dsl constitution and its boundaries; it does not maintain a parallel constitution. Leaf-local `AGENTS.md`, `CONTRIBUTING.md`, specifications and conventions govern category implementations. Each category specification states which accepted mathematical operations and supported domains it realizes, with complete typed results, selected structures, maps, continuations and producer conformance; it may report a missing mathematical requirement to lean-categories but cannot define an incompatible meaning. Category research, plans and tasks own algorithms, bindings, tests and releases. |
| Each owner's feedback-loop specification and shared AI/QC specifications | The focused feedback loop, environment, tools, timing, recording ingress, preparation, actual first-use prerequisites and publication of comparable evidence under the common engineering requirements. No second timing policy, local recorder or issue-specific toolchain schedule is created elsewhere. |

The owners and artifacts in this table have distinct, directed authority.
Formal mathematical acceptance, leaf conformance and independent CAS
integration acceptance are distinct requirements even when they concern the
same operation. Repetition for local implementer context, traceability or a
required Spec Kit artifact is legitimate only when it refers to one
authoritative source. A new requirement or correction propagates through the
existing owner-local specification, plan/tasks, checked formal publication,
generated contract, native implementation and protected consumer acceptance;
it never travels as private implementation data or a local reinterpretation.

Within this table, this repository owns the manifest shape
(`CasContract.Registration`), port protocol (`CasContract.Port`), failure
strata (`CasContract.Failure`), typed bindings, generated `api/` interfaces and
protocol peer. lean-categories owns all mathematics and the catalogue; cas-dsl
owns the common Lean kernel: selection, preparation, execution, admission,
retention and independent acceptance; leaf packages supply category
implementations against this contract. Changes here are kernel/contract
construction work (K: authorship roles). A leaf never changes this contract to
fit itself (`AGENTS.md`, "Kernel-owned").

## Governance

This constitution governs the documents of this repository. Where `AGENTS.md`, `README.md`,
`INTENT.md` or an `api/` document conflicts with it, the subordinate document is corrected.
Where this constitution conflicts with the common cas-dsl constitution, the common
constitution governs and this file is corrected.

An amendment identifies the article, the old and the new obligation and its source; it updates
this file, its version and its amendment date in the same change, and it reconciles the
affected documents. Versions are major for incompatible changes to an obligation, minor for
additions, patch for editorial corrections. Article identifiers are never renumbered.

The active feature under `specs/` specifies concrete work within these durable
invariants. Contract development and the first real category versions proceed
together; subsequent work follows actual categorical and contract dependencies,
with substantive category expansion gated by the active core qualification
specified in cas-dsl's feature, plan and acceptance artifacts.

### Amendment of 2026-12-30

RC18 previously permitted only local logs before v2.13.
[The governing programme constitution](https://github.com/dzackgarza/cas-dsl/blob/caff10c1b89148fb2c05336d495b9bf94e4db954/.specify/memory/constitution.md#L725-L741)
requires durable, comparable records from the first invocation. Under
Governance this requirement takes precedence. The [native Git stage](https://github.com/dzackgarza/ai/blob/8b202f0578f9531bb3bbec05ebcfa91ac96fe940/spec-kit/workflows/README.md#L406-L419)
already publishes finished records. Retain those records and the original
acceptance of each earlier commit. Feature 001 still owns the v2.13
qualification. The change to the start of recording is incompatible with
version 6, so the major version advances to 7.

### Amendment of 2026-12-24

RC18 formerly required the shared recorder from the first feedback run. The
recorder is adopted by milestone v2.13 of the roadmap of cas-dsl, after version
1, and no mathematical task waits for it. RC18 now names this milestone. What a
record contains and how it is published are unchanged. Runs before that
milestone are no longer recorded, which RC18 formerly required, so the major
version advances to 6.

### Amendment of 2026-12-15

RC8 formerly fixed the sole protocol two wire contract. It now states the
durable one-exact-released-major-protocol rule and leaves the concrete
protocol version, grammar and migration to the active released-contract
feature and approved plan. The current feature specifications require the
incompatible public-API composition migration to sole `cas-computation/3`
with no residual-method or raw-receiver fallback; those obligations are
feature and contract requirements, not a protocol version fixed by this
constitution. The change is incompatible with the constitution's former
protocol-version obligation, so the major version advances to 5; the
feedback requirements below are minor additions, making the current version
5.1.0 under this Governance rule. The source is [feature 002's accepted migration
design](../../specs/002-core-functorial-transport/research.md) and
[feature 001 FR-017](../../specs/001-released-contract-v2/spec.md), under the
user's core-first public-API composition requirement. This amendment also
makes programme-wide versus owner-local specification ownership explicit and
replaces operation-specific examples in the contract principles with their
general rules.

RC17–RC19 now require the shared day-one measurement and durable history route
through the sole [feedback specification](../../specs/000-feedback-loop/spec.md).
Operational tasks, commands, locations and the shared implementation gap live
in that specification and the owning AI/QC artifacts, not in this
constitution. Raw transport captures remain outside Git. Neither requirement
creates a second recorder or a new runtime threshold.

**Version**: 7.0.0 | **Ratified**: 2026-11-25 | **Last Amended**: 2026-12-30

[K]: https://github.com/dzackgarza/cas-dsl/blob/main/.specify/memory/constitution.md
