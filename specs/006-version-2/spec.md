# Version 2: contract of the ordinary categories: sets, orders, groups, rings, modules

**Depends on:** version 1: features 002 to 005 of this repository.

## Purpose

This feature exports the obligations of the following categories: sets, orders, groups, rings, modules. The exported text, the value forms and the scenarios are all that the author of an implementation needs.

## What the version delivers

| Milestones | Mathematics |
| --- | --- |
| v2.28–v2.32 | All sets and all maps: composition, equality, products, coproducts, equalizers, coequalizers, fibre products, pushouts, limits and colimits of small diagrams, exponentials, images; the category of arrows. |
| v2.33–v2.38 | Isomorphisms of sets; cardinals with sum, product and power; operations that need finiteness; subobjects, their Boolean operations, and predicates on points and on subsets. |
| v2.39–v2.41 | Sets over and under a fixed set, pointed sets and their adjunctions, sets with an endomorphism. |
| v2.42–v2.45 | The order of cardinalities; countable sets, where an enumeration exists; enumerated and listed sets, where one is chosen; maps that preserve positions. |
| v2.46–v2.48 | Quotients by relations, injective maps, relations, partial maps, diagrams of sets. |
| v2.49–v2.56 | Preorders, partial and linear orders, well-orders with ordinal arithmetic, Boolean algebras. |
| v2.57–v2.63 | Magmas, semigroups and monoids, written multiplicatively and additively; free monoids and presentations. |
| v2.64–v2.70 | Groups and abelian groups; subgroups, normal subgroups and quotients; actions, orbits, stabilizers and torsors; arrows of groups. |
| v2.71–v2.76 | Semirings, rings, commutative rings, division rings and fields; units, characteristic, localization, the ring of integers. |
| v2.77 | Ideals and their operations; ideals with chosen generators; Gröbner bases for a chosen monomial order; finite fields. |
| v2.78–v2.85 | All modules over a ring and all linear maps: kernels, cokernels, direct sums and products, Hom and tensor product, change of rings; free modules on a set with their universal property. |
| v2.86–v2.92 | Modules with a chosen basis, coordinates, free and finitely generated modules, matrices relative to chosen bases, normal forms, decompositions over a principal ideal domain. |
| v2.93–v2.104 | Submodules and quotient modules with their lattice operations; isomorphisms of modules and their invariants; modules with a point; finitely presented modules and presentations; endomorphisms and their normal forms; vector spaces. |

## Requirements

- **FR-001**: Each milestone sets the lean-categories revision to the one that the formal milestone of the same number published.
- **FR-002**: `api/obligations/`, `api/routes/` and `api/regions/` hold the exported text of every native item of the version. They are written by `just export-api` and never by hand.
- **FR-003**: Every value that an obligation takes or gives has a wire form with an encoder, a decoder and a round-trip check. Every law and every example of an obligation has a scenario in `tests/scenarios/laws/<item id>/`.
- **FR-004**: The manifest format, the records of requests and replies and the published value forms do not change. The transport of the messages changes once, in v2.16, to the JSON-RPC messages of the protocol `cas-computation/4`. A new value form is added beside the existing ones.

## Success criteria

- **SC-001**: `just export-api && git diff --exit-code api/` exits 0 at the end of every milestone.
- **SC-002**: The reference leaf passes every scenario of the version.
- **SC-003**: The text of an obligation defines each of its arguments, its result, its laws and its regions without a reference to a source file.

## Out of scope

The contract does not state which implementation computes an obligation, and it does not restrict an obligation to the inputs that some implementation covers.
