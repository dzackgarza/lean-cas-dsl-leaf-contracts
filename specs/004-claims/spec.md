# Claims: what a leaf implements, and what is left

**Status:** required in version 1, milestones v1.11 and v1.12.
**Owners:** the contract role of this repository; the vocabulary by [feature 013 of lean-categories](https://github.com/dzackgarza/lean-categories/blob/main/specs/013-obligations-and-routes/obligations.md); the definition of the residual by [cas-dsl](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/architecture/residual.md).
**Normative text of the claim language:** [docs/claims.md](../../docs/claims.md).

A leaf states for each operation the subcategory of its domain on which it computes the operation: a property of objects and a class of maps, both with a published name. This feature defines the manifest of claims, its admission, the computation of what no claim covers, and the exported descriptions from which a leaf author works.

## Mathematics

Let `F : C ⥤ D` be an operation. A region of `C` is a property `P` of objects that is invariant under isomorphism, together with a class `W` of maps that contains the identities and is closed under composition. The objects of `P` with the maps of `W` between them form a subcategory with the faithful inclusion `i`; for the class of all maps it is full. A claim on `(P, W)` is the statement that a program computes `i ⋙ F`. A claim can also name no class of maps; then it concerns the values at objects only. For a transformation `α : L ⟶ R` the claim concerns the components of `α` at the objects of `P`; the restricted family is again natural, and nothing more is computed.

A second claim on `Q` gives values at the objects of `P ∪ Q`. It gives no values at the maps between an object of `P` and one of `Q`, because the full subcategory on `P ∪ Q` has such maps and neither claim contains them.

A claim says nothing about objects outside of `P`. If `F` is the left Kan extension of `i ⋙ F` along `i`, the values elsewhere are determined, and a registered plan says how to compute them. Otherwise they are not determined.

## User stories

1. **State a partial implementation (P1).** An author claims `046.nth` for finite enumerated sets and marks the infinite ones as in progress. *Independent test:* the audit prints `covered` and `in-progress` and the residual `infinite`, without starting the program.
2. **Be refused for an imprecise claim (P1).** A claim with an unpublished region, with too many maps, or overlapping another one of the same backend is refused with its position in the file. *Independent test:* one manifest for each of the fourteen codes.
3. **Work from exported files (P1).** An author who has only `api/` and `docs/claims.md` finds the domain, the requests, the laws, the regions and an example of an obligation. *Independent test:* the exported file of `046.nth` contains all of them and no name from the Lean sources.
4. **Use a theorem in place of an implementation (P2).** An author claims `nth` on finite sets and initial segments on infinite ones and uses the published extension. *Independent test:* the audit prints `covered` for both regions, and `open` with the missing obligation if the second claim is deleted.
5. **Name one of two functors in a request (P1).** A backend for rings receives, with the ring, the name of the functor through which the ring is a magma. *Independent test:* the same elements give two different answers, and a request without the name is `malformed`.
6. **Answer for a pair of functors (P1).** An author claims an operation on algebras. The page `api/routes/cat.associative_algebras.txt` shows that an algebra is a module in two ways and that nobody has said which one an expression without a name means. The author writes one of the three answers into the manifest. *Independent test:* the manifest without the entry is refused with E13, the manifest with it is admitted, and the audit prints the answer.

## Requirements

- **FR-001** The manifest of format 3 has the eight fields of [docs/claims.md](../../docs/claims.md#3-the-manifest). Unknown and missing fields are refused.
- **FR-002** A region of a claim is a conjunction of published regions of the source of the obligation, and its class of maps is `none` or a published class of this category. An unpublished region or class is refused, and the message lists the published ones.
- **FR-003** A manifest is admitted as a whole or refused with one of the fourteen codes, a position and a message. Admission starts no backend and does not state that a claim is true.
- **FR-004** Coverage of maps is stated separately from coverage of objects. A map between objects of two claims is not covered.
- **FR-005** The residual of an obligation is computed by one library function from the manifest and the published rows, as defined in [residual.md](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/architecture/residual.md). The program `cas-peer` and the kernel use this function.
- **FR-006** An object that no published fact places inside or outside a region is `undetermined` for this region. It is given to a claim only if the claim contains every cell in which the published facts allow the object to lie; so a claim without a restriction contains it, and a claim restricted to this region never does.
- **FR-007** The selection of a claim for an object returns only claims whose region contains the object. This is a theorem about the selection function.
- **FR-008** In format 3 a domain is expressed by regions, and every version number is 0. The three addresses of format 2 whose versions 1 and 2 stand for finite and countable sets stay admitted in format 2 and get no successors.
- **FR-009** Files exported below `api/` describe obligations, regions and routes in mathematical language, and the commit check fails if they are out of date.
- **FR-010** There is at least one conformance scenario for each law, each example and each constructor of each region of an obligation with requests. Scenarios outside the claims of a manifest are skipped and printed as such.
- **FR-011** A manifest of format 2 is admitted as before. It makes no claims.
- **FR-012** The published answers for parallel routes are exported. A request that depends on one of several functors names the functor.
- **FR-013** For each category `api/routes/<category>.txt` lists every pair of parallel routes: both as named functors with their values on a general object and a general map, the target, and the published answer or the three possible answers with the data that each needs.
- **FR-014** A manifest that claims an obligation on a category answers in its field `answers` each open pair from this category (E13). An entry for a pair with a published answer agrees with it (E14). `prefer` and `distinct` need no proof; `cell` names a published cell.

## Success criteria

- **SC-001** `uv run --frozen --no-sync pytest -q tests/contract/test_claims.py tests/contract/test_coverage.py tests/contract/test_answers.py` passes, with one refused manifest for each code.
- **SC-002** `cas-peer audit` prints for the manifests of the test directory exactly the committed outputs, apart from the two revisions in the first line.
- **SC-003** `just export-api && git diff --exit-code api/` exits 0 on a clean tree.
- **SC-004** `cas-peer run --manifest tests/claims/reference.json tests/scenarios/laws` prints only lines that begin with `ok` or `skipped (unclaimed)`.
- **SC-005** `api/routes/cat.rings.txt` shows that the pair of monoids has two names, and `api/routes/cat.associative_algebras.txt` ends with `open 1`.

## Edge cases

- A claim with an empty list `inside` on a category without published regions covers the one cell `all`.
- Two regions of one claim that exclude each other give a claim on no object. It is admitted, it is true, and it covers no cell; the residual is the same as without it.
- A constructor that always lies in a region leaves the complement empty for this constructor; the complement of a claim restricted to it stays open for the others.
- Two claims of one backend, one on a region and one restricted to constructors that never lie in this region, do not overlap.
- For the class `isos` there are no maps between different cells, because regions are invariant under isomorphism.
