# Contributing to the leaf contract

The [constitution](.specify/memory/constitution.md) governs. The public typed
contract is established and frozen with the first actual category leaf; the
normative interface is typed, and the bindings use the natural languages of
their providers. Make ordinary existing CAS calls easy to register through
shared codecs, dispatch and handle/lifetime support. Each policy below has a stable
identifier, a class of contribution, a defective contribution and its replacement. A new lesson
gets the next free identifier in its category. Identifiers are never reused.

Specification ownership is cross-repository: lean-categories owns mathematical
definitions and checked comparisons; cas-dsl owns the common architecture,
kernel and independent acceptance; this repository owns the exact typed
contract, wire grammar, codecs and lifetime/failure behavior. Generated
interfaces project accepted formal declarations; they do not define or narrow
mathematics. A concrete protocol version is release data fixed by the active
feature and approved plan.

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

**PRO004 — Reserved constructors belong to the caller (RC4).** Defective: a leaf reply contains
`{"ctor":"noImplementation",...}` and the SDK sends it. Replacement: the SDK rejects the reply
before it is written; only the caller of the backend, which is the kernel or `cas-peer call`, writes that constructor, in a resume slot.

## Catalogue (CAT)

**CAT001 — Generated files are generated (RC3, RC10).** Defective: a hand edit of
`api/declared-ports.json`, or a prose table that restates catalogue rows. Replacement: a change
to the exporter, a regeneration with `just export-api`, and a link to the generated row.

**CAT002 — No route rule in the contract (RC5, RC6).** Defective: a document says that an
inherited operation uses the nearest binding, or the shortest route. Replacement: selection is
the kernel's: stop at the first binding on each structural path, then require agreement of the
complete surviving family or a declared designation ([kernel constitution III](https://github.com/dzackgarza/cas-dsl/blob/main/.specify/memory/constitution.md#iii-composition-preserves-selected-mathematical-data);
[kernel plan](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/plan.md#constructor-and-evaluation-rule)).
The document links that rule.

**CAT003 — No computation in validation (RC4).** Defective: an admission rule for a literal
requires the contract or the kernel to compute a property of a mathematical value, such as the
rank of a matrix. Replacement: admission checks layout, scope and owner; a computed condition is
a published operation that a leaf computes. The one exception is the normal form of an exact
value of [feature 003](specs/003-slice-ports/spec.md), for example the greatest common divisor 1
of `{"rat": [n, d]}`: it is part of the form, so that equal values have equal forms.

## Tests (TST)

**TST001 — Real processes, real frames (RC13).** Defective: a test calls a handler function
directly, or replaces the framed connection with an in-memory stub. Replacement: the test starts
the leaf process and the protocol peer and exchanges length-framed JSON over their pipes.

**TST002 — Measure actual work (RC17, RC18).** Defective: ignored parent timers
are treated as durable history, or constituent measurements are deferred until
a performance issue. Replacement: follow the sole
[feedback specification](specs/000-feedback-loop/spec.md). The shared recorder starts with
the first invocation. The native workflow publishes finished records.
Milestone v2.13 qualifies coverage and the reader. Keep raw transport logs
separate, and use measured costs to repair slow feedback, without a new
runtime target or a recorder of this repository.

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
native witness with cas-dsl [T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/records/v1.18.md#t172-record-the-finished-core) before
prioritizing substantive downstream mathematics. Assign the named local
tasks to a separate contract implementer; mathematical and native work is
implemented by separate workers at their receiving repositories.

**CMP003 — Project accepted declarations; invent no mathematics.** Defective:
a wire schema, version label, codec or generated JSON file defines, narrows,
strengthens or reinterprets a mathematical operation, or a hand-maintained
port table competes with accepted formal publication. Replacement: derive the
typed interface, primitive addresses and dependent signatures from the accepted
formal declarations and publication/admission relation; report missing
mathematical definitions and comparisons to lean-categories before generation.

**CMP004 — Managed state is atomic; external effects are not rolled back.**
Defective: a failed, cancelled or worker-lost request publishes a partial
result, export or binding, revives a stale reference, or promises to undo an
untrusted engine's internal or external side effects. Replacement: follow
FR-030 of [feature 001](specs/001-released-contract-v2/spec.md), publish
managed state atomically, retire resources with their owning connection, reject
stale/foreign references, never replay lost work, and state only the managed
protocol guarantee.
