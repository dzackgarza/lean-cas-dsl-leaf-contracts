# Version 3: contract of algebras, presented groups, commutative algebra, topology, geometry

**Depends on:** version 2, [feature 006](../006-version-2/spec.md).

## Purpose

This feature exports the obligations of the following categories: algebras, presented groups, commutative algebra, topology, geometry. The exported text, the value forms and the scenarios are all that the author of an implementation needs.

## What the version delivers

| Milestones | Mathematics |
| --- | --- |
| v3.3–v3.11 | Constructions on sets, orders, cardinals and monoids that version 2 does not need: ordinal functions beyond the basic arithmetic, dualities and completions of ordered sets, list and polynomial functors, finite selections, free magmas. |
| v3.12–v3.22 | Groups given by generators, permutations, matrices, presentations or polycyclic data; group extensions; crossed modules; free products with amalgamation, special subgroups and classifications of actions. |
| v3.23–v3.42 | The classes of integral domains from unique factorization to Euclidean; local and Noetherian rings; polynomial and power series rings; number fields and function fields; ordered and valued fields; real numbers with enclosures. |
| v3.43–v3.53 | Classes of modules and what distinguishes them: chain conditions, simple and semisimple modules, projective, injective and flat modules; tensor, symmetric, exterior and divided powers; Ext and Tor; localization and completion; extension of scalars as a fibration. |
| v3.54–v3.62 | Algebras over a commutative ring, commutative and associative algebras, structure constants for a chosen basis, bimodules. |
| v3.63–v3.74 | Bialgebras, Hopf algebras and coalgebras; graded, filtered and super modules; complexes and homology; modules over a group. |
| v3.75–v3.77 | Categories, functors, natural transformations and adjunctions as objects of computation. |
| v3.78–v3.85 | Topological, Hausdorff, compact, metric, complete and uniform spaces; topological commutative monoids; infinite sums. |
| v3.86–v3.94 | Schemes, schemes over a ring, affine and projective schemes with chosen equations, varieties, quasi-coherent sheaves, divisors and line bundles. |

## Requirements

- **FR-001**: Each milestone sets the lean-categories revision to the one that the formal milestone of the same number published.
- **FR-002**: `api/obligations/`, `api/routes/` and `api/regions/` hold the exported text of every native item of the version. They are written by `just export-api` and never by hand.
- **FR-003**: Every value that an obligation takes or gives has a wire form with an encoder, a decoder and a round-trip check. Every law and every example of an obligation has a scenario in `tests/scenarios/laws/<item id>/`.
- **FR-004**: The manifest format, the message format and the published value forms do not change. A new value form is added beside the existing ones.

## Success criteria

- **SC-001**: `just export-api && git diff --exit-code api/` exits 0 at the end of every milestone.
- **SC-002**: The reference leaf passes every scenario of the version.
- **SC-003**: The text of an obligation defines each of its arguments, its result, its laws and its regions without a reference to a source file.

## Out of scope

The contract does not state which implementation computes an obligation, and it does not restrict an obligation to the inputs that some implementation covers.
