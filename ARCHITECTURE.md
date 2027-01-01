# Architecture of the leaf contract

This document describes the parts of the contract, what crosses it, and how a partial implementation is declared. The [constitution](.specify/memory/constitution.md) states the binding principles. The exact Lean types, schemas and error texts are owned by the features named in the [version plan](README.md#version-plan).

## Position

```text
lean-categories ── registry rows ──▶ this repository ── api/, cas-peer ──▶ leaves
                                          │                                  │
                                          │ CasContract (Lean library)       │ leaves.json, backend programs
                                          ▼                                  ▼
                                       cas-dsl ◀───── requests, answers ─────┘
```

The rows flow in one direction. Nothing that a leaf states flows back into the formal library, and the contract has no message by which it could.

## Obligations

An **obligation** is one operation of the [interface catalogue](https://github.com/dzackgarza/lean-categories/tree/main/specs/012-category-interfaces) that a program can compute. It has the identifier of its catalogue item, for example `046.nth`. Its registry row states:

- the source category `C`, always the full category of the catalogue;
- its kind: a functor on `C`, a natural transformation between functors on `C`, a lift, or a decision;
- the class of maps of `C` on which it acts or is natural;
- its laws, as references to theorems and as statements that can be tested;
- the wire forms of its arguments and results.

A derived operation, which is a composite of others, has no obligation. The kernel evaluates it from its parts.

A **region** of `C` is a subcategory of `C` that is known to the formalization. It consists of a condition on objects that is closed under isomorphism, registered in lean-categories with a name, an example inside and an example outside, and of a registered class of maps between these objects, such as all maps or the isomorphisms. With all maps it is a full subcategory. "Finite" and "infinite" are regions of the enumerated sets. Facts between regions, such as "every enumerated set is finite or infinite", "no enumerated set is both", are theorems. Facts about constructors, such as "the product of n copies of E is finite exactly if n = 0 or E is finite", let a program decide from the form of an object in which region it lies.

## The manifest

A leaf states what it provides in `leaves.json`, format version 3. The meaning of every field, the messages and the format of the reports are defined in [docs/claims.md](docs/claims.md). A manifest of format version 2 is still admitted and makes no claims.

```json
{
  "version": 3,
  "backends": [
    { "name": "sage-sets", "command": "python3", "args": ["backends/sage_sets.py"] }
  ],
  "claims": [
    { "obligation": "046.nth",
      "on": { "host": "cat.enumeration_preserving_sets", "inside": ["clf.enumeration_preserving_sets.finite"] },
      "arrows": "none", "dispatch": "byForm",
      "backend": "sage-sets" }
  ],
  "inProgress": [
    { "obligation": "046.nth",
      "on": { "host": "cat.enumeration_preserving_sets", "inside": ["clf.enumeration_preserving_sets.infinite"] },
      "backend": "sage-sets", "note": "diagonal traversal not written" }
  ],
  "extensions": [],
  "routes": [],
  "answers": [],
  "registrations": []
}
```

| Field | Meaning |
| --- | --- |
| `on.host` | the source category of the obligation |
| `on.inside` | names of regions; the claim holds on their intersection. An empty list is the whole category |
| `on.forms` | optional: constructor forms of objects to which the claim is restricted |
| `arrows` | `none`: values on objects only; otherwise the name of a published class of maps, such as `isos` or `all`: also the action on every map of this class between two objects of the region |
| `dispatch` | how one knows that an object lies in the region: `byForm`, from its constructor; `carried`, from data the object was built with; `decided`, by another claimed obligation with a Boolean answer |
| `inProgress` | regions on which the author is working; no request is sent there |
| `extensions` | registered theorems that a claim on a smaller region determines the values on a larger one, as a left or a right Kan extension; the further obligations that the theorem uses must be claimed |
| `routes` | which of two backends serves a region that both claim |
| `answers` | the meaning of an expression where two functors lead from an offered category to the same target and no answer is published: a published isomorphism, a preferred functor, or two names |
| `registrations` | operations that belong to no obligation |

A claim on two regions does not cover the maps between an object of one and an object of the other, unless one claim contains both regions.

A manifest is **admitted** if the obligations, hosts, regions, maps and extensions exist, a rule for `dispatch` is available, no two claims of one backend overlap, no region is both claimed and in progress, and every open pair of parallel routes from an offered category has an answer. Each refusal has a code from E1 to E14 and names the position in the file. Admission does not run the backend.

There is no field that weakens a claim, that marks a test as expected to fail, or that states a confidence. A leaf claims a region or it does not.

## Residual and audit

The registered conditions on the objects of a category divide them into cells. The **residual** of an obligation is the list of cells that no claim covers. It is computed from the manifest and the registry rows alone, by the same Lean function for the leaf author and for the kernel. For a functor the residual also lists the pairs of cells between which maps are not covered.

`cas-peer audit leaves.json` prints for each published obligation, claimed or not, every cell with one of the states `covered`, `in-progress`, `open`, `undetermined`, `empty`:

```text
046.nth  transformation  on cat.enumeration_preserving_sets
  objects  finite    covered      sage-sets  byForm
  objects  infinite  in-progress  sage-sets  note: diagonal traversal not written; witness RankedIntegers()
  residual: infinite
```

The last line counts the obligations that are complete, partial and not served, and the cells in each state.

The exit status is 0 if the manifest is admitted, whatever the residual is. A partial leaf with an accurate manifest is a correct leaf.

Whether an implementation is right on a cell that it claims is not decided here. Its answers are compared with the sealed test suite of cas-dsl, which reports each claim as failing, untested, or without a counterexample in a stated number of tests.

## The protocol

A backend is a process. The protocol `cas-computation/3` exchanges frames with typed values:

- a request names the operation, the object on which it acts and the arguments, in their wire forms, and, where an object is taken through one of several functors, that functor;
- an answer contains the complete result, including every map that the result type requires, for example the projections of a product;
- a failure has one of the declared failure classes; a failure is not a mathematical value;
- a handle refers to a native value that stays in the process, with a scope and a release.

`just test-commit` and `just test-push` run the scenarios of `tests/scenarios/` against the reference leaf of `peer/`, which implements the contract without a computer algebra system. The same scenarios run against every leaf through `cas-peer run`.

## Directories

| Path | Content |
| --- | --- |
| `CasContract/` | Lean library: value forms, protocol, manifest, admission, residual |
| `api/` | generated interface for leaf authors and the schemas |
| `docs/claims.md` | the definition of the manifest and of the reports, for leaf authors |
| `peer/` | the program `cas-peer` and the reference leaf |
| `python/` | the Python binding: decoding of arguments, handles, dispatch, encoding of results |
| `tests/scenarios/` | conformance scenarios |
| `tools/` | the exporters |
| `specs/` | the features with their task records |

## Growth

A new category adds registry rows in lean-categories. The integration role updates the pin. The contract role adds value forms if the new operations need them, runs `just export-api` and adds the scenarios of the laws. Admission, residual, audit and protocol do not change. If a value cannot be expressed in the existing forms, a new form is added to the protocol with its codec in each binding; existing forms keep their encoding.
