# Milestone v3.116: The nine additions of new mathematics are published as obligations
Deliverable: Obligation pages and wire scenarios for quandles, commuting pairs, Heisenberg groups, central involutions, comparisons of squares, double covers, two presentations of ℤ[√2], indices of disjoint families and lifts of homomorphisms.
Inspect: `cat tests/scenarios/additions/heisenberg.json` holds the request for (1,0,0) · (0,1,0) in the Heisenberg group modulo 2 with the reply (1,1,1); `git diff --stat` between this revision and the one of `baseline-v3` in cas-dsl lists files below `api/` and `tests/` and the two files of the revision only.
Acceptance: just test-ci

The nine additions are published by lean-categories 005 v3.109 and v3.110 after the baseline of version 3 was fixed. The export makes them readable for the author of a leaf. No file of the library `CasContract` changes: a new construction, a new operation and a new refinement use the forms of request that exist.

## T501: Export the nine additions and write their wire scenarios
Role: integration
Agent: weaker
Budget: 3h
Prerequisites: lean-categories 005 T616, 002 T011 (the `test-ci` recipe that fails on a blocking failure)
Paths: lakefile.lean, lake-manifest.json, api/**, tests/scenarios/additions/**, docs/releases/additions-v3.md
Requirements: FR-001, FR-002, FR-003
Catalogue items: none, infrastructure
Proves: new mathematics is published to the leaves without a change of the contract library

### Write
1. Set the revision of lean-categories in `lakefile.lean` and `lake-manifest.json` to the commit that lean-categories 005 T616 publishes, run `just export-api` and commit the changed files below `api/`.
2. Write nine scenario files in `tests/scenarios/additions/`, in the form of the files below `tests/scenarios/laws/`. An operation that the export marks as derived gets no request of its own; its scenario lists the requests to old operations into which the published body unfolds. The values are

   | File | Requests and results |
   | --- | --- |
   | `quandles.json` | in the dihedral quandle of order 4, x ◃ y = 2x − y modulo 4: 1 ◃ 0 = 2, 0 ◃ 1 = 3; the map x ↦ x + 1 of the quandle of order 4 is accepted; the map with the values 1, 0, 2, 3 is refused as `invalid` with the pair (0, 1), because 0 ◃ 1 = 3 goes to 3 and 1 ◃ 0 = 2 |
   | `commuting-pairs.json` | ℤ/3 has 9 commuting pairs; the symmetric group on 3 points has 18 |
   | `heisenberg.json` | modulo 2: (1,0,0) · (0,1,0) = (1,1,1) and (0,1,0) · (1,0,0) = (1,1,0); modulo 3: the inverse of (1,1,0) is (2,2,1) |
   | `central-involutions.json` | ℤ/4 has the two elements 0 and 2; ℤ/3 has only 0; the element 1 of ℤ/4 is refused as `invalid` |
   | `square-comparisons.json` | on ℤ/3 with the matrix with rows (1,1), (0,1): (1,2) ↦ (0,2) |
   | `double-covers.json` | the trivial double cover of the empty set has one section, that of a set with 3 elements has 8 |
   | `root-two.json` | the norm of 3 + x is 7; the norm of y is −1; y corresponds to 1 + x |
   | `family-index.json` | for A_i = {n ≥ 1 : 2ⁱ divides n, 2ⁱ⁺¹ does not}: 40 has the index 3, 9 has the index 0; 0 is refused as `invalid` |
   | `lifts.json` | the identity of ℤ/3 along the reduction ℤ/9 → ℤ/3 has no lift; the reduction itself has the three lifts 1 ↦ 1, 1 ↦ 4, 1 ↦ 7 |

   For the inverse in `heisenberg.json`: with (a,b,c)(a′,b′,c′) = (a+a′, b+b′, c+c′+a·b′) the product (1,1,0) · (2,2,1) has the third coordinate 0 + 1 + 1·2 = 3 = 0.
3. `docs/releases/additions-v3.md` names the revision, the nine categories or operations, and for each new declaration whether the export marks it as primitive or derived.

### Accept
- `just test-ci` exits with status 0.
- `ls tests/scenarios/additions | wc -l` prints `9`.
- `git diff --name-only HEAD~1 -- CasContract | wc -l` prints `0`.
