# The interface of sets with injective maps

**Status:** required in version 1, milestone v1.19. **Depends on:** lean-categories 014 v1.19 and `004-claims`.

This feature exports the category `MonoSets` of lean-categories: all sets, with the injective maps as morphisms. It is part of the closing audit of version 1. A weaker model than the one that built version 1 carries it out, from the [role document](../../docs/roles/contract.md), this specification, the catalogue file `specs/012-category-interfaces/items/087-mono-sets.md` of lean-categories and the task record. The question is whether a new category passes through the contract by a new revision, an export and scenarios, without a change of the library.

## The twelve items at the boundary

The formal rows have the full category as their source. Finiteness is a region, not a hypothesis. A derived item is evaluated from others and is never requested from a leaf.

| Item | Content | Appears in the export as |
| --- | --- | --- |
| `087.injection` | a map f with f(x) = f(x′) ⇒ x = x′ is a morphism; composites and identities are morphisms; if g ∘ f is injective, f is | request |
| `087.to-sets` | the faithful functor `MonoSets → Sets`, identity on objects and maps; not full | derived |
| `087.core-inclusion` | the functor `Core(Sets) → MonoSets`; it is the core of `MonoSets` | derived |
| `087.disjoint-union` | the functor (X, Y) ↦ X ⊔ Y, (f, g) ↦ f ⊔ g with unit ∅; the inclusions are morphisms; X ⊔ Y is not a coproduct in `MonoSets` | derived |
| `087.core-triangle` | the two routes from `Core(Sets)` to `Sets` agree | answer of a pair of routes |
| `087.cardinality` | the functor X ↦ \|X\|, f ↦ (\|X\| ≤ \|Y\|) to the ordered cardinalities | derived |
| `087.cardinality-triangle` | the two routes from `Core(Sets)` to the cardinalities agree | answer of a pair of routes |
| `087.k-subsets` | the functor Sub_k(X) = {A ⊆ X : \|A\| = k}, Sub_k(f)(A) = f(A), for every k ∈ ℕ | request |
| `087.k-subsets-inclusion` | the natural inclusion Sub_k(X) → 𝒫(X), given by indicator maps X → {0, 1} | request |
| `087.two-subsets-comparison` | on bijections, Sub_2 is the functor of two-element subsets of `Core(Sets)` | comparison |
| `087.partial-inverse` | f ↦ the partial map Y ⇀ X defined on f(X) with f(x) ↦ x; contravariant | request |
| `087.count-injections` | n(n−1)⋯(n−k+1) injections from k to n elements, as words without repeats in lexicographic order | derived |

## Wire forms of the four requests

Elements of a finite set are positions 0, 1, 2, …. The existing value forms are sufficient.

| Item | Argument | Result |
| --- | --- | --- |
| `087.injection` | X, Y and the list of the values of f by position | the morphism, or the refusal `invalid` with two different positions of equal value |
| `087.k-subsets`, objects | X and k | the list of the subsets, each an increasing list of k positions, in lexicographic order |
| `087.k-subsets`, maps | k and a morphism f | for each subset of X, in that order, its image, as an increasing list of positions of Y |
| `087.k-subsets`, `image` and `mem` | a list of k positions without repeats; a subset and a position | the subset, as an increasing list; true or false |
| `087.k-subsets-inclusion` | X, k and a subset, as an increasing list | the list of the values 0 or 1 at the positions of X |
| `087.partial-inverse` | a morphism f : X → Y | for each position of Y a position of X, or the added point |

The refusal `invalid` of `087.injection` is an error reply with this kind, whose message ends with `positions <i> and <j>`: `j` is the first position whose value has occurred before, and `i` is the first position with this value. A scenario compares the kind only, by the rule for shortened replies; the author of a leaf tests the positions.

`FixedSubsetsMap(k, f)` requires an injective f also for k = 0, because Sub_k is a functor on injective maps.

## Requirements

- **FR-001**: The export contains nine obligation files `api/obligations/087.<name>.md`: injection, to-sets, core-inclusion, disjoint-union, cardinality, k-subsets, k-subsets-inclusion, partial-inverse, count-injections. Each begins with the statement of the catalogue. Four of them describe requests; the other five say "derived" and from what.
- **FR-002**: `api/regions/cat.mono_sets.txt` names the regions `clf.mono_sets.finite` and `clf.mono_sets.infinite` with an example of each, the fact that they cover the category and are disjoint, and the fact that there is no map from an infinite to a finite object.
- **FR-003**: `api/routes/cat.mono_sets.txt` and `api/routes/cat.core_sets.txt` give the answers of the two pairs of parallel routes. Both are published cells, so no leaf has to answer a pair of this category.
- **FR-004**: Each law of the four requests has a scenario that fails for a constant answer.
- **FR-005**: `CasContract/**`, `peer/**`, `python/**` and `tools/**` do not change.
- **FR-006**: The document `docs/roles/contract.md` is sufficient for this work.

## Success criteria

- **SC-001**: `just export-api && git diff --exit-code api/` exits 0.
- **SC-002**: A leaf author writes a leaf for the four requests from `api/`, `docs/claims.md`, `python/` and the scenarios alone (lean-cas-dsl-leaves 092).
