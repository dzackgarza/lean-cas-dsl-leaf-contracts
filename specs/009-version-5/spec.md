# Version 5: contract of the Sage families, comparison and closing obligations

**Depends on:** version 4, [feature 008](../008-version-4/spec.md).

## Purpose

This feature exports the obligations of the following categories: the Sage families, comparison and closing obligations. The exported text, the value forms and the scenarios are all that the author of an implementation needs.

## What the version delivers

Use the [programme index](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/plan/milestones.tsv) for execution order and [the task list](tasks.md) for the examples and checks. The identifiers in each row locate the work in that scope.

| Scope and milestones | Mathematics |
| --- | --- |
| `V5-FAM-ORD` · v5.1–v5.10, v5.520–v5.522, v5.1000–v5.1005 | Semilattices and lattices in the sense of order theory, frames, graded and locally finite posets. |
| `V5-FAM-SGP` · v5.11–v5.15, v5.523, v5.1006 | Inverse, finite and generated semigroups, quasigroups, ordered monoids. |
| `V5-FAM-ALG` · v5.16–v5.26, v5.524–v5.531, v5.1007–v5.1009 | Finite-dimensional, semisimple, quaternion, cluster, Jordan, diagram and differential graded algebras; Hopf algebras of combinatorics. |
| `V5-FAM-LIE` · v5.28–v5.53, v5.532–v5.542, v5.1010–v5.1018 | Root systems, Weyl and Coxeter groups, Lie and Kac–Moody algebras, Hecke algebras, quantum groups, crystals and representations. |
| `V5-FAM-GRA` · v5.55–v5.66, v5.543–v5.546, v5.548–v5.553, v5.1019–v5.1025 | Graphs, networks, matroids, designs, codes, automata, games, propositional formulas. |
| `V5-FAM-TAB` · v5.67–v5.81, v5.554–v5.562, v5.1026–v5.1028 | Partitions, compositions, words, tableaux, trees, symmetric functions, species. |
| `V5-FAM-CVX` · v5.82–v5.85, v5.563–v5.565, v5.1029 | Polyhedra, cones, fans, lattice polytopes, linear and conic programs. |
| `V5-FAM-ALGGEO` · v5.472–v5.480, v5.582–v5.583, v5.1037–v5.1039 | Curves, surfaces, abelian and toric varieties, vector bundles, stacks, Hodge structures. |
| `V5-FAM-NUM` · v5.86–v5.91, v5.566–v5.573, v5.1030–v5.1031 | Elliptic curves, modular forms and symbols, L-functions, Drinfeld modules, Dirichlet characters. |
| `V5-FAM-TOP` · v5.481–v5.497, v5.584–v5.589, v5.1040–v5.1046 | Simplicial sets and complexes, CW complexes, knots, manifolds, smooth maps, Lie groups. |
| `V5-FAM-ANA` · v5.92–v5.99, v5.574–v5.581, v5.1032–v5.1036 | Special functions, differential equations, transforms, probability, symbolic expressions. |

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
