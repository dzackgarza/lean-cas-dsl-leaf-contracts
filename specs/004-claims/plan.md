# Plan: claims

**Feature:** [specification](spec.md). **Records:** [v1.11](records/v1.11.md), [v1.12](records/v1.12.md).

## Summary

A Lean library with the manifest types, admission and the residual; the commands `audit`, `export` and `run --manifest` of `cas-peer`; exported descriptions below `api/`; conformance scenarios for the laws.

## Technical context

| Field | Content |
| --- | --- |
| Lean | the toolchain of the pinned lean-categories revision |
| Existing modules | `CasContract/Registration.lean` (format 2), `Interface.lean`, `Supplier.lean`, `DomainVersions.lean`, `Value.lean`, `Ports/`, `Failure.lean` |
| New modules | `CasContract/Vocabulary.lean`, `Claim.lean`, `ClaimTests.lean`, `Placement.lean`, `PlacementTests.lean`, `Coverage.lean`, `CoverageTests.lean`; `peer/Audit.lean`, `peer/Export.lean`, `peer/Conform.lean` |
| Input | the rows of the kinds `obligation`, `classifier`, `regionFact`, `witness`, `homEmpty`, `formRegion`, `preservation`, `formImage`, `extension`, `arrowClass`, `arrowClassFact`, `arrowPreservation`, and in v1.12 `routeChoice` and `openPair`, read from the compiled registry of lean-categories |
| Tests | Lean `#guard` and theorems for the pure functions, `pytest` for the commands |

## Constitution check

| Rule | How it is met |
| --- | --- |
| The mathematics belongs to lean-categories | Regions, facts and extensions are references to rows. The manifest has no field that defines one. |
| A leaf author needs this repository only | `docs/claims.md`, `api/`, `python/` and `cas-peer` are sufficient; an exported file of an obligation names its Lean declaration in the last line only, for reference. |
| One implementation of each rule | Admission and residual are library functions. The kernel calls them. |
| No verified status for a leaf | No function returns that a claim is true. |

## Decisions

- **No field for a handler.** A request names its operation, and a backend dispatches on that name. A second name in the manifest could contradict it.
- **An obligation is claimed with all its requests.** A product without its projections is not a product.
- **Restrictions to constructors are visible.** They never make a region covered, because an isomorphic object given in another way is not covered.
- **Format 2 is not translated.** Its lines name an operation and a form, and several of them name no form at all. A translation would have to guess a region.
- **The versions of format 2 stay.** The addresses with the versions 1 and 2 are used by published test files. They are read as before, and format 3 has no field in which such a number would mean a class of objects.
- **`routes` selects a backend, `answers` a meaning.** `routes` chooses between two programs that compute the same value on a region. `answers` says for two functors with the same ends whether they agree, which one is meant, or that both need a name. An answer that lean-categories has published wins; the field is needed only for pairs that it leaves open. The older field `preferredRoutes` has no counterpart in format 3.
- **An answer has an effect without a proof where it states nothing.** `prefer` and `distinct` are rules for reading. `cell` states that two functors agree, and it is admitted only for a published cell.
- **The page of routes is made from the data of lean-categories.** The contract repository computes no classes of routes.
- **Scenarios for each constructor.** A claim on a region includes constructors that a later revision publishes. The scenarios make this visible at the first run after the pin is raised.

## Order

v1.11: T007, T001, T002, T003, T004, T005. v1.12: T008, T006, T009. The first task of each milestone sets the pin, and no other task changes it.


## Results for a backend author

### v1.11 Read a backend claim and identify uncovered inputs

A program that reads what a leaf claims, refuses an imprecise claim, prints which part of each operation is not covered, and exports for leaf authors the operations, regions and laws. `api/obligations/046.nth.md` states in plain words what the element at a position is, for which sets and maps it is defined, its four laws and the value `RankedFin(9)[8] = 8`; `.lake/build/bin/cas-peer audit --claimed tests/claims/finite.json` shows that the same operation is covered on finite sets, in progress on infinite ones, and that 3 of 22 operations are partly covered.

### v1.12 Distinguish parallel functors in a request and resolve unanswered routes

One page for each category that shows every pair of parallel functors with its meaning and its answer, a manifest field in which the author of a leaf answers the open pairs, and two requests that name the functor by which an object is regarded as an object of another category. `api/routes/cat.associative_algebras.txt` shows the two modules of an algebra A over R, the module over R and the module over A, with what each does to an algebra and to a homomorphism, and the three possible answers; `.lake/build/bin/cas-peer manifest tests/claims/refused/E13.json` prints `E13 answers: pair pair.associative_algebras.modules_total of cat.associative_algebras has no answer`; in `tests/scenarios/laws/010.op/ring-additive.json` and `ring-multiplicative.json` the operation of 2 and 3 in ℤ/6 is 5 for one functor and 0 for the other.
