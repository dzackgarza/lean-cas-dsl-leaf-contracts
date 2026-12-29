# Version 3: contract of algebras, presented groups, commutative algebra, topology, geometry

**Depends on:** version 2, [feature 006](../006-version-2/spec.md).

## Purpose

This feature exports the obligations of the following categories: algebras, presented groups, commutative algebra, topology, geometry. The exported text, the value forms and the scenarios are all that the author of an implementation needs.

## What the version delivers

Use the [programme index](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/plan/milestones.tsv) for execution order and [the task list](tasks.md) for the examples and checks. The identifiers in each row locate the work in that scope.

| Scope and milestones | Mathematics |
| --- | --- |
| `V3-SET` · v3.3–v3.11, v3.200–v3.214, v3.400–v3.405 | Constructions on sets, orders, cardinals and monoids that version 2 does not need: ordinal functions beyond the basic arithmetic, dualities and completions of ordered sets, list and polynomial functors, finite selections, free magmas. |
| `V3-GRP` · v3.12–v3.22, v3.215–v3.219, v3.406–v3.411 | Groups given by generators, permutations, matrices, presentations or polycyclic data; group extensions; crossed modules; free products with amalgamation, special subgroups and classifications of actions. |
| `V3-RNG` · v3.23–v3.42, v3.220–v3.222, v3.224–v3.234, v3.412–v3.426 | The classes of integral domains from unique factorization to Euclidean; local and Noetherian rings; polynomial and power series rings; number fields and function fields; ordered and valued fields; real numbers with enclosures. |
| `V3-MOD` · v3.43–v3.51, v3.53, v3.235–v3.239, v3.242, v3.427–v3.435, v3.437–v3.438, v3.440 | Classes of modules and what distinguishes them: chain conditions, simple and semisimple modules, projective, injective and flat modules; tensor, symmetric, exterior and divided powers; Ext and Tor; localization and completion; extension of scalars as a fibration. |
| `V3-ALG-A` · v3.54–v3.62, v3.443–v3.447 | Algebras over a commutative ring, commutative and associative algebras, structure constants for a chosen basis, bimodules. |
| `V3-ALG-B` · v3.63–v3.74, v3.244–v3.245, v3.247–v3.249, v3.448–v3.455 | Bialgebras, Hopf algebras and coalgebras; graded, filtered and super modules; complexes and homology; modules over a group. |
| `V3-CAT` · v3.75–v3.77, v3.251, v3.456–v3.458 | Categories, functors, natural transformations and adjunctions as objects of computation. |
| `V3-TOP` · v3.78–v3.85, v3.253–v3.258, v3.459–v3.462 | Topological, Hausdorff, compact, metric, complete and uniform spaces; topological commutative monoids; infinite sums. |
| `V3-GEO` · v3.87–v3.94, v3.259–v3.262, v3.463–v3.465 | Schemes, schemes over a ring, affine and projective schemes with chosen equations, varieties, quasi-coherent sheaves, divisors and line bundles. |

In v3.118 (V3-BASE) an implementer can use the obligation pages and independent scenarios for the nine additions to the frozen baseline. Test the Heisenberg products in both orders and check that the original contract still serves both Smith implementations.

## Requirements

- **FR-001**: Each milestone sets the lean-categories revision to the one that the formal milestone of the same number published.
- **FR-002**: `api/obligations/`, `api/routes/` and `api/regions/` hold the exported text of every native item of the version. They are written by `just export-api` and never by hand.
- **FR-003**: Every value that an obligation takes or gives has a wire form with an encoder, a decoder and a round-trip check. Every law and every example of an obligation has a scenario in `tests/scenarios/laws/<item id>/`.
- **FR-004**: The manifest format, the message format and the published value forms do not change. A new value form is added beside the existing ones.

## Success criteria

- **SC-001**: `just check-export` exits 0 at the end of every milestone.
- **SC-002**: The reference leaf passes every scenario of the version.
- **SC-003**: The text of an obligation defines each of its arguments, its result, its laws and its regions without a reference to a source file.

## Out of scope

The contract does not state which implementation computes an obligation, and it does not restrict an obligation to the inputs that some implementation covers.
