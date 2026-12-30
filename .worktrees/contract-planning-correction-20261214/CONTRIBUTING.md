# Contributing to the leaf contract

The [constitution](.specify/memory/constitution.md) governs. The public typed
contract is established and frozen with the first actual category leaf; the
normative interface is typed, and the bindings use the natural languages of
their providers. Make ordinary existing CAS calls easy to register through
shared codecs, dispatch and handle/lifetime support. Each policy below has a stable
identifier, a class of contribution, a defective contribution and its replacement. A new lesson
gets the next free identifier in its category. Identifiers are never reused.

## Protocol (PRO)

**PRO001 — One protocol, no legacy form (RC8).** Defective: a document keeps a "legacy recipe
framing" or a raw receiver form beside the current form, or a decoder accepts a v1 `ready`
frame. Replacement: the current form only; the old form, its decoder and its examples are
deleted in the same change.

**PRO002 — Unknown fields are malformed (RC8).** Defective: a parser ignores an extra field such
as `priority` or `timeout`, or gives a missing array the default `[]`. Replacement: the parser
rejects the frame or manifest as malformed and names the field.

**PRO003 — Negotiation is not a feature (RC4, RC13).** Defective: a change claims that suspension
works because the `ready` frame lists `suspend-resume/2`. Replacement: a contract test drives a
real suspension and resume between a leaf process and the protocol peer.

**PRO004 — Reserved constructors belong to the kernel (RC4).** Defective: a leaf reply contains
`{"ctor":"noImplementation",...}` and the SDK sends it. Replacement: the SDK rejects the reply
before it is written; only the kernel writes that constructor, in a resume slot.

## Catalogue (CAT)

**CAT001 — Generated files are generated (RC3, RC10).** Defective: a hand edit of
`api/declared-ports.json`, or a prose table that restates catalogue rows. Replacement: a change
to the exporter, a regeneration with `just export-api`, and a link to the generated row.

**CAT002 — No route rule in the contract (RC5, RC6).** Defective: a document says that an
inherited operation uses the nearest binding, or the shortest route. Replacement: selection is
the kernel's (C6 agreement or a declared preferred route); the document links that rule.

**CAT003 — No computation in validation (RC4).** Defective: an admission rule for a literal
requires the contract or the kernel to compute a greatest common divisor. Replacement:
admission checks layout, scope and owner. A separate computed condition is either an
independently declared primitive computed by a leaf or a checked derived operation evaluated
by the common Lean kernel, with only its resulting primitive calls dispatched to leaves.

**CAT004 — Property admission is not selected structure (RC2–RC4).**
Defective: accepting a module property as evidence of a selected presentation,
or requiring a presentation for an intrinsic operation, or registering a
derived operation as a native primitive. Replacement: project the formal
owner's actual restricted domain, selected objects, maps and comparisons;
keep independently declared representation operations distinct. Evaluate
checked generic derivations in the kernel, binding only their declared
primitive boundaries.

## Tests (TST)

**TST001 — Real processes, real frames (RC13).** Defective: a test calls a handler function
directly, or replaces the framed connection with an in-memory stub. Replacement: the test starts
the leaf process and the protocol peer and exchanges length-framed JSON over their pipes.

**TST002 — Measure actual work (RC17, RC18).** Defective: ignored parent timers
are treated as durable history, or constituent measurements are deferred until
a performance issue. Replacement: follow the sole
[feedback specification](specs/000-feedback-loop/spec.md), consuming the shared
selected-core recorder/publication route before the first actual checks. Keep
raw transport logs separate, publish observed normalized history through the
normal workflow, and use actual costs to repair slow feedback without a new
runtime target or local recorder.

## Documents (DOC)

**DOC001 — State the present rule (RC1).** Defective: a document explains how an earlier form
came to be replaced. Replacement: the document states the present rule; git history keeps the
earlier form.

## Constructor composition (CMP)

**CMP001 — Source APIs produce target inputs.** A public target constructor
consumes outputs of the declared source's public APIs at their exact types.
For every claimed domain, each used source operation is guaranteed there.
An adapter never recovers missing structure from class ancestry, stored
initialization arguments, a residual descriptor package or private provenance.
Bind the ordinary API composition under [feature 002](specs/002-core-functorial-transport/spec.md).

**CMP002 — Core before category expansion.** Complete the core boundary and
native witness with cas-dsl [T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md#core-transport-gate) before
prioritizing substantive downstream mathematics. Assign the named local
tasks to a separate contract implementer; mathematical and native work is
implemented by separate workers at their receiving repositories.
