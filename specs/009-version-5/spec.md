# Version 5: contract of the Sage families, comparison and closing obligations

**Depends on:** version 4, [feature 008](../008-version-4/spec.md).

## Purpose

This feature exports the obligations of the following categories: the Sage families, comparison and closing obligations. The exported text, the value forms and the scenarios are all that the author of an implementation needs.

## What the version delivers

| Milestones | Mathematics |
| --- | --- |
| v5.1–v5.10 | Semilattices and lattices in the sense of order theory, frames, graded and locally finite posets. |
| v5.11–v5.15 | Inverse, finite and generated semigroups, quasigroups, ordered monoids. |
| v5.16–v5.26 | Finite-dimensional, semisimple, quaternion, cluster, Jordan, diagram and differential graded algebras; Hopf algebras of combinatorics. |
| v5.27–v5.54 | Root systems, Weyl and Coxeter groups, Lie and Kac–Moody algebras, Hecke algebras, quantum groups, crystals and representations. |
| v5.55–v5.66 | Graphs, networks, matroids, designs, codes, automata, games, propositional formulas. |
| v5.67–v5.81 | Partitions, compositions, words, tableaux, trees, symmetric functions, species. |
| v5.82–v5.85 | Polyhedra, cones, fans, lattice polytopes, linear and conic programs. |
| v5.472–v5.480 | Curves, surfaces, abelian and toric varieties, vector bundles, stacks, Hodge structures. |
| v5.86–v5.91 | Elliptic curves, modular forms and symbols, L-functions, Drinfeld modules, Dirichlet characters. |
| v5.481–v5.497 | Simplicial sets and complexes, CW complexes, knots, manifolds, smooth maps, Lie groups. |
| v5.92–v5.99 | Special functions, differential equations, transforms, probability, symbolic expressions. |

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
