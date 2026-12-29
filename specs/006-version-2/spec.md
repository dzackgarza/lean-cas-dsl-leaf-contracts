# Version 2: contract of the ordinary categories: sets, orders, groups, rings, modules

**Depends on:** version 1: features 002 to 005 of this repository.

## Purpose

This feature exports the obligations of the following categories: sets, orders, groups, rings, modules. The exported text, the value forms and the scenarios are all that the author of an implementation needs.

## What the version delivers

Use the [programme index](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/plan/milestones.tsv) for execution order and [the task list](tasks.md) for the examples and checks. The identifiers in each row locate the work in that scope.

| Scope and milestones | Mathematics |
| --- | --- |
| `V2-SETS-A` · v2.30–v2.32, v2.200, v2.400–v2.406 | All sets and all maps: composition, equality, products, coproducts, equalizers, coequalizers, fibre products, pushouts, limits and colimits of small diagrams, exponentials, images; the category of arrows. |
| `V2-SETS-B` · v2.34–v2.38, v2.201–v2.202, v2.204, v2.407 | Isomorphisms of sets; cardinals with sum, product and power; operations that need finiteness; subobjects, their Boolean operations, and predicates on points and on subsets. |
| `V2-SETS-C` · v2.39–v2.41, v2.205–v2.206, v2.408 | Sets over and under a fixed set, pointed sets and their adjunctions, sets with an endomorphism. |
| `V2-SETS-D` · v2.42–v2.44, v2.207, v2.409–v2.410 | The order of cardinalities; countable sets, where an enumeration exists; enumerated and listed sets, where one is chosen; maps that preserve positions. |
| `V2-SETS-E` · v2.46–v2.47, v2.208, v2.411 | Quotients by relations, injective maps, relations, partial maps, diagrams of sets. |
| `V2-ORD-A` · v2.50–v2.56, v2.212–v2.214, v2.412–v2.413 | Preorders, partial and linear orders, well-orders with ordinal arithmetic, Boolean algebras. |
| `V2-GRP-A` · v2.57–v2.63, v2.215, v2.414–v2.416, v2.420 | Magmas, semigroups and monoids, written multiplicatively and additively; free monoids and presentations. |
| `V2-GRP-B` · v2.64–v2.70, v2.216–v2.219, v2.417–v2.419 | Groups and abelian groups; subgroups, normal subgroups and quotients; actions, orbits, stabilizers and torsors; arrows of groups. |
| `V2-RNG-A` · v2.72–v2.76, v2.221, v2.421–v2.425 | Semirings, rings, commutative rings, division rings and fields; units, characteristic, localization, the ring of integers. |
| `V2-RNG-B` · v2.224 | Ideals and their operations; ideals with chosen generators; Gröbner bases for a chosen monomial order; finite fields. |
| `V2-MOD-A` · v2.78–v2.80, v2.82, v2.84, v2.225–v2.226, v2.228, v2.426–v2.434 | All modules over a ring and all linear maps: kernels, cokernels, direct sums and products, Hom and tensor product, change of rings; free modules on a set with their universal property. |
| `V2-MOD-B` · v2.86–v2.92, v2.229–v2.231, v2.436–v2.440 | Modules with a chosen basis, coordinates, free and finitely generated modules, matrices relative to chosen bases, normal forms, decompositions over a principal ideal domain. |
| `V2-MOD-C` · v2.93–v2.96, v2.98, v2.100–v2.105, v2.232–v2.233, v2.237, v2.239–v2.241, v2.444–v2.447 | Submodules and quotient modules with their lattice operations; isomorphisms of modules and their invariants; modules with a point; finitely presented modules and presentations; endomorphisms and their normal forms; vector spaces. |

The request and reply transport in v2.16 (V2-M00) carries the public wire scenarios for these calculations.

## Requirements

- **FR-001**: Each milestone sets the lean-categories revision to the one that the formal milestone of the same number published.
- **FR-002**: `api/obligations/`, `api/routes/` and `api/regions/` hold the exported text of every native item of the version. They are written by `just export-api` and never by hand.
- **FR-003**: Every value that an obligation takes or gives has a wire form with an encoder, a decoder and a round-trip check. Every law and every example of an obligation has a scenario in `tests/scenarios/laws/<item id>/`.
- **FR-004**: The manifest format, the records of requests and replies and the published value forms do not change. The transport of the messages changes once, in v2.16, to the JSON-RPC messages of the protocol `cas-computation/4`. A new value form is added beside the existing ones.

## Success criteria

- **SC-001**: `just check-export` exits 0 at the end of every milestone.
- **SC-002**: The reference leaf passes every scenario of the version.
- **SC-003**: The text of an obligation defines each of its arguments, its result, its laws and its regions without a reference to a source file.

## Out of scope

The contract does not state which implementation computes an obligation, and it does not restrict an obligation to the inputs that some implementation covers.
