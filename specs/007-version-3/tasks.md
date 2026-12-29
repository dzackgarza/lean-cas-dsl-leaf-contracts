# Tasks for Version 3: contract of algebras, presented groups, commutative algebra, topology, geometry [dzackgarza/lean-cas-dsl-leaf-contracts#21](https://github.com/dzackgarza/lean-cas-dsl-leaf-contracts/issues/21)
<!-- GENERATED FROM plan.json — DO NOT EDIT -->

- **Feature:** `007-version-3`
- **Workflow:** `owner-sdd`

<!-- itree-task-document:v1:start -->
## Milestone v3.3: Prove infinitude by embedding the naturals and absorbing a new point
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `infinite-sets.absorb` (ℕ⊔1≅ℕ by ∗↦0, n↦n+1) from the public protocol. These obligations support the calculation “Prove infinitude by embedding the naturals and absorbing a new point”.
Inspect: Compare `api/obligations/infinite-sets.absorb.md` with `tests/scenarios/laws/infinite-sets.absorb/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U01: T30001
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T30001 id = "T30001"
    order = 0
    prerequisites = ["dzackgarza/lean-categories#279:T30001"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.3. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.3, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U02: T30002
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
Agent: standard
- [ ] T30002 id = "T30002"
    order = 1
    prerequisites = ["T30001"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to prove infinitude by embedding the naturals and absorbing a new point. Role: contract. Items: `infinite-sets.is-infinite`, `infinite-sets.absorb`. The exported rows state the mathematics; the entries are in the category file [infinite-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/infinite-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.200: Descend a map to a subquotient and compare the possible sections
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `subquotients-sets.descend-along-a-subquotient` (a(m,n)=(n,m) on ℤ×ℤ with Q=ℚ fails at S (n=0)) from the public protocol. These obligations support the calculation “Descend a map to a subquotient and compare the possible sections”.
Inspect: Compare `api/obligations/subquotients-sets.descend-along-a-subquotient.md` with `tests/scenarios/laws/subquotients-sets.descend-along-a-subquotient/example.json`. Check the request, answer and admitted region against the reference implementation. Check `retracts-sets.retract` (X=ℤ, Q=[5], r the remainder and l the inclusion). Run every listed wire scenario.
Acceptance: just test-push

### Unit U349: T38001
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: weaker
- [ ] T38001 id = "T38001"
    order = 2
    prerequisites = ["dzackgarza/lean-categories#279:T30002", "dzackgarza/lean-categories#279:T30003", "dzackgarza/lean-categories#279:T30004", "dzackgarza/lean-categories#279:T30005", "dzackgarza/lean-categories#279:T30006"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.200. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.200, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U03: T30003
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.25h
Agent: standard
- [ ] T30003 id = "T30003"
    order = 3
    prerequisites = ["T38001"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to descend a map to a subquotient and compare the possible sections (`subquotients-sets.descend-along-a-subquotient`). Role: contract. Items: `subquotients-sets.presentation`, `subquotients-sets.ambient`, `subquotients-sets.descend-along-a-subquotient`, `subquotients-sets.compose`, `subquotients-sets.order-and-cardinality`. The exported rows state the mathematics; the entries are in the category file [subquotients-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/subquotients-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U04: T30004
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
Agent: standard
- [ ] T30004 id = "T30004"
    order = 4
    prerequisites = ["T38001"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to descend a map to a subquotient and compare the possible sections (`retracts-sets.retract`). Role: contract. Items: `retracts-sets.retract`, `retracts-sets.to-subobject`. The exported rows state the mathematics; the entries are in the category file [retracts-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/retracts-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.4: Compute solution sets as unions of intervals and decide membership at endpoints
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `interval-unions.contains` (1∉[0,1)∪(1,2]) from the public protocol. These obligations support the calculation “Compute solution sets as unions of intervals and decide membership at endpoints”.
Inspect: Compare `api/obligations/interval-unions.contains.md` with `tests/scenarios/laws/interval-unions.contains/example.json`. Check the request, answer and admitted region against the reference implementation. Check `interval-unions.interior-closure-boundary` (cl([0,1)∪(1,2))=[0,2], boundary {0,1,2}), `interval-unions.solution-set` ({x²−2>0}=(−∞,−√2)∪(√2,∞)). Run every listed wire scenario.
Acceptance: just test-push

### Unit U05: T30005
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T30005 id = "T30005"
    order = 5
    prerequisites = ["dzackgarza/lean-categories#279:T30007", "dzackgarza/lean-categories#279:T30008", "dzackgarza/lean-categories#279:T30009", "dzackgarza/lean-categories#279:T30010"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.4. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.4, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U06: T30006
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
Agent: standard
- [ ] T30006 id = "T30006"
    order = 6
    prerequisites = ["T30005"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compute solution sets as unions of intervals and decide membership at endpoints (`interval-unions.contains`). Role: contract. Items: `interval-unions.interval`, `interval-unions.normal-form`, `interval-unions.contains`, `interval-unions.boolean-operations`, `interval-unions.to-subobjects`, `interval-unions.connected`, `interval-unions.interior-closure-boundary`, `interval-unions.convex-hull`. The exported rows state the mathematics; the entries are in the category file [interval-unions](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/interval-unions.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U07: T30007
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.25h
Agent: standard
- [ ] T30007 id = "T30007"
    order = 7
    prerequisites = ["T30005", "T30006"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compute solution sets as unions of intervals and decide membership at endpoints (`interval-unions.solution-set`). Role: contract. Items: `interval-unions.infimum-supremum`, `interval-unions.length`, `interval-unions.image`, `interval-unions.solution-set`, `interval-unions.simplest-rational`. The exported rows state the mathematics; the entries are in the category file [interval-unions](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/interval-unions.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.201: Bound the cardinality of a filtered union by cofinality
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `001.filtered-colimit` (colim([1]⊆[2]⊆[3]⊆…)=ℕ) from the public protocol. These obligations support the calculation “Bound the cardinality of a filtered union by cofinality”.
Inspect: Compare `api/obligations/001.filtered-colimit.md` with `tests/scenarios/laws/001.filtered-colimit/example.json`. Check the request, answer and admitted region against the reference implementation. Check `003.cofinality` (2^ℵ₀≠ℵ_ω, since cof(2^ℵ₀)>ℵ₀), `004.suprema` (sup_n n=ℵ₀). Run every listed wire scenario.
Acceptance: just test-push

### Unit U350: T38002
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: weaker
- [ ] T38002 id = "T38002"
    order = 8
    prerequisites = ["dzackgarza/lean-categories#279:T30011", "dzackgarza/lean-categories#279:T30012", "dzackgarza/lean-categories#279:T30013"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.201. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.201, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U08: T30008
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
Agent: standard
- [ ] T30008 id = "T30008"
    order = 9
    prerequisites = ["T38002"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to bound the cardinality of a filtered union by cofinality (`001.filtered-colimit`). Role: contract. Items: `001.filtered-colimit`, `001.extensivity`. The exported rows state the mathematics; the entries are in the category file [001-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/001-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U09: T30009
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T30009 id = "T30009"
    order = 10
    prerequisites = ["T38002"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to bound the cardinality of a filtered union by cofinality (`003.cofinality`). Role: contract. Items: `003.cofinality`. The exported rows state the mathematics; the entries are in the category file [003-cardinals](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/003-cardinals.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U10: T30010
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T30010 id = "T30010"
    order = 11
    prerequisites = ["T38002"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to bound the cardinality of a filtered union by cofinality (`004.suprema`). Role: contract. Items: `004.suprema`. The exported rows state the mathematics; the entries are in the category file [004-cardinalities](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/004-cardinalities.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.400: Find extrema on a finite set and express unbounded values in the extended reals
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `001.extended-reals` (every nonempty subset of ℝ∪{±∞} has a supremum; sup ℕ=+∞) from the public protocol. These obligations support the calculation “Find extrema on a finite set and express unbounded values in the extended reals”.
Inspect: Compare `api/obligations/001.extended-reals.md` with `tests/scenarios/laws/001.extended-reals/example.json`. Check the request, answer and admitted region against the reference implementation. Check `005.extremum-by` (f(n)=(n−3)² on [7] has argmin {3}). Run every listed wire scenario.
Acceptance: just test-push

### Unit U456: T39048
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T39048 id = "T39048"
    order = 12
    prerequisites = ["dzackgarza/lean-categories#279:T39001", "dzackgarza/lean-categories#279:T30014"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.400. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.400, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U409: T39001
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T39001 id = "T39001"
    order = 13
    prerequisites = ["T39048", "T30008"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to find extrema on a finite set and express unbounded values in the extended reals (`001.extended-reals`). Role: contract. Items: `001.extended-reals`. The exported rows state the mathematics; the entries are in the category file [001-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/001-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U12: T30012
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
Agent: standard
- [ ] T30012 id = "T30012"
    order = 14
    prerequisites = ["T39048"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to find extrema on a finite set and express unbounded values in the extended reals (`005.extremum-by`). Role: contract. Items: `005.uniform-element`, `005.skeleton`, `005.extremum-by`. The exported rows state the mathematics; the entries are in the category file [005-finite-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/005-finite-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.5: Complete a generated poset by cuts and compute directed suprema
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `008.directed-completeness` (ℕ ∪ {∞} is directed complete) from the public protocol. These obligations support the calculation “Complete a generated poset by cuts and compute directed suprema”.
Inspect: Compare `api/obligations/008.directed-completeness.md` with `tests/scenarios/laws/008.directed-completeness/example.json`. Check the request, answer and admitted region against the reference implementation. Check `008.dedekind-macneille` (DM(2-antichain) has 4 elements). Run every listed wire scenario.
Acceptance: just test-push

### Unit U11: T30011
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T30011 id = "T30011"
    order = 15
    prerequisites = ["dzackgarza/lean-categories#279:T30015", "dzackgarza/lean-categories#279:T30016", "dzackgarza/lean-categories#279:T30017"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.5. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.5, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U13: T30013
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.5h
Agent: standard
- [ ] T30013 id = "T30013"
    order = 16
    prerequisites = ["T30011"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to complete a generated poset by cuts and compute directed suprema (`008.directed-completeness`). Role: contract. Items: `008.generated-poset`, `008.embeds-in`, `008.directed-completeness`, `008.directed-ideals`, `008.intervals-poset`, `008.cofinal-subset`. The exported rows state the mathematics; the entries are in the category file [008-partial-orders](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/008-partial-orders.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U14: T30014
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T30014 id = "T30014"
    order = 17
    prerequisites = ["T30011", "T30013"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to complete a generated poset by cuts and compute directed suprema (`008.dedekind-macneille`). Role: contract. Items: `008.dedekind-macneille`. The exported rows state the mathematics; the entries are in the category file [008-partial-orders](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/008-partial-orders.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.401: Recover maximal chains, antichains and ranks of a partial order
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `008.maximal-chains` (the Boolean lattice on 3 atoms has 6 maximal chains) from the public protocol. These obligations support the calculation “Recover maximal chains, antichains and ranks of a partial order”.
Inspect: Compare `api/obligations/008.maximal-chains.md` with `tests/scenarios/laws/008.maximal-chains/example.json`. Check the request, answer and admitted region against the reference implementation. Check `008.has-linear-extension` (divisors of 6 extend to 1<2<3<6), `008.height-of-element` (krull dimension of divisors of 12 is 3). Run every listed wire scenario.
Acceptance: just test-push

### Unit U457: T39049
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T39049 id = "T39049"
    order = 18
    prerequisites = ["dzackgarza/lean-categories#279:T39002", "dzackgarza/lean-categories#279:T39003", "dzackgarza/lean-categories#279:T30018"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.401. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.401, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U410: T39002
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
Agent: standard
- [ ] T39002 id = "T39002"
    order = 19
    prerequisites = ["T39049", "T30014"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover maximal chains, antichains and ranks of a partial order (`008.maximal-chains`). Role: contract. Items: `008.maximal-chains`, `008.maximal-antichains`. The exported rows state the mathematics; the entries are in the category file [008-partial-orders](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/008-partial-orders.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U411: T39003
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.25h
Agent: standard
- [ ] T39003 id = "T39003"
    order = 20
    prerequisites = ["T39049", "T39002"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover maximal chains, antichains and ranks of a partial order (`008.has-linear-extension`). Role: contract. Items: `008.connected-components`, `008.has-linear-extension`, `008.well-founded-rank`, `008.height-of-element`, `008.toggle`. The exported rows state the mathematics; the entries are in the category file [008-partial-orders](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/008-partial-orders.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.6: Recognize a dense linear order and compute its Dedekind completion
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `009.is-dense` (ℚ ≅ ℚ∖{0}) from the public protocol. These obligations support the calculation “Recognize a dense linear order and compute its Dedekind completion”.
Inspect: Compare `api/obligations/009.is-dense.md` with `tests/scenarios/laws/009.is-dense/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U15: T30015
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T30015 id = "T30015"
    order = 21
    prerequisites = ["dzackgarza/lean-categories#279:T30019", "dzackgarza/lean-categories#279:T30020"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.6. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.6, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U16: T30016
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
Agent: standard
- [ ] T30016 id = "T30016"
    order = 22
    prerequisites = ["T30015"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recognize a dense linear order and compute its Dedekind completion. Role: contract. Items: `009.forget-to-distributive-lattices`, `009.is-dense`. The exported rows state the mathematics; the entries are in the category file [009-linear-orders](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/009-linear-orders.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.402: Compare monomials in matrix and local orders
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `009.matrix-order` (rows (1,1),(1,0): deglex on ℕ²) from the public protocol. These obligations support the calculation “Compare monomials in matrix and local orders”.
Inspect: Compare `api/obligations/009.matrix-order.md` with `tests/scenarios/laws/009.matrix-order/example.json`. Check the request, answer and admitted region against the reference implementation. Check `009.local-monomial-order` (negative lex: 1 ≻ x ≻ x²). Run every listed wire scenario.
Acceptance: just test-push

### Unit U458: T39050
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T39050 id = "T39050"
    order = 23
    prerequisites = ["dzackgarza/lean-categories#279:T39004"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.402. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.402, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U412: T39004
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
Agent: standard
- [ ] T39004 id = "T39004"
    order = 24
    prerequisites = ["T39050", "T30016"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compare monomials in matrix and local orders. Role: contract. Items: `009.matrix-order`, `009.local-monomial-order`. The exported rows state the mathematics; the entries are in the category file [009-linear-orders](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/009-linear-orders.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.202: Build a semigroup from a magma and compare coproducts before and after imposing associativity
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `011.reflection-from-magmas` (the reflection of ({0,1},xy=1-x) has one element) from the public protocol. These obligations support the calculation “Build a semigroup from a magma and compare coproducts before and after imposing associativity”.
Inspect: Compare `api/obligations/011.reflection-from-magmas.md` with `tests/scenarios/laws/011.reflection-from-magmas/example.json`. Check the request, answer and admitted region against the reference implementation. Check `010.coproduct` (1⊔1 is infinite). Run every listed wire scenario.
Acceptance: just test-push

### Unit U351: T38003
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: weaker
- [ ] T38003 id = "T38003"
    order = 25
    prerequisites = ["dzackgarza/lean-categories#279:T30021", "dzackgarza/lean-categories#279:T30022", "dzackgarza/lean-categories#279:T30023"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.202. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.202, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U17: T30017
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
Agent: standard
- [ ] T30017 id = "T30017"
    order = 26
    prerequisites = ["T38003"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to build a semigroup from a magma and compare coproducts before and after imposing associativity (`010.coproduct`). Role: contract. Items: `010.coproduct`, `010.power-magma`, `010.subquotient`, `010.automorphism-group`. The exported rows state the mathematics; the entries are in the category file [010-magmas](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/010-magmas.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U18: T30018
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
Agent: standard
- [ ] T30018 id = "T30018"
    order = 27
    prerequisites = ["T38003"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to build a semigroup from a magma and compare coproducts before and after imposing associativity (`011.reflection-from-magmas`). Role: contract. Items: `011.reflection-from-magmas`, `011.colimit`, `011.index-period`. The exported rows state the mathematics; the entries are in the category file [011-semigroups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/011-semigroups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.403: Construct semidirect and wreath products from monoid actions
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `011.semidirect-product` (with trivial action it is the product) from the public protocol. These obligations support the calculation “Construct semidirect and wreath products from monoid actions”.
Inspect: Compare `api/obligations/011.semidirect-product.md` with `tests/scenarios/laws/011.semidirect-product/example.json`. Check the request, answer and admitted region against the reference implementation. Check `012.group-completion` (F_Mon(S)^gp≅F_Grp(S)). Run every listed wire scenario.
Acceptance: just test-push

### Unit U459: T39051
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T39051 id = "T39051"
    order = 28
    prerequisites = ["dzackgarza/lean-categories#279:T39005", "dzackgarza/lean-categories#279:T30024", "dzackgarza/lean-categories#279:T30025"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.403. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.403, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U413: T39005
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T39005 id = "T39005"
    order = 29
    prerequisites = ["T39051", "T30018"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to construct semidirect and wreath products from monoid actions (`011.semidirect-product`). Role: contract. Items: `011.semidirect-product`. The exported rows state the mathematics; the entries are in the category file [011-semigroups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/011-semigroups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U19: T30019
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
Agent: standard
- [ ] T30019 id = "T30019"
    order = 30
    prerequisites = ["T39051"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to construct semidirect and wreath products from monoid actions (`012.group-completion`). Role: contract. Items: `012.group-completion`, `012.localization`, `012.dedekind-finite`. The exported rows state the mathematics; the entries are in the category file [012-monoids](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/012-monoids.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.7: Recover a commutative monoid’s group completion and localization in both notations
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `021.colimit` (coeq(2,0: ℕ⇉ℕ)=ℤ/2) from the public protocol. These obligations support the calculation “Recover a commutative monoid’s group completion and localization in both notations”.
Inspect: Compare `api/obligations/021.colimit.md` with `tests/scenarios/laws/021.colimit/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U20: T30020
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T30020 id = "T30020"
    order = 31
    prerequisites = ["dzackgarza/lean-categories#279:T30026", "dzackgarza/lean-categories#279:T30027", "dzackgarza/lean-categories#279:T30028", "dzackgarza/lean-categories#279:T30029", "dzackgarza/lean-categories#279:T30030"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.7. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.7, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U21: T30021
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
Agent: standard
- [ ] T30021 id = "T30021"
    order = 32
    prerequisites = ["T30020"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover a commutative monoid’s group completion and localization in both notations. Role: contract. Items: `021.colimit`, `021.tensor`. The exported rows state the mathematics; the entries are in the category file [021-commutative-monoids](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/021-commutative-monoids.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.203: Recover a cover from its fibres and compare inverse images after base change
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `041.fibres-family` (the family (1,2,0) over [3] corresponds to a map [3]→[3]) from the public protocol. These obligations support the calculation “Recover a cover from its fibres and compare inverse images after base change”.
Inspect: Compare `api/obligations/041.fibres-family.md` with `tests/scenarios/laws/041.fibres-family/example.json`. Check the request, answer and admitted region against the reference implementation. Check `006.generated-cover` (residue classes mod 3 partition ℤ). Run every listed wire scenario.
Acceptance: just test-push

### Unit U352: T38004
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: weaker
- [ ] T38004 id = "T38004"
    order = 33
    prerequisites = ["dzackgarza/lean-categories#279:T30031", "dzackgarza/lean-categories#279:T30032"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.203. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.203, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U22: T30022
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
Agent: standard
- [ ] T30022 id = "T30022"
    order = 34
    prerequisites = ["T38004"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover a cover from its fibres and compare inverse images after base change (`041.fibres-family`). Role: contract. Items: `041.functor-action`, `041.fibres-family`. The exported rows state the mathematics; the entries are in the category file [041-arrows-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/041-arrows-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U23: T30023
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
Agent: standard
- [ ] T30023 id = "T30023"
    order = 35
    prerequisites = ["T38004"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover a cover from its fibres and compare inverse images after base change (`006.generated-cover`). Role: contract. Items: `006.limits-and-colimits`, `006.generated-cover`. The exported rows state the mathematics; the entries are in the category file [006-subobjects-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/006-subobjects-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.204: Enumerate a filtered union and test when computations descend to the colimit
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `046.increasing-union-traversal` (X_i=[i]² with box order gives the box order of ℕ²) from the public protocol. These obligations support the calculation “Enumerate a filtered union and test when computations descend to the colimit”.
Inspect: Compare `api/obligations/046.increasing-union-traversal.md` with `tests/scenarios/laws/046.increasing-union-traversal/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U353: T38005
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: weaker
- [ ] T38005 id = "T38005"
    order = 36
    prerequisites = ["dzackgarza/lean-categories#279:T30033", "dzackgarza/lean-categories#279:T30034"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.204. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.204, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U24: T30024
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T30024 id = "T30024"
    order = 37
    prerequisites = ["T38005"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to enumerate a filtered union and test when computations descend to the colimit. Role: contract. Items: `046.increasing-union-traversal`. The exported rows state the mathematics; the entries are in the category file [046-enumerated-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/046-enumerated-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.404: Traverse selections and set partitions and fold over their entries
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `046.k-subsets-traversal` (2-subsets of ℕ: 01,02,12,03,13,23; rank{1,3}=4) from the public protocol. These obligations support the calculation “Traverse selections and set partitions and fold over their entries”.
Inspect: Compare `api/obligations/046.k-subsets-traversal.md` with `tests/scenarios/laws/046.k-subsets-traversal/example.json`. Check the request, answer and admitted region against the reference implementation. Check `046.set-partitions-traversal` (for [3] the words are 000,001,010,011,012, five partitions). Run every listed wire scenario.
Acceptance: just test-push

### Unit U460: T39052
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T39052 id = "T39052"
    order = 38
    prerequisites = ["dzackgarza/lean-categories#279:T39006", "dzackgarza/lean-categories#279:T30035"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.404. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.404, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U414: T39006
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.0h
Agent: standard
- [ ] T39006 id = "T39006"
    order = 39
    prerequisites = ["T39052", "T30024"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to traverse selections and set partitions and fold over their entries. Role: contract. Items: `046.shortlex-traversal`, `046.k-subsets-traversal`, `046.permutations-traversal`, `046.set-partitions-traversal`. The exported rows state the mathematics; the entries are in the category file [046-enumerated-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/046-enumerated-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.8: Enumerate selections with and without repetitions by backtracking and Gray codes
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `finite-selections.k-multisets` (|Sym^k([n])|=binom(n+k−1,k) for n≥1) from the public protocol. These obligations support the calculation “Enumerate selections with and without repetitions by backtracking and Gray codes”.
Inspect: Compare `api/obligations/finite-selections.k-multisets.md` with `tests/scenarios/laws/finite-selections.k-multisets/example.json`. Check the request, answer and admitted region against the reference implementation. Check `finite-selections.gray-codes` (G_2=00,01,11,10 and R(4,2)=12,23,13,34,24,14), `finite-selections.backtracking` (binary words by appending letters). Run every listed wire scenario.
Acceptance: just test-push

### Unit U25: T30025
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T30025 id = "T30025"
    order = 40
    prerequisites = ["dzackgarza/lean-categories#279:T30036", "dzackgarza/lean-categories#279:T30037"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.8. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.8, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U26: T30026
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
Agent: standard
- [ ] T30026 id = "T30026"
    order = 41
    prerequisites = ["T30025"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to enumerate selections with and without repetitions by backtracking and Gray codes. Role: contract. Items: `finite-selections.k-multisets`, `finite-selections.k-tuples-and-arrangements`, `finite-selections.gray-codes`, `finite-selections.backtracking`. The exported rows state the mathematics; the entries are in the category file [finite-selections](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/finite-selections.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.205: Recognize a pointed fibre and descend a family through an iterated slice
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `062.support` (supp(0,3,0,5)={1,3}) from the public protocol. These obligations support the calculation “Recognize a pointed fibre and descend a family through an iterated slice”.
Inspect: Compare `api/obligations/062.support.md` with `tests/scenarios/laws/062.support/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U354: T38006
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: weaker
- [ ] T38006 id = "T38006"
    order = 42
    prerequisites = ["dzackgarza/lean-categories#279:T30038", "dzackgarza/lean-categories#279:T30040"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.205. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.205, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U28: T30028
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T30028 id = "T30028"
    order = 43
    prerequisites = ["T38006"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recognize a pointed fibre and descend a family through an iterated slice. Role: contract. Items: `062.support`. The exported rows state the mathematics; the entries are in the category file [062-pointed-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/062-pointed-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.405: Multiply graded families and compute their generating series
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `060.generating-series` (words on 2 letters by length: 1/(1−2t)) from the public protocol. These obligations support the calculation “Multiply graded families and compute their generating series”.
Inspect: Compare `api/obligations/060.generating-series.md` with `tests/scenarios/laws/060.generating-series/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U461: T39053
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T39053 id = "T39053"
    order = 44
    prerequisites = ["dzackgarza/lean-categories#279:T39007", "dzackgarza/lean-categories#279:T30039"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.405. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.405, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U27: T30027
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T30027 id = "T30027"
    order = 45
    prerequisites = ["T39053"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to multiply graded families and compute their generating series. Role: contract. Items: `060.generating-series`. The exported rows state the mathematics; the entries are in the category file [060-slice-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/060-slice-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.206: Recover a polynomial functor from its representing data and compute its strength
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `064.initial-algebra` (length A*→ℕ is the map given by a(∗)=0,a(x,n)=n+1) from the public protocol. These obligations support the calculation “Recover a polynomial functor from its representing data and compute its strength”.
Inspect: Compare `api/obligations/064.initial-algebra.md` with `tests/scenarios/laws/064.initial-algebra/example.json`. Check the request, answer and admitted region against the reference implementation. Check `064.strength` (F=List: (x,(1,2))↦((x,1),(x,2))). Run every listed wire scenario.
Acceptance: just test-push

### Unit U355: T38007
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: weaker
- [ ] T38007 id = "T38007"
    order = 46
    prerequisites = ["dzackgarza/lean-categories#279:T30041", "dzackgarza/lean-categories#279:T30042", "dzackgarza/lean-categories#279:T30043"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.206. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.206, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U29: T30029
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.5h
Agent: standard
- [ ] T30029 id = "T30029"
    order = 47
    prerequisites = ["T38007"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover a polynomial functor from its representing data and compute its strength. Role: contract. Items: `064.polynomial`, `064.algebras`, `064.distributive-law`, `064.initial-algebra`, `064.final-coalgebra`, `064.strength`. The exported rows state the mathematics; the entries are in the category file [064-endofunctors-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/064-endofunctors-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.207: Compute ordinal sequences by transfinite recursion and prove their laws by induction
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `065.transfinite-recursion` (f(n) = Σ_{m<n} f(m) + 1 gives 2^n on ℕ) from the public protocol. These obligations support the calculation “Compute ordinal sequences by transfinite recursion and prove their laws by induction”.
Inspect: Compare `api/obligations/065.transfinite-recursion.md` with `tests/scenarios/laws/065.transfinite-recursion/example.json`. Check the request, answer and admitted region against the reference implementation. Check `068.normal-functions` (ω^{ε₀} = ε₀), `068.fundamental-sequence` (ω²[3] = ω·3). Run every listed wire scenario.
Acceptance: just test-push

### Unit U31: T30031
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T30031 id = "T30031"
    order = 48
    prerequisites = ["dzackgarza/lean-categories#279:T30044", "dzackgarza/lean-categories#279:T30047", "dzackgarza/lean-categories#279:T30048", "dzackgarza/lean-categories#279:T030"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.207. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.207, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U30: T30030
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T30030 id = "T30030"
    order = 49
    prerequisites = ["T30031"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compute ordinal sequences by transfinite recursion and prove their laws by induction (`065.transfinite-recursion`). Role: contract. Items: `065.transfinite-recursion`. The exported rows state the mathematics; the entries are in the category file [065-well-ordered-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/065-well-ordered-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U33: T30033
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.5h
Agent: standard
- [ ] T30033 id = "T30033"
    order = 50
    prerequisites = ["T30031"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compute ordinal sequences by transfinite recursion and prove their laws by induction (`068.normal-functions`). Role: contract. Items: `068.to-well-ordered-sets`, `068.successor`, `068.cofinality`, `068.normal-functions`, `068.principal-ordinals`, `068.fundamental-sequence`. The exported rows state the mathematics; the entries are in the category file [068-ordinals](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/068-ordinals.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.9: Compare embeddings of well orders with monotone maps of finite ordinals
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `067.simplex-category` (the map [3]→[3] with values 0,2,2 is a degeneracy followed by the face omitting 1) from the public protocol. These obligations support the calculation “Compare embeddings of well orders with monotone maps of finite ordinals”.
Inspect: Compare `api/obligations/067.simplex-category.md` with `tests/scenarios/laws/067.simplex-category/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U462: T39054
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T39054 id = "T39054"
    order = 51
    prerequisites = ["dzackgarza/lean-categories#279:T30045", "dzackgarza/lean-categories#279:T30046"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.9. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.9, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U32: T30032
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T30032 id = "T30032"
    order = 52
    prerequisites = ["T39054"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compare embeddings of well orders with monotone maps of finite ordinals. Role: contract. Items: `067.simplex-category`. The exported rows state the mathematics; the entries are in the category file [067-enumerated-monotone-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/067-enumerated-monotone-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.208: Recover the lattice of partitions and the saturation of a subset
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `073.quotient-lattice` (on ℤ: (mod 4)∧(mod 6)=(mod 12), (mod 4)∨(mod 6)=(mod 2)) from the public protocol. These obligations support the calculation “Recover the lattice of partitions and the saturation of a subset”.
Inspect: Compare `api/obligations/073.quotient-lattice.md` with `tests/scenarios/laws/073.quotient-lattice/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U357: T38009
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: weaker
- [ ] T38009 id = "T38009"
    order = 53
    prerequisites = ["dzackgarza/lean-categories#279:T30049"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.208. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.208, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U34: T30034
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
Agent: standard
- [ ] T30034 id = "T30034"
    order = 54
    prerequisites = ["T38009"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover the lattice of partitions and the saturation of a subset. Role: contract. Items: `073.quotient-lattice`, `073.partitions`. The exported rows state the mathematics; the entries are in the category file [073-quotients-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/073-quotients-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.209: Construct limits and colimits of enumeration-preserving maps
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `enumeration-preserving-sets.colimits` (colim [n]=ℕ) from the public protocol. These obligations support the calculation “Construct limits and colimits of enumeration-preserving maps”.
Inspect: Compare `api/obligations/enumeration-preserving-sets.colimits.md` with `tests/scenarios/laws/enumeration-preserving-sets.colimits/example.json`. Check the request, answer and admitted region against the reference implementation. Check `enumeration-preserving-sets.limits` (the pullback of [2]⊂ℕ⊃[3] is [2]). Run every listed wire scenario.
Acceptance: just test-push

### Unit U358: T38010
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: weaker
- [ ] T38010 id = "T38010"
    order = 55
    prerequisites = ["dzackgarza/lean-categories#279:T30050"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.209. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.209, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U35: T30035
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
Agent: standard
- [ ] T30035 id = "T30035"
    order = 56
    prerequisites = ["T38010"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to construct limits and colimits of enumeration-preserving maps. Role: contract. Items: `enumeration-preserving-sets.colimits`, `enumeration-preserving-sets.limits`. The exported rows state the mathematics; the entries are in the category file [enumeration-preserving-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/enumeration-preserving-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.210: Recover a finite distributive lattice from its join irreducibles and prime ideals
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `order-lattices.is-prime-ideal` ({1,2,4} in divisors of 12) from the public protocol. These obligations support the calculation “Recover a finite distributive lattice from its join irreducibles and prime ideals”.
Inspect: Compare `api/obligations/order-lattices.is-prime-ideal.md` with `tests/scenarios/laws/order-lattices.is-prime-ideal/example.json`. Check the request, answer and admitted region against the reference implementation. Check `order-lattices.join-irreducible` (4 is join-irreducible in divisors of 12), `distributive-lattices.birkhoff-duality` (L(2-antichain) ≅ 2-chain²). Run every listed wire scenario.
Acceptance: just test-push

### Unit U359: T38011
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: weaker
- [ ] T38011 id = "T38011"
    order = 57
    prerequisites = ["dzackgarza/lean-categories#279:T30051", "dzackgarza/lean-categories#279:T30055"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.210. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.210, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U36: T30036
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
Agent: standard
- [ ] T30036 id = "T30036"
    order = 58
    prerequisites = ["T38011"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover a finite distributive lattice from its join irreducibles and prime ideals (`order-lattices.is-prime-ideal`). Role: contract. Items: `order-lattices.is-prime-ideal`, `order-lattices.join-irreducible`. The exported rows state the mathematics; the entries are in the category file [order-lattices](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/order-lattices.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U39: T30039
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T30039 id = "T30039"
    order = 59
    prerequisites = ["T38011"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover a finite distributive lattice from its join irreducibles and prime ideals (`distributive-lattices.birkhoff-duality`). Role: contract. Items: `distributive-lattices.birkhoff-duality`. The exported rows state the mathematics; the entries are in the category file [distributive-lattices](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/distributive-lattices.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.10: Evaluate Boolean expressions modulo relations and compare the Boolean ring
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `007.free` (on 2 generators: 16 elements) from the public protocol. These obligations support the calculation “Evaluate Boolean expressions modulo relations and compare the Boolean ring”.
Inspect: Compare `api/obligations/007.free.md` with `tests/scenarios/laws/007.free/example.json`. Check the request, answer and admitted region against the reference implementation. Check `007.normal-forms` (ANF of p ∨ q is p + q + pq). Run every listed wire scenario.
Acceptance: just test-push

### Unit U37: T30037
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T30037 id = "T30037"
    order = 60
    prerequisites = ["dzackgarza/lean-categories#279:T30052", "dzackgarza/lean-categories#279:T30053", "dzackgarza/lean-categories#279:T30054"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.10. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.10, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U38: T30038
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.75h
Agent: standard
- [ ] T30038 id = "T30038"
    order = 61
    prerequisites = ["T30037"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to evaluate Boolean expressions modulo relations and compare the Boolean ring. Role: contract. Items: `007.forget-to-boolean-rings`, `007.finite-cofinite`, `007.free`, `007.symbolic-subsets`, `007.normal-forms`, `007.colimit`, `007.subalgebra`. The exported rows state the mathematics; the entries are in the category file [007-boolean-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/007-boolean-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.211: Extend a partial map to a pointed map and recover it by restriction
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `partial-maps-sets.restrict-extend` (⋃ of n↦n! on [k] over k is the factorial) from the public protocol. These obligations support the calculation “Extend a partial map to a pointed map and recover it by restriction”.
Inspect: Compare `api/obligations/partial-maps-sets.restrict-extend.md` with `tests/scenarios/laws/partial-maps-sets.restrict-extend/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U360: T38012
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: weaker
- [ ] T38012 id = "T38012"
    order = 62
    prerequisites = ["dzackgarza/lean-categories#279:T30056"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.211. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.211, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U40: T30040
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T30040 id = "T30040"
    order = 63
    prerequisites = ["T38012"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to extend a partial map to a pointed map and recover it by restriction. Role: contract. Items: `partial-maps-sets.restrict-extend`. The exported rows state the mathematics; the entries are in the category file [partial-maps-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/partial-maps-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.212: Recognize a well quasi order and interpret its comparisons in a thin category
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `preorders.to-thin-categories` (C(ℕ,≤) has exactly one arrow 2 → 5) from the public protocol. These obligations support the calculation “Recognize a well quasi order and interpret its comparisons in a thin category”.
Inspect: Compare `api/obligations/preorders.to-thin-categories.md` with `tests/scenarios/laws/preorders.to-thin-categories/example.json`. Check the request, answer and admitted region against the reference implementation. Check `preorders.is-well-quasi-ordered` (ℕ² with the componentwise order is well-quasi-ordered). Run every listed wire scenario.
Acceptance: just test-push

### Unit U361: T38013
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: weaker
- [ ] T38013 id = "T38013"
    order = 64
    prerequisites = ["dzackgarza/lean-categories#279:T30057"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.212. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.212, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U41: T30041
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
Agent: standard
- [ ] T30041 id = "T30041"
    order = 65
    prerequisites = ["T38013"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recognize a well quasi order and interpret its comparisons in a thin category. Role: contract. Items: `preorders.to-thin-categories`, `preorders.closure-operator`, `preorders.is-well-quasi-ordered`. The exported rows state the mathematics; the entries are in the category file [preorders](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/preorders.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.213: Compare monoid presentations by their normal words and Tietze transformations
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `presented-monoids.irreducible-word-automaton` (for {ba→ab} the growth series is 1/(1-t)²) from the public protocol. These obligations support the calculation “Compare monoid presentations by their normal words and Tietze transformations”.
Inspect: Compare `api/obligations/presented-monoids.irreducible-word-automaton.md` with `tests/scenarios/laws/presented-monoids.irreducible-word-automaton/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U362: T38014
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: weaker
- [ ] T38014 id = "T38014"
    order = 66
    prerequisites = ["dzackgarza/lean-categories#279:T30058"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.213. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.213, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U42: T30042
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T30042 id = "T30042"
    order = 67
    prerequisites = ["T38014"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compare monoid presentations by their normal words and Tietze transformations. Role: contract. Items: `presented-monoids.irreducible-word-automaton`. The exported rows state the mathematics; the entries are in the category file [presented-monoids](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/presented-monoids.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.11: Compute the powers and closure of a relation by composition
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `relations-sets.power` (divisibility: {2,3}↦2ℕ∪3ℕ) from the public protocol. These obligations support the calculation “Compute the powers and closure of a relation by composition”.
Inspect: Compare `api/obligations/relations-sets.power.md` with `tests/scenarios/laws/relations-sets.power/example.json`. Check the request, answer and admitted region against the reference implementation. Check `relations-sets.closures` (R={(n,n+1)} on ℤ: R⁺ is <). Run every listed wire scenario.
Acceptance: just test-push

### Unit U43: T30043
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T30043 id = "T30043"
    order = 68
    prerequisites = ["dzackgarza/lean-categories#279:T30059", "dzackgarza/lean-categories#279:T30060"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.11. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.11, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U44: T30044
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
Agent: standard
- [ ] T30044 id = "T30044"
    order = 69
    prerequisites = ["T30043"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compute the powers and closure of a relation by composition. Role: contract. Items: `relations-sets.power`, `relations-sets.closures`. The exported rows state the mathematics; the entries are in the category file [relations-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/relations-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.214: Recognize the commutative operation forced by the unital interchange law
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `unital-magmas.inverses` (in ℤ/9 under multiplication 2 has inverse 5) from the public protocol. These obligations support the calculation “Recognize the commutative operation forced by the unital interchange law”.
Inspect: Compare `api/obligations/unital-magmas.inverses.md` with `tests/scenarios/laws/unital-magmas.inverses/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U363: T38015
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: weaker
- [ ] T38015 id = "T38015"
    order = 70
    prerequisites = ["dzackgarza/lean-categories#279:T30061"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.214. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.214, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U45: T30045
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T30045 id = "T30045"
    order = 71
    prerequisites = ["T38015"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recognize the commutative operation forced by the unital interchange law. Role: contract. Items: `unital-magmas.inverses`. The exported rows state the mathematics; the entries are in the category file [unital-magmas](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/unital-magmas.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.12: Compare subgroup series and find complements in a given group
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `040.upper-central-series` (Q₈: 1⊂Z(Q₈)⊂Q₈) from the public protocol. These obligations support the calculation “Compare subgroup series and find complements in a given group”.
Inspect: Compare `api/obligations/040.upper-central-series.md` with `tests/scenarios/laws/040.upper-central-series/example.json`. Check the request, answer and admitted region against the reference implementation. Check `040.composition-series` (S₄ has factors 2,3,2,2), `040.complement` (⟨(12)⟩ complements A₃ in S₃). Run every listed wire scenario.
Acceptance: just test-push

### Unit U46: T30046
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T30046 id = "T30046"
    order = 72
    prerequisites = ["dzackgarza/lean-categories#279:T30062", "dzackgarza/lean-categories#279:T30063", "dzackgarza/lean-categories#279:T30064"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.12. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.12, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U47: T30047
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
Agent: standard
- [ ] T30047 id = "T30047"
    order = 73
    prerequisites = ["T30046"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compare subgroup series and find complements in a given group (`040.upper-central-series`). Role: contract. Items: `040.subgroup-classes`, `040.maximal-and-minimal`, `040.upper-central-series`, `040.p-central-and-jennings-series`, `040.frattini`, `040.composition-series`, `040.complement`, `040.commensurability`. The exported rows state the mathematics; the entries are in the category file [040-subobjects-groups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/040-subobjects-groups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U48: T30048
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T30048 id = "T30048"
    order = 74
    prerequisites = ["T30046", "T30047"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compare subgroup series and find complements in a given group (`040.goursat`). Role: contract. Items: `040.goursat`. The exported rows state the mathematics; the entries are in the category file [040-subobjects-groups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/040-subobjects-groups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.406: Compute fixed points and classify complements of a semidirect product by crossed homomorphisms
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `operator-groups.semidirect` (ℤ/3⋊ℤ/2 by inversion is S₃) from the public protocol. These obligations support the calculation “Compute fixed points and classify complements of a semidirect product by crossed homomorphisms”.
Inspect: Compare `api/obligations/operator-groups.semidirect.md` with `tests/scenarios/laws/operator-groups.semidirect/example.json`. Check the request, answer and admitted region against the reference implementation. Check `operator-groups.nonabelian-h1` (H^1(ℤ/2,S₃) trivial action has 2 classes). Run every listed wire scenario.
Acceptance: just test-push

### Unit U463: T39055
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T39055 id = "T39055"
    order = 75
    prerequisites = ["dzackgarza/lean-categories#279:T30065", "dzackgarza/lean-categories#279:T30066", "dzackgarza/lean-categories#279:T30067"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.406. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.406, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U49: T30049
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.25h
Agent: standard
- [ ] T30049 id = "T30049"
    order = 76
    prerequisites = ["T39055"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compute fixed points and classify complements of a semidirect product by crossed homomorphisms. Role: contract. Items: `operator-groups.a-group`, `operator-groups.semidirect`, `operator-groups.crossed-homomorphisms`, `operator-groups.nonabelian-h1`, `operator-groups.operator-subgroups`. The exported rows state the mathematics; the entries are in the category file [operator-groups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/operator-groups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.13: Construct groups by amalgamation and recover free subgroups and their automorphisms
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `013.amalgam` (ℤ/4∗_{ℤ/2}ℤ/6≅SL₂(ℤ)) from the public protocol. These obligations support the calculation “Construct groups by amalgamation and recover free subgroups and their automorphisms”.
Inspect: Compare `api/obligations/013.amalgam.md` with `tests/scenarios/laws/013.amalgam/example.json`. Check the request, answer and admitted region against the reference implementation. Check `013.nielsen-schreier` (index 2 in F₂ gives rank 3), `013.automorphisms-of-free-group` ((a,b)↦(ab,b) is an automorphism). Run every listed wire scenario.
Acceptance: just test-push

### Unit U50: T30050
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T30050 id = "T30050"
    order = 77
    prerequisites = ["dzackgarza/lean-categories#279:T30068", "dzackgarza/lean-categories#279:T30069"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.13. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.13, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U51: T30051
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.25h
Agent: standard
- [ ] T30051 id = "T30051"
    order = 78
    prerequisites = ["T30050"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to construct groups by amalgamation and recover free subgroups and their automorphisms. Role: contract. Items: `013.amalgam`, `013.epimorphism-theorem`, `013.hnn-extension`, `013.nielsen-schreier`, `013.automorphisms-of-free-group`. The exported rows state the mathematics; the entries are in the category file [013-groups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/013-groups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.407: Detect nilpotence and recover the characteristic radicals of a group
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `013.is-nilpotent` (D₈ has class 2) from the public protocol. These obligations support the calculation “Detect nilpotence and recover the characteristic radicals of a group”.
Inspect: Compare `api/obligations/013.is-nilpotent.md` with `tests/scenarios/laws/013.is-nilpotent/example.json`. Check the request, answer and admitted region against the reference implementation. Check `013.is-polycyclic` (the Heisenberg group over ℤ is polycyclic), `040.fitting-and-radicals` (Fit(S₄)=V₄). Run every listed wire scenario.
Acceptance: just test-push

### Unit U464: T39056
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T39056 id = "T39056"
    order = 79
    prerequisites = ["dzackgarza/lean-categories#279:T39008", "dzackgarza/lean-categories#279:T30070", "dzackgarza/lean-categories#279:T30071", "dzackgarza/lean-categories#279:T30072"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.407. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.407, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U415: T39007
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
Agent: standard
- [ ] T39007 id = "T39007"
    order = 80
    prerequisites = ["T39056", "T30051"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to detect nilpotence and recover the characteristic radicals of a group (`013.is-nilpotent`). Role: contract. Items: `013.is-perfect`, `013.is-nilpotent`, `013.is-supersolvable`. The exported rows state the mathematics; the entries are in the category file [013-groups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/013-groups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U52: T30052
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.5h
Agent: standard
- [ ] T30052 id = "T30052"
    order = 81
    prerequisites = ["T39056", "T39007"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to detect nilpotence and recover the characteristic radicals of a group (`013.is-polycyclic`). Role: contract. Items: `013.is-polycyclic`, `013.residually-finite`, `013.cayley-theorem`, `013.classifying-space-invariants`, `013.schur-cover`, `013.wreath-product`. The exported rows state the mathematics; the entries are in the category file [013-groups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/013-groups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U53: T30053
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T30053 id = "T30053"
    order = 82
    prerequisites = ["T39056", "T30048"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to detect nilpotence and recover the characteristic radicals of a group (`040.fitting-and-radicals`). Role: contract. Items: `040.fitting-and-radicals`. The exported rows state the mathematics; the entries are in the category file [040-subobjects-groups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/040-subobjects-groups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.408: Compute the holomorph and orbits under group automorphisms
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `024.fixed-and-orbits-of-automorphisms` (Aut(V₄) has 2 orbits on V₄) from the public protocol. These obligations support the calculation “Compute the holomorph and orbits under group automorphisms”.
Inspect: Compare `api/obligations/024.fixed-and-orbits-of-automorphisms.md` with `tests/scenarios/laws/024.fixed-and-orbits-of-automorphisms/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U465: T39057
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T39057 id = "T39057"
    order = 83
    prerequisites = ["dzackgarza/lean-categories#279:T30073"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.408. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.408, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U54: T30054
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T30054 id = "T30054"
    order = 84
    prerequisites = ["T39057"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compute the holomorph and orbits under group automorphisms. Role: contract. Items: `024.fixed-and-orbits-of-automorphisms`. The exported rows state the mathematics; the entries are in the category file [024-core-groups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/024-core-groups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.215: Transport a distinguished point along a bijection and recover its stabilizer
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `063.stabilizer` (|Stab(0)|=6 for X=[4]) from the public protocol. These obligations support the calculation “Transport a distinguished point along a bijection and recover its stabilizer”.
Inspect: Compare `api/obligations/063.stabilizer.md` with `tests/scenarios/laws/063.stabilizer/example.json`. Check the request, answer and admitted region against the reference implementation. Check `063.remove-point` (automorphisms of ([5],0): 24). Run every listed wire scenario.
Acceptance: just test-push

### Unit U364: T38016
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: weaker
- [ ] T38016 id = "T38016"
    order = 85
    prerequisites = ["dzackgarza/lean-categories#279:T30074"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.215. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.215, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U55: T30055
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
Agent: standard
- [ ] T30055 id = "T30055"
    order = 86
    prerequisites = ["T38016"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to transport a distinguished point along a bijection and recover its stabilizer. Role: contract. Items: `063.stabilizer`, `063.remove-point`. The exported rows state the mathematics; the entries are in the category file [063-core-pointed-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/063-core-pointed-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.14: Recover an action groupoid, its orbit counts and twists by torsors
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `074.blocks-and-primitivity` (C₄ on 4 points has the block system {1,3},{2,4}) from the public protocol. These obligations support the calculation “Recover an action groupoid, its orbit counts and twists by torsors”.
Inspect: Compare `api/obligations/074.blocks-and-primitivity.md` with `tests/scenarios/laws/074.blocks-and-primitivity/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U56: T30056
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T30056 id = "T30056"
    order = 87
    prerequisites = ["dzackgarza/lean-categories#279:T30075", "dzackgarza/lean-categories#279:T30076", "dzackgarza/lean-categories#279:T30077"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.14. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.14, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U57: T30057
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
Agent: standard
- [ ] T30057 id = "T30057"
    order = 88
    prerequisites = ["T30056"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover an action groupoid, its orbit counts and twists by torsors. Role: contract. Items: `074.cofree`, `074.exponential-and-subobjects`, `074.blocks-and-primitivity`, `074.burnside-ring`. The exported rows state the mathematics; the entries are in the category file [074-group-actions-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/074-group-actions-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.216: Compute characters and divisibility in additive abelian groups
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `088.divisible` (ℚ/ℤ is divisible) from the public protocol. These obligations support the calculation “Compute characters and divisibility in additive abelian groups”.
Inspect: Compare `api/obligations/088.divisible.md` with `tests/scenarios/laws/088.divisible/example.json`. Check the request, answer and admitted region against the reference implementation. Check `088.characters` ((ℤ/n)^∨≅μ_n), `088.rationals-mod-n` (the class of 1/3 has order 6 in ℚ/2ℤ). Run every listed wire scenario.
Acceptance: just test-push

### Unit U365: T38017
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: weaker
- [ ] T38017 id = "T38017"
    order = 89
    prerequisites = ["dzackgarza/lean-categories#279:T30078", "dzackgarza/lean-categories#279:T30079", "dzackgarza/lean-categories#279:T30080"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.216. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.216, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U58: T30058
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
Agent: standard
- [ ] T30058 id = "T30058"
    order = 90
    prerequisites = ["T38017"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compute characters and divisibility in additive abelian groups (`088.divisible`). Role: contract. Items: `088.divisible`, `088.roots-of-unity`, `088.characters`, `088.rationals-mod-n`. The exported rows state the mathematics; the entries are in the category file [088-abelian-groups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/088-abelian-groups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U59: T30059
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
Agent: standard
- [ ] T30059 id = "T30059"
    order = 91
    prerequisites = ["T38017"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compute characters and divisibility in additive abelian groups (`additive-abelian-groups.additive-abelian-group`). Role: contract. Items: `additive-abelian-groups.additive-abelian-group`, `additive-abelian-groups.multiplicative`. The exported rows state the mathematics; the entries are in the category file [additive-abelian-groups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/additive-abelian-groups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.15: Recover subgroup generators from a Cayley graph using Schreier’s lemma
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `generated-groups.cayley-graph` (S₃ on {(12),(123)} has 6 vertices, 12 arrows) from the public protocol. These obligations support the calculation “Recover subgroup generators from a Cayley graph using Schreier’s lemma”.
Inspect: Compare `api/obligations/generated-groups.cayley-graph.md` with `tests/scenarios/laws/generated-groups.cayley-graph/example.json`. Check the request, answer and admitted region against the reference implementation. Check `generated-groups.minimal-generators` (d(S_n)=2 for n≥3), `generated-groups.schreier-lemma` (index 2 in F₂: 3 generators). Run every listed wire scenario.
Acceptance: just test-push

### Unit U60: T30060
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T30060 id = "T30060"
    order = 92
    prerequisites = ["dzackgarza/lean-categories#279:T30081", "dzackgarza/lean-categories#279:T30082", "dzackgarza/lean-categories#279:T30083", "dzackgarza/lean-categories#279:T30084", "dzackgarza/lean-categories#279:T30085"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.15. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.15, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U61: T30061
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
Agent: standard
- [ ] T30061 id = "T30061"
    order = 93
    prerequisites = ["T30060"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover subgroup generators from a Cayley graph using Schreier’s lemma (`generated-groups.cayley-graph`). Role: contract. Items: `generated-groups.generated-group`, `generated-groups.to-presentation-surjection`, `generated-groups.factorization`, `generated-groups.cayley-graph`, `generated-groups.growth`, `generated-groups.minimal-generators`, `generated-groups.schreier-lemma`, `generated-groups.random-elements`. The exported rows state the mathematics; the entries are in the category file [generated-groups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/generated-groups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U62: T30062
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T30062 id = "T30062"
    order = 94
    prerequisites = ["T30060"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover subgroup generators from a Cayley graph using Schreier’s lemma (`decomposed-abelian-groups.forget-to-generated-groups`). Role: contract. Items: `decomposed-abelian-groups.forget-to-generated-groups`. The exported rows state the mathematics; the entries are in the category file [decomposed-abelian-groups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/decomposed-abelian-groups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.16: Compute the permutation image of a presented group and compare equivalent presentations
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `presented-groups.tietze` (⟨a,b|b=a²⟩→⟨a|⟩) from the public protocol. These obligations support the calculation “Compute the permutation image of a presented group and compare equivalent presentations”.
Inspect: Compare `api/obligations/presented-groups.tietze.md` with `tests/scenarios/laws/presented-groups.tietze/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U63: T30063
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T30063 id = "T30063"
    order = 95
    prerequisites = ["dzackgarza/lean-categories#279:T30086", "dzackgarza/lean-categories#279:T30087", "dzackgarza/lean-categories#279:T30088"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.16. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.16, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U64: T30064
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.0h
Agent: standard
- [ ] T30064 id = "T30064"
    order = 96
    prerequisites = ["T30063"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compute the permutation image of a presented group and compare equivalent presentations. Role: contract. Items: `presented-groups.presentation`, `presented-groups.lift`, `presented-groups.automatic-structure`, `presented-groups.tietze`. The exported rows state the mathematics; the entries are in the category file [presented-groups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/presented-groups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.409: Find low index subgroups of named groups and present them by rewriting
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `presented-groups.reidemeister-schreier` (the kernel of ⟨a,b|a²,b²⟩→ℤ/2, a,b↦1, is ℤ) from the public protocol. These obligations support the calculation “Find low index subgroups of named groups and present them by rewriting”.
Inspect: Compare `api/obligations/presented-groups.reidemeister-schreier.md` with `tests/scenarios/laws/presented-groups.reidemeister-schreier/example.json`. Check the request, answer and admitted region against the reference implementation. Check `presented-groups.low-index-subgroups` (F₂ has 3 subgroups of index 2), `presented-groups.named-presentations` (dihedral n=4 has order 8). Run every listed wire scenario.
Acceptance: just test-push

### Unit U466: T39058
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T39058 id = "T39058"
    order = 97
    prerequisites = ["dzackgarza/lean-categories#279:T39009", "dzackgarza/lean-categories#279:T30089", "dzackgarza/lean-categories#279:T30090"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.409. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.409, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U416: T39008
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.0h
Agent: standard
- [ ] T39008 id = "T39008"
    order = 98
    prerequisites = ["T39058", "T30064"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to find low index subgroups of named groups and present them by rewriting (`presented-groups.reidemeister-schreier`). Role: contract. Items: `presented-groups.reidemeister-schreier`, `presented-groups.low-index-subgroups`, `presented-groups.product-presentations`, `presented-groups.named-presentations`. The exported rows state the mathematics; the entries are in the category file [presented-groups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/presented-groups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U65: T30065
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T30065 id = "T30065"
    order = 99
    prerequisites = ["T39058", "T39008"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to find low index subgroups of named groups and present them by rewriting (`presented-groups.presentation-from-group`). Role: contract. Items: `presented-groups.presentation-from-group`. The exported rows state the mathematics; the entries are in the category file [presented-groups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/presented-groups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.17: Recover the subgroup lattice and identify Sylow and simple factors of a finite group
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `finite-groups.sylow` (n_2(S₄)=3) from the public protocol. These obligations support the calculation “Recover the subgroup lattice and identify Sylow and simple factors of a finite group”.
Inspect: Compare `api/obligations/finite-groups.sylow.md` with `tests/scenarios/laws/finite-groups.sylow/example.json`. Check the request, answer and admitted region against the reference implementation. Check `finite-groups.identification` (S₃=(6,1)), `finite-groups.subgroup-lattice` (φ_2(S₃)=18). Run every listed wire scenario.
Acceptance: just test-push

### Unit U66: T30066
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T30066 id = "T30066"
    order = 100
    prerequisites = ["dzackgarza/lean-categories#279:T30091", "dzackgarza/lean-categories#279:T30092", "dzackgarza/lean-categories#279:T30093", "dzackgarza/lean-categories#279:T30094"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.17. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.17, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U67: T30067
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
Agent: standard
- [ ] T30067 id = "T30067"
    order = 101
    prerequisites = ["T30066"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover the subgroup lattice and identify Sylow and simple factors of a finite group (`finite-groups.sylow`). Role: contract. Items: `finite-groups.forget-to-groups`, `finite-groups.sylow`, `finite-groups.hall-and-pi`, `finite-groups.p-groups`, `finite-groups.normal-p-complement`, `finite-groups.monomial-and-cut`, `finite-groups.identification`, `finite-groups.simple-factors-and-recognition`. The exported rows state the mathematics; the entries are in the category file [finite-groups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/finite-groups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U68: T30068
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
Agent: standard
- [ ] T30068 id = "T30068"
    order = 102
    prerequisites = ["T30066", "T30067"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover the subgroup lattice and identify Sylow and simple factors of a finite group (`finite-groups.subgroup-lattice`). Role: contract. Items: `finite-groups.subgroup-lattice`, `finite-groups.minimal-permutation-degree`. The exported rows state the mathematics; the entries are in the category file [finite-groups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/finite-groups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.18: Classify extensions up to compatible isomorphism and detect splittings
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `group-extensions.splitting` (S₃=A₃⋊ℤ/2) from the public protocol. These obligations support the calculation “Classify extensions up to compatible isomorphism and detect splittings”.
Inspect: Compare `api/obligations/group-extensions.splitting.md` with `tests/scenarios/laws/group-extensions.splitting/example.json`. Check the request, answer and admitted region against the reference implementation. Check `group-extensions.second-cohomology` (H^2(ℤ/2,ℤ/2)=ℤ/2: V₄ and ℤ/4), `group-extensions.isomorphism-classes-by-compatible-pairs` (central extensions of ℤ/3 by ℤ/3: 3 classes in H^2 and 2 orbits, (ℤ/3)² and ℤ/9). Run every listed wire scenario.
Acceptance: just test-push

### Unit U69: T30069
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T30069 id = "T30069"
    order = 103
    prerequisites = ["dzackgarza/lean-categories#279:T30095", "dzackgarza/lean-categories#279:T30096", "dzackgarza/lean-categories#279:T30097"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.18. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.18, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U70: T30070
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.75h
Agent: standard
- [ ] T30070 id = "T30070"
    order = 104
    prerequisites = ["T30069"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to classify extensions up to compatible isomorphism and detect splittings. Role: contract. Items: `group-extensions.extension`, `group-extensions.ends`, `group-extensions.splitting`, `group-extensions.second-cohomology`, `group-extensions.baer-sum`, `group-extensions.nonabelian`, `group-extensions.isomorphism-classes-by-compatible-pairs`. The exported rows state the mathematics; the entries are in the category file [group-extensions](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/group-extensions.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.217: Collect words in a polycyclic presentation and compute nilpotent quotients
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `polycyclic-groups.collection` (in the Heisenberg group (a,b,c)(a',b',c')=(a+a',b+b',c+c'+ab')) from the public protocol. These obligations support the calculation “Collect words in a polycyclic presentation and compute nilpotent quotients”.
Inspect: Compare `api/obligations/polycyclic-groups.collection.md` with `tests/scenarios/laws/polycyclic-groups.collection/example.json`. Check the request, answer and admitted region against the reference implementation. Check `polycyclic-groups.hirsch-and-hulls` (h(Heisenberg)=3). Run every listed wire scenario.
Acceptance: just test-push

### Unit U366: T38018
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: weaker
- [ ] T38018 id = "T38018"
    order = 105
    prerequisites = ["dzackgarza/lean-categories#279:T30098", "dzackgarza/lean-categories#279:T30099", "dzackgarza/lean-categories#279:T30100", "dzackgarza/lean-categories#279:T30101"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.217. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.217, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U71: T30071
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.5h
Agent: standard
- [ ] T30071 id = "T30071"
    order = 106
    prerequisites = ["T38018"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to collect words in a polycyclic presentation and compute nilpotent quotients. Role: contract. Items: `polycyclic-groups.pc-group`, `polycyclic-groups.to-presented-groups`, `polycyclic-groups.collection`, `polycyclic-groups.induced-sequence`, `polycyclic-groups.structure-methods`, `polycyclic-groups.hirsch-and-hulls`. The exported rows state the mathematics; the entries are in the category file [polycyclic-groups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/polycyclic-groups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.19: Recover membership and order of a permutation group by a stabilizer chain
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `permutation-groups.cycles` ((123)(45): type (3,2), order 6, sign −1) from the public protocol. These obligations support the calculation “Recover membership and order of a permutation group by a stabilizer chain”.
Inspect: Compare `api/obligations/permutation-groups.cycles.md` with `tests/scenarios/laws/permutation-groups.cycles/example.json`. Check the request, answer and admitted region against the reference implementation. Check `permutation-groups.stabilizer-chain` (S₄: base (1,2,3), orbit lengths 4,3,2). Run every listed wire scenario.
Acceptance: just test-push

### Unit U72: T30072
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T30072 id = "T30072"
    order = 107
    prerequisites = ["dzackgarza/lean-categories#279:T30102", "dzackgarza/lean-categories#279:T30103", "dzackgarza/lean-categories#279:T30104"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.19. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.19, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U73: T30073
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.75h
Agent: standard
- [ ] T30073 id = "T30073"
    order = 108
    prerequisites = ["T30072"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover membership and order of a permutation group by a stabilizer chain. Role: contract. Items: `permutation-groups.permutation-group`, `permutation-groups.domain`, `permutation-groups.permutation-element`, `permutation-groups.cycles`, `permutation-groups.symmetric-class-sizes`, `permutation-groups.symmetric-and-alternating`, `permutation-groups.stabilizer-chain`. The exported rows state the mathematics; the entries are in the category file [permutation-groups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/permutation-groups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.410: Identify transitive actions from blocks, orbits and cycle indices
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `permutation-groups.cycle-index` (Z_{S₂}=(p_1²+p_2)/2) from the public protocol. These obligations support the calculation “Identify transitive actions from blocks, orbits and cycle indices”.
Inspect: Compare `api/obligations/permutation-groups.cycle-index.md` with `tests/scenarios/laws/permutation-groups.cycle-index/example.json`. Check the request, answer and admitted region against the reference implementation. Check `permutation-groups.transitive-groups-library` (5 transitive groups of degree 4). Run every listed wire scenario.
Acceptance: just test-push

### Unit U467: T39059
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T39059 id = "T39059"
    order = 109
    prerequisites = ["dzackgarza/lean-categories#279:T30105", "dzackgarza/lean-categories#279:T30106"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.410. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.410, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U417: T39009
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T39009 id = "T39009"
    order = 110
    prerequisites = ["T39059", "T30073"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to identify transitive actions from blocks, orbits and cycle indices (`permutation-groups.regular-subgroup`). Role: contract. Items: `permutation-groups.regular-subgroup`. The exported rows state the mathematics; the entries are in the category file [permutation-groups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/permutation-groups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U74: T30074
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
Agent: standard
- [ ] T30074 id = "T30074"
    order = 111
    prerequisites = ["T39059", "T39009"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to identify transitive actions from blocks, orbits and cycle indices (`permutation-groups.cycle-index`). Role: contract. Items: `permutation-groups.permutation-isomorphism`, `permutation-groups.products-of-actions`, `permutation-groups.cycle-index`, `permutation-groups.transitive-groups-library`. The exported rows state the mathematics; the entries are in the category file [permutation-groups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/permutation-groups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.20: Recover finite permutation actions of named groups from their subgroups
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `permutation-groups.primitive-groups-library` (degree 5: 5 groups) from the public protocol. These obligations support the calculation “Recover finite permutation actions of named groups from their subgroups”.
Inspect: Compare `api/obligations/permutation-groups.primitive-groups-library.md` with `tests/scenarios/laws/permutation-groups.primitive-groups-library/example.json`. Check the request, answer and admitted region against the reference implementation. Check `permutation-groups.puzzle-group` (index of the group in the group of all reassemblies is 12), `finite-groups.representations-by-subgroups` (S₄ has all of them). Run every listed wire scenario.
Acceptance: just test-push

### Unit U75: T30075
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T30075 id = "T30075"
    order = 112
    prerequisites = ["dzackgarza/lean-categories#279:T30107", "dzackgarza/lean-categories#279:T30108", "dzackgarza/lean-categories#279:T30109"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.20. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.20, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U76: T30076
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
Agent: standard
- [ ] T30076 id = "T30076"
    order = 113
    prerequisites = ["T30075", "T30074"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover finite permutation actions of named groups from their subgroups (`permutation-groups.primitive-groups-library`). Role: contract. Items: `permutation-groups.primitive-groups-library`, `permutation-groups.small-named-groups`, `permutation-groups.sporadic-groups`, `permutation-groups.puzzle-group`. The exported rows state the mathematics; the entries are in the category file [permutation-groups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/permutation-groups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U77: T30077
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T30077 id = "T30077"
    order = 114
    prerequisites = ["T30075", "T30068"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover finite permutation actions of named groups from their subgroups (`finite-groups.representations-by-subgroups`). Role: contract. Items: `finite-groups.representations-by-subgroups`. The exported rows state the mathematics; the entries are in the category file [finite-groups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/finite-groups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.21: Realize a matrix group as permutations of projective points and compute its order when finite
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `matrix-groups.projective-action` (GL₂(𝔽₃) on 4 lines: S₄) from the public protocol. These obligations support the calculation “Realize a matrix group as permutations of projective points and compute its order when finite”.
Inspect: Compare `api/obligations/matrix-groups.projective-action.md` with `tests/scenarios/laws/matrix-groups.projective-action/example.json`. Check the request, answer and admitted region against the reference implementation. Check `permutation-groups.projective-linear-groups` (PSL₂(4)≅PSL₂(5)≅A₅). Run every listed wire scenario.
Acceptance: just test-push

### Unit U78: T30078
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T30078 id = "T30078"
    order = 115
    prerequisites = ["dzackgarza/lean-categories#279:T30110", "dzackgarza/lean-categories#279:T30111", "dzackgarza/lean-categories#279:T30112", "dzackgarza/lean-categories#279:T30115"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.21. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.21, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U79: T30079
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.5h
Agent: standard
- [ ] T30079 id = "T30079"
    order = 116
    prerequisites = ["T30078"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to realize a matrix group as permutations of projective points and compute its order when finite (`matrix-groups.projective-action`). Role: contract. Items: `matrix-groups.matrix-group`, `matrix-groups.natural-module`, `matrix-groups.general-linear`, `matrix-groups.isometry-groups`, `matrix-groups.base-change`, `matrix-groups.projective-action`. The exported rows state the mathematics; the entries are in the category file [matrix-groups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/matrix-groups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U81: T30081
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T30081 id = "T30081"
    order = 117
    prerequisites = ["T30078", "T30076"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to realize a matrix group as permutations of projective points and compute its order when finite (`permutation-groups.projective-linear-groups`). Role: contract. Items: `permutation-groups.projective-linear-groups`. The exported rows state the mathematics; the entries are in the category file [permutation-groups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/permutation-groups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.411: Classify finite matrix group actions by their invariant forms and conjugacy classes
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `matrix-groups.affine-groups` (Aff_1(𝔽₃)≅S₃) from the public protocol. These obligations support the calculation “Classify finite matrix group actions by their invariant forms and conjugacy classes”.
Inspect: Compare `api/obligations/matrix-groups.affine-groups.md` with `tests/scenarios/laws/matrix-groups.affine-groups/example.json`. Check the request, answer and admitted region against the reference implementation. Check `matrix-groups.finite-subgroups-of-pgl2` (elements of finite order in PGL_2(ℚ) have order 1, 2, 3, 4 or 6). Run every listed wire scenario.
Acceptance: just test-push

### Unit U468: T39060
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T39060 id = "T39060"
    order = 118
    prerequisites = ["dzackgarza/lean-categories#279:T39010", "dzackgarza/lean-categories#279:T30113", "dzackgarza/lean-categories#279:T30114", "dzackgarza/lean-categories#279:T30116"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.411. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.411, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U418: T39010
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
Agent: standard
- [ ] T39010 id = "T39010"
    order = 119
    prerequisites = ["T39060", "T30079"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to classify finite matrix group actions by their invariant forms and conjugacy classes (`matrix-groups.affine-groups`). Role: contract. Items: `matrix-groups.invariants-and-molien`, `matrix-groups.affine-groups`. The exported rows state the mathematics; the entries are in the category file [matrix-groups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/matrix-groups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U80: T30080
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.25h
Agent: standard
- [ ] T30080 id = "T30080"
    order = 120
    prerequisites = ["T39060", "T39010"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to classify finite matrix group actions by their invariant forms and conjugacy classes (`matrix-groups.finite-subgroups-of-pgl2`). Role: contract. Items: `matrix-groups.crystallographic`, `matrix-groups.unitriangular-and-heisenberg`, `matrix-groups.binary-dihedral`, `matrix-groups.semimonomial`, `matrix-groups.finite-subgroups-of-pgl2`. The exported rows state the mathematics; the entries are in the category file [matrix-groups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/matrix-groups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.22: Construct a crossed module and recover its homotopy groups and actor
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `crossed-modules.homotopy-groups` (G→Aut(G): Out(G), Z(G)) from the public protocol. These obligations support the calculation “Construct a crossed module and recover its homotopy groups and actor”.
Inspect: Compare `api/obligations/crossed-modules.homotopy-groups.md` with `tests/scenarios/laws/crossed-modules.homotopy-groups/example.json`. Check the request, answer and admitted region against the reference implementation. Check `crossed-modules.cat1-equivalence` (N⊲P gives the equivalence relation of cosets), `crossed-modules.actor` (the actor of 1→P is 1→Aut(P)). Run every listed wire scenario.
Acceptance: just test-push

### Unit U82: T30082
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T30082 id = "T30082"
    order = 121
    prerequisites = ["dzackgarza/lean-categories#279:T30117", "dzackgarza/lean-categories#279:T30118", "dzackgarza/lean-categories#279:T30119"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.22. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.22, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U83: T30083
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.5h
Agent: standard
- [ ] T30083 id = "T30083"
    order = 122
    prerequisites = ["T30082"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to construct a crossed module and recover its homotopy groups and actor. Role: contract. Items: `crossed-modules.crossed-module`, `crossed-modules.to-operator-groups`, `crossed-modules.homotopy-groups`, `crossed-modules.cat1-equivalence`, `crossed-modules.free-and-colimits`, `crossed-modules.actor`. The exported rows state the mathematics; the entries are in the category file [crossed-modules](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/crossed-modules.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.219: Compare cycle statistics of permutations with cyclic actions on finite selections
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `permutations.cycle-structure` (a transposition of 2 points has no square root in S_2) from the public protocol. These obligations support the calculation “Compare cycle statistics of permutations with cyclic actions on finite selections”.
Inspect: Compare `api/obligations/permutations.cycle-structure.md` with `tests/scenarios/laws/permutations.cycle-structure/example.json`. Check the request, answer and admitted region against the reference implementation. Check `permutations.statistic-search` (|A|=2, B={0,1}, τ=id and no constraint: 2 solutions; A one block: none), `finite-selections.cyclic-sieving` (k-subsets of Z/n with the Gaussian binomial). Run every listed wire scenario.
Acceptance: just test-push

### Unit U368: T38020
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: weaker
- [ ] T38020 id = "T38020"
    order = 123
    prerequisites = ["dzackgarza/lean-categories#279:T30121", "dzackgarza/lean-categories#279:T30122", "dzackgarza/lean-categories#279:T30123", "dzackgarza/lean-categories#279:T30124", "dzackgarza/lean-categories#279:T30125"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.219. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.219, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U85: T30085
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T30085 id = "T30085"
    order = 124
    prerequisites = ["T38020"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compare cycle statistics of permutations with cyclic actions on finite selections (`integer-partitions.partition`). Role: contract. Items: `integer-partitions.partition`. The exported rows state the mathematics; the entries are in the category file [integer-partitions](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/integer-partitions.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U86: T30086
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.75h
Agent: standard
- [ ] T30086 id = "T30086"
    order = 125
    prerequisites = ["T38020"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compare cycle statistics of permutations with cyclic actions on finite selections (`permutations.cycle-structure`). Role: contract. Items: `permutations.permutation`, `permutations.cycle-structure`, `permutations.group-action`, `permutations.patterns`, `permutations.classes`, `permutations.enumeration`, `permutations.statistic-search`. The exported rows state the mathematics; the entries are in the category file [permutations](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/permutations.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U87: T30087
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T30087 id = "T30087"
    order = 126
    prerequisites = ["T38020", "T30026"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compare cycle statistics of permutations with cyclic actions on finite selections (`finite-selections.cyclic-sieving`). Role: contract. Items: `finite-selections.cyclic-sieving`. The exported rows state the mathematics; the entries are in the category file [finite-selections](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/finite-selections.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.23: Compute tropical cycle means and the closure of a weighted path relation
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `019.natural-order` (On ℕ it is the usual order) from the public protocol. These obligations support the calculation “Compute tropical cycle means and the closure of a weighted path relation”.
Inspect: Compare `api/obligations/019.natural-order.md` with `tests/scenarios/laws/019.natural-order/example.json`. Check the request, answer and admitted region against the reference implementation. Check `019.kleene-star` (For A=[[∞,1],[1,∞]], A*=[[0,1],[1,0]] in T_min(ℤ)), `019.cycle-mean` (For A=[[∞,1],[2,∞]] the minimal cycle mean is 3/2). Run every listed wire scenario.
Acceptance: just test-push

### Unit U88: T30088
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T30088 id = "T30088"
    order = 127
    prerequisites = ["dzackgarza/lean-categories#279:T30126", "dzackgarza/lean-categories#279:T30127"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.23. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.23, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U89: T30089
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.5h
Agent: standard
- [ ] T30089 id = "T30089"
    order = 128
    prerequisites = ["T30088"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compute tropical cycle means and the closure of a weighted path relation. Role: contract. Items: `019.colimit`, `019.natural-order`, `019.tropical-units`, `019.kleene-star`, `019.cycle-mean`, `019.subset-semiring`. The exported rows state the mathematics; the entries are in the category file [019-semirings](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/019-semirings.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.24: Recognize when a colimit of rings gives an epimorphism
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `020.colimit` (ℤ[x]*ℤ[y]=ℤ⟨x,y⟩ where xy≠yx) from the public protocol. These obligations support the calculation “Recognize when a colimit of rings gives an epimorphism”.
Inspect: Compare `api/obligations/020.colimit.md` with `tests/scenarios/laws/020.colimit/example.json`. Check the request, answer and admitted region against the reference implementation. Check `020.epimorphism` (ℤ→ℤ[1/2] is an epimorphism). Run every listed wire scenario.
Acceptance: just test-push

### Unit U90: T30090
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T30090 id = "T30090"
    order = 129
    prerequisites = ["dzackgarza/lean-categories#279:T30128", "dzackgarza/lean-categories#279:T30131"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.24. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.24, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U91: T30091
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
Agent: standard
- [ ] T30091 id = "T30091"
    order = 130
    prerequisites = ["T30090"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recognize when a colimit of rings gives an epimorphism. Role: contract. Items: `020.constant-one-transformation`, `020.colimit`, `020.epimorphism`. The exported rows state the mathematics; the entries are in the category file [020-rings](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/020-rings.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.412: Recover the radical and simple components of a finite ring from its table
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `020.jacobson-radical` (J(ℤ/12)=6ℤ/12ℤ) from the public protocol. These obligations support the calculation “Recover the radical and simple components of a finite ring from its table”.
Inspect: Compare `api/obligations/020.jacobson-radical.md` with `tests/scenarios/laws/020.jacobson-radical/example.json`. Check the request, answer and admitted region against the reference implementation. Check `020.semisimple-decomposition` (ℚ[S3]≅ℚ×ℚ×M_2(ℚ)), `020.finite-ring-classification` (There are 4 rings with unit of order 4 up to isomorphism). Run every listed wire scenario.
Acceptance: just test-push

### Unit U469: T39061
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T39061 id = "T39061"
    order = 131
    prerequisites = ["dzackgarza/lean-categories#279:T30129", "dzackgarza/lean-categories#279:T30130", "dzackgarza/lean-categories#279:T39013"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.412. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.412, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U419: T39011
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
Agent: standard
- [ ] T39011 id = "T39011"
    order = 132
    prerequisites = ["T39061", "T30091"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover the radical and simple components of a finite ring from its table (`020.jacobson-radical`). Role: contract. Items: `020.corner-ring`, `020.jacobson-radical`, `020.prime-ideal`. The exported rows state the mathematics; the entries are in the category file [020-rings](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/020-rings.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U92: T30092
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.25h
Agent: standard
- [ ] T30092 id = "T30092"
    order = 133
    prerequisites = ["T39061", "T39011"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover the radical and simple components of a finite ring from its table (`020.semisimple-decomposition`). Role: contract. Items: `020.is-simple`, `020.semisimple-decomposition`, `020.chain-conditions`, `020.finite-ring-from-table`, `020.finite-ring-classification`. The exported rows state the mathematics; the entries are in the category file [020-rings](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/020-rings.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.25: Recover the spectrum, residue fields and connected components of a ring
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `022.spectrum` (Spec ℤ/12={(2),(3)}; Spec of ℤ→ℤ[i] sends (2+i) to (5)) from the public protocol. These obligations support the calculation “Recover the spectrum, residue fields and connected components of a ring”.
Inspect: Compare `api/obligations/022.spectrum.md` with `tests/scenarios/laws/022.spectrum/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U93: T30093
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T30093 id = "T30093"
    order = 134
    prerequisites = ["dzackgarza/lean-categories#279:T30132", "dzackgarza/lean-categories#279:T30133"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.25. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.25, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U94: T30094
Paths: api/**, CasContract/**, tests/scenarios/laws/**, tests/scenarios/forms/**
Budget: 0.75h
Agent: standard
- [ ] T30094 id = "T30094"
    order = 135
    prerequisites = ["T30093"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover the spectrum, residue fields and connected components of a ring. Role: contract. Items: `022.spectrum`, `022.krull-dimension`, `022.boolean-rings`. The exported rows state the mathematics; the entries are in the category file [022-commutative-rings](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/022-commutative-rings.md). A map or a family is sent as a registered map or by its values on a finite index set, never as text of a program. An item marked derived is composed by the kernel. It gets its value form and no page below `api/obligations/`. Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `cas-peer run` accepts each `accepted.json` and prints `malformed` for each `malformed.json` below `tests/scenarios/forms/` of these items; `just test-commit` exits 0."

## Milestone v3.414: Test integral and étale extensions using differentials, trace and norm
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `022.integral-closure-in` (The integral closure of ℤ in ℚ(√5) is ℤ[(1+√5)/2]) from the public protocol. These obligations support the calculation “Test integral and étale extensions using differentials, trace and norm”.
Inspect: Compare `api/obligations/022.integral-closure-in.md` with `tests/scenarios/laws/022.integral-closure-in/example.json`. Check the request, answer and admitted region against the reference implementation. Check `022.kahler-differentials` (For R=ℚ[x]/(x²), Ω=R dx/(2x dx) has ℚ-dimension 1), `022.etale-decision` (ℚ→ℚ[x]/(x²−2) is étale). Run every listed wire scenario.
Acceptance: just test-push

### Unit U470: T39062
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T39062 id = "T39062"
    order = 136
    prerequisites = ["dzackgarza/lean-categories#279:T39014", "dzackgarza/lean-categories#279:T30134", "dzackgarza/lean-categories#279:T30135"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.414. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.414, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U421: T39013
Paths: api/**, CasContract/**, tests/scenarios/laws/**, tests/scenarios/forms/**
Budget: 1.0h
Agent: standard
- [ ] T39013 id = "T39013"
    order = 137
    prerequisites = ["T39062", "T30094"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to test integral and étale extensions using differentials, trace and norm (`022.integral-closure-in`). Role: contract. Items: `022.integral-closure-in`, `022.integral-morphisms`, `022.finiteness-of-morphisms`, `022.kahler-differentials` (derived; form: an element of Ω for the ring A[x_i, i ∈ I]/P over A as a function of finite support from I to the ring, i ↦ a_i, which stands for the sum of the a_i·dx_i; a malformed element has an index outside I). The exported rows state the mathematics; the entries are in the category file [022-commutative-rings](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/022-commutative-rings.md). A map or a family is sent as a registered map or by its values on a finite index set, never as text of a program. An item marked derived is composed by the kernel. It gets its value form and no page below `api/obligations/`. Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `cas-peer run` accepts each `accepted.json` and prints `malformed` for each `malformed.json` below `tests/scenarios/forms/` of these items; `just test-commit` exits 0."

### Unit U95: T30095
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
Agent: standard
- [ ] T30095 id = "T30095"
    order = 138
    prerequisites = ["T39062", "T39013"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to test integral and étale extensions using differentials, trace and norm (`022.etale-decision`). Role: contract. Items: `022.etale-decision`, `022.weil-restriction`. The exported rows state the mathematics; the entries are in the category file [022-commutative-rings](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/022-commutative-rings.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.26: Recover primary components, associated primes and symbolic powers of an ideal
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `047.primary-decomposition` ((x²,xy)=(x)∩(x²,y)=(x)∩(x²,xy,y²): the equation holds for both) from the public protocol. These obligations support the calculation “Recover primary components, associated primes and symbolic powers of an ideal”.
Inspect: Compare `api/obligations/047.primary-decomposition.md` with `tests/scenarios/laws/047.primary-decomposition/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U96: T30096
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T30096 id = "T30096"
    order = 139
    prerequisites = ["dzackgarza/lean-categories#279:T30136", "dzackgarza/lean-categories#279:T30137"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.26. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.26, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U97: T30097
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.25h
Agent: standard
- [ ] T30097 id = "T30097"
    order = 140
    prerequisites = ["T30096"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover primary components, associated primes and symbolic powers of an ideal. Role: contract. Items: `047.is-primary`, `047.minimal-primes`, `047.associated-primes`, `047.primary-decomposition`, `047.integral-closure-of-ideal`. The exported rows state the mathematics; the entries are in the category file [047-ideals-r](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/047-ideals-r.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.413: Work over a division ring and construct skew fractions by Ore localization
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `020.ore-localization` (For D=ℚ[t][∂;d/dt], ∂^{-1}t is a well-defined fraction) from the public protocol. These obligations support the calculation “Work over a division ring and construct skew fractions by Ore localization”.
Inspect: Compare `api/obligations/020.ore-localization.md` with `tests/scenarios/laws/020.ore-localization/example.json`. Check the request, answer and admitted region against the reference implementation. Check `070.quaternion-algebra` ((−1,−1)_ℝ=ℍ; (−1,−1)_{ℚ_3}≅Mat_2). Run every listed wire scenario.
Acceptance: just test-push

### Unit U471: T39063
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T39063 id = "T39063"
    order = 141
    prerequisites = ["dzackgarza/lean-categories#279:T39011", "dzackgarza/lean-categories#279:T39012", "dzackgarza/lean-categories#279:T30139"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.413. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.413, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U420: T39012
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
Agent: standard
- [ ] T39012 id = "T39012"
    order = 142
    prerequisites = ["T39063", "T30092"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to work over a division ring and construct skew fractions by Ore localization (`020.ore-localization`). Role: contract. Items: `020.ore-localization`, `020.skew-polynomial-ring`. The exported rows state the mathematics; the entries are in the category file [020-rings](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/020-rings.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U99: T30099
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
Agent: standard
- [ ] T30099 id = "T30099"
    order = 143
    prerequisites = ["T39063"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to work over a division ring and construct skew fractions by Ore localization (`070.quaternion-algebra`). Role: contract. Items: `070.linear-algebra-over`, `070.quaternion-algebra`. The exported rows state the mathematics; the entries are in the category file [070-division-rings](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/070-division-rings.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.220: Recover the free algebra with two operations subject to exchange
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `069.exchange` (Exchanging twice is the identity functor) from the public protocol. These obligations support the calculation “Recover the free algebra with two operations subject to exchange”.
Inspect: Compare `api/obligations/069.exchange.md` with `tests/scenarios/laws/069.exchange/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U369: T38021
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: weaker
- [ ] T38021 id = "T38021"
    order = 144
    prerequisites = ["dzackgarza/lean-categories#279:T30138"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.220. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.220, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U98: T30098
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
Agent: standard
- [ ] T30098 id = "T30098"
    order = 145
    prerequisites = ["T38021"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover the free algebra with two operations subject to exchange. Role: contract. Items: `069.exchange`, `069.free-object`. The exported rows state the mathematics; the entries are in the category file [069-magmas-with-two-operations](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/069-magmas-with-two-operations.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.221: Compute continued fractions by Euclidean division and transform their convergents
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `continued-fractions.convergents` (22/7 and 355/113 are convergents of π) from the public protocol. These obligations support the calculation “Compute continued fractions by Euclidean division and transform their convergents”.
Inspect: Compare `api/obligations/continued-fractions.convergents.md` with `tests/scenarios/laws/continued-fractions.convergents/example.json`. Check the request, answer and admitted region against the reference implementation. Check `continued-fractions.homography` (2·[1;2,2,…] = [2;1,4,1,4,…]), `022.continuant` (K(1,2,3)=10). Run every listed wire scenario.
Acceptance: just test-push

### Unit U370: T38022
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: weaker
- [ ] T38022 id = "T38022"
    order = 146
    prerequisites = ["dzackgarza/lean-categories#279:T39017", "dzackgarza/lean-categories#279:T30140", "dzackgarza/lean-categories#279:T30141", "dzackgarza/lean-categories#279:T30142"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.221. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.221, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U423: T39015
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T39015 id = "T39015"
    order = 147
    prerequisites = ["T38022", "T30095"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compute continued fractions by Euclidean division and transform their convergents (`022.continuant`). Role: contract. Items: `022.continuant`. The exported rows state the mathematics; the entries are in the category file [022-commutative-rings](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/022-commutative-rings.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U100: T30100
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
Agent: standard
- [ ] T30100 id = "T30100"
    order = 148
    prerequisites = ["T38022"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compute continued fractions by Euclidean division and transform their convergents (`continued-fractions.convergents`). Role: contract. Items: `continued-fractions.expansion`, `continued-fractions.convergents`, `continued-fractions.homography`. The exported rows state the mathematics; the entries are in the category file [continued-fractions](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/continued-fractions.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U102: T30102
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T30102 id = "T30102"
    order = 149
    prerequisites = ["T38022"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compute continued fractions by Euclidean division and transform their convergents (`euclidean-domains-with-function.from-fields`). Role: contract. Items: `euclidean-domains-with-function.from-fields`. The exported rows state the mathematics; the entries are in the category file [euclidean-domains-with-function](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/euclidean-domains-with-function.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.27: Reconstruct a rational value from modular data
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `euclidean-domains-with-function.rational-reconstruction` (34 mod 101 is 1/3 (3·34=102)) from the public protocol. These obligations support the calculation “Reconstruct a rational value from modular data”.
Inspect: Compare `api/obligations/euclidean-domains-with-function.rational-reconstruction.md` with `tests/scenarios/laws/euclidean-domains-with-function.rational-reconstruction/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U101: T30101
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T30101 id = "T30101"
    order = 150
    prerequisites = ["dzackgarza/lean-categories#279:T39019"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.27. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.27, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U425: T39017
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T39017 id = "T39017"
    order = 151
    prerequisites = ["T30101", "T30102"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to reconstruct a rational value from modular data. Role: contract. Items: `euclidean-domains-with-function.rational-reconstruction`. The exported rows state the mathematics; the entries are in the category file [euclidean-domains-with-function](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/euclidean-domains-with-function.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.222: Recover a free resolution from a generating set and compare it with the Koszul complex
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `generated-ideals.free-resolution` ((x,y)⊂k[x,y] has resolution 0→R(−2)→R(−1)²→R) from the public protocol. These obligations support the calculation “Recover a free resolution from a generating set and compare it with the Koszul complex”.
Inspect: Compare `api/obligations/generated-ideals.free-resolution.md` with `tests/scenarios/laws/generated-ideals.free-resolution/example.json`. Check the request, answer and admitted region against the reference implementation. Check `generated-ideals.koszul-and-regular-sequences` (x,y in k[x,y] is regular), `generated-ideals.minimal-generators` (μ((x,y)^2)=3 in k[x,y]_{(x,y)}). Run every listed wire scenario.
Acceptance: just test-push

### Unit U371: T38023
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: weaker
- [ ] T38023 id = "T38023"
    order = 152
    prerequisites = ["dzackgarza/lean-categories#279:T30143", "dzackgarza/lean-categories#279:T30144"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.222. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.222, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U103: T30103
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.5h
Agent: standard
- [ ] T30103 id = "T30103"
    order = 153
    prerequisites = ["T38023"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover a free resolution from a generating set and compare it with the Koszul complex. Role: contract. Items: `generated-ideals.free-resolution`, `generated-ideals.koszul-and-regular-sequences`, `generated-ideals.base-change-of-generators`, `generated-ideals.minimal-generators`, `generated-ideals.determinantal-ideals`, `generated-ideals.named-families`. The exported rows state the mathematics; the entries are in the category file [generated-ideals](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/generated-ideals.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.28: Compute a polynomial solution set and its dimension after a change of monomial order
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `groebner-ideals.hilbert-series` (Twisted cubic: H=(1+2t)/(1−t)², P(m)=3m+1) from the public protocol. These obligations support the calculation “Compute a polynomial solution set and its dimension after a change of monomial order”.
Inspect: Compare `api/obligations/groebner-ideals.hilbert-series.md` with `tests/scenarios/laws/groebner-ideals.hilbert-series/example.json`. Check the request, answer and admitted region against the reference implementation. Check `groebner-ideals.solution-set` ((x²+1,y−x): empty over ℚ, two points over ℚ(i)). Run every listed wire scenario.
Acceptance: just test-push

### Unit U104: T30104
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T30104 id = "T30104"
    order = 154
    prerequisites = ["dzackgarza/lean-categories#279:T30145", "dzackgarza/lean-categories#279:T30146"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.28. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.28, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U105: T30105
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.75h
Agent: standard
- [ ] T30105 id = "T30105"
    order = 155
    prerequisites = ["T30104"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compute a polynomial solution set and its dimension after a change of monomial order. Role: contract. Items: `groebner-ideals.global-and-local-orders`, `groebner-ideals.hilbert-series`, `groebner-ideals.regularity-degrees`, `groebner-ideals.groebner-fan`, `groebner-ideals.comprehensive-basis`, `groebner-ideals.triangular-decomposition`, `groebner-ideals.solution-set`. The exported rows state the mathematics; the entries are in the category file [groebner-ideals](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/groebner-ideals.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.415: Construct standard bases over a PID, at a local order and for noncommutative relations
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `groebner-ideals.strong-basis-over-pid` ((2x,3y)⊂ℤ[x,y] has strong basis {2x,3y,xy}) from the public protocol. These obligations support the calculation “Construct standard bases over a PID, at a local order and for noncommutative relations”.
Inspect: Compare `api/obligations/groebner-ideals.strong-basis-over-pid.md` with `tests/scenarios/laws/groebner-ideals.strong-basis-over-pid/example.json`. Check the request, answer and admitted region against the reference implementation. Check `groebner-ideals.standard-basis-local` (In K[x]_{(x)}, (x−x²)=(x), standard basis {x} up to a unit), `groebner-ideals.noncommutative-basis` (In the Weyl algebra ∂x=x∂+1, the left ideal (x,∂) is (1)). Run every listed wire scenario.
Acceptance: just test-push

### Unit U472: T39064
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T39064 id = "T39064"
    order = 156
    prerequisites = ["dzackgarza/lean-categories#279:T39020", "dzackgarza/lean-categories#279:T30147", "dzackgarza/lean-categories#279:T30148"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.415. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.415, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U426: T39018
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T39018 id = "T39018"
    order = 157
    prerequisites = ["T39064", "T30105"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to construct standard bases over a PID, at a local order and for noncommutative relations (`groebner-ideals.strong-basis-over-pid`). Role: contract. Items: `groebner-ideals.strong-basis-over-pid`. The exported rows state the mathematics; the entries are in the category file [groebner-ideals](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/groebner-ideals.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U106: T30106
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.25h
Agent: standard
- [ ] T30106 id = "T30106"
    order = 158
    prerequisites = ["T39064", "T39018"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to construct standard bases over a PID, at a local order and for noncommutative relations (`groebner-ideals.standard-basis-local`). Role: contract. Items: `groebner-ideals.standard-basis-local`, `groebner-ideals.subalgebra-bases`, `groebner-ideals.toric-ideals`, `groebner-ideals.noether-normalisation`, `groebner-ideals.noncommutative-basis`. The exported rows state the mathematics; the entries are in the category file [groebner-ideals](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/groebner-ideals.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.218: Construct a Hecke triangle group and evaluate its elements
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `hecke-triangle-groups.group` (G_3 = PSL_2(Z)) from the public protocol. These obligations support the calculation “Construct a Hecke triangle group and evaluate its elements”.
Inspect: Compare `api/obligations/hecke-triangle-groups.group.md` with `tests/scenarios/laws/hecke-triangle-groups.group/example.json`. Check the request, answer and admitted region against the reference implementation. Check `hecke-triangle-groups.elements` (T_λ is parabolic). Run every listed wire scenario.
Acceptance: just test-push

### Unit U367: T38019
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: weaker
- [ ] T38019 id = "T38019"
    order = 159
    prerequisites = ["dzackgarza/lean-categories#279:T30120", "dzackgarza/lean-categories#279:T30149"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.218. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.218, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U84: T30084
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T30084 id = "T30084"
    order = 160
    prerequisites = ["T38019"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to construct a Hecke triangle group and evaluate its elements (`hecke-triangle-groups.group`). Role: contract. Items: `hecke-triangle-groups.group`. The exported rows state the mathematics; the entries are in the category file [hecke-triangle-groups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/hecke-triangle-groups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U107: T30107
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T30107 id = "T30107"
    order = 161
    prerequisites = ["T38019", "T30084"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to construct a Hecke triangle group and evaluate its elements (`hecke-triangle-groups.elements`). Role: contract. Items: `hecke-triangle-groups.elements`. The exported rows state the mathematics; the entries are in the category file [hecke-triangle-groups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/hecke-triangle-groups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.224: Recognize invertible fractional ideals as projective modules and compute their Picard classes
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `integral-domains.fractional-ideal` (½ℤ·2ℤ=ℤ) from the public protocol. These obligations support the calculation “Recognize invertible fractional ideals as projective modules and compute their Picard classes”.
Inspect: Compare `api/obligations/integral-domains.fractional-ideal.md` with `tests/scenarios/laws/integral-domains.fractional-ideal/example.json`. Check the request, answer and admitted region against the reference implementation. Check `022.picard-group` (Pic ℤ[√−5]≅ℤ/2). Run every listed wire scenario.
Acceptance: just test-push

### Unit U373: T38025
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: weaker
- [ ] T38025 id = "T38025"
    order = 162
    prerequisites = ["dzackgarza/lean-categories#279:T39015", "dzackgarza/lean-categories#279:T30150"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.224. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.224, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U424: T39016
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T39016 id = "T39016"
    order = 163
    prerequisites = ["T38025", "T39015"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recognize invertible fractional ideals as projective modules and compute their Picard classes (`022.picard-group`). Role: contract. Items: `022.picard-group`. The exported rows state the mathematics; the entries are in the category file [022-commutative-rings](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/022-commutative-rings.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U108: T30108
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T30108 id = "T30108"
    order = 164
    prerequisites = ["T38025"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recognize invertible fractional ideals as projective modules and compute their Picard classes (`integral-domains.fractional-ideal`). Role: contract. Items: `integral-domains.fractional-ideal`. The exported rows state the mathematics; the entries are in the category file [integral-domains](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/integral-domains.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.29: Normalize fractions over a gcd domain and compare coprimality after a ring map
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `gcd-domains.coprimality` (2,x∈ℤ[x] are relatively prime) from the public protocol. These obligations support the calculation “Normalize fractions over a gcd domain and compare coprimality after a ring map”.
Inspect: Compare `api/obligations/gcd-domains.coprimality.md` with `tests/scenarios/laws/gcd-domains.coprimality/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U109: T30109
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T30109 id = "T30109"
    order = 165
    prerequisites = ["dzackgarza/lean-categories#279:T30151"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.29. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.29, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U110: T30110
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
Agent: standard
- [ ] T30110 id = "T30110"
    order = 166
    prerequisites = ["T30109"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to normalize fractions over a gcd domain and compare coprimality after a ring map. Role: contract. Items: `gcd-domains.coprimality`, `gcd-domains.gcd-preserving`. The exported rows state the mathematics; the entries are in the category file [gcd-domains](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/gcd-domains.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.225: Recover the residue field and tangent dimension of a local ring and test Hensel lifting
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `local-rings.tangent-and-embedding-dimension` (k[x,y]_{0}/(y²−x³): e=2>1=dim, not regular) from the public protocol. These obligations support the calculation “Recover the residue field and tangent dimension of a local ring and test Hensel lifting”.
Inspect: Compare `api/obligations/local-rings.tangent-and-embedding-dimension.md` with `tests/scenarios/laws/local-rings.tangent-and-embedding-dimension/example.json`. Check the request, answer and admitted region against the reference implementation. Check `local-rings.henselian` (x²+1 has a root in ℤ_5 lifting 2). Run every listed wire scenario.
Acceptance: just test-push

### Unit U374: T38026
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: weaker
- [ ] T38026 id = "T38026"
    order = 167
    prerequisites = ["dzackgarza/lean-categories#279:T30152", "dzackgarza/lean-categories#279:T30153"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.225. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.225, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U111: T30111
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.5h
Agent: standard
- [ ] T30111 id = "T30111"
    order = 168
    prerequisites = ["T38026"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover the residue field and tangent dimension of a local ring and test Hensel lifting. Role: contract. Items: `local-rings.is-local`, `local-rings.local-hom`, `local-rings.from-prime`, `local-rings.nakayama`, `local-rings.tangent-and-embedding-dimension`, `local-rings.henselian`. The exported rows state the mathematics; the entries are in the category file [local-rings](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/local-rings.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.226: Solve a linear equation in a Bézout domain and test the valuation condition
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `bezout-domains.is-valuation-ring` (ℤ_(p) is a valuation ring) from the public protocol. These obligations support the calculation “Solve a linear equation in a Bézout domain and test the valuation condition”.
Inspect: Compare `api/obligations/bezout-domains.is-valuation-ring.md` with `tests/scenarios/laws/bezout-domains.is-valuation-ring/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U375: T38027
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: weaker
- [ ] T38027 id = "T38027"
    order = 169
    prerequisites = ["dzackgarza/lean-categories#279:T30154"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.226. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.226, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U112: T30112
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
Agent: standard
- [ ] T30112 id = "T30112"
    order = 170
    prerequisites = ["T38027"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to solve a linear equation in a Bézout domain and test the valuation condition. Role: contract. Items: `bezout-domains.unimodular-completion`, `bezout-domains.is-valuation-ring`. The exported rows state the mathematics; the entries are in the category file [bezout-domains](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/bezout-domains.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.227: Distinguish Noetherian and Artinian rings and bound the heights of their primes
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `noetherian-rings.is-noetherian` (ℤ[x,y] is Noetherian) from the public protocol. These obligations support the calculation “Distinguish Noetherian and Artinian rings and bound the heights of their primes”.
Inspect: Compare `api/obligations/noetherian-rings.is-noetherian.md` with `tests/scenarios/laws/noetherian-rings.is-noetherian/example.json`. Check the request, answer and admitted region against the reference implementation. Check `noetherian-rings.krull-height` ((x,y)⊂k[x,y] has height 2), `noetherian-rings.is-artinian` (ℤ/12≅ℤ/4×ℤ/3 is Artinian). Run every listed wire scenario.
Acceptance: just test-push

### Unit U376: T38028
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: weaker
- [ ] T38028 id = "T38028"
    order = 171
    prerequisites = ["dzackgarza/lean-categories#279:T30155", "dzackgarza/lean-categories#279:T30156"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.227. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.227, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U113: T30113
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.25h
Agent: standard
- [ ] T30113 id = "T30113"
    order = 172
    prerequisites = ["T38028"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to distinguish Noetherian and Artinian rings and bound the heights of their primes. Role: contract. Items: `noetherian-rings.is-noetherian`, `noetherian-rings.modules-over`, `noetherian-rings.minimal-primes-finite`, `noetherian-rings.krull-height`, `noetherian-rings.is-artinian`. The exported rows state the mathematics; the entries are in the category file [noetherian-rings](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/noetherian-rings.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.30: Adjoin a unit to a ring and compute its Jacobson radical
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `nonunital-rings.unitization` (The unitization of the zero ring {0} is ℤ) from the public protocol. These obligations support the calculation “Adjoin a unit to a ring and compute its Jacobson radical”.
Inspect: Compare `api/obligations/nonunital-rings.unitization.md` with `tests/scenarios/laws/nonunital-rings.unitization/example.json`. Check the request, answer and admitted region against the reference implementation. Check `nonunital-rings.jacobson-radical` (J(2ℤ/8ℤ)=2ℤ/8ℤ (nilpotent)). Run every listed wire scenario.
Acceptance: just test-push

### Unit U114: T30114
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T30114 id = "T30114"
    order = 173
    prerequisites = ["dzackgarza/lean-categories#279:T30157", "dzackgarza/lean-categories#279:T30158"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.30. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.30, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U115: T30115
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.25h
Agent: standard
- [ ] T30115 id = "T30115"
    order = 174
    prerequisites = ["T30114"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to adjoin a unit to a ring and compute its Jacobson radical. Role: contract. Items: `nonunital-rings.unitization`, `nonunital-rings.split-extension`, `nonunital-rings.zero-multiplication`, `nonunital-rings.tensor-and-matrices`, `nonunital-rings.jacobson-radical`. The exported rows state the mathematics; the entries are in the category file [nonunital-rings](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/nonunital-rings.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.228: Compute squarefree and coprime parts of a factorization and normalize a fraction
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `unique-factorization-domains.coprime-parts` (360 at m=6: 72·5; lcm(12,18)=36=4·9) from the public protocol. These obligations support the calculation “Compute squarefree and coprime parts of a factorization and normalize a fraction”.
Inspect: Compare `api/obligations/unique-factorization-domains.coprime-parts.md` with `tests/scenarios/laws/unique-factorization-domains.coprime-parts/example.json`. Check the request, answer and admitted region against the reference implementation. Check `normalized-gcd-domains.gcd-free-basis` ({12,18} gives {2,3} and {4,8} gives {2}). Run every listed wire scenario.
Acceptance: just test-push

### Unit U377: T38029
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: weaker
- [ ] T38029 id = "T38029"
    order = 175
    prerequisites = ["dzackgarza/lean-categories#279:T30159", "dzackgarza/lean-categories#279:T30160", "dzackgarza/lean-categories#279:T30161"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.228. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.228, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U116: T30116
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T30116 id = "T30116"
    order = 176
    prerequisites = ["T38029"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compute squarefree and coprime parts of a factorization and normalize a fraction (`normalized-gcd-domains.gcd-free-basis`). Role: contract. Items: `normalized-gcd-domains.gcd-free-basis`. The exported rows state the mathematics; the entries are in the category file [normalized-gcd-domains](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/normalized-gcd-domains.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U117: T30117
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.5h
Agent: standard
- [ ] T30117 id = "T30117"
    order = 177
    prerequisites = ["T38029"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compute squarefree and coprime parts of a factorization and normalize a fraction (`unique-factorization-domains.coprime-parts`). Role: contract. Items: `unique-factorization-domains.to-gcd-domains`, `unique-factorization-domains.multiplicity`, `unique-factorization-domains.squarefree`, `unique-factorization-domains.coprime-parts`, `unique-factorization-domains.element-category`, `unique-factorization-domains.factorisation-presentation`. The exported rows state the mathematics; the entries are in the category file [unique-factorization-domains](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/unique-factorization-domains.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.31: Compare ideal factorization and the Chinese remainder theorem in Dedekind and principal ideal domains
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `dedekind-domains.ideal-factorisation` ((6)=(2,1+√−5)²(3,1+√−5)(3,1−√−5) in ℤ[√−5]) from the public protocol. These obligations support the calculation “Compare ideal factorization and the Chinese remainder theorem in Dedekind and principal ideal domains”.
Inspect: Compare `api/obligations/dedekind-domains.ideal-factorisation.md` with `tests/scenarios/laws/dedekind-domains.ideal-factorisation/example.json`. Check the request, answer and admitted region against the reference implementation. Check `principal-ideal-domains.to-dedekind` (Cl(ℤ)=0). Run every listed wire scenario.
Acceptance: just test-push

### Unit U118: T30118
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T30118 id = "T30118"
    order = 178
    prerequisites = ["dzackgarza/lean-categories#279:T30162", "dzackgarza/lean-categories#279:T30163", "dzackgarza/lean-categories#279:T30166", "dzackgarza/lean-categories#279:T30167"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.31. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.31, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U119: T30119
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.25h
Agent: standard
- [ ] T30119 id = "T30119"
    order = 179
    prerequisites = ["T30118"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compare ideal factorization and the Chinese remainder theorem in Dedekind and principal ideal domains (`dedekind-domains.ideal-factorisation`). Role: contract. Items: `dedekind-domains.is-dedekind`, `dedekind-domains.fractional-ideal`, `dedekind-domains.ideal-factorisation`, `dedekind-domains.class-group`, `dedekind-domains.two-generators`. The exported rows state the mathematics; the entries are in the category file [dedekind-domains](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/dedekind-domains.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U121: T30121
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
Agent: standard
- [ ] T30121 id = "T30121"
    order = 180
    prerequisites = ["T30118"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compare ideal factorization and the Chinese remainder theorem in Dedekind and principal ideal domains (`principal-ideal-domains.to-dedekind`). Role: contract. Items: `principal-ideal-domains.to-dedekind`, `principal-ideal-domains.finitely-generated-modules`. The exported rows state the mathematics; the entries are in the category file [principal-ideal-domains](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/principal-ideal-domains.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.416: Recover ramification and discriminants of orders and test maximality at a prime
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `dedekind-domains.extension-and-ramification` (In ℤ[i]: (2)=(1+i)², (3) inert, (5)=(2+i)(2−i)) from the public protocol. These obligations support the calculation “Recover ramification and discriminants of orders and test maximality at a prime”.
Inspect: Compare `api/obligations/dedekind-domains.extension-and-ramification.md` with `tests/scenarios/laws/dedekind-domains.extension-and-ramification/example.json`. Check the request, answer and admitted region against the reference implementation. Check `dedekind-domains.different-and-discriminant` (ℤ[i]: 𝔇=(2), 𝔡=(4)). Run every listed wire scenario.
Acceptance: just test-push

### Unit U473: T39065
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T39065 id = "T39065"
    order = 181
    prerequisites = ["dzackgarza/lean-categories#279:T39021", "dzackgarza/lean-categories#279:T30164", "dzackgarza/lean-categories#279:T30165"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.416. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.416, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U427: T39019
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
Agent: standard
- [ ] T39019 id = "T39019"
    order = 182
    prerequisites = ["T39065", "T30119"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover ramification and discriminants of orders and test maximality at a prime (`dedekind-domains.extension-and-ramification`). Role: contract. Items: `dedekind-domains.extension-and-ramification`, `dedekind-domains.norm-of-ideals`, `dedekind-domains.different-and-discriminant`. The exported rows state the mathematics; the entries are in the category file [dedekind-domains](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/dedekind-domains.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U120: T30120
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
Agent: standard
- [ ] T30120 id = "T30120"
    order = 183
    prerequisites = ["T39065", "T39019"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover ramification and discriminants of orders and test maximality at a prime (`dedekind-domains.modules-over`). Role: contract. Items: `dedekind-domains.modules-over`, `dedekind-domains.s-integers-and-s-units`, `dedekind-domains.order-in-field`. The exported rows state the mathematics; the entries are in the category file [dedekind-domains](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/dedekind-domains.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.32: Compare valuations through their residue maps, product formula and Newton polygons
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `valued-fields.residue-map-and-lift` (3/5 mod 2 is 1) from the public protocol. These obligations support the calculation “Compare valuations through their residue maps, product formula and Newton polygons”.
Inspect: Compare `api/obligations/valued-fields.residue-map-and-lift.md` with `tests/scenarios/laws/valued-fields.residue-map-and-lift/example.json`. Check the request, answer and admitted region against the reference implementation. Check `valued-fields.ostrowski-and-product-formula` (6: 6·(1/2)·(1/3)=1), `valued-fields.newton-polygon` (x²+2x+8 at 2: points (0,3),(1,1),(2,0): valuations 2 and 1). Run every listed wire scenario.
Acceptance: just test-push

### Unit U122: T30122
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T30122 id = "T30122"
    order = 184
    prerequisites = ["dzackgarza/lean-categories#279:T30168", "dzackgarza/lean-categories#279:T30169", "dzackgarza/lean-categories#279:T30170", "dzackgarza/lean-categories#279:T30171"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.32. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.32, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U123: T30123
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
Agent: standard
- [ ] T30123 id = "T30123"
    order = 185
    prerequisites = ["T30122"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compare valuations through their residue maps, product formula and Newton polygons (`valued-fields.residue-map-and-lift`). Role: contract. Items: `valued-fields.valuation`, `valued-fields.valuation-subring`, `valued-fields.residue-map-and-lift`, `valued-fields.rank-and-discreteness`, `valued-fields.discrete`, `valued-fields.absolute-value`, `valued-fields.ostrowski-and-product-formula`, `valued-fields.weak-approximation`. The exported rows state the mathematics; the entries are in the category file [valued-fields](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/valued-fields.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U124: T30124
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
Agent: standard
- [ ] T30124 id = "T30124"
    order = 186
    prerequisites = ["T30122", "T30123"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compare valuations through their residue maps, product formula and Newton polygons (`valued-fields.newton-polygon`). Role: contract. Items: `valued-fields.extension-of-valuations`, `valued-fields.valuations-on-polynomial-rings`, `valued-fields.newton-polygon`, `valued-fields.coarsening-and-composition`. The exported rows state the mathematics; the entries are in the category file [valued-fields](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/valued-fields.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.33: Recover a discrete valuation from a uniformizer and extend it to a fraction field
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `discrete-valuation-rings.uniformizer` (2 and 6 are uniformisers of ℤ_(2)) from the public protocol. These obligations support the calculation “Recover a discrete valuation from a uniformizer and extend it to a fraction field”.
Inspect: Compare `api/obligations/discrete-valuation-rings.uniformizer.md` with `tests/scenarios/laws/discrete-valuation-rings.uniformizer/example.json`. Check the request, answer and admitted region against the reference implementation. Check `discrete-valuation-rings.fraction-valued-field` (Frac(k[[x]])=k((x))), `discrete-valuation-rings.extensions` (x²−2 over ℤ_2 is Eisenstein with uniformiser √2). Run every listed wire scenario.
Acceptance: just test-push

### Unit U125: T30125
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T30125 id = "T30125"
    order = 187
    prerequisites = ["dzackgarza/lean-categories#279:T30172", "dzackgarza/lean-categories#279:T30173", "dzackgarza/lean-categories#279:T30174"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.33. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.33, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U126: T30126
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.5h
Agent: standard
- [ ] T30126 id = "T30126"
    order = 188
    prerequisites = ["T30125"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover a discrete valuation from a uniformizer and extend it to a fraction field. Role: contract. Items: `discrete-valuation-rings.is-dvr`, `discrete-valuation-rings.valuation`, `discrete-valuation-rings.to-pid`, `discrete-valuation-rings.uniformizer`, `discrete-valuation-rings.fraction-valued-field`, `discrete-valuation-rings.extensions`. The exported rows state the mathematics; the entries are in the category file [discrete-valuation-rings](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/discrete-valuation-rings.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.229: Recover subfields of a tower and their Galois correspondence
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `023.tower` (1,√2,√3,√6 is a basis of ℚ(√2,√3)) from the public protocol. These obligations support the calculation “Recover subfields of a tower and their Galois correspondence”.
Inspect: Compare `api/obligations/023.tower.md` with `tests/scenarios/laws/023.tower/example.json`. Check the request, answer and admitted region against the reference implementation. Check `023.galois-correspondence` (Gal(x³−2)=S_3 with 4 proper nontrivial subgroups and fields), `023.primitive-element` (√2+√3 generates ℚ(√2,√3)). Run every listed wire scenario.
Acceptance: just test-push

### Unit U378: T38030
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: weaker
- [ ] T38030 id = "T38030"
    order = 189
    prerequisites = ["dzackgarza/lean-categories#279:T30175", "dzackgarza/lean-categories#279:T30176"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.229. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.229, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U127: T30127
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.5h
Agent: standard
- [ ] T30127 id = "T30127"
    order = 190
    prerequisites = ["T38030"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover subfields of a tower and their Galois correspondence. Role: contract. Items: `023.subfield-lattice`, `023.tower`, `023.galois-correspondence`, `023.primitive-element`, `023.transcendence-degree`, `023.linearly-disjoint`. The exported rows state the mathematics; the entries are in the category file [023-fields](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/023-fields.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.417: Identify the Galois action on primes and on generators of cyclic extensions
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `023.artin-schreier` (x²+x+1 over F_2 gives F_4, and F_q/℘(F_q)≅F_p by the trace) from the public protocol. These obligations support the calculation “Identify the Galois action on primes and on generators of cyclic extensions”.
Inspect: Compare `api/obligations/023.artin-schreier.md` with `tests/scenarios/laws/023.artin-schreier/example.json`. Check the request, answer and admitted region against the reference implementation. Check `dedekind-domains.decomposition-groups` (ℚ(i), q=(1+i): D=I=G; q=(3): I=1, D=G). Run every listed wire scenario.
Acceptance: just test-push

### Unit U474: T39066
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T39066 id = "T39066"
    order = 191
    prerequisites = ["dzackgarza/lean-categories#279:T30177", "dzackgarza/lean-categories#279:T30178"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.417. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.417, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U428: T39020
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
Agent: standard
- [ ] T39020 id = "T39020"
    order = 192
    prerequisites = ["T39066", "T30127"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to identify the Galois action on primes and on generators of cyclic extensions (`023.artin-schreier`). Role: contract. Items: `023.kummer-theory`, `023.artin-schreier`. The exported rows state the mathematics; the entries are in the category file [023-fields](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/023-fields.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U128: T30128
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T30128 id = "T30128"
    order = 193
    prerequisites = ["T39066", "T30120"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to identify the Galois action on primes and on generators of cyclic extensions (`dedekind-domains.decomposition-groups`). Role: contract. Items: `dedekind-domains.decomposition-groups`. The exported rows state the mathematics; the entries are in the category file [dedekind-domains](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/dedekind-domains.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.34: Compute resultants and discriminants using polynomial coefficient matrices
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `polynomial-rings.sylvester-matrix` (x²+bx+c, 2x+b: 3×3 with det 4c−b²) from the public protocol. These obligations support the calculation “Compute resultants and discriminants using polynomial coefficient matrices”.
Inspect: Compare `api/obligations/polynomial-rings.sylvester-matrix.md` with `tests/scenarios/laws/polynomial-rings.sylvester-matrix/example.json`. Check the request, answer and admitted region against the reference implementation. Check `polynomial-rings.resultant` (Res(x²−2,x−1)=−1), `polynomial-rings.discriminant` (x²+bx+c: b²−4c; x³+px+q: −4p³−27q²). Run every listed wire scenario.
Acceptance: just test-push

### Unit U129: T30129
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T30129 id = "T30129"
    order = 194
    prerequisites = ["dzackgarza/lean-categories#279:T30179", "dzackgarza/lean-categories#279:T30180", "dzackgarza/lean-categories#279:T30181"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.34. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.34, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U130: T30130
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
Agent: standard
- [ ] T30130 id = "T30130"
    order = 195
    prerequisites = ["T30129"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compute resultants and discriminants using polynomial coefficient matrices. Role: contract. Items: `polynomial-rings.forget-variables`, `polynomial-rings.homogeneous-components`, `polynomial-rings.flattening`, `polynomial-rings.sylvester-matrix`, `polynomial-rings.resultant`, `polynomial-rings.discriminant`, `polynomial-rings.subresultants`, `polynomial-rings.multivariate-resultant`. The exported rows state the mathematics; the entries are in the category file [polynomial-rings](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/polynomial-rings.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.418: Reconstruct a polynomial from evaluations and compute its root data and differentials
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `polynomial-rings.operations-on-roots` ((x²−2)⊕(x²−3)=x⁴−10x²+1) from the public protocol. These obligations support the calculation “Reconstruct a polynomial from evaluations and compute its root data and differentials”.
Inspect: Compare `api/obligations/polynomial-rings.operations-on-roots.md` with `tests/scenarios/laws/polynomial-rings.operations-on-roots/example.json`. Check the request, answer and admitted region against the reference implementation. Check `polynomial-rings.interpolation` ((0,1),(1,2),(2,5): x²+1). Run every listed wire scenario.
Acceptance: just test-push

### Unit U475: T39067
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T39067 id = "T39067"
    order = 196
    prerequisites = ["dzackgarza/lean-categories#279:T39022", "dzackgarza/lean-categories#279:T30182", "dzackgarza/lean-categories#279:T30183"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.418. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.418, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U131: T30131
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.75h
Agent: standard
- [ ] T30131 id = "T30131"
    order = 197
    prerequisites = ["T39067", "T30130"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to reconstruct a polynomial from evaluations and compute its root data and differentials (`polynomial-rings.operations-on-roots`). Role: contract. Items: `polynomial-rings.newton-iteration`, `polynomial-rings.composition-and-decomposition`, `polynomial-rings.symmetric-and-newton`, `polynomial-rings.operations-on-roots`, `polynomial-rings.interpolation`, `polynomial-rings.dispersion`, `polynomial-rings.newton-polytope`. The exported rows state the mathematics; the entries are in the category file [polynomial-rings](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/polynomial-rings.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U132: T30132
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
Agent: standard
- [ ] T30132 id = "T30132"
    order = 198
    prerequisites = ["T39067", "T30131"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to reconstruct a polynomial from evaluations and compute its root data and differentials (`polynomial-rings.invariants-of-forms`). Role: contract. Items: `polynomial-rings.invariants-of-forms`, `polynomial-rings.primitive-fibre`. The exported rows state the mathematics; the entries are in the category file [polynomial-rings](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/polynomial-rings.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.419: Compute cyclotomic cosets and construct the extension from its polynomial
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `polynomial-rings.cyclotomic` (Φ_12=x⁴−x²+1) from the public protocol. These obligations support the calculation “Compute cyclotomic cosets and construct the extension from its polynomial”.
Inspect: Compare `api/obligations/polynomial-rings.cyclotomic.md` with `tests/scenarios/laws/polynomial-rings.cyclotomic/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U476: T39068
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T39068 id = "T39068"
    order = 199
    prerequisites = ["dzackgarza/lean-categories#279:T39018", "dzackgarza/lean-categories#279:T39023", "dzackgarza/lean-categories#279:T30184"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.419. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.419, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U429: T39021
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T39021 id = "T39021"
    order = 200
    prerequisites = ["T39068", "T30132"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compute cyclotomic cosets and construct the extension from its polynomial. Role: contract. Items: `polynomial-rings.cyclotomic`. The exported rows state the mathematics; the entries are in the category file [polynomial-rings](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/polynomial-rings.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.35: Recover places, discriminant and ideal classes of a number field
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `number-fields.embeddings` (x³−2: signature (1,1); ℚ(√5): (2,0)) from the public protocol. These obligations support the calculation “Recover places, discriminant and ideal classes of a number field”.
Inspect: Compare `api/obligations/number-fields.embeddings.md` with `tests/scenarios/laws/number-fields.embeddings/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U133: T30133
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T30133 id = "T30133"
    order = 201
    prerequisites = ["dzackgarza/lean-categories#279:T30185", "dzackgarza/lean-categories#279:T30186", "dzackgarza/lean-categories#279:T30187", "dzackgarza/lean-categories#279:T30188"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.35. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.35, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U134: T30134
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.25h
Agent: standard
- [ ] T30134 id = "T30134"
    order = 202
    prerequisites = ["T30133"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover places, discriminant and ideal classes of a number field (`number-fields.embeddings`). Role: contract. Items: `number-fields.is-number-field`, `number-fields.embeddings`, `number-fields.places`, `number-fields.ideals-enumerated`, `number-fields.units`. The exported rows state the mathematics; the entries are in the category file [number-fields](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/number-fields.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U135: T30135
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
Agent: standard
- [ ] T30135 id = "T30135"
    order = 203
    prerequisites = ["T30133", "T30134"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover places, discriminant and ideal classes of a number field (`number-fields.quadratic-and-cyclotomic`). Role: contract. Items: `number-fields.quadratic-and-cyclotomic`, `number-fields.heights`, `number-fields.totally-real-and-cm`. The exported rows state the mathematics; the entries are in the category file [number-fields](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/number-fields.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.420: Solve norm and S-unit equations using the specified number field and its Galois data
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `number-fields.norm-equation` (5=N(2+i) from ℚ(i)) from the public protocol. These obligations support the calculation “Solve norm and S-unit equations using the specified number field and its Galois data”.
Inspect: Compare `api/obligations/number-fields.norm-equation.md` with `tests/scenarios/laws/number-fields.norm-equation/example.json`. Check the request, answer and admitted region against the reference implementation. Check `number-fields.galois-and-frobenius` (x³−2 mod 7 is irreducible, so Frobenius at 7 is a 3-cycle in S_3), `number-fields.s-unit-equation` (ℚ, S={2}: (2,−1),(−1,2),(1/2,1/2)). Run every listed wire scenario.
Acceptance: just test-push

### Unit U477: T39069
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T39069 id = "T39069"
    order = 204
    prerequisites = ["dzackgarza/lean-categories#279:T39024", "dzackgarza/lean-categories#279:T39025", "dzackgarza/lean-categories#279:T30189"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.420. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.420, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U430: T39022
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
Agent: standard
- [ ] T39022 id = "T39022"
    order = 205
    prerequisites = ["T39069", "T30135"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to solve norm and S-unit equations using the specified number field and its Galois data (`number-fields.norm-equation`). Role: contract. Items: `number-fields.selmer-group`, `number-fields.norm-equation`, `number-fields.galois-and-frobenius`. The exported rows state the mathematics; the entries are in the category file [number-fields](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/number-fields.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U431: T39023
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.0h
Agent: standard
- [ ] T39023 id = "T39023"
    order = 206
    prerequisites = ["T39069", "T39022"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to solve norm and S-unit equations using the specified number field and its Galois data (`number-fields.s-unit-equation`). Role: contract. Items: `number-fields.dedekind-zeta`, `number-fields.class-field-theory`, `number-fields.s-unit-equation`, `number-fields.algebraic-dependency`. The exported rows state the mathematics; the entries are in the category file [number-fields](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/number-fields.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.36: Isolate and count real roots and test polynomial positivity over an ordered field
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `ordered-fields.real-root-count` (x³−3x+1 has 3 real roots, x³−2 has 1) from the public protocol. These obligations support the calculation “Isolate and count real roots and test polynomial positivity over an ordered field”.
Inspect: Compare `api/obligations/ordered-fields.real-root-count.md` with `tests/scenarios/laws/ordered-fields.real-root-count/example.json`. Check the request, answer and admitted region against the reference implementation. Check `ordered-fields.real-root-isolation` (x²−2: (−3/2,−1],(1,3/2]), `ordered-fields.sum-of-squares` (7 is a sum of 4 rational squares and not of 3). Run every listed wire scenario.
Acceptance: just test-push

### Unit U136: T30136
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T30136 id = "T30136"
    order = 207
    prerequisites = ["dzackgarza/lean-categories#279:T30190", "dzackgarza/lean-categories#279:T30191", "dzackgarza/lean-categories#279:T30192"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.36. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.36, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U137: T30137
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
Agent: standard
- [ ] T30137 id = "T30137"
    order = 208
    prerequisites = ["T30136"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to isolate and count real roots and test polynomial positivity over an ordered field (`ordered-fields.real-root-count`). Role: contract. Items: `ordered-fields.ordering`, `ordered-fields.to-linear-orders`, `ordered-fields.rounding`, `ordered-fields.real-closed`, `ordered-fields.real-root-count`, `ordered-fields.real-root-isolation`, `ordered-fields.real-rooted`, `ordered-fields.lorentzian-polynomials`. The exported rows state the mathematics; the entries are in the category file [ordered-fields](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/ordered-fields.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U138: T30138
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T30138 id = "T30138"
    order = 209
    prerequisites = ["T30136", "T30137"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to isolate and count real roots and test polynomial positivity over an ordered field (`ordered-fields.sum-of-squares`). Role: contract. Items: `ordered-fields.sum-of-squares`. The exported rows state the mathematics; the entries are in the category file [ordered-fields](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/ordered-fields.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.421: Round an ordered field element to a given format and check neighbouring and exceptional values
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `floating-point-numbers.rounded-operations` (in doubles (10^16 ⊕ 1) ⊖ 10^16 = 0) from the public protocol. These obligations support the calculation “Round an ordered field element to a given format and check neighbouring and exceptional values”.
Inspect: Compare `api/obligations/floating-point-numbers.rounded-operations.md` with `tests/scenarios/laws/floating-point-numbers.rounded-operations/example.json`. Check the request, answer and admitted region against the reference implementation. Check `floating-point-numbers.exceptional-values` (NaN is unordered with 1). Run every listed wire scenario.
Acceptance: just test-push

### Unit U478: T39070
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T39070 id = "T39070"
    order = 210
    prerequisites = ["dzackgarza/lean-categories#279:T30193", "dzackgarza/lean-categories#279:T30194", "dzackgarza/lean-categories#279:T30195"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.421. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.421, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U139: T30139
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.5h
Agent: standard
- [ ] T30139 id = "T30139"
    order = 211
    prerequisites = ["T39070"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to round an ordered field element to a given format and check neighbouring and exceptional values. Role: contract. Items: `floating-point-numbers.format`, `floating-point-numbers.rounding`, `floating-point-numbers.rounded-operations`, `floating-point-numbers.neighbours`, `floating-point-numbers.decomposition`, `floating-point-numbers.exceptional-values`. The exported rows state the mathematics; the entries are in the category file [floating-point-numbers](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/floating-point-numbers.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.230: Test the Weil polynomial bounds and compute heights of integer polynomials
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `polynomial-rings.weil-polynomials` (x²−2x+5 is 5-Weil with T=x−2) from the public protocol. These obligations support the calculation “Test the Weil polynomial bounds and compute heights of integer polynomials”.
Inspect: Compare `api/obligations/polynomial-rings.weil-polynomials.md` with `tests/scenarios/laws/polynomial-rings.weil-polynomials/example.json`. Check the request, answer and admitted region against the reference implementation. Check `polynomial-rings.integer-polynomial-heights` (M(x²−x−1)=(1+√5)/2). Run every listed wire scenario.
Acceptance: just test-push

### Unit U379: T38031
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: weaker
- [ ] T38031 id = "T38031"
    order = 212
    prerequisites = ["dzackgarza/lean-categories#279:T30196"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.230. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.230, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U140: T30140
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
Agent: standard
- [ ] T30140 id = "T30140"
    order = 213
    prerequisites = ["T38031", "T39021"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to test the Weil polynomial bounds and compute heights of integer polynomials. Role: contract. Items: `polynomial-rings.weil-polynomials`, `polynomial-rings.integer-polynomial-heights`. The exported rows state the mathematics; the entries are in the category file [polynomial-rings](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/polynomial-rings.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.37: Recover series from compatible truncations and compute their inverses under composition
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `power-series-rings.inverse-of-series` ((1−x)^{-1}=Σx^n) from the public protocol. These obligations support the calculation “Recover series from compatible truncations and compute their inverses under composition”.
Inspect: Compare `api/obligations/power-series-rings.inverse-of-series.md` with `tests/scenarios/laws/power-series-rings.inverse-of-series/example.json`. Check the request, answer and admitted region against the reference implementation. Check `power-series-rings.reversion` (x−x² ↦Σ C_{n−1}x^n with Catalan numbers C_n). Run every listed wire scenario.
Acceptance: just test-push

### Unit U141: T30141
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T30141 id = "T30141"
    order = 214
    prerequisites = ["dzackgarza/lean-categories#279:T30197", "dzackgarza/lean-categories#279:T30198", "dzackgarza/lean-categories#279:T30199"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.37. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.37, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U142: T30142
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.75h
Agent: standard
- [ ] T30142 id = "T30142"
    order = 215
    prerequisites = ["T30141"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover series from compatible truncations and compute their inverses under composition. Role: contract. Items: `power-series-rings.power-series-ring`, `power-series-rings.coefficient-and-order`, `power-series-rings.inverse-of-series`, `power-series-rings.composition`, `power-series-rings.reversion`, `power-series-rings.derivative-and-integral`, `power-series-rings.exponential-and-logarithm`. The exported rows state the mathematics; the entries are in the category file [power-series-rings](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/power-series-rings.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.422: Determine when a generating series is algebraic and expand its roots in a series field
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `power-series-rings.roots-of-series` (√(1+x)=1+x/2−x²/8+… in ℚ[[x]]) from the public protocol. These obligations support the calculation “Determine when a generating series is algebraic and expand its roots in a series field”.
Inspect: Compare `api/obligations/power-series-rings.roots-of-series.md` with `tests/scenarios/laws/power-series-rings.roots-of-series/example.json`. Check the request, answer and admitted region against the reference implementation. Check `power-series-rings.rational-and-algebraic-series` (Fibonacci series x/(1−x−x²)), `power-series-rings.laurent-and-puiseux` (y²=x³ has y=±x^{3/2}). Run every listed wire scenario.
Acceptance: just test-push

### Unit U479: T39071
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T39071 id = "T39071"
    order = 216
    prerequisites = ["dzackgarza/lean-categories#279:T39026", "dzackgarza/lean-categories#279:T30200"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.422. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.422, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U432: T39024
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T39024 id = "T39024"
    order = 217
    prerequisites = ["T39071", "T30142"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to determine when a generating series is algebraic and expand its roots in a series field (`power-series-rings.roots-of-series`). Role: contract. Items: `power-series-rings.roots-of-series`. The exported rows state the mathematics; the entries are in the category file [power-series-rings](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/power-series-rings.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U143: T30143
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
Agent: standard
- [ ] T30143 id = "T30143"
    order = 218
    prerequisites = ["T39071", "T39024"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to determine when a generating series is algebraic and expand its roots in a series field (`power-series-rings.rational-and-algebraic-series`). Role: contract. Items: `power-series-rings.differential-equations`, `power-series-rings.rational-and-algebraic-series`, `power-series-rings.laurent-and-puiseux`, `power-series-rings.dirichlet-and-exponential-generating`. The exported rows state the mathematics; the entries are in the category file [power-series-rings](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/power-series-rings.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.38: Lift a root and compute ramification over a complete discrete valuation ring
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `complete-discretely-valued-fields.precision-models` ((p+O(p²))²=p²+O(p³)) from the public protocol. These obligations support the calculation “Lift a root and compute ramification over a complete discrete valuation ring”.
Inspect: Compare `api/obligations/complete-discretely-valued-fields.precision-models.md` with `tests/scenarios/laws/complete-discretely-valued-fields.precision-models/example.json`. Check the request, answer and admitted region against the reference implementation. Check `complete-discretely-valued-fields.hensel-lifting` (√−1∈ℤ_5; x²−17 has a root in ℤ_2), `complete-discretely-valued-fields.extensions-and-ramification` (ℚ_p(ζ_p) is totally ramified of degree p−1), `022.witt-vectors` (W_2(F2)≅ℤ/4 and W(F_p)≅ℤ_p). Run every listed wire scenario.
Acceptance: just test-push

### Unit U144: T30144
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T30144 id = "T30144"
    order = 219
    prerequisites = ["dzackgarza/lean-categories#279:T39016", "dzackgarza/lean-categories#279:T30201", "dzackgarza/lean-categories#279:T30202", "dzackgarza/lean-categories#279:T30203"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.38. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.38, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U422: T39014
Paths: api/**, CasContract/**, tests/scenarios/laws/**, tests/scenarios/forms/**
Budget: 0.25h
Agent: standard
- [ ] T39014 id = "T39014"
    order = 220
    prerequisites = ["T30144", "T39016"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to lift a root and compute ramification over a complete discrete valuation ring (`022.witt-vectors`). Role: contract. Items: `022.witt-vectors`. The exported rows state the mathematics; the entries are in the category file [022-commutative-rings](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/022-commutative-rings.md). A map or a family is sent as a registered map or by its values on a finite index set, never as text of a program. An item marked derived is composed by the kernel. It gets its value form and no page below `api/obligations/`. Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `cas-peer run` accepts each `accepted.json` and prints `malformed` for each `malformed.json` below `tests/scenarios/forms/` of these items; `just test-commit` exits 0."

### Unit U145: T30145
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
Agent: standard
- [ ] T30145 id = "T30145"
    order = 221
    prerequisites = ["T30144"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to lift a root and compute ramification over a complete discrete valuation ring (`complete-discretely-valued-fields.precision-models`). Role: contract. Items: `complete-discretely-valued-fields.is-complete`, `complete-discretely-valued-fields.integer-ring`, `complete-discretely-valued-fields.p-adic-numbers`, `complete-discretely-valued-fields.precision-models`, `complete-discretely-valued-fields.digit-expansion`, `complete-discretely-valued-fields.hensel-lifting`, `complete-discretely-valued-fields.unit-filtration`, `complete-discretely-valued-fields.extensions-and-ramification`. The exported rows state the mathematics; the entries are in the category file [complete-discretely-valued-fields](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/complete-discretely-valued-fields.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.423: Compare quadratic defects and local Hilbert symbols with the global product
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `complete-discretely-valued-fields.local-hilbert-symbol` ((−1,−1)_2=−1, (2,5)_5=−1) from the public protocol. These obligations support the calculation “Compare quadratic defects and local Hilbert symbols with the global product”.
Inspect: Compare `api/obligations/complete-discretely-valued-fields.local-hilbert-symbol.md` with `tests/scenarios/laws/complete-discretely-valued-fields.local-hilbert-symbol/example.json`. Check the request, answer and admitted region against the reference implementation. Check `complete-discretely-valued-fields.quadratic-defect` (ℚ_2: d(5)=4ℤ_2, d(3)=2ℤ_2, d(17)=0), `number-fields.hilbert-symbol-global` ((−1,−1) over ℚ is −1 exactly at 2 and ∞). Run every listed wire scenario.
Acceptance: just test-push

### Unit U480: T39072
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T39072 id = "T39072"
    order = 222
    prerequisites = ["dzackgarza/lean-categories#279:T39027", "dzackgarza/lean-categories#279:T30204", "dzackgarza/lean-categories#279:T30205"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.423. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.423, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U146: T30146
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
Agent: standard
- [ ] T30146 id = "T30146"
    order = 223
    prerequisites = ["T39072", "T30145"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compare quadratic defects and local Hilbert symbols with the global product (`complete-discretely-valued-fields.local-hilbert-symbol`). Role: contract. Items: `complete-discretely-valued-fields.local-hilbert-symbol`, `complete-discretely-valued-fields.quadratic-defect`, `complete-discretely-valued-fields.galois-and-local-class-field`, `complete-discretely-valued-fields.recursive-elements`. The exported rows state the mathematics; the entries are in the category file [complete-discretely-valued-fields](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/complete-discretely-valued-fields.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U147: T30147
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T30147 id = "T30147"
    order = 224
    prerequisites = ["T39072", "T39023"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compare quadratic defects and local Hilbert symbols with the global product (`number-fields.hilbert-symbol-global`). Role: contract. Items: `number-fields.hilbert-symbol-global`. The exported rows state the mathematics; the entries are in the category file [number-fields](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/number-fields.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.424: Compute a Gröbner basis of restricted series in a Tate algebra
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `power-series-rings.hahn-and-restricted-series` (Σp^nx^n∈ℚ_p⟨x⟩) from the public protocol. These obligations support the calculation “Compute a Gröbner basis of restricted series in a Tate algebra”.
Inspect: Compare `api/obligations/power-series-rings.hahn-and-restricted-series.md` with `tests/scenarios/laws/power-series-rings.hahn-and-restricted-series/example.json`. Check the request, answer and admitted region against the reference implementation. Check `power-series-rings.tate-groebner-basis` (in ℤ_p{x} the saturation of (px) is (x), and 1+px is a unit). Run every listed wire scenario.
Acceptance: just test-push

### Unit U481: T39073
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T39073 id = "T39073"
    order = 225
    prerequisites = ["dzackgarza/lean-categories#279:T30206"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.424. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.424, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U148: T30148
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
Agent: standard
- [ ] T30148 id = "T30148"
    order = 226
    prerequisites = ["T39073", "T30143"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compute a Gröbner basis of restricted series in a Tate algebra. Role: contract. Items: `power-series-rings.hahn-and-restricted-series`, `power-series-rings.tate-groebner-basis`. The exported rows state the mathematics; the entries are in the category file [power-series-rings](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/power-series-rings.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.39: Determine the density and prime factor support of a congruence set
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `congruence-sets.natural-density` (d(a+mℤ)=1/m) from the public protocol. These obligations support the calculation “Determine the density and prime factor support of a congruence set”.
Inspect: Compare `api/obligations/congruence-sets.natural-density.md` with `tests/scenarios/laws/congruence-sets.natural-density/example.json`. Check the request, answer and admitted region against the reference implementation. Check `congruence-sets.prime-density` (density of {p≡1 mod 4} is 1/2). Run every listed wire scenario.
Acceptance: just test-push

### Unit U149: T30149
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T30149 id = "T30149"
    order = 227
    prerequisites = ["dzackgarza/lean-categories#279:T30207", "dzackgarza/lean-categories#279:T30208"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.39. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.39, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U150: T30150
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.5h
Agent: standard
- [ ] T30150 id = "T30150"
    order = 228
    prerequisites = ["T30149"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to determine the density and prime factor support of a congruence set. Role: contract. Items: `congruence-sets.to-subobjects`, `congruence-sets.almost-equal`, `congruence-sets.natural-density`, `congruence-sets.prime-subset`, `congruence-sets.prime-subset-operations`, `congruence-sets.prime-density`. The exported rows state the mathematics; the entries are in the category file [congruence-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/congruence-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.231: Compute certified rational bounds and compare real numbers given by exact names
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `effective-reals.comparison` (√2+√3 > 3.146 is decided) from the public protocol. These obligations support the calculation “Compute certified rational bounds and compare real numbers given by exact names”.
Inspect: Compare `api/obligations/effective-reals.comparison.md` with `tests/scenarios/laws/effective-reals.comparison/example.json`. Check the request, answer and admitted region against the reference implementation. Check `effective-reals.rational-approximation` (the simplest rational in [3.14,3.15] is 22/7, in [−3/2,3/2] and in [−1/2,5/2] it is 0), `effective-reals.algebraic-closure` ([C:R] = 2). Run every listed wire scenario.
Acceptance: just test-push

### Unit U380: T38032
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: weaker
- [ ] T38032 id = "T38032"
    order = 229
    prerequisites = ["dzackgarza/lean-categories#279:T30209", "dzackgarza/lean-categories#279:T30210", "dzackgarza/lean-categories#279:T30211"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.231. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.231, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U151: T30151
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
Agent: standard
- [ ] T30151 id = "T30151"
    order = 230
    prerequisites = ["T38032"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compute certified rational bounds and compare real numbers given by exact names (`effective-reals.comparison`). Role: contract. Items: `effective-reals.name`, `effective-reals.arithmetic`, `effective-reals.comparison`, `effective-reals.complex-parts`, `effective-reals.constants`, `effective-reals.agm`, `effective-reals.rational-approximation`, `effective-reals.roots-of-unity-and-order`. The exported rows state the mathematics; the entries are in the category file [effective-reals](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/effective-reals.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U152: T30152
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T30152 id = "T30152"
    order = 231
    prerequisites = ["T38032", "T30151"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compute certified rational bounds and compare real numbers given by exact names (`effective-reals.algebraic-closure`). Role: contract. Items: `effective-reals.algebraic-closure`. The exported rows state the mathematics; the entries are in the category file [effective-reals](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/effective-reals.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.232: Reduce a matrix over a Euclidean ring of integers by elementary operations
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `euclidean-domains.elementary-matrices` ([[0,−1],[1,0]] is a product of three elementary matrices over ℤ) from the public protocol. These obligations support the calculation “Reduce a matrix over a Euclidean ring of integers by elementary operations”.
Inspect: Compare `api/obligations/euclidean-domains.elementary-matrices.md` with `tests/scenarios/laws/euclidean-domains.elementary-matrices/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U381: T38033
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: weaker
- [ ] T38033 id = "T38033"
    order = 232
    prerequisites = ["dzackgarza/lean-categories#279:T30212"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.232. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.232, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U153: T30153
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T30153 id = "T30153"
    order = 233
    prerequisites = ["T38033"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to reduce a matrix over a Euclidean ring of integers by elementary operations. Role: contract. Items: `euclidean-domains.elementary-matrices`. The exported rows state the mathematics; the entries are in the category file [euclidean-domains](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/euclidean-domains.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.40: Evaluate finite field character sums using trace and norm
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `finite-fields.trace-norm-and-duality` (F_4/F2: Tr(ω)=1, N(ω)=1) from the public protocol. These obligations support the calculation “Evaluate finite field character sums using trace and norm”.
Inspect: Compare `api/obligations/finite-fields.trace-norm-and-duality.md` with `tests/scenarios/laws/finite-fields.trace-norm-and-duality/example.json`. Check the request, answer and admitted region against the reference implementation. Check `finite-fields.gauss-and-jacobi-sums` (quadratic χ on F_5: g=√5; on F_3: g=i√3). Run every listed wire scenario.
Acceptance: just test-push

### Unit U154: T30154
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T30154 id = "T30154"
    order = 234
    prerequisites = ["dzackgarza/lean-categories#279:T30213"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.40. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.40, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U155: T30155
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
Agent: standard
- [ ] T30155 id = "T30155"
    order = 235
    prerequisites = ["T30154"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to evaluate finite field character sums using trace and norm. Role: contract. Items: `finite-fields.trace-norm-and-duality`, `finite-fields.normal-basis`, `finite-fields.gauss-and-jacobi-sums`. The exported rows state the mathematics; the entries are in the category file [finite-fields](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/finite-fields.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.233: Recover divisor spaces and the genus of a curve from its function field
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `function-fields.divisors` (div(x)=(0)−(∞) on k(x)) from the public protocol. These obligations support the calculation “Recover divisor spaces and the genus of a curve from its function field”.
Inspect: Compare `api/obligations/function-fields.divisors.md` with `tests/scenarios/laws/function-fields.divisors/example.json`. Check the request, answer and admitted region against the reference implementation. Check `function-fields.riemann-roch` (g=0: ℓ(n∞)=n+1; elliptic: ℓ(nO)=n, n≥1), `function-fields.genus` (y²=f(x), f squarefree of degree 2g+1 or 2g+2, char≠2). Run every listed wire scenario.
Acceptance: just test-push

### Unit U382: T38034
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: weaker
- [ ] T38034 id = "T38034"
    order = 236
    prerequisites = ["dzackgarza/lean-categories#279:T30214", "dzackgarza/lean-categories#279:T30215", "dzackgarza/lean-categories#279:T30216"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.233. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.233, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U156: T30156
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
Agent: standard
- [ ] T30156 id = "T30156"
    order = 237
    prerequisites = ["T38034"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover divisor spaces and the genus of a curve from its function field (`function-fields.divisors`). Role: contract. Items: `function-fields.is-function-field`, `function-fields.constant-field`, `function-fields.places`, `function-fields.divisors`, `function-fields.riemann-roch`, `function-fields.genus`, `function-fields.zeta-function`, `function-fields.jacobian-group`. The exported rows state the mathematics; the entries are in the category file [function-fields](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/function-fields.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U157: T30157
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
Agent: standard
- [ ] T30157 id = "T30157"
    order = 238
    prerequisites = ["T38034", "T30156"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover divisor spaces and the genus of a curve from its function field (`function-fields.orders-and-ideals`). Role: contract. Items: `function-fields.orders-and-ideals`, `function-fields.curve-equivalence`. The exported rows state the mathematics; the entries are in the category file [function-fields](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/function-fields.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.425: Differentiate in a function field and find the orders at a chosen coordinate
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `function-fields-with-coordinate.defining-equation` (y²=x³+1: y^{-1}=y/(x³+1)) from the public protocol. These obligations support the calculation “Differentiate in a function field and find the orders at a chosen coordinate”.
Inspect: Compare `api/obligations/function-fields-with-coordinate.defining-equation.md` with `tests/scenarios/laws/function-fields-with-coordinate.defining-equation/example.json`. Check the request, answer and admitted region against the reference implementation. Check `function-fields-with-coordinate.finite-and-infinite-orders` (k(x): k[x] and k[1/x]_{(1/x)}), `function-fields-with-coordinate.derivation-by-coordinate` (y²=x³+1: D(y)=3x²/(2y)). Run every listed wire scenario.
Acceptance: just test-push

### Unit U482: T39074
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T39074 id = "T39074"
    order = 239
    prerequisites = ["dzackgarza/lean-categories#279:T30217", "dzackgarza/lean-categories#279:T30218"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.425. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.425, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U158: T30158
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
Agent: standard
- [ ] T30158 id = "T30158"
    order = 240
    prerequisites = ["T39074"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to differentiate in a function field and find the orders at a chosen coordinate. Role: contract. Items: `function-fields-with-coordinate.defining-equation`, `function-fields-with-coordinate.finite-and-infinite-orders`, `function-fields-with-coordinate.rational-function-field`, `function-fields-with-coordinate.derivation-by-coordinate`. The exported rows state the mathematics; the entries are in the category file [function-fields-with-coordinate](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/function-fields-with-coordinate.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.41: Compute roots and orders modulo an integer and reconstruct solutions from their residues
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `integer-ring.unit-group-mod-n` ((ℤ/8)^×≅(ℤ/2)², ord_7(2)=3) from the public protocol. These obligations support the calculation “Compute roots and orders modulo an integer and reconstruct solutions from their residues”.
Inspect: Compare `api/obligations/integer-ring.unit-group-mod-n.md` with `tests/scenarios/laws/integer-ring.unit-group-mod-n/example.json`. Check the request, answer and admitted region against the reference implementation. Check `integer-ring.roots-mod-n` (x²=1 has the 4 solutions 1,3,5,7 mod 8, and x²=2 has the solutions 3,4 mod 7). Run every listed wire scenario.
Acceptance: just test-push

### Unit U159: T30159
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T30159 id = "T30159"
    order = 241
    prerequisites = ["dzackgarza/lean-categories#279:T30219", "dzackgarza/lean-categories#279:T30220"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.41. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.41, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U160: T30160
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.5h
Agent: standard
- [ ] T30160 id = "T30160"
    order = 242
    prerequisites = ["T30159"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compute roots and orders modulo an integer and reconstruct solutions from their residues. Role: contract. Items: `integer-ring.probable-prime`, `integer-ring.special-form-factors`, `integer-ring.multiplicative-functions`, `integer-ring.unit-group-mod-n`, `integer-ring.primitive-root`, `integer-ring.roots-mod-n`. The exported rows state the mathematics; the entries are in the category file [integer-ring](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/integer-ring.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.426: Compute exact Bernoulli numbers, Dedekind sums and expansion periods
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `integer-ring.bernoulli-numbers` (B_2=1/6, B_12=−691/2730) from the public protocol. These obligations support the calculation “Compute exact Bernoulli numbers, Dedekind sums and expansion periods”.
Inspect: Compare `api/obligations/integer-ring.bernoulli-numbers.md` with `tests/scenarios/laws/integer-ring.bernoulli-numbers/example.json`. Check the request, answer and admitted region against the reference implementation. Check `integer-ring.dedekind-sums` (s(1,3)=1/18, s(1,2)=0). Run every listed wire scenario.
Acceptance: just test-push

### Unit U483: T39075
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T39075 id = "T39075"
    order = 243
    prerequisites = ["dzackgarza/lean-categories#279:T39028", "dzackgarza/lean-categories#279:T30221"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.426. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.426, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U433: T39025
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
Agent: standard
- [ ] T39025 id = "T39025"
    order = 244
    prerequisites = ["T39075", "T30160"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compute exact Bernoulli numbers, Dedekind sums and expansion periods (`integer-ring.bernoulli-numbers`). Role: contract. Items: `integer-ring.bernoulli-numbers`, `integer-ring.bernoulli-mod-p`. The exported rows state the mathematics; the entries are in the category file [integer-ring](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/integer-ring.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U161: T30161
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T30161 id = "T30161"
    order = 245
    prerequisites = ["T39075", "T39025"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compute exact Bernoulli numbers, Dedekind sums and expansion periods (`integer-ring.dedekind-sums`). Role: contract. Items: `integer-ring.dedekind-sums`. The exported rows state the mathematics; the entries are in the category file [integer-ring](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/integer-ring.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.234: Change the chosen generator of a number field and transport its embeddings
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `number-fields-with-generator.defining-polynomial` (x⁴−10x²+1 defines ℚ(√2,√3)) from the public protocol. These obligations support the calculation “Change the chosen generator of a number field and transport its embeddings”.
Inspect: Compare `api/obligations/number-fields-with-generator.defining-polynomial.md` with `tests/scenarios/laws/number-fields-with-generator.defining-polynomial/example.json`. Check the request, answer and admitted region against the reference implementation. Check `number-fields-with-generator.isomorphism-and-inclusion` (x²−8 → x²−2: a↦2b), `number-fields-with-generator.canonical-generator` (x²−8 reduces to x²−2). Run every listed wire scenario.
Acceptance: just test-push

### Unit U383: T38035
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: weaker
- [ ] T38035 id = "T38035"
    order = 246
    prerequisites = ["dzackgarza/lean-categories#279:T30222", "dzackgarza/lean-categories#279:T30223"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.234. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.234, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U162: T30162
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.25h
Agent: standard
- [ ] T30162 id = "T30162"
    order = 247
    prerequisites = ["T38035"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to change the chosen generator of a number field and transport its embeddings. Role: contract. Items: `number-fields-with-generator.defining-polynomial`, `number-fields-with-generator.power-basis`, `number-fields-with-generator.isomorphism-and-inclusion`, `number-fields-with-generator.ordered-embedding-data`, `number-fields-with-generator.canonical-generator`. The exported rows state the mathematics; the entries are in the category file [number-fields-with-generator](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/number-fields-with-generator.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.42: Recover the ramification of a Puiseux expansion by Newton’s method
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `puiseux-series.coefficients-and-ramification` (v(x^{1/2}+x) = 1/2) from the public protocol. These obligations support the calculation “Recover the ramification of a Puiseux expansion by Newton’s method”.
Inspect: Compare `api/obligations/puiseux-series.coefficients-and-ramification.md` with `tests/scenarios/laws/puiseux-series.coefficients-and-ramification/example.json`. Check the request, answer and admitted region against the reference implementation. Check `puiseux-series.newton-puiseux` (y² − x²(1+x) has two unramified branches at 0). Run every listed wire scenario.
Acceptance: just test-push

### Unit U163: T30163
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T30163 id = "T30163"
    order = 248
    prerequisites = ["dzackgarza/lean-categories#279:T30224", "dzackgarza/lean-categories#279:T30225"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.42. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.42, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U164: T30164
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
Agent: standard
- [ ] T30164 id = "T30164"
    order = 249
    prerequisites = ["T30163"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover the ramification of a Puiseux expansion by Newton’s method. Role: contract. Items: `puiseux-series.ring`, `puiseux-series.coefficients-and-ramification`, `puiseux-series.inverse-and-powers`, `puiseux-series.newton-puiseux`. The exported rows state the mathematics; the entries are in the category file [puiseux-series](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/puiseux-series.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.43: Recover module functors from their actions on generators and filtered colimits
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `025.filtered-colimit` (Q=colim over n under divisibility of (1/n)Z, and colim(Z/2-0->Z/2-0->...)=0) from the public protocol. These obligations support the calculation “Recover module functors from their actions on generators and filtered colimits”.
Inspect: Compare `api/obligations/025.filtered-colimit.md` with `tests/scenarios/laws/025.filtered-colimit/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U165: T30165
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T30165 id = "T30165"
    order = 250
    prerequisites = ["dzackgarza/lean-categories#279:T30226", "dzackgarza/lean-categories#279:T30227", "dzackgarza/lean-categories#279:T30230"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.43. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.43, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U166: T30166
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
Agent: standard
- [ ] T30166 id = "T30166"
    order = 251
    prerequisites = ["T30165"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover module functors from their actions on generators and filtered colimits. Role: contract. Items: `025.filtered-colimit`, `025.compact-module`, `025.inverse-limit-derived`. The exported rows state the mathematics; the entries are in the category file [025-modules-r](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/025-modules-r.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.427: Compute long exact homology sequences and compare homology under duality
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `025.hom-tensor-comparison` (For M=R^n, theta sends sum e_i^* tensor e_i to id) from the public protocol. These obligations support the calculation “Compute long exact homology sequences and compare homology under duality”.
Inspect: Compare `api/obligations/025.hom-tensor-comparison.md` with `tests/scenarios/laws/025.hom-tensor-comparison/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U484: T39076
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T39076 id = "T39076"
    order = 252
    prerequisites = ["dzackgarza/lean-categories#279:T39029", "dzackgarza/lean-categories#279:T30228"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.427. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.427, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U434: T39026
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T39026 id = "T39026"
    order = 253
    prerequisites = ["T39076", "T30166"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compute long exact homology sequences and compare homology under duality. Role: contract. Items: `025.hom-tensor-comparison`. The exported rows state the mathematics; the entries are in the category file [025-modules-r](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/025-modules-r.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.428: Compare tensor, symmetric, exterior and divided powers under scalar extension
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `025.power-comparisons` ((xy)|->x^[1]y^[1] and x^2|->2x^[2]) from the public protocol. These obligations support the calculation “Compare tensor, symmetric, exterior and divided powers under scalar extension”.
Inspect: Compare `api/obligations/025.power-comparisons.md` with `tests/scenarios/laws/025.power-comparisons/example.json`. Check the request, answer and admitted region against the reference implementation. Check `025.schur-functor` (rank S_(2,1)(R^2)=2 and rank S_(2,1)(R^3)=8). Run every listed wire scenario.
Acceptance: just test-push

### Unit U485: T39077
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T39077 id = "T39077"
    order = 254
    prerequisites = ["dzackgarza/lean-categories#279:T39030", "dzackgarza/lean-categories#279:T30229"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.428. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.428, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U435: T39027
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.0h
Agent: standard
- [ ] T39027 id = "T39027"
    order = 255
    prerequisites = ["T39077", "T39026"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compare tensor, symmetric, exterior and divided powers under scalar extension. Role: contract. Items: `025.multilinear-map`, `025.divided-power`, `025.power-comparisons`, `025.schur-functor`. The exported rows state the mathematics; the entries are in the category file [025-modules-r](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/025-modules-r.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.429: Recover module support and associated primes by localization
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `025.localization` ((Z/6) localized at (2) is Z/2) from the public protocol. These obligations support the calculation “Recover module support and associated primes by localization”.
Inspect: Compare `api/obligations/025.localization.md` with `tests/scenarios/laws/025.localization/example.json`. Check the request, answer and admitted region against the reference implementation. Check `025.support` (Supp(Z/12)={(2),(3)}), `025.associated-primes` (Ass(Z+Z/6)={(0),(2),(3)}). Run every listed wire scenario.
Acceptance: just test-push

### Unit U486: T39078
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T39078 id = "T39078"
    order = 256
    prerequisites = ["dzackgarza/lean-categories#279:T39031", "dzackgarza/lean-categories#279:T30231"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.429. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.429, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U167: T30167
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
Agent: standard
- [ ] T30167 id = "T30167"
    order = 257
    prerequisites = ["T39078", "T39027"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover module support and associated primes by localization. Role: contract. Items: `025.localization`, `025.support`, `025.associated-primes`, `025.torsion-definitions`. The exported rows state the mathematics; the entries are in the category file [025-modules-r](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/025-modules-r.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.44: Decompose a module into primary and indecomposable summands and recover its socle
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `025.krull-schmidt` (Z/12=Z/4+Z/3 is the only decomposition type) from the public protocol. These obligations support the calculation “Decompose a module into primary and indecomposable summands and recover its socle”.
Inspect: Compare `api/obligations/025.krull-schmidt.md` with `tests/scenarios/laws/025.krull-schmidt/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U168: T30168
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T30168 id = "T30168"
    order = 258
    prerequisites = ["dzackgarza/lean-categories#279:T30232", "dzackgarza/lean-categories#279:T30233", "dzackgarza/lean-categories#279:T30234"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.44. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.44, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U169: T30169
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
Agent: standard
- [ ] T30169 id = "T30169"
    order = 259
    prerequisites = ["T30168", "T30167"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to decompose a module into primary and indecomposable summands and recover its socle. Role: contract. Items: `025.semisimple`, `025.socle`, `025.noetherian`, `025.artinian`, `025.indecomposable`, `025.krull-schmidt`, `025.essential-superfluous`, `025.projective-cover`. The exported rows state the mathematics; the entries are in the category file [025-modules-r](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/025-modules-r.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.430: Recognize injective cogenerators and recover module categories by Morita equivalence
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `025.is-injective-module` (Q and Q/Z are injective over Z) from the public protocol. These obligations support the calculation “Recognize injective cogenerators and recover module categories by Morita equivalence”.
Inspect: Compare `api/obligations/025.is-injective-module.md` with `tests/scenarios/laws/025.is-injective-module/example.json`. Check the request, answer and admitted region against the reference implementation. Check `025.double-centralizer` (For semisimple M finitely generated over E the map is onto (025.density)). Run every listed wire scenario.
Acceptance: just test-push

### Unit U487: T39079
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T39079 id = "T39079"
    order = 260
    prerequisites = ["dzackgarza/lean-categories#279:T39032", "dzackgarza/lean-categories#279:T30235", "dzackgarza/lean-categories#279:T30236"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.430. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.430, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U170: T30170
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.5h
Agent: standard
- [ ] T30170 id = "T30170"
    order = 261
    prerequisites = ["T39079", "T30169"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recognize injective cogenerators and recover module categories by Morita equivalence. Role: contract. Items: `025.pure-submodule`, `025.uniform-dimension`, `025.is-injective-module`, `025.character-module`, `025.generator`, `025.double-centralizer`. The exported rows state the mathematics; the entries are in the category file [025-modules-r](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/025-modules-r.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.45: Test flatness locally and recover a module by faithfully flat descent
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `025.injective-hull` (E(Z)=Q and E(Z/p)=Z[1/p]/Z) from the public protocol. These obligations support the calculation “Test flatness locally and recover a module by faithfully flat descent”.
Inspect: Compare `api/obligations/025.injective-hull.md` with `tests/scenarios/laws/025.injective-hull/example.json`. Check the request, answer and admitted region against the reference implementation. Check `025.is-flat` (Q is flat and not projective over Z). Run every listed wire scenario.
Acceptance: just test-push

### Unit U171: T30171
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T30171 id = "T30171"
    order = 262
    prerequisites = ["dzackgarza/lean-categories#279:T30237", "dzackgarza/lean-categories#279:T30238"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.45. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.45, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U172: T30172
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
Agent: standard
- [ ] T30172 id = "T30172"
    order = 263
    prerequisites = ["T30171", "T30170"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to test flatness locally and recover a module by faithfully flat descent. Role: contract. Items: `025.injective-hull`, `025.is-flat`. The exported rows state the mathematics; the entries are in the category file [025-modules-r](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/025-modules-r.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.431: Compute Ext and Tor from a resolution and recover depth from local cohomology
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `025.ext` (Ext^1_Z(Z/m,Z/n)=Z/gcd(m,n), Ext^1_Z(Z/m,Z)=Z/m) from the public protocol. These obligations support the calculation “Compute Ext and Tor from a resolution and recover depth from local cohomology”.
Inspect: Compare `api/obligations/025.ext.md` with `tests/scenarios/laws/025.ext/example.json`. Check the request, answer and admitted region against the reference implementation. Check `025.tor` (Tor_1^Z(Z/m,Z/n)=Z/gcd(m,n); Tor_1^Z(Q/Z,M)=tors(M)), `025.regular-sequence-and-depth` (x,y is K[x,y]-regular, depth 2). Run every listed wire scenario.
Acceptance: just test-push

### Unit U488: T39080
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T39080 id = "T39080"
    order = 264
    prerequisites = ["dzackgarza/lean-categories#279:T39033", "dzackgarza/lean-categories#279:T30239"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.431. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.431, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U436: T39028
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.25h
Agent: standard
- [ ] T39028 id = "T39028"
    order = 265
    prerequisites = ["T39080", "T30172"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compute Ext and Tor from a resolution and recover depth from local cohomology. Role: contract. Items: `025.free-resolution`, `025.ext`, `025.tor`, `025.homological-dimensions`, `025.regular-sequence-and-depth`. The exported rows state the mathematics; the entries are in the category file [025-modules-r](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/025-modules-r.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.432: Recover a Loewy series and compare the primary and saturated submodules
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `028.primary-decomposition` (12Z=4Z∩3Z) from the public protocol. These obligations support the calculation “Recover a Loewy series and compare the primary and saturated submodules”.
Inspect: Compare `api/obligations/028.primary-decomposition.md` with `tests/scenarios/laws/028.primary-decomposition/example.json`. Check the request, answer and admitted region against the reference implementation. Check `025.radical` (rad(Z/12)=6Z/12 and rad(Z)=0). Run every listed wire scenario.
Acceptance: just test-push

### Unit U489: T39081
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T39081 id = "T39081"
    order = 266
    prerequisites = ["dzackgarza/lean-categories#279:T30240", "dzackgarza/lean-categories#279:T30241", "dzackgarza/lean-categories#279:T30242", "dzackgarza/lean-categories#279:T30243"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.432. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.432, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U437: T39029
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T39029 id = "T39029"
    order = 267
    prerequisites = ["T39081", "T39028"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover a Loewy series and compare the primary and saturated submodules (`025.radical`). Role: contract. Items: `025.radical`. The exported rows state the mathematics; the entries are in the category file [025-modules-r](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/025-modules-r.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U173: T30173
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
Agent: standard
- [ ] T30173 id = "T30173"
    order = 268
    prerequisites = ["T39081"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover a Loewy series and compare the primary and saturated submodules (`028.primary-decomposition`). Role: contract. Items: `028.maximal-submodule`, `028.minimal-submodule`, `028.all-submodules`, `028.primary-decomposition`. The exported rows state the mathematics; the entries are in the category file [028-subobjects-modules-r](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/028-subobjects-modules-r.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.46: Recover the torsion pair and embed the torsion-free quotient into fractions
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `072.torsion-free-module` (Q, Z^N, (x,y) in K[x,y]) from the public protocol. These obligations support the calculation “Recover the torsion pair and embed the torsion-free quotient into fractions”.
Inspect: Compare `api/obligations/072.torsion-free-module.md` with `tests/scenarios/laws/072.torsion-free-module/example.json`. Check the request, answer and admitted region against the reference implementation. Check `torsion-modules-r.torsion-module` (Q/Z, sum_p Z/p). Run every listed wire scenario.
Acceptance: just test-push

### Unit U174: T30174
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T30174 id = "T30174"
    order = 269
    prerequisites = ["dzackgarza/lean-categories#279:T30244", "dzackgarza/lean-categories#279:T30245", "dzackgarza/lean-categories#279:T30246", "dzackgarza/lean-categories#279:T30249", "dzackgarza/lean-categories#279:T30250"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.46. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.46, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U175: T30175
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
Agent: standard
- [ ] T30175 id = "T30175"
    order = 270
    prerequisites = ["T30174"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover the torsion pair and embed the torsion-free quotient into fractions (`072.torsion-free-module`). Role: contract. Items: `072.torsion-free-module`, `072.flat-versus-torsion-free`. The exported rows state the mathematics; the entries are in the category file [072-torsion-free-modules](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/072-torsion-free-modules.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U177: T30177
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T30177 id = "T30177"
    order = 271
    prerequisites = ["T30174"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover the torsion pair and embed the torsion-free quotient into fractions (`torsion-modules-r.torsion-module`). Role: contract. Items: `torsion-modules-r.torsion-module`. The exported rows state the mathematics; the entries are in the category file [torsion-modules-r](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/torsion-modules-r.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.433: Determine where a chain stabilizes by Noetherian induction
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `noetherian-modules-r.noetherian-induction` (Z/4: 0<2Z/4<Z/4 with factors Z/2) from the public protocol. These obligations support the calculation “Determine where a chain stabilizes by Noetherian induction”.
Inspect: Compare `api/obligations/noetherian-modules-r.noetherian-induction.md` with `tests/scenarios/laws/noetherian-modules-r.noetherian-induction/example.json`. Check the request, answer and admitted region against the reference implementation. Check `noetherian-modules-r.stationary-value` ((12Z:2^n): 12Z,6Z,3Z,3Z: n=2). Run every listed wire scenario.
Acceptance: just test-push

### Unit U490: T39082
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T39082 id = "T39082"
    order = 272
    prerequisites = ["dzackgarza/lean-categories#279:T30247", "dzackgarza/lean-categories#279:T30248"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.433. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.433, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U176: T30176
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
Agent: standard
- [ ] T30176 id = "T30176"
    order = 273
    prerequisites = ["T39082"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to determine where a chain stabilizes by Noetherian induction. Role: contract. Items: `noetherian-modules-r.noetherian-module`, `noetherian-modules-r.noetherian-induction`, `noetherian-modules-r.stationary-value`. The exported rows state the mathematics; the entries are in the category file [noetherian-modules-r](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/noetherian-modules-r.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.235: Compare linear maps and their indices as the scalar ring varies
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `027.equivalence-and-conjugacy` (1 and 2 on Q are equivalent) from the public protocol. These obligations support the calculation “Compare linear maps and their indices as the scalar ring varies”.
Inspect: Compare `api/obligations/027.equivalence-and-conjugacy.md` with `tests/scenarios/laws/027.equivalence-and-conjugacy/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U384: T38036
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: weaker
- [ ] T38036 id = "T38036"
    order = 274
    prerequisites = ["dzackgarza/lean-categories#279:T30251", "dzackgarza/lean-categories#279:T30252"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.235. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.235, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U178: T30178
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T30178 id = "T30178"
    order = 275
    prerequisites = ["T38036"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compare linear maps and their indices as the scalar ring varies. Role: contract. Items: `027.equivalence-and-conjugacy`. The exported rows state the mathematics; the entries are in the category file [027-arrows-modules-r](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/027-arrows-modules-r.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.47: Compare flags by relative position and compute the induced subquotient maps
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `029.relative-position` (Z(1,2) and Z(1,0) in Z^2 are in one orbit) from the public protocol. These obligations support the calculation “Compare flags by relative position and compute the induced subquotient maps”.
Inspect: Compare `api/obligations/029.relative-position.md` with `tests/scenarios/laws/029.relative-position/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U179: T30179
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T30179 id = "T30179"
    order = 276
    prerequisites = ["dzackgarza/lean-categories#279:T30253", "dzackgarza/lean-categories#279:T30261"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.47. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.47, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U180: T30180
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
Agent: standard
- [ ] T30180 id = "T30180"
    order = 277
    prerequisites = ["T30179"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compare flags by relative position and compute the induced subquotient maps. Role: contract. Items: `029.generalized-index`, `029.relative-position`. The exported rows state the mathematics; the entries are in the category file [029-core-subobjects-modules-r](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/029-core-subobjects-modules-r.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.434: Locate rank strata and compare module invariants under extension of scalars
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `071.cocartesian-sections` (Over Z, Z[1/2],Z[1/3],Z[1/6]: an abelian group is glued from its localizations) from the public protocol. These obligations support the calculation “Locate rank strata and compare module invariants under extension of scalars”.
Inspect: Compare `api/obligations/071.cocartesian-sections.md` with `tests/scenarios/laws/071.cocartesian-sections/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U491: T39083
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T39083 id = "T39083"
    order = 278
    prerequisites = ["dzackgarza/lean-categories#279:T30254", "dzackgarza/lean-categories#279:T30255", "dzackgarza/lean-categories#279:T30256"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.434. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.434, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U181: T30181
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T30181 id = "T30181"
    order = 279
    prerequisites = ["T39083"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to locate rank strata and compare module invariants under extension of scalars. Role: contract. Items: `071.cocartesian-sections`. The exported rows state the mathematics; the entries are in the category file [071-modules-over-rings-ext](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/071-modules-over-rings-ext.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.236: Decompose a semisimple module and compute the endomorphism ring from multiplicities
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `simple-modules-r.all-simple-modules` (For Z/12: Z/2 and Z/3) from the public protocol. These obligations support the calculation “Decompose a semisimple module and compute the endomorphism ring from multiplicities”.
Inspect: Compare `api/obligations/simple-modules-r.all-simple-modules.md` with `tests/scenarios/laws/simple-modules-r.all-simple-modules/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U385: T38037
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: weaker
- [ ] T38037 id = "T38037"
    order = 280
    prerequisites = ["dzackgarza/lean-categories#279:T30257", "dzackgarza/lean-categories#279:T30258", "dzackgarza/lean-categories#279:T30259", "dzackgarza/lean-categories#279:T30260"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.236. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.236, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U182: T30182
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T30182 id = "T30182"
    order = 281
    prerequisites = ["T38037"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to decompose a semisimple module and compute the endomorphism ring from multiplicities. Role: contract. Items: `simple-modules-r.all-simple-modules`. The exported rows state the mathematics; the entries are in the category file [simple-modules-r](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/simple-modules-r.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.48: Recover homology and the extension class of a short complex
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `short-complexes-modules-r.short-complex` (Z-4->Z->Z/2) from the public protocol. These obligations support the calculation “Recover homology and the extension class of a short complex”.
Inspect: Compare `api/obligations/short-complexes-modules-r.short-complex.md` with `tests/scenarios/laws/short-complexes-modules-r.short-complex/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U183: T30183
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T30183 id = "T30183"
    order = 282
    prerequisites = ["dzackgarza/lean-categories#279:T30262", "dzackgarza/lean-categories#279:T30263", "dzackgarza/lean-categories#279:T30264", "dzackgarza/lean-categories#279:T30265"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.48. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.48, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U184: T30184
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T30184 id = "T30184"
    order = 283
    prerequisites = ["T30183"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover homology and the extension class of a short complex. Role: contract. Items: `short-complexes-modules-r.short-complex`. The exported rows state the mathematics; the entries are in the category file [short-complexes-modules-r](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/short-complexes-modules-r.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.237: Compute the orbit of a distinguished element under module automorphisms
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `049.orbit-of-point` ((2,4) and (0,2) in Z^2 are in one orbit) from the public protocol. These obligations support the calculation “Compute the orbit of a distinguished element under module automorphisms”.
Inspect: Compare `api/obligations/049.orbit-of-point.md` with `tests/scenarios/laws/049.orbit-of-point/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U386: T38038
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: weaker
- [ ] T38038 id = "T38038"
    order = 284
    prerequisites = ["dzackgarza/lean-categories#279:T30266"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.237. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.237, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U185: T30185
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T30185 id = "T30185"
    order = 285
    prerequisites = ["T38038"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compute the orbit of a distinguished element under module automorphisms. Role: contract. Items: `049.orbit-of-point`. The exported rows state the mathematics; the entries are in the category file [049-module-points](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/049-module-points.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.238: Recover a free resolution and certify freeness over a polynomial ring
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `051.free-resolution` (ℤ/2 over ℤ has the resolution 0 → ℤ → ℤ with map 2) from the public protocol. These obligations support the calculation “Recover a free resolution and certify freeness over a polynomial ring”.
Inspect: Compare `api/obligations/051.free-resolution.md` with `tests/scenarios/laws/051.free-resolution/example.json`. Check the request, answer and admitted region against the reference implementation. Check `057.quillen-suslin` (the kernel of (x,y,1−xy) : k[x,y]³ → k[x,y] is free of rank 2). Run every listed wire scenario.
Acceptance: just test-push

### Unit U387: T38039
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: weaker
- [ ] T38039 id = "T38039"
    order = 286
    prerequisites = ["dzackgarza/lean-categories#279:T30267", "dzackgarza/lean-categories#279:T30269"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.238. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.238, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U186: T30186
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T30186 id = "T30186"
    order = 287
    prerequisites = ["T38039"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover a free resolution and certify freeness over a polynomial ring (`051.free-resolution`). Role: contract. Items: `051.free-resolution`. The exported rows state the mathematics; the entries are in the category file [051-free-cover-indexed](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/051-free-cover-indexed.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U187: T30187
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T30187 id = "T30187"
    order = 288
    prerequisites = ["T38039"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover a free resolution and certify freeness over a polynomial ring (`057.quillen-suslin`). Role: contract. Items: `057.quillen-suslin`. The exported rows state the mathematics; the entries are in the category file [057-free-modules](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/057-free-modules.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.49: Split a projective cover and compute local rank and determinant
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `projective-modules-r.locally-free` (An ideal of a Dedekind domain) from the public protocol. These obligations support the calculation “Split a projective cover and compute local rank and determinant”.
Inspect: Compare `api/obligations/projective-modules-r.locally-free.md` with `tests/scenarios/laws/projective-modules-r.locally-free/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U188: T30188
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T30188 id = "T30188"
    order = 289
    prerequisites = ["dzackgarza/lean-categories#279:T30270", "dzackgarza/lean-categories#279:T30271", "dzackgarza/lean-categories#279:T30272"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.49. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.49, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U189: T30189
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
Agent: standard
- [ ] T30189 id = "T30189"
    order = 290
    prerequisites = ["T30188"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to split a projective cover and compute local rank and determinant. Role: contract. Items: `projective-modules-r.projective-module`, `projective-modules-r.locally-free`. The exported rows state the mathematics; the entries are in the category file [projective-modules-r](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/projective-modules-r.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.435: Detect the flat locus by Tor and compute a flat cover
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `flat-modules-r.flat-cover` (ℤ_p→ℤ/p is the flat cover of ℤ/p over ℤ, with ℤ_p the p-adic integers) from the public protocol. These obligations support the calculation “Detect the flat locus by Tor and compute a flat cover”.
Inspect: Compare `api/obligations/flat-modules-r.flat-cover.md` with `tests/scenarios/laws/flat-modules-r.flat-cover/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U492: T39084
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T39084 id = "T39084"
    order = 291
    prerequisites = ["dzackgarza/lean-categories#279:T30273", "dzackgarza/lean-categories#279:T30274"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.435. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.435, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U190: T30190
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
Agent: standard
- [ ] T30190 id = "T30190"
    order = 292
    prerequisites = ["T39084"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to detect the flat locus by Tor and compute a flat cover. Role: contract. Items: `flat-modules-r.flat-module`, `flat-modules-r.faithfully-flat`, `flat-modules-r.flat-cover`. The exported rows state the mathematics; the entries are in the category file [flat-modules-r](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/flat-modules-r.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.50: Recover the semisimple and nilpotent parts of an operator and compute its commutant
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `endomorphism-modules.jordan-chevalley` (J_2(3) = 3·1_2+J_2(0)) from the public protocol. These obligations support the calculation “Recover the semisimple and nilpotent parts of an operator and compute its commutant”.
Inspect: Compare `api/obligations/endomorphism-modules.jordan-chevalley.md` with `tests/scenarios/laws/endomorphism-modules.jordan-chevalley/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U192: T30192
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T30192 id = "T30192"
    order = 293
    prerequisites = ["dzackgarza/lean-categories#279:T30278", "dzackgarza/lean-categories#279:T30279"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.50. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.50, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U193: T30193
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
Agent: standard
- [ ] T30193 id = "T30193"
    order = 294
    prerequisites = ["T30192"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover the semisimple and nilpotent parts of an operator and compute its commutant. Role: contract. Items: `endomorphism-modules.jordan-chevalley`, `endomorphism-modules.triangularizable`. The exported rows state the mathematics; the entries are in the category file [endomorphism-modules](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/endomorphism-modules.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.239: Recover the structure of a finitely generated abelian group, count its subgroups and compute automorphisms
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `058.dedekind-structure` (over ℤ[√−5], (2,1+√−5)⊕(2,1+√−5) ≅ R²) from the public protocol. These obligations support the calculation “Recover the structure of a finitely generated abelian group, count its subgroups and compute automorphisms”.
Inspect: Compare `api/obligations/058.dedekind-structure.md` with `tests/scenarios/laws/058.dedekind-structure/example.json`. Check the request, answer and admitted region against the reference implementation. Check `fg-abelian-groups.subgroup-counts` ((ℤ/2)² has 5 subgroups). Run every listed wire scenario.
Acceptance: just test-push

### Unit U388: T38040
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: weaker
- [ ] T38040 id = "T38040"
    order = 295
    prerequisites = ["dzackgarza/lean-categories#279:T30275", "dzackgarza/lean-categories#279:T30276", "dzackgarza/lean-categories#279:T30277", "dzackgarza/lean-categories#279:T30280"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.239. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.239, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U191: T30191
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
Agent: standard
- [ ] T30191 id = "T30191"
    order = 296
    prerequisites = ["T38040"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover the structure of a finitely generated abelian group, count its subgroups and compute automorphisms (`058.dedekind-structure`). Role: contract. Items: `058.surjective-endomorphism`, `058.dedekind-structure`. The exported rows state the mathematics; the entries are in the category file [058-finitely-generated-modules](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/058-finitely-generated-modules.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U194: T30194
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
Agent: standard
- [ ] T30194 id = "T30194"
    order = 297
    prerequisites = ["T38040"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover the structure of a finitely generated abelian group, count its subgroups and compute automorphisms (`fg-abelian-groups.subgroup-counts`). Role: contract. Items: `fg-abelian-groups.subgroup-counts`, `fg-abelian-groups.elementary-decisions`. The exported rows state the mathematics; the entries are in the category file [fg-abelian-groups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/fg-abelian-groups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.437: Compute exact matrix factorizations and reconstruct solutions over the coefficient ring
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `matrices-r.lu-decomposition` ([[2,1],[4,5]] = [[1,0],[2,1]]·[[2,1],[0,3]]) from the public protocol. These obligations support the calculation “Compute exact matrix factorizations and reconstruct solutions over the coefficient ring”.
Inspect: Compare `api/obligations/matrices-r.lu-decomposition.md` with `tests/scenarios/laws/matrices-r.lu-decomposition/example.json`. Check the request, answer and admitted region against the reference implementation. Check `matrices-r.popov-form` ([[1,0],[x,1]] has Popov form 1_2). Run every listed wire scenario.
Acceptance: just test-push

### Unit U199: T30199
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T30199 id = "T30199"
    order = 298
    prerequisites = ["dzackgarza/lean-categories#279:T39036", "dzackgarza/lean-categories#279:T30294", "dzackgarza/lean-categories#279:T30297"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.437. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.437, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U200: T30200
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.25h
Agent: standard
- [ ] T30200 id = "T30200"
    order = 299
    prerequisites = ["T30199"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compute exact matrix factorizations and reconstruct solutions over the coefficient ring. Role: contract. Items: `matrices-r.lu-decomposition`, `matrices-r.howell-form`, `matrices-r.popov-form`, `matrices-r.pseudo-hermite-form`, `matrices-r.null-ideal`. The exported rows state the mathematics; the entries are in the category file [matrices-r](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/matrices-r.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.438: Detect simultaneous diagonalization and permutation equivalence of structured matrices
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `matrices-r.hessenberg-form` (every 2×2 matrix is Hessenberg with P = 1) from the public protocol. These obligations support the calculation “Detect simultaneous diagonalization and permutation equivalence of structured matrices”.
Inspect: Compare `api/obligations/matrices-r.hessenberg-form.md` with `tests/scenarios/laws/matrices-r.hessenberg-form/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U493: T39085
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T39085 id = "T39085"
    order = 300
    prerequisites = ["dzackgarza/lean-categories#279:T30295", "dzackgarza/lean-categories#279:T39037", "dzackgarza/lean-categories#279:T39039"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.438. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.438, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U439: T39031
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
Agent: standard
- [ ] T39031 id = "T39031"
    order = 301
    prerequisites = ["T39085", "T30200"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to detect simultaneous diagonalization and permutation equivalence of structured matrices. Role: contract. Items: `matrices-r.hessenberg-form`, `matrices-r.zigzag-form`. The exported rows state the mathematics; the entries are in the category file [matrices-r](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/matrices-r.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.440: Represent a pseudolinear operator by a matrix
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `matrices-r.pseudolinear-matrix` (R = ℚ(t), δ = d/dt, θ = id, f = δ on R: A = 0, and with basis b' = t·b: A' = 1/t) from the public protocol. These obligations support the calculation “Represent a pseudolinear operator by a matrix”.
Inspect: Compare `api/obligations/matrices-r.pseudolinear-matrix.md` with `tests/scenarios/laws/matrices-r.pseudolinear-matrix/example.json`. Check the request, answer and admitted region against the reference implementation. Check `endomorphism-modules.pseudolinear` (d/dt on ℚ(t) with θ = id: X·(r·1) = r'). Run every listed wire scenario.
Acceptance: just test-push

### Unit U494: T39086
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T39086 id = "T39086"
    order = 302
    prerequisites = ["dzackgarza/lean-categories#279:T39034", "dzackgarza/lean-categories#279:T39040"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.440. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.440, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U438: T39030
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T39030 id = "T39030"
    order = 303
    prerequisites = ["T39086", "T30193"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to represent a pseudolinear operator by a matrix (`endomorphism-modules.pseudolinear`). Role: contract. Items: `endomorphism-modules.pseudolinear`. The exported rows state the mathematics; the entries are in the category file [endomorphism-modules](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/endomorphism-modules.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U440: T39032
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T39032 id = "T39032"
    order = 304
    prerequisites = ["T39086", "T39031"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to represent a pseudolinear operator by a matrix (`matrices-r.pseudolinear-matrix`). Role: contract. Items: `matrices-r.pseudolinear-matrix`. The exported rows state the mathematics; the entries are in the category file [matrices-r](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/matrices-r.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.53: Compute symmetric and alternating tensors, their contractions and the determinant line
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `059.rank-one` (Aut(ℤ) = {±1}) from the public protocol. These obligations support the calculation “Compute symmetric and alternating tensors, their contractions and the determinant line”.
Inspect: Compare `api/obligations/059.rank-one.md` with `tests/scenarios/laws/059.rank-one/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U201: T30201
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T30201 id = "T30201"
    order = 305
    prerequisites = ["dzackgarza/lean-categories#279:T30298", "dzackgarza/lean-categories#279:T30299", "dzackgarza/lean-categories#279:T30300", "dzackgarza/lean-categories#279:T30301"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.53. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.53, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U202: T30202
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T30202 id = "T30202"
    order = 306
    prerequisites = ["T30201"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compute symmetric and alternating tensors, their contractions and the determinant line. Role: contract. Items: `059.rank-one`. The exported rows state the mathematics; the entries are in the category file [059-finite-rank-modules](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/059-finite-rank-modules.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.242: Recover composition factors, direct summands and almost split sequences of finite length modules
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `finite-length-modules-r.finite-length-module` (Z/n for n>0) from the public protocol. These obligations support the calculation “Recover composition factors, direct summands and almost split sequences of finite length modules”.
Inspect: Compare `api/obligations/finite-length-modules-r.finite-length-module.md` with `tests/scenarios/laws/finite-length-modules-r.finite-length-module/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U390: T38042
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: weaker
- [ ] T38042 id = "T38042"
    order = 307
    prerequisites = ["dzackgarza/lean-categories#279:T30282", "dzackgarza/lean-categories#279:T30283", "dzackgarza/lean-categories#279:T30284"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.242. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.242, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U195: T30195
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
Agent: standard
- [ ] T30195 id = "T30195"
    order = 308
    prerequisites = ["T38042"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover composition factors, direct summands and almost split sequences of finite length modules. Role: contract. Items: `finite-length-modules-r.finite-length-module`, `finite-length-modules-r.duality`, `finite-length-modules-r.approximations`, `finite-length-modules-r.tilting-module`. The exported rows state the mathematics; the entries are in the category file [finite-length-modules-r](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/finite-length-modules-r.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.51: Compare Artinian modules with their injective duals and recover attached primes
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `artinian-modules-r.attached-primes` (over ℤ, Att(ℤ/4)={(2)} and Att(ℤ[1/p]/ℤ)={(0)}) from the public protocol. These obligations support the calculation “Compare Artinian modules with their injective duals and recover attached primes”.
Inspect: Compare `api/obligations/artinian-modules-r.attached-primes.md` with `tests/scenarios/laws/artinian-modules-r.attached-primes/example.json`. Check the request, answer and admitted region against the reference implementation. Check `injective-modules-r.injective-module` (Q over Z). Run every listed wire scenario.
Acceptance: just test-push

### Unit U196: T30196
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T30196 id = "T30196"
    order = 309
    prerequisites = ["dzackgarza/lean-categories#279:T30285", "dzackgarza/lean-categories#279:T30286", "dzackgarza/lean-categories#279:T30287", "dzackgarza/lean-categories#279:T30288", "dzackgarza/lean-categories#279:T30289", "dzackgarza/lean-categories#279:T30290", "dzackgarza/lean-categories#279:T30291"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.51. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.51, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U197: T30197
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
Agent: standard
- [ ] T30197 id = "T30197"
    order = 310
    prerequisites = ["T30196"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compare Artinian modules with their injective duals and recover attached primes (`injective-modules-r.injective-module`). Role: contract. Items: `injective-modules-r.injective-module`, `injective-modules-r.divisible`, `injective-modules-r.self-injective-rings`. The exported rows state the mathematics; the entries are in the category file [injective-modules-r](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/injective-modules-r.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U198: T30198
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
Agent: standard
- [ ] T30198 id = "T30198"
    order = 311
    prerequisites = ["T30196"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compare Artinian modules with their injective duals and recover attached primes (`artinian-modules-r.attached-primes`). Role: contract. Items: `artinian-modules-r.artinian-module`, `artinian-modules-r.attached-primes`. The exported rows state the mathematics; the entries are in the category file [artinian-modules-r](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/artinian-modules-r.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.54: Recover an associative algebra from generators and compute its regular representation
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `075.free-algebra` (x↦E₁₂, y↦E₂₁ sends xy−yx to E₁₁−E₂₂) from the public protocol. These obligations support the calculation “Recover an associative algebra from generators and compute its regular representation”.
Inspect: Compare `api/obligations/075.free-algebra.md` with `tests/scenarios/laws/075.free-algebra/example.json`. Check the request, answer and admitted region against the reference implementation. Check `075.left-regular-representation` (in ℂ over ℝ with basis (1,i), L(i)=[[0,−1],[1,0]]), `075.quotient` (ℝ⟨x,y⟩/(xy−yx−1) has no nonzero finite dimensional modules (trace)). Run every listed wire scenario.
Acceptance: just test-push

### Unit U203: T30203
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T30203 id = "T30203"
    order = 312
    prerequisites = ["dzackgarza/lean-categories#279:T30306", "dzackgarza/lean-categories#279:T30307", "dzackgarza/lean-categories#279:T30308", "dzackgarza/lean-categories#279:T30309", "dzackgarza/lean-categories#279:T30310"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.54. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.54, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U204: T30204
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
Agent: standard
- [ ] T30204 id = "T30204"
    order = 313
    prerequisites = ["T30203"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover an associative algebra from generators and compute its regular representation (`075.free-algebra`). Role: contract. Items: `075.from-central-map`, `075.hom`, `075.free-algebra`, `075.tensor-algebra`, `075.left-regular-representation`, `075.opposite`, `075.involution`, `075.commutator-quotient`. The exported rows state the mathematics; the entries are in the category file [075-associative-unital-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/075-associative-unital-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U205: T30205
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
Agent: standard
- [ ] T30205 id = "T30205"
    order = 314
    prerequisites = ["T30203", "T30204"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover an associative algebra from generators and compute its regular representation (`075.quotient`). Role: contract. Items: `075.two-sided-ideal`, `075.quotient`. The exported rows state the mathematics; the entries are in the category file [075-associative-unital-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/075-associative-unital-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.443: Compare exterior and Clifford multiplication for a chosen quadratic form
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `075.exterior-algebra` (Λ²(ℤ³) has rank 3 and Λ²_ℤ(ℚ/ℤ)=0) from the public protocol. These obligations support the calculation “Compare exterior and Clifford multiplication for a chosen quadratic form”.
Inspect: Compare `api/obligations/075.exterior-algebra.md` with `tests/scenarios/laws/075.exterior-algebra/example.json`. Check the request, answer and admitted region against the reference implementation. Check `075.clifford-algebra` (Cl(ℝ,−x²)≅ℂ, Cl(ℝ,x²)≅ℝ×ℝ), `075.clifford-spin-group` (for v with Q(v)≠0 the map v acts by is the reflection in v^⊥). Run every listed wire scenario.
Acceptance: just test-push

### Unit U495: T39087
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T39087 id = "T39087"
    order = 315
    prerequisites = ["dzackgarza/lean-categories#279:T39041", "dzackgarza/lean-categories#279:T30311"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.443. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.443, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U441: T39033
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
Agent: standard
- [ ] T39033 id = "T39033"
    order = 316
    prerequisites = ["T39087", "T30205"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compare exterior and Clifford multiplication for a chosen quadratic form (`075.exterior-algebra`). Role: contract. Items: `075.exterior-algebra`, `075.interior-product`. The exported rows state the mathematics; the entries are in the category file [075-associative-unital-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/075-associative-unital-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U207: T30207
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
Agent: standard
- [ ] T30207 id = "T30207"
    order = 317
    prerequisites = ["T39087", "T39033"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compare exterior and Clifford multiplication for a chosen quadratic form (`075.clifford-algebra`). Role: contract. Items: `075.clifford-algebra`, `075.clifford-even-subalgebra`, `075.clifford-spin-group`. The exported rows state the mathematics; the entries are in the category file [075-associative-unital-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/075-associative-unital-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.55: Present associative algebras and compute tensor products after scalar extension
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `075.presentation` (⟨x,y | xy=1⟩: yx≠1) from the public protocol. These obligations support the calculation “Present associative algebras and compute tensor products after scalar extension”.
Inspect: Compare `api/obligations/075.presentation.md` with `tests/scenarios/laws/075.presentation/example.json`. Check the request, answer and admitted region against the reference implementation. Check `075.tensor-product` (M_m(R)⊗M_n(R)≅M_{mn}(R)), `075.extension-of-scalars` (ℂ⊗_ℝ ℍ≅M₂(ℂ)). Run every listed wire scenario.
Acceptance: just test-push

### Unit U206: T30206
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T30206 id = "T30206"
    order = 318
    prerequisites = ["dzackgarza/lean-categories#279:T39042", "dzackgarza/lean-categories#279:T30312", "dzackgarza/lean-categories#279:T30313", "dzackgarza/lean-categories#279:T30314", "dzackgarza/lean-categories#279:T30315"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.55. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.55, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U442: T39034
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.25h
Agent: standard
- [ ] T39034 id = "T39034"
    order = 319
    prerequisites = ["T30206", "T30207"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to present associative algebras and compute tensor products after scalar extension (`075.presentation`). Role: contract. Items: `075.commutativization`, `075.commutator-lie-algebra`, `075.presentation`, `075.subalgebra`, `075.center`. The exported rows state the mathematics; the entries are in the category file [075-associative-unital-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/075-associative-unital-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U208: T30208
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.75h
Agent: standard
- [ ] T30208 id = "T30208"
    order = 320
    prerequisites = ["T30206", "T39034"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to present associative algebras and compute tensor products after scalar extension (`075.tensor-product`). Role: contract. Items: `075.product`, `075.coproduct`, `075.tensor-product`, `075.matrix-algebra`, `075.coequalizer`, `075.extension-of-scalars`, `075.corner-algebra`. The exported rows state the mathematics; the entries are in the category file [075-associative-unital-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/075-associative-unital-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.56: Compare the two scalar actions on a bimodule and compute the tensor–Hom adjunction
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `077.enveloping-ring` (A as A^e-module for A=k[x] is k[x,y]/(x−y)) from the public protocol. These obligations support the calculation “Compare the two scalar actions on a bimodule and compute the tensor–Hom adjunction”.
Inspect: Compare `api/obligations/077.enveloping-ring.md` with `tests/scenarios/laws/077.enveloping-ring/example.json`. Check the request, answer and admitted region against the reference implementation. Check `077.tensor` (k^{m×1}⊗_kk^{1×n}≅k^{m×n}), `077.tensor-hom-adjunction` (for R=S commutative and M=R^{(I)}: M⊗_RN=N^{(I)}, Hom_R(M,P)=P^I, and both sides are Hom_R(N,P)^I). Run every listed wire scenario.
Acceptance: just test-push

### Unit U209: T30209
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T30209 id = "T30209"
    order = 321
    prerequisites = ["dzackgarza/lean-categories#279:T30316", "dzackgarza/lean-categories#279:T30317", "dzackgarza/lean-categories#279:T30318", "dzackgarza/lean-categories#279:T30319"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.56. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.56, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U210: T30210
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.25h
Agent: standard
- [ ] T30210 id = "T30210"
    order = 322
    prerequisites = ["T30209"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compare the two scalar actions on a bimodule and compute the tensor–Hom adjunction. Role: contract. Items: `077.object`, `077.hom`, `077.enveloping-ring`, `077.tensor`, `077.tensor-hom-adjunction`. The exported rows state the mathematics; the entries are in the category file [077-bimodules](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/077-bimodules.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.444: Recognize a Morita equivalence from an invertible bimodule
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `077.invertible-and-picard` (_1ℂ_σ has order 2 in the Picard group of bimodules of ℂ over ℝ) from the public protocol. These obligations support the calculation “Recognize a Morita equivalence from an invertible bimodule”.
Inspect: Compare `api/obligations/077.invertible-and-picard.md` with `tests/scenarios/laws/077.invertible-and-picard/example.json`. Check the request, answer and admitted region against the reference implementation. Check `077.morita-equivalence` (M_n(R) with P=R^n is Morita equivalent to R). Run every listed wire scenario.
Acceptance: just test-push

### Unit U496: T39088
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T39088 id = "T39088"
    order = 323
    prerequisites = ["dzackgarza/lean-categories#279:T39043", "dzackgarza/lean-categories#279:T30320"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.444. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.444, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U443: T39035
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
Agent: standard
- [ ] T39035 id = "T39035"
    order = 324
    prerequisites = ["T39088", "T30210"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recognize a Morita equivalence from an invertible bimodule (`077.invertible-and-picard`). Role: contract. Items: `077.central-bimodules`, `077.invertible-and-picard`, `077.morita-equivalence`. The exported rows state the mathematics; the entries are in the category file [077-bimodules](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/077-bimodules.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U211: T30211
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T30211 id = "T30211"
    order = 325
    prerequisites = ["T39088", "T39035"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recognize a Morita equivalence from an invertible bimodule (`077.tensor-ring`). Role: contract. Items: `077.tensor-ring`. The exported rows state the mathematics; the entries are in the category file [077-bimodules](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/077-bimodules.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.57: Determine when a bilinear product descends to an associative quotient
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `magmatic-algebras.quotient` (sl₂ under the bracket over ℚ has only the ideals 0 and itself) from the public protocol. These obligations support the calculation “Determine when a bilinear product descends to an associative quotient”.
Inspect: Compare `api/obligations/magmatic-algebras.quotient.md` with `tests/scenarios/laws/magmatic-algebras.quotient/example.json`. Check the request, answer and admitted region against the reference implementation. Check `magmatic-algebras.associator-commutator` (cross product: (e₁,e₂,e₂)=−e₁), `magmatic-algebras.nucleus-center` (the nucleus and the center of the octonions over ℝ are ℝ). Run every listed wire scenario.
Acceptance: just test-push

### Unit U212: T30212
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T30212 id = "T30212"
    order = 326
    prerequisites = ["dzackgarza/lean-categories#279:T30321", "dzackgarza/lean-categories#279:T30322", "dzackgarza/lean-categories#279:T30323", "dzackgarza/lean-categories#279:T30324", "dzackgarza/lean-categories#279:T30325"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.57. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.57, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U213: T30213
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
Agent: standard
- [ ] T30213 id = "T30213"
    order = 327
    prerequisites = ["T30212"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to determine when a bilinear product descends to an associative quotient (`magmatic-algebras.quotient`). Role: contract. Items: `magmatic-algebras.from-bilinear-map`, `magmatic-algebras.hom`, `magmatic-algebras.free-on-set`, `magmatic-algebras.free-on-module`, `magmatic-algebras.generated-subalgebra`, `magmatic-algebras.quotient`, `magmatic-algebras.associative-inclusion`, `magmatic-algebras.product`. The exported rows state the mathematics; the entries are in the category file [magmatic-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/magmatic-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U214: T30214
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.25h
Agent: standard
- [ ] T30214 id = "T30214"
    order = 328
    prerequisites = ["T30212", "T30213"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to determine when a bilinear product descends to an associative quotient (`magmatic-algebras.associator-commutator`). Role: contract. Items: `magmatic-algebras.tensor-with-commutative`, `magmatic-algebras.opposite`, `magmatic-algebras.associator-commutator`, `magmatic-algebras.nucleus-center`, `magmatic-algebras.unital-algebras`. The exported rows state the mathematics; the entries are in the category file [magmatic-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/magmatic-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.58: Determine the multiplication algebra and derivations of a Cayley–Dickson algebra
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `magmatic-algebras.multiplication-algebra` (for M_n(k), M(A)=End_k(A) of dimension n⁴) from the public protocol. These obligations support the calculation “Determine the multiplication algebra and derivations of a Cayley–Dickson algebra”.
Inspect: Compare `api/obligations/magmatic-algebras.multiplication-algebra.md` with `tests/scenarios/laws/magmatic-algebras.multiplication-algebra/example.json`. Check the request, answer and admitted region against the reference implementation. Check `magmatic-algebras.derivations` (Der of the octonions over ℝ has dimension 14 and Der_ℚ(M₂(ℚ)) dimension 3), `magmatic-algebras.cayley-dickson` (CD(ℝ,−1)=ℂ, CD(ℂ,−1)=ℍ). Run every listed wire scenario.
Acceptance: just test-push

### Unit U215: T30215
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T30215 id = "T30215"
    order = 329
    prerequisites = ["dzackgarza/lean-categories#279:T30326", "dzackgarza/lean-categories#279:T30327", "dzackgarza/lean-categories#279:T30328"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.58. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.58, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U216: T30216
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
Agent: standard
- [ ] T30216 id = "T30216"
    order = 330
    prerequisites = ["T30215", "T30214"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to determine the multiplication algebra and derivations of a Cayley–Dickson algebra (`magmatic-algebras.multiplication-algebra`). Role: contract. Items: `magmatic-algebras.unitization`, `magmatic-algebras.multiplication-algebra`, `magmatic-algebras.derivations`, `magmatic-algebras.is-alternative`, `magmatic-algebras.composition-algebra`, `magmatic-algebras.cayley-dickson`, `magmatic-algebras.jordan-algebra`, `magmatic-algebras.zinbiel-algebra`. The exported rows state the mathematics; the entries are in the category file [magmatic-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/magmatic-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U217: T30217
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T30217 id = "T30217"
    order = 331
    prerequisites = ["T30215", "T30216"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to determine the multiplication algebra and derivations of a Cayley–Dickson algebra (`magmatic-algebras.simple-solvable-radical`). Role: contract. Items: `magmatic-algebras.simple-solvable-radical`. The exported rows state the mathematics; the entries are in the category file [magmatic-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/magmatic-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.59: Recover quaternion, octonion and Jordan products from structure constants
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `algebras-with-basis.change-of-basis` (ℚ[C₂]: from (1,g) to ((1+g)/2,(1−g)/2) the table becomes diagonal) from the public protocol. These obligations support the calculation “Recover quaternion, octonion and Jordan products from structure constants”.
Inspect: Compare `api/obligations/algebras-with-basis.change-of-basis.md` with `tests/scenarios/laws/algebras-with-basis.change-of-basis/example.json`. Check the request, answer and admitted region against the reference implementation. Check `quaternion-algebras.from-parameters` ((−1,−1) over ℝ is ℍ), `magmatic-algebras.octonions` (O(−1,−1,−1) over ℝ is a division algebra with norm the sum of 8 squares). Run every listed wire scenario.
Acceptance: just test-push

### Unit U218: T30218
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T30218 id = "T30218"
    order = 332
    prerequisites = ["dzackgarza/lean-categories#279:T30329", "dzackgarza/lean-categories#279:T30330", "dzackgarza/lean-categories#279:T30331", "dzackgarza/lean-categories#279:T30332", "dzackgarza/lean-categories#279:T30333", "dzackgarza/lean-categories#279:T30334"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.59. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.59, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U219: T30219
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.75h
Agent: standard
- [ ] T30219 id = "T30219"
    order = 333
    prerequisites = ["T30218"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover quaternion, octonion and Jordan products from structure constants (`algebras-with-basis.change-of-basis`). Role: contract. Items: `algebras-with-basis.from-structure-constants`, `algebras-with-basis.forget-to-based-modules`, `algebras-with-basis.unit-coordinates`, `algebras-with-basis.change-of-basis`, `algebras-with-basis.product-basis`, `algebras-with-basis.tensor-basis`, `algebras-with-basis.quotient-basis`. The exported rows state the mathematics; the entries are in the category file [algebras-with-basis](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/algebras-with-basis.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U221: T30221
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T30221 id = "T30221"
    order = 334
    prerequisites = ["T30218"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover quaternion, octonion and Jordan products from structure constants (`quaternion-algebras.from-parameters`). Role: contract. Items: `quaternion-algebras.from-parameters`. The exported rows state the mathematics; the entries are in the category file [quaternion-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/quaternion-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U222: T30222
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
Agent: standard
- [ ] T30222 id = "T30222"
    order = 335
    prerequisites = ["T30218", "T30217"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover quaternion, octonion and Jordan products from structure constants (`magmatic-algebras.octonions`). Role: contract. Items: `magmatic-algebras.octonions`, `magmatic-algebras.jordan-of-form`. The exported rows state the mathematics; the entries are in the category file [magmatic-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/magmatic-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.445: Compute Möbius inversion in the incidence algebra of a poset
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `algebras-with-basis.incidence-algebra` (for the chain 0<1, I(P,R) is the algebra of upper triangular 2×2 matrices) from the public protocol. These obligations support the calculation “Compute Möbius inversion in the incidence algebra of a poset”.
Inspect: Compare `api/obligations/algebras-with-basis.incidence-algebra.md` with `tests/scenarios/laws/algebras-with-basis.incidence-algebra/example.json`. Check the request, answer and admitted region against the reference implementation. Check `algebras-with-basis.zeta-moebius` (for divisors, μ(1,12)=0 and μ(1,6)=1). Run every listed wire scenario.
Acceptance: just test-push

### Unit U497: T39089
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T39089 id = "T39089"
    order = 336
    prerequisites = ["dzackgarza/lean-categories#279:T39044"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.445. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.445, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U444: T39036
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T39036 id = "T39036"
    order = 337
    prerequisites = ["T39089", "T30219"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compute Möbius inversion in the incidence algebra of a poset (`algebras-with-basis.incidence-algebra`). Role: contract. Items: `algebras-with-basis.incidence-algebra`. The exported rows state the mathematics; the entries are in the category file [algebras-with-basis](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/algebras-with-basis.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U220: T30220
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
Agent: standard
- [ ] T30220 id = "T30220"
    order = 338
    prerequisites = ["T39089", "T39036"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compute Möbius inversion in the incidence algebra of a poset (`algebras-with-basis.zeta-moebius`). Role: contract. Items: `algebras-with-basis.zeta-moebius`, `algebras-with-basis.reduced-incidence-algebra`. The exported rows state the mathematics; the entries are in the category file [algebras-with-basis](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/algebras-with-basis.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.60: Recover scalar multiplication from a commutative algebra’s structure map
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `035.from-structure-map` (For φ:ℤ→ℤ/6, 7·[1]=[1] in the algebra (ℤ/6,φ)) from the public protocol. These obligations support the calculation “Recover scalar multiplication from a commutative algebra’s structure map”.
Inspect: Compare `api/obligations/035.from-structure-map.md` with `tests/scenarios/laws/035.from-structure-map/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U223: T30223
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T30223 id = "T30223"
    order = 339
    prerequisites = ["dzackgarza/lean-categories#279:T30335", "dzackgarza/lean-categories#279:T30336", "dzackgarza/lean-categories#279:T30337"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.60. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.60, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U224: T30224
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.25h
Agent: standard
- [ ] T30224 id = "T30224"
    order = 340
    prerequisites = ["T30223"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover scalar multiplication from a commutative algebra’s structure map. Role: contract. Items: `035.from-structure-map`, `035.hom`, `035.forget-to-commutative-rings`, `035.forget-to-modules`, `035.forget-to-associative-algebras`. The exported rows state the mathematics; the entries are in the category file [035-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/035-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.446: Construct free commutative algebras and compare symmetric and divided powers
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `035.free-underlying-module` (ℤ[x] is free on ℕ and is not finitely generated as a module) from the public protocol. These obligations support the calculation “Construct free commutative algebras and compare symmetric and divided powers”.
Inspect: Compare `api/obligations/035.free-underlying-module.md` with `tests/scenarios/laws/035.free-underlying-module/example.json`. Check the request, answer and admitted region against the reference implementation. Check `035.symmetric-algebra` (Sym_ℤ(ℤ/2)≅ℤ[x]/(2x)), `035.divided-power-algebra` (Γ²_ℤ(ℤ/2)≅ℤ/4 and Γ²_ℤ(ℤ/4)≅ℤ/8). Run every listed wire scenario.
Acceptance: just test-push

### Unit U498: T39090
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T39090 id = "T39090"
    order = 341
    prerequisites = ["dzackgarza/lean-categories#279:T30338", "dzackgarza/lean-categories#279:T30339", "dzackgarza/lean-categories#279:T30340"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.446. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.446, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U445: T39037
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
Agent: standard
- [ ] T39037 id = "T39037"
    order = 342
    prerequisites = ["T39090", "T30224"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to construct free commutative algebras and compare symmetric and divided powers (`035.free-underlying-module`). Role: contract. Items: `035.free-commutative-algebra`, `035.free-underlying-module`, `035.product`. The exported rows state the mathematics; the entries are in the category file [035-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/035-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U225: T30225
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
Agent: standard
- [ ] T30225 id = "T30225"
    order = 343
    prerequisites = ["T39090", "T39037"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to construct free commutative algebras and compare symmetric and divided powers (`035.symmetric-algebra`). Role: contract. Items: `035.coproduct`, `035.quotient-by-ideal`, `035.symmetric-algebra`, `035.divided-power-algebra`. The exported rows state the mathematics; the entries are in the category file [035-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/035-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.61: Describe a pushout of presented algebras by its points after base change
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `035.presentation` (ℚ presented over ℤ by generators y_n (n≥1) and relations n·y_n−1) from the public protocol. These obligations support the calculation “Describe a pushout of presented algebras by its points after base change”.
Inspect: Compare `api/obligations/035.presentation.md` with `tests/scenarios/laws/035.presentation/example.json`. Check the request, answer and admitted region against the reference implementation. Check `035.points-functor` (h_{ℤ[x]/(x²−1)}(ℤ/8) has 4 elements 1,3,5,7). Run every listed wire scenario.
Acceptance: just test-push

### Unit U226: T30226
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T30226 id = "T30226"
    order = 344
    prerequisites = ["dzackgarza/lean-categories#279:T30341", "dzackgarza/lean-categories#279:T30342", "dzackgarza/lean-categories#279:T30343", "dzackgarza/lean-categories#279:T30344"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.61. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.61, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U227: T30227
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
Agent: standard
- [ ] T30227 id = "T30227"
    order = 345
    prerequisites = ["T30226", "T30225"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to describe a pushout of presented algebras by its points after base change (`035.presentation`). Role: contract. Items: `035.pushout`, `035.coequalizer`, `035.image-factorization`, `035.presentation`, `035.points-functor`, `035.finite-presentation`, `035.filtered-colimit`, `035.scalar-algebras`. The exported rows state the mathematics; the entries are in the category file [035-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/035-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U228: T30228
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
Agent: standard
- [ ] T30228 id = "T30228"
    order = 346
    prerequisites = ["T30226", "T30227"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to describe a pushout of presented algebras by its points after base change (`035.polynomial-law`). Role: contract. Items: `035.polynomial-law`, `035.localization`. The exported rows state the mathematics; the entries are in the category file [035-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/035-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.447: Test smoothness and étaleness with differentials and the discriminant of the trace form
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `035.trace-form-discriminant` (disc(ℤ[x]/(x²+bx+c))=b²−4c) from the public protocol. These obligations support the calculation “Test smoothness and étaleness with differentials and the discriminant of the trace form”.
Inspect: Compare `api/obligations/035.trace-form-discriminant.md` with `tests/scenarios/laws/035.trace-form-discriminant/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U499: T39091
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T39091 id = "T39091"
    order = 347
    prerequisites = ["dzackgarza/lean-categories#279:T39045", "dzackgarza/lean-categories#279:T30345"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.447. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.447, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U446: T39038
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
Agent: standard
- [ ] T39038 id = "T39038"
    order = 348
    prerequisites = ["T39091", "T30228"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to test smoothness and étaleness with differentials and the discriminant of the trace form. Role: contract. Items: `035.derivations`, `035.differential-sequences`, `035.trace-form-discriminant`. The exported rows state the mathematics; the entries are in the category file [035-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/035-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.62: Normalize a coordinate algebra and compute dimension and connected factors
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `035.noether-normalization` (ℚ[x,y]/(xy−1) is finite over ℚ[x+y]) from the public protocol. These obligations support the calculation “Normalize a coordinate algebra and compute dimension and connected factors”.
Inspect: Compare `api/obligations/035.noether-normalization.md` with `tests/scenarios/laws/035.noether-normalization/example.json`. Check the request, answer and admitted region against the reference implementation. Check `035.idempotents-decomposition` (ℤ/6≅ℤ/2×ℤ/3 by e=3, 1−e=4). Run every listed wire scenario.
Acceptance: just test-push

### Unit U229: T30229
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T30229 id = "T30229"
    order = 349
    prerequisites = ["dzackgarza/lean-categories#279:T30346", "dzackgarza/lean-categories#279:T30347"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.62. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.62, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U230: T30230
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
Agent: standard
- [ ] T30230 id = "T30230"
    order = 350
    prerequisites = ["T30229", "T39038"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to normalize a coordinate algebra and compute dimension and connected factors. Role: contract. Items: `035.noether-normalization`, `035.idempotents-decomposition`, `035.splitting-algebra`, `035.augmented-algebras`. The exported rows state the mathematics; the entries are in the category file [035-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/035-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.63: Compute coproducts from a coalgebra basis and descend them through a coideal
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `coalgebras-r.iterated-coproduct` (for s∈S, Δ^{(3)}(s)=s⊗s⊗s⊗s) from the public protocol. These obligations support the calculation “Compute coproducts from a coalgebra basis and descend them through a coideal”.
Inspect: Compare `api/obligations/coalgebras-r.iterated-coproduct.md` with `tests/scenarios/laws/coalgebras-r.iterated-coproduct/example.json`. Check the request, answer and admitted region against the reference implementation. Check `coalgebras-r.quotient-by-coideal` (span{s−t} is a coideal of R^{(S)}). Run every listed wire scenario.
Acceptance: just test-push

### Unit U231: T30231
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T30231 id = "T30231"
    order = 351
    prerequisites = ["dzackgarza/lean-categories#279:T30348", "dzackgarza/lean-categories#279:T30349", "dzackgarza/lean-categories#279:T30350"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.63. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.63, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U232: T30232
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
Agent: standard
- [ ] T30232 id = "T30232"
    order = 352
    prerequisites = ["T30231"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compute coproducts from a coalgebra basis and descend them through a coideal. Role: contract. Items: `coalgebras-r.object`, `coalgebras-r.hom`, `coalgebras-r.iterated-coproduct`, `coalgebras-r.tensor-product`, `coalgebras-r.is-cocommutative`, `coalgebras-r.colimits`, `coalgebras-r.quotient-by-coideal`, `coalgebras-r.subcoalgebra`. The exported rows state the mathematics; the entries are in the category file [coalgebras-r](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/coalgebras-r.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.448: Recover the convolution algebra and group-like elements by coalgebra duality
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `coalgebras-r.convolution` (for C=R^{(S)}: functions S→A with pointwise product) from the public protocol. These obligations support the calculation “Recover the convolution algebra and group-like elements by coalgebra duality”.
Inspect: Compare `api/obligations/coalgebras-r.convolution.md` with `tests/scenarios/laws/coalgebras-r.convolution/example.json`. Check the request, answer and admitted region against the reference implementation. Check `coalgebras-r.group-like-elements` (G(ℤ^{(S)})=S). Run every listed wire scenario.
Acceptance: just test-push

### Unit U500: T39092
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T39092 id = "T39092"
    order = 353
    prerequisites = ["dzackgarza/lean-categories#279:T30351", "dzackgarza/lean-categories#279:T30352"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.448. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.448, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U233: T30233
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.25h
Agent: standard
- [ ] T30233 id = "T30233"
    order = 354
    prerequisites = ["T39092", "T30232"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover the convolution algebra and group-like elements by coalgebra duality. Role: contract. Items: `coalgebras-r.dual-of-algebra`, `coalgebras-r.convolution`, `coalgebras-r.group-like-elements`, `coalgebras-r.primitive-elements`, `coalgebras-r.comodules`. The exported rows state the mathematics; the entries are in the category file [coalgebras-r](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/coalgebras-r.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.64: Verify degrees, Koszul signs and Hilbert series under a change of grading
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `078.hilbert-series` (H of k[x,y] is 1/(1−t)²) from the public protocol. These obligations support the calculation “Verify degrees, Koszul signs and Hilbert series under a change of grading”.
Inspect: Compare `api/obligations/078.hilbert-series.md` with `tests/scenarios/laws/078.hilbert-series/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U234: T30234
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T30234 id = "T30234"
    order = 355
    prerequisites = ["dzackgarza/lean-categories#279:T30353", "dzackgarza/lean-categories#279:T30354", "dzackgarza/lean-categories#279:T30355", "dzackgarza/lean-categories#279:T30356", "dzackgarza/lean-categories#279:T30357"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.64. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.64, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U235: T30235
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
Agent: standard
- [ ] T30235 id = "T30235"
    order = 356
    prerequisites = ["T30234"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to verify degrees, Koszul signs and Hilbert series under a change of grading (`078.object`). Role: contract. Items: `078.object`, `078.hom`, `078.evaluation`, `078.shift`, `078.tensor`, `078.internal-hom`, `078.graded-free`, `078.homogeneous-basis`. The exported rows state the mathematics; the entries are in the category file [078-graded-modules](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/078-graded-modules.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U236: T30236
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
Agent: standard
- [ ] T30236 id = "T30236"
    order = 357
    prerequisites = ["T30234", "T30235"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to verify degrees, Koszul signs and Hilbert series under a change of grading (`078.hilbert-series`). Role: contract. Items: `078.scaling-action`, `078.graded-submodule-quotient`, `078.change-of-grading`, `078.hilbert-series`. The exported rows state the mathematics; the entries are in the category file [078-graded-modules](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/078-graded-modules.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.66: Recover the associated graded module and Hilbert function from a filtered basis
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `079.associated-graded` (gr_n(R[x])=R·σ(x^n)) from the public protocol. These obligations support the calculation “Recover the associated graded module and Hilbert function from a filtered basis”.
Inspect: Compare `api/obligations/079.associated-graded.md` with `tests/scenarios/laws/079.associated-graded/example.json`. Check the request, answer and admitted region against the reference implementation. Check `079.splitting` (basis x^n+lower terms gives a splitting of R[x]). Run every listed wire scenario.
Acceptance: just test-push

### Unit U240: T30240
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T30240 id = "T30240"
    order = 358
    prerequisites = ["dzackgarza/lean-categories#279:T30363", "dzackgarza/lean-categories#279:T30364", "dzackgarza/lean-categories#279:T30365", "dzackgarza/lean-categories#279:T30366", "dzackgarza/lean-categories#279:T30367"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.66. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.66, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U241: T30241
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
Agent: standard
- [ ] T30241 id = "T30241"
    order = 359
    prerequisites = ["T30240"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover the associated graded module and Hilbert function from a filtered basis (`079.associated-graded`). Role: contract. Items: `079.object`, `079.hom`, `079.filtration-step`, `079.order-of-element`, `079.associated-graded`, `079.exhaustive-separated-complete`, `079.strict-maps`, `079.induced-filtrations`. The exported rows state the mathematics; the entries are in the category file [079-filtered-modules](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/079-filtered-modules.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U242: T30242
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.75h
Agent: standard
- [ ] T30242 id = "T30242"
    order = 360
    prerequisites = ["T30240", "T30241"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover the associated graded module and Hilbert function from a filtered basis (`079.splitting`). Role: contract. Items: `079.filtration-from-grading`, `079.splitting`, `079.filtered-basis`, `079.connected`, `079.completion`, `079.multi-filtration`, `079.tensor-filtration`. The exported rows state the mathematics; the entries are in the category file [079-filtered-modules](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/079-filtered-modules.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.67: Compute homology representatives and their images under shifts of a complex
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `081.cycles-boundaries` (ℤ→²ℤ: Z_0=ℤ, B_0=2ℤ) from the public protocol. These obligations support the calculation “Compute homology representatives and their images under shifts of a complex”.
Inspect: Compare `api/obligations/081.cycles-boundaries.md` with `tests/scenarios/laws/081.cycles-boundaries/example.json`. Check the request, answer and admitted region against the reference implementation. Check `081.homology-representatives` ([2n+1] reduces to 1∈ℤ/2). Run every listed wire scenario.
Acceptance: just test-push

### Unit U243: T30243
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T30243 id = "T30243"
    order = 361
    prerequisites = ["dzackgarza/lean-categories#279:T30368", "dzackgarza/lean-categories#279:T30369", "dzackgarza/lean-categories#279:T30370"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.67. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.67, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U244: T30244
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.5h
Agent: standard
- [ ] T30244 id = "T30244"
    order = 362
    prerequisites = ["T30243"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compute homology representatives and their images under shifts of a complex. Role: contract. Items: `081.object`, `081.hom`, `081.cycles-boundaries`, `081.homology`, `081.homology-representatives`, `081.shift`. The exported rows state the mathematics; the entries are in the category file [081-complexes-modules](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/081-complexes-modules.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.449: Detect a quasi-isomorphism using a mapping cone and the long exact sequence
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `081.homotopy` (on R→¹R, id≃0 with h=1) from the public protocol. These obligations support the calculation “Detect a quasi-isomorphism using a mapping cone and the long exact sequence”.
Inspect: Compare `api/obligations/081.homotopy.md` with `tests/scenarios/laws/081.homotopy/example.json`. Check the request, answer and admitted region against the reference implementation. Check `081.cone` (cone(id) is contractible), `081.long-exact-sequence` (0→ℤ→²ℤ→ℤ/2→0 tensored with a degreewise free C gives the Bockstein H_i(C⊗ℤ/2)→H_{i−1}(C)). Run every listed wire scenario.
Acceptance: just test-push

### Unit U501: T39093
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T39093 id = "T39093"
    order = 363
    prerequisites = ["dzackgarza/lean-categories#279:T39046", "dzackgarza/lean-categories#279:T30371", "dzackgarza/lean-categories#279:T30372"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.449. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.449, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U447: T39039
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
Agent: standard
- [ ] T39039 id = "T39039"
    order = 364
    prerequisites = ["T39093", "T30244"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to detect a quasi-isomorphism using a mapping cone and the long exact sequence (`081.homotopy`). Role: contract. Items: `081.homotopy`, `081.homotopy-category`. The exported rows state the mathematics; the entries are in the category file [081-complexes-modules](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/081-complexes-modules.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U245: T30245
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.5h
Agent: standard
- [ ] T30245 id = "T30245"
    order = 365
    prerequisites = ["T39093", "T39039"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to detect a quasi-isomorphism using a mapping cone and the long exact sequence (`081.cone`). Role: contract. Items: `081.contraction`, `081.cone`, `081.quasi-isomorphism`, `081.cylinder-and-cocone`, `081.long-exact-sequence`, `081.truncation`. The exported rows state the mathematics; the entries are in the category file [081-complexes-modules](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/081-complexes-modules.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.68: Compute derived tensor products and detect torsion in their homology
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `081.ext-tor` (Tor_1(ℤ/m,ℤ/n)=ℤ/gcd) from the public protocol. These obligations support the calculation “Compute derived tensor products and detect torsion in their homology”.
Inspect: Compare `api/obligations/081.ext-tor.md` with `tests/scenarios/laws/081.ext-tor/example.json`. Check the request, answer and admitted region against the reference implementation. Check `081.perfect-complex` (ℤ/2[0] is perfect over ℤ with RHom(ℤ/2,ℤ)≅ℤ/2[−1]). Run every listed wire scenario.
Acceptance: just test-push

### Unit U246: T30246
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T30246 id = "T30246"
    order = 366
    prerequisites = ["dzackgarza/lean-categories#279:T30373", "dzackgarza/lean-categories#279:T30374", "dzackgarza/lean-categories#279:T30375"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.68. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.68, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U247: T30247
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
Agent: standard
- [ ] T30247 id = "T30247"
    order = 367
    prerequisites = ["T30246", "T30245"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compute derived tensor products and detect torsion in their homology. Role: contract. Items: `081.tensor-complex`, `081.hom-complex`, `081.free-resolution`, `081.horseshoe`, `081.ext-tor`, `081.homological-dimension`, `081.k-projective-and-derived`, `081.perfect-complex`. The exported rows state the mathematics; the entries are in the category file [081-complexes-modules](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/081-complexes-modules.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.450: Recover homology from a filtered complex and justify spectral sequence convergence
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `081.spectral-sequence` (two step filtration gives the long exact sequence with d^1=∂) from the public protocol. These obligations support the calculation “Recover homology from a filtered complex and justify spectral sequence convergence”.
Inspect: Compare `api/obligations/081.spectral-sequence.md` with `tests/scenarios/laws/081.spectral-sequence/example.json`. Check the request, answer and admitted region against the reference implementation. Check `081.standard-spectral-sequences` (base change Tor for R→R/x). Run every listed wire scenario.
Acceptance: just test-push

### Unit U502: T39094
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T39094 id = "T39094"
    order = 368
    prerequisites = ["dzackgarza/lean-categories#279:T39047", "dzackgarza/lean-categories#279:T30376", "dzackgarza/lean-categories#279:T30377", "dzackgarza/lean-categories#279:T30378"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.450. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.450, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U248: T30248
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
Agent: standard
- [ ] T30248 id = "T30248"
    order = 369
    prerequisites = ["T39094", "T30247"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover homology from a filtered complex and justify spectral sequence convergence (`081.spectral-sequence`). Role: contract. Items: `081.double-complex`, `081.filtered-complex`, `081.spectral-sequence`, `081.standard-spectral-sequences`, `081.euler-characteristic`, `081.koszul-complex`, `081.change-of-rings`, `081.dold-kan`. The exported rows state the mathematics; the entries are in the category file [081-complexes-modules](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/081-complexes-modules.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U249: T30249
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T30249 id = "T30249"
    order = 370
    prerequisites = ["T39094", "T30248"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover homology from a filtered complex and justify spectral sequence convergence (`081.minimal-and-split-complexes`). Role: contract. Items: `081.minimal-and-split-complexes`. The exported rows state the mathematics; the entries are in the category file [081-complexes-modules](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/081-complexes-modules.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.245: Compute cell modules and forms of a tensor product from cellular data
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `cellular-algebras.cellular-involution` (on M_n(R) it is transpose) from the public protocol. These obligations support the calculation “Compute cell modules and forms of a tensor product from cellular data”.
Inspect: Compare `api/obligations/cellular-algebras.cellular-involution.md` with `tests/scenarios/laws/cellular-algebras.cellular-involution/example.json`. Check the request, answer and admitted region against the reference implementation. Check `cellular-algebras.cell-form` (R[t]/(t²) over a field with C¹=1, C⁰=t: Φ₀=0, Φ₁≠0, one simple module), `cellular-algebras.tensor-product` (M_m⊗M_n: one cell of size mn). Run every listed wire scenario.
Acceptance: just test-push

### Unit U392: T38044
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: weaker
- [ ] T38044 id = "T38044"
    order = 371
    prerequisites = ["dzackgarza/lean-categories#279:T30384", "dzackgarza/lean-categories#279:T30385"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.245. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.245, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U254: T30254
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.5h
Agent: standard
- [ ] T30254 id = "T30254"
    order = 372
    prerequisites = ["T38044"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compute cell modules and forms of a tensor product from cellular data. Role: contract. Items: `cellular-algebras.cell-datum`, `cellular-algebras.forget-to-based-algebras`, `cellular-algebras.cellular-involution`, `cellular-algebras.cell-module`, `cellular-algebras.cell-form`, `cellular-algebras.tensor-product`. The exported rows state the mathematics; the entries are in the category file [cellular-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/cellular-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.70: Compare square-zero extensions by Hochschild classes of bimodule derivations
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `077.derivations-and-hochschild` (HH_0(M_n(k),M_n(k))≅k and HH_n=0 for n>0) from the public protocol. These obligations support the calculation “Compare square-zero extensions by Hochschild classes of bimodule derivations”.
Inspect: Compare `api/obligations/077.derivations-and-hochschild.md` with `tests/scenarios/laws/077.derivations-and-hochschild/example.json`. Check the request, answer and admitted region against the reference implementation. Check `077.square-zero-extension` (R⋉R=R[ε]/(ε²) for commutative R). Run every listed wire scenario.
Acceptance: just test-push

### Unit U255: T30255
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T30255 id = "T30255"
    order = 373
    prerequisites = ["dzackgarza/lean-categories#279:T30386"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.70. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.70, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U256: T30256
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
Agent: standard
- [ ] T30256 id = "T30256"
    order = 374
    prerequisites = ["T30255", "T30211"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compare square-zero extensions by Hochschild classes of bimodule derivations. Role: contract. Items: `077.derivations-and-hochschild`, `077.square-zero-extension`. The exported rows state the mathematics; the entries are in the category file [077-bimodules](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/077-bimodules.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.451: Recover a graded algebra and its product from a multiplicative filtration
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `graded-algebras.object` (R[x] with |x|=2 is concentrated in even degrees) from the public protocol. These obligations support the calculation “Recover a graded algebra and its product from a multiplicative filtration”.
Inspect: Compare `api/obligations/graded-algebras.object.md` with `tests/scenarios/laws/graded-algebras.object/example.json`. Check the request, answer and admitted region against the reference implementation. Check `filtered-algebras.associated-graded-algebra` (gr(Weyl)=k[x,ξ]). Run every listed wire scenario.
Acceptance: just test-push

### Unit U503: T39095
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T39095 id = "T39095"
    order = 375
    prerequisites = ["dzackgarza/lean-categories#279:T30362", "dzackgarza/lean-categories#279:T30387"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.451. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.451, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U239: T30239
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T30239 id = "T30239"
    order = 376
    prerequisites = ["T39095"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover a graded algebra and its product from a multiplicative filtration (`graded-algebras.object`). Role: contract. Items: `graded-algebras.object`. The exported rows state the mathematics; the entries are in the category file [graded-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/graded-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U257: T30257
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
Agent: standard
- [ ] T30257 id = "T30257"
    order = 377
    prerequisites = ["T39095"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover a graded algebra and its product from a multiplicative filtration (`filtered-algebras.associated-graded-algebra`). Role: contract. Items: `filtered-algebras.object`, `filtered-algebras.associated-graded-algebra`. The exported rows state the mathematics; the entries are in the category file [filtered-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/filtered-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.69: Compare truncations and associated graded modules using the Rees module
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `078.betti-numbers` (k over k[x,y]: β=1,2,1 in internal degrees 0,1,2) from the public protocol. These obligations support the calculation “Compare truncations and associated graded modules using the Rees module”.
Inspect: Compare `api/obligations/078.betti-numbers.md` with `tests/scenarios/laws/078.betti-numbers/example.json`. Check the request, answer and admitted region against the reference implementation. Check `078.truncation-and-veronese` (k[x]_{≥2}=(x²)), `079.rees-module` (Rees(R[x])=R[t][xt]). Run every listed wire scenario.
Acceptance: just test-push

### Unit U250: T30250
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T30250 id = "T30250"
    order = 378
    prerequisites = ["dzackgarza/lean-categories#279:T30379", "dzackgarza/lean-categories#279:T30380", "dzackgarza/lean-categories#279:T30381"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.69. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.69, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U251: T30251
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.25h
Agent: standard
- [ ] T30251 id = "T30251"
    order = 379
    prerequisites = ["T30250", "T30236"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compare truncations and associated graded modules using the Rees module (`078.betti-numbers`). Role: contract. Items: `078.modules-over-graded-ring`, `078.minimal-generators`, `078.fp-graded-modules`, `078.betti-numbers`, `078.truncation-and-veronese`. The exported rows state the mathematics; the entries are in the category file [078-graded-modules](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/078-graded-modules.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U252: T30252
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T30252 id = "T30252"
    order = 380
    prerequisites = ["T30250", "T30242"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compare truncations and associated graded modules using the Rees module (`079.rees-module`). Role: contract. Items: `079.rees-module`. The exported rows state the mathematics; the entries are in the category file [079-filtered-modules](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/079-filtered-modules.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.247: Recover a monoid from group-like elements of its bialgebra
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `076.monoid-algebra` (ℤ[ℕ²]≅ℤ[x,y]) from the public protocol. These obligations support the calculation “Recover a monoid from group-like elements of its bialgebra”.
Inspect: Compare `api/obligations/076.monoid-algebra.md` with `tests/scenarios/laws/076.monoid-algebra/example.json`. Check the request, answer and admitted region against the reference implementation. Check `076.monoid-algebra-adjunction` (a map ℚ[C₃]→ℚ^{3×3} is a 3×3 matrix g with g³=1). Run every listed wire scenario.
Acceptance: just test-push

### Unit U394: T38046
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: weaker
- [ ] T38046 id = "T38046"
    order = 381
    prerequisites = ["dzackgarza/lean-categories#279:T30388", "dzackgarza/lean-categories#279:T30389", "dzackgarza/lean-categories#279:T30390", "dzackgarza/lean-categories#279:T30391"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.247. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.247, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U258: T30258
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.25h
Agent: standard
- [ ] T30258 id = "T30258"
    order = 382
    prerequisites = ["T38046"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover a monoid from group-like elements of its bialgebra. Role: contract. Items: `076.bialgebra`, `076.hom`, `076.monoid-algebra`, `076.monoid-algebra-adjunction`, `076.group-like-monoid`. The exported rows state the mathematics; the entries are in the category file [076-bialgebras-and-hopf-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/076-bialgebras-and-hopf-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.248: Compute the basis of a free associative algebra and reduce its relations
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `075.free-algebra-basis` (the number of words of length 3 in 2 letters is 8) from the public protocol. These obligations support the calculation “Compute the basis of a free associative algebra and reduce its relations”.
Inspect: Compare `api/obligations/075.free-algebra-basis.md` with `tests/scenarios/laws/075.free-algebra-basis/example.json`. Check the request, answer and admitted region against the reference implementation. Check `075.groebner-basis` ((xy−yx) with x>y has G={xy−yx}, normal words y^ax^b). Run every listed wire scenario.
Acceptance: just test-push

### Unit U395: T38047
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: weaker
- [ ] T38047 id = "T38047"
    order = 383
    prerequisites = ["dzackgarza/lean-categories#279:T30406", "dzackgarza/lean-categories#279:T30407"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.248. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.248, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U269: T30269
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
Agent: standard
- [ ] T30269 id = "T30269"
    order = 384
    prerequisites = ["T38047", "T30208"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compute the basis of a free associative algebra and reduce its relations. Role: contract. Items: `075.free-algebra-basis`, `075.groebner-basis`. The exported rows state the mathematics; the entries are in the category file [075-associative-unital-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/075-associative-unital-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.65: Recover parity from a grading and compute the signs and supertrace of tensor maps
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `080.tensor-and-symmetry` (R^{0|1}⊗R^{0|1}=R^{1|0} with τ=−1) from the public protocol. These obligations support the calculation “Recover parity from a grading and compute the signs and supertrace of tensor maps”.
Inspect: Compare `api/obligations/080.tensor-and-symmetry.md` with `tests/scenarios/laws/080.tensor-and-symmetry/example.json`. Check the request, answer and admitted region against the reference implementation. Check `080.supertrace` (sdim R^{1|1}=0), `080.super-symmetric-and-exterior` (Sym(R^{0|q})=Λ(R^q)). Run every listed wire scenario.
Acceptance: just test-push

### Unit U237: T30237
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T30237 id = "T30237"
    order = 385
    prerequisites = ["dzackgarza/lean-categories#279:T30358", "dzackgarza/lean-categories#279:T30359", "dzackgarza/lean-categories#279:T30360", "dzackgarza/lean-categories#279:T30361"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.65. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.65, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U238: T30238
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.75h
Agent: standard
- [ ] T30238 id = "T30238"
    order = 386
    prerequisites = ["T30237"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover parity from a grading and compute the signs and supertrace of tensor maps. Role: contract. Items: `080.object`, `080.tensor-and-symmetry`, `080.parity-shift`, `080.internal-hom`, `080.supertrace`, `080.super-symmetric-and-exterior`, `080.change-of-rings`. The exported rows state the mathematics; the entries are in the category file [080-super-modules](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/080-super-modules.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.244: Recover a cofree coalgebra and its filtration
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `coalgebras-r.filtered-and-connected` (the divided power coalgebra has F_n=span(γ₀..γ_n)) from the public protocol. These obligations support the calculation “Recover a cofree coalgebra and its filtration”.
Inspect: Compare `api/obligations/coalgebras-r.filtered-and-connected.md` with `tests/scenarios/laws/coalgebras-r.filtered-and-connected/example.json`. Check the request, answer and admitted region against the reference implementation. Check `coalgebras-r.cofree-coalgebra` (Δ(ab)=1⊗ab+a⊗b+ab⊗1). Run every listed wire scenario.
Acceptance: just test-push

### Unit U391: T38043
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: weaker
- [ ] T38043 id = "T38043"
    order = 387
    prerequisites = ["dzackgarza/lean-categories#279:T30382", "dzackgarza/lean-categories#279:T30383"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.244. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.244, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U253: T30253
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
Agent: standard
- [ ] T30253 id = "T30253"
    order = 388
    prerequisites = ["T38043", "T30233"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover a cofree coalgebra and its filtration. Role: contract. Items: `coalgebras-r.filtered-and-connected`, `coalgebras-r.graded-coalgebra`, `coalgebras-r.super-coalgebra`, `coalgebras-r.cofree-coalgebra`. The exported rows state the mathematics; the entries are in the category file [coalgebras-r](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/coalgebras-r.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.452: Recognize a Hopf algebra by its antipode and compute the augmentation ideal of a group algebra
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `076.antipode` (S[g]=[g⁻¹] on R[G]; S(x)=−x for primitive x) from the public protocol. These obligations support the calculation “Recognize a Hopf algebra by its antipode and compute the augmentation ideal of a group algebra”.
Inspect: Compare `api/obligations/076.antipode.md` with `tests/scenarios/laws/076.antipode/example.json`. Check the request, answer and admitted region against the reference implementation. Check `076.augmentation-ideal` (for G=ℤ, I_G=(t−1)). Run every listed wire scenario.
Acceptance: just test-push

### Unit U504: T39096
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T39096 id = "T39096"
    order = 389
    prerequisites = ["dzackgarza/lean-categories#279:T39048", "dzackgarza/lean-categories#279:T30392"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.452. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.452, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U448: T39040
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
Agent: standard
- [ ] T39040 id = "T39040"
    order = 390
    prerequisites = ["T39096", "T30258"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recognize a Hopf algebra by its antipode and compute the augmentation ideal of a group algebra (`076.antipode`). Role: contract. Items: `076.primitive-lie-algebra`, `076.antipode`, `076.is-hopf`. The exported rows state the mathematics; the entries are in the category file [076-bialgebras-and-hopf-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/076-bialgebras-and-hopf-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U259: T30259
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
Agent: standard
- [ ] T30259 id = "T30259"
    order = 391
    prerequisites = ["T39096", "T39040"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recognize a Hopf algebra by its antipode and compute the augmentation ideal of a group algebra (`076.augmentation-ideal`). Role: contract. Items: `076.augmentation-ideal`, `076.group-algebra-is-domain`. The exported rows state the mathematics; the entries are in the category file [076-bialgebras-and-hopf-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/076-bialgebras-and-hopf-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.71: Compute the antipode on connected Hopf algebras and their quotients
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `076.quotient` (R[G]·I_N gives R[G/N]) from the public protocol. These obligations support the calculation “Compute the antipode on connected Hopf algebras and their quotients”.
Inspect: Compare `api/obligations/076.quotient.md` with `tests/scenarios/laws/076.quotient/example.json`. Check the request, answer and admitted region against the reference implementation. Check `076.shuffle-hopf-algebra` (a⧢b=ab+ba), `076.antipode-of-connected` (divided power Hopf algebra: S(γ_n)=(−1)^nγ_n). Run every listed wire scenario.
Acceptance: just test-push

### Unit U260: T30260
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T30260 id = "T30260"
    order = 392
    prerequisites = ["dzackgarza/lean-categories#279:T30393", "dzackgarza/lean-categories#279:T30394", "dzackgarza/lean-categories#279:T30395"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.71. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.71, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U261: T30261
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.75h
Agent: standard
- [ ] T30261 id = "T30261"
    order = 393
    prerequisites = ["T30260", "T30259"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compute the antipode on connected Hopf algebras and their quotients. Role: contract. Items: `076.quotient`, `076.affine-group-schemes`, `076.tensor-hopf-algebra`, `076.shuffle-hopf-algebra`, `076.graded-filtered-connected`, `076.antipode-of-connected`, `076.integrals`. The exported rows state the mathematics; the entries are in the category file [076-bialgebras-and-hopf-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/076-bialgebras-and-hopf-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.453: Compute the smash product of a module algebra and compare twisted module structures
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `076.module-algebra-smash` (ℂ⋊Gal(ℂ/ℝ)≅M₂(ℝ)) from the public protocol. These obligations support the calculation “Compute the smash product of a module algebra and compare twisted module structures”.
Inspect: Compare `api/obligations/076.module-algebra-smash.md` with `tests/scenarios/laws/076.module-algebra-smash/example.json`. Check the request, answer and admitted region against the reference implementation. Check `076.twist` (J=1⊗1 gives H). Run every listed wire scenario.
Acceptance: just test-push

### Unit U505: T39097
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T39097 id = "T39097"
    order = 394
    prerequisites = ["dzackgarza/lean-categories#279:T39049", "dzackgarza/lean-categories#279:T30396"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.453. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.453, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U449: T39041
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T39041 id = "T39041"
    order = 395
    prerequisites = ["T39097", "T30261"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compute the smash product of a module algebra and compare twisted module structures (`076.modules-monoidal`). Role: contract. Items: `076.modules-monoidal`. The exported rows state the mathematics; the entries are in the category file [076-bialgebras-and-hopf-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/076-bialgebras-and-hopf-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U262: T30262
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
Agent: standard
- [ ] T30262 id = "T30262"
    order = 396
    prerequisites = ["T39097", "T39041"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compute the smash product of a module algebra and compare twisted module structures (`076.module-algebra-smash`). Role: contract. Items: `076.module-algebra-smash`, `076.quasitriangular`, `076.twist`. The exported rows state the mathematics; the entries are in the category file [076-bialgebras-and-hopf-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/076-bialgebras-and-hopf-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.72: Recover invariants and coinvariants from a group algebra module
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `084.group-algebra-modules` (regular representation = left regular module) from the public protocol. These obligations support the calculation “Recover invariants and coinvariants from a group algebra module”.
Inspect: Compare `api/obligations/084.group-algebra-modules.md` with `tests/scenarios/laws/084.group-algebra-modules/example.json`. Check the request, answer and admitted region against the reference implementation. Check `084.invariants` (R[G]^G=R·Σg for G finite, 0 for G infinite), `084.coinvariants` (R[G]_G=R). Run every listed wire scenario.
Acceptance: just test-push

### Unit U263: T30263
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T30263 id = "T30263"
    order = 397
    prerequisites = ["dzackgarza/lean-categories#279:T30397", "dzackgarza/lean-categories#279:T30398", "dzackgarza/lean-categories#279:T30399", "dzackgarza/lean-categories#279:T30400"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.72. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.72, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U264: T30264
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
Agent: standard
- [ ] T30264 id = "T30264"
    order = 398
    prerequisites = ["T30263"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover invariants and coinvariants from a group algebra module (`084.group-algebra-modules`). Role: contract. Items: `084.object`, `084.hom`, `084.group-algebra-modules`, `084.forget-to-g-sets`, `084.trivial-representation`, `084.invariants`, `084.coinvariants`, `084.hom-and-dual`. The exported rows state the mathematics; the entries are in the category file [084-group-modules](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/084-group-modules.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U265: T30265
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
Agent: standard
- [ ] T30265 id = "T30265"
    order = 399
    prerequisites = ["T30263", "T30264"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover invariants and coinvariants from a group algebra module (`084.direct-sums`). Role: contract. Items: `084.direct-sums`, `084.schur-functors`. The exported rows state the mathematics; the entries are in the category file [084-group-modules](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/084-group-modules.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.454: Decompose induced representations by restriction and construct invariant projections
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `084.projection-formula-mackey` (K=H normal: res ind V=⊕_{G/H}c_g^*V) from the public protocol. These obligations support the calculation “Decompose induced representations by restriction and construct invariant projections”.
Inspect: Compare `api/obligations/084.projection-formula-mackey.md` with `tests/scenarios/laws/084.projection-formula-mackey/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U506: T39098
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T39098 id = "T39098"
    order = 400
    prerequisites = ["dzackgarza/lean-categories#279:T39050", "dzackgarza/lean-categories#279:T30401"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.454. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.454, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U450: T39042
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
Agent: standard
- [ ] T39042 id = "T39042"
    order = 401
    prerequisites = ["T39098", "T30265"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to decompose induced representations by restriction and construct invariant projections. Role: contract. Items: `084.coinduction`, `084.projection-formula-mackey`, `084.irreducible-and-semisimple`. The exported rows state the mathematics; the entries are in the category file [084-group-modules](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/084-group-modules.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.73: Recover character tables and compare irreducibility under extension of scalars
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `084.character-table` (S₃: degrees 1,1,2) from the public protocol. These obligations support the calculation “Recover character tables and compare irreducibility under extension of scalars”.
Inspect: Compare `api/obligations/084.character-table.md` with `tests/scenarios/laws/084.character-table/example.json`. Check the request, answer and admitted region against the reference implementation. Check `084.frobenius-schur` (Q₈ degree 2: −1), `084.scalar-change` (ℂ⊗_ℝ(ℝ² of ℤ/3)=ω⊕ω²). Run every listed wire scenario.
Acceptance: just test-push

### Unit U266: T30266
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T30266 id = "T30266"
    order = 402
    prerequisites = ["dzackgarza/lean-categories#279:T30402", "dzackgarza/lean-categories#279:T30403", "dzackgarza/lean-categories#279:T30404"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.73. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.73, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U267: T30267
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
Agent: standard
- [ ] T30267 id = "T30267"
    order = 403
    prerequisites = ["T30266", "T39042"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover character tables and compare irreducibility under extension of scalars. Role: contract. Items: `084.character`, `084.character-orthogonality`, `084.character-table`, `084.operations-on-characters`, `084.frobenius-schur`, `084.scalar-change`, `084.group-cohomology`, `084.projective-and-relative`. The exported rows state the mathematics; the entries are in the category file [084-group-modules](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/084-group-modules.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.74: Recover the dual coalgebra table of a based Möbius algebra
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `algebras-with-basis.moebius-algebra` (L={0<1}: I₀=E₀−E₁, I₁=E₁) from the public protocol. These obligations support the calculation “Recover the dual coalgebra table of a based Möbius algebra”.
Inspect: Compare `api/obligations/algebras-with-basis.moebius-algebra.md` with `tests/scenarios/laws/algebras-with-basis.moebius-algebra/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U270: T30270
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T30270 id = "T30270"
    order = 404
    prerequisites = ["dzackgarza/lean-categories#279:T30408"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.74. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.74, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U271: T30271
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
Agent: standard
- [ ] T30271 id = "T30271"
    order = 405
    prerequisites = ["T30270", "T30220"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover the dual coalgebra table of a based Möbius algebra. Role: contract. Items: `algebras-with-basis.moebius-algebra`, `algebras-with-basis.quantum-moebius-algebra`. The exported rows state the mathematics; the entries are in the category file [algebras-with-basis](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/algebras-with-basis.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.249: Compute the action and Frobenius of an Ore module using division of operators
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `ore-modules.division-gcd` (in ℚ(t)[∂]: gcrd(∂²,∂)=∂) from the public protocol. These obligations support the calculation “Compute the action and Frobenius of an Ore module using division of operators”.
Inspect: Compare `api/obligations/ore-modules.division-gcd.md` with `tests/scenarios/laws/ore-modules.division-gcd/example.json`. Check the request, answer and admitted region against the reference implementation. Check `ore-modules.operator-action-and-evaluation` (over 𝔽_{q^n}, σ=Frobenius: linearized polynomials), `ore-modules.frobenius-modules` (A=𝔽_p: M with φ∈GL). Run every listed wire scenario.
Acceptance: just test-push

### Unit U396: T38048
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: weaker
- [ ] T38048 id = "T38048"
    order = 406
    prerequisites = ["dzackgarza/lean-categories#279:T30409", "dzackgarza/lean-categories#279:T30410", "dzackgarza/lean-categories#279:T30411", "dzackgarza/lean-categories#279:T30412"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.249. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.249, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U272: T30272
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
Agent: standard
- [ ] T30272 id = "T30272"
    order = 407
    prerequisites = ["T38048"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compute the action and Frobenius of an Ore module using division of operators (`ore-modules.division-gcd`). Role: contract. Items: `ore-modules.object`, `ore-modules.ore-polynomial-arithmetic`, `ore-modules.division-gcd`, `ore-modules.operator-action-and-evaluation`, `ore-modules.hom`, `ore-modules.submodules-and-saturation`, `ore-modules.companion-module`, `ore-modules.tensor-and-dual`. The exported rows state the mathematics; the entries are in the category file [ore-modules](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/ore-modules.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U273: T30273
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
Agent: standard
- [ ] T30273 id = "T30273"
    order = 408
    prerequisites = ["T38048", "T30272"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compute the action and Frobenius of an Ore module using division of operators (`ore-modules.frobenius-modules`). Role: contract. Items: `ore-modules.iterated-and-g-algebra`, `ore-modules.weyl-algebra`, `ore-modules.q-commuting`, `ore-modules.frobenius-modules`. The exported rows state the mathematics; the entries are in the category file [ore-modules](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/ore-modules.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.455: Compute an Alexander matrix and cohomology from the Fox derivatives of a presentation
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `013.fox-derivative` (∂(aba^{-1})/∂a=1-aba^{-1}) from the public protocol. These obligations support the calculation “Compute an Alexander matrix and cohomology from the Fox derivatives of a presentation”.
Inspect: Compare `api/obligations/013.fox-derivative.md` with `tests/scenarios/laws/013.fox-derivative/example.json`. Check the request, answer and admitted region against the reference implementation. Check `presented-groups.alexander-matrix` (⟨a,b|aba=bab⟩: entries give t²−t+1 up to units), `presented-groups.cohomology-from-presentation` (the torus relator [a,b] is aspherical). Run every listed wire scenario.
Acceptance: just test-push

### Unit U507: T39099
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T39099 id = "T39099"
    order = 409
    prerequisites = ["dzackgarza/lean-categories#279:T30405", "dzackgarza/lean-categories#279:T30413"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.455. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.455, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U268: T30268
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T30268 id = "T30268"
    order = 410
    prerequisites = ["T39099", "T30052"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compute an Alexander matrix and cohomology from the Fox derivatives of a presentation (`013.fox-derivative`). Role: contract. Items: `013.fox-derivative`. The exported rows state the mathematics; the entries are in the category file [013-groups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/013-groups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U274: T30274
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
Agent: standard
- [ ] T30274 id = "T30274"
    order = 411
    prerequisites = ["T39099", "T30065"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compute an Alexander matrix and cohomology from the Fox derivatives of a presentation (`presented-groups.alexander-matrix`). Role: contract. Items: `presented-groups.alexander-matrix`, `presented-groups.characteristic-varieties`, `presented-groups.cohomology-from-presentation`. The exported rows state the mathematics; the entries are in the category file [presented-groups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/presented-groups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.75: Evaluate a functor on components and compose natural transformations
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `categories.identity-and-composite` (P∘(−×[2]) sends [1] to a set of 4 elements) from the public protocol. These obligations support the calculation “Evaluate a functor on components and compose natural transformations”.
Inspect: Compare `api/obligations/categories.identity-and-composite.md` with `tests/scenarios/laws/categories.identity-and-composite/example.json`. Check the request, answer and admitted region against the reference implementation. Check `categories.vertical-and-horizontal-composition` (both formulas for (θ*η)_x agree), `categories.connected-components` (π_0(1⊔2)≅[2]). Run every listed wire scenario.
Acceptance: just test-push

### Unit U275: T30275
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T30275 id = "T30275"
    order = 412
    prerequisites = ["dzackgarza/lean-categories#279:T30414", "dzackgarza/lean-categories#279:T30415", "dzackgarza/lean-categories#279:T30416"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.75. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.75, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U276: T30276
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.0h
Agent: standard
- [ ] T30276 id = "T30276"
    order = 413
    prerequisites = ["T30275"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to evaluate a functor on components and compose natural transformations. Role: contract. Items: `categories.functor-value`, `categories.identity-and-composite`, `categories.vertical-and-horizontal-composition`, `categories.connected-components`. The exported rows state the mathematics; the entries are in the category file [categories](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/categories.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.456: Recover a category of elements by a comma construction and the Grothendieck construction
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `categories.elements` (∫U for U=id:Sets→Sets is Sets_*) from the public protocol. These obligations support the calculation “Recover a category of elements by a comma construction and the Grothendieck construction”.
Inspect: Compare `api/obligations/categories.elements.md` with `tests/scenarios/laws/categories.elements/example.json`. Check the request, answer and admitted region against the reference implementation. Check `categories.grothendieck` (F:G→Cat for a group G acting on the one-object category H gives the one-object category H⋊G). Run every listed wire scenario.
Acceptance: just test-push

### Unit U508: T39100
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T39100 id = "T39100"
    order = 414
    prerequisites = ["dzackgarza/lean-categories#279:T39051", "dzackgarza/lean-categories#279:T30417", "dzackgarza/lean-categories#279:T30418"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.456. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.456, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U451: T39043
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.0h
Agent: standard
- [ ] T39043 id = "T39043"
    order = 415
    prerequisites = ["T39100", "T30276"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover a category of elements by a comma construction and the Grothendieck construction (`categories.elements`). Role: contract. Items: `categories.arrow`, `categories.slice`, `categories.iso-comma`, `categories.elements`. The exported rows state the mathematics; the entries are in the category file [categories](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/categories.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U277: T30277
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T30277 id = "T30277"
    order = 416
    prerequisites = ["T39100", "T39043"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover a category of elements by a comma construction and the Grothendieck construction (`categories.grothendieck`). Role: contract. Items: `categories.grothendieck`. The exported rows state the mathematics; the entries are in the category file [categories](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/categories.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.457: Compare full and wide subcategories and construct quotient and localized categories
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `categories.wide-subcategory` (Core(C) is the wide subcategory of isomorphisms) from the public protocol. These obligations support the calculation “Compare full and wide subcategories and construct quotient and localized categories”.
Inspect: Compare `api/obligations/categories.wide-subcategory.md` with `tests/scenarios/laws/categories.wide-subcategory/example.json`. Check the request, answer and admitted region against the reference implementation. Check `categories.quotient` (one-object category ℕ with 2~0 gives ℤ/2), `categories.localization` (2 localized at its arrow is equivalent to 1). Run every listed wire scenario.
Acceptance: just test-push

### Unit U509: T39101
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T39101 id = "T39101"
    order = 417
    prerequisites = ["dzackgarza/lean-categories#279:T30419", "dzackgarza/lean-categories#279:T30420"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.457. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.457, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U452: T39044
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.5h
Agent: standard
- [ ] T39044 id = "T39044"
    order = 418
    prerequisites = ["T39101", "T30277"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compare full and wide subcategories and construct quotient and localized categories. Role: contract. Items: `categories.full-subcategory`, `categories.wide-subcategory`, `categories.subcategory-order`, `categories.quotient`, `categories.localization`, `categories.delooping`. The exported rows state the mathematics; the entries are in the category file [categories](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/categories.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.76: Identify an equivalence by its core, skeleton and idempotent completion
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `categories.equivalence` (matrices over a field K with objects ℕ are equivalent to finite-dimensional K-vector spaces) from the public protocol. These obligations support the calculation “Identify an equivalence by its core, skeleton and idempotent completion”.
Inspect: Compare `api/obligations/categories.equivalence.md` with `tests/scenarios/laws/categories.equivalence/example.json`. Check the request, answer and admitted region against the reference implementation. Check `categories.skeleton` (the skeleton of finite sets has objects [n], n∈ℕ), `categories.idempotent-completion` (for C=Sets it is an equivalence, e splitting through its image). Run every listed wire scenario.
Acceptance: just test-push

### Unit U278: T30278
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T30278 id = "T30278"
    order = 419
    prerequisites = ["dzackgarza/lean-categories#279:T30421", "dzackgarza/lean-categories#279:T30422", "dzackgarza/lean-categories#279:T30423"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.76. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.76, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U279: T30279
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.75h
Agent: standard
- [ ] T30279 id = "T30279"
    order = 420
    prerequisites = ["T30278", "T39044"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to identify an equivalence by its core, skeleton and idempotent completion. Role: contract. Items: `categories.groupoid`, `categories.core`, `categories.full-faithful-essentially-surjective`, `categories.equivalence`, `categories.skeleton`, `categories.adjunction-monad`, `categories.idempotent-completion`. The exported rows state the mathematics; the entries are in the category file [categories](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/categories.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.458: Test preservation of limits and verify pasted pullback squares
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `categories.final-functor` (the inclusion of a terminal object is final, and so are the even numbers in (ℕ,≤)) from the public protocol. These obligations support the calculation “Test preservation of limits and verify pasted pullback squares”.
Inspect: Compare `api/obligations/categories.final-functor.md` with `tests/scenarios/laws/categories.final-functor/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U510: T39102
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T39102 id = "T39102"
    order = 421
    prerequisites = ["dzackgarza/lean-categories#279:T39052", "dzackgarza/lean-categories#279:T30424", "dzackgarza/lean-categories#279:T30425"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.458. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.458, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U453: T39045
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T39045 id = "T39045"
    order = 422
    prerequisites = ["T39102", "T30279"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to test preservation of limits and verify pasted pullback squares (`categories.limit-of-a-diagram`). Role: contract. Items: `categories.limit-of-a-diagram`. The exported rows state the mathematics; the entries are in the category file [categories](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/categories.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U280: T30280
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.25h
Agent: standard
- [ ] T30280 id = "T30280"
    order = 423
    prerequisites = ["T39102", "T39045"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to test preservation of limits and verify pasted pullback squares (`categories.final-functor`). Role: contract. Items: `categories.final-functor`, `categories.monoidal-structure`, `categories.monoidal-functor`, `categories.monomorphism-epimorphism-isomorphism`, `categories.abelian`. The exported rows state the mathematics; the entries are in the category file [categories](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/categories.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.77: Recover diagrams by Kan extension and compare finite limits with filtered colimits
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `diagrams-sets.kan-extension-comparison` (κ is an isomorphism for X↦X* (words) from finite sets) from the public protocol. These obligations support the calculation “Recover diagrams by Kan extension and compare finite limits with filtered colimits”.
Inspect: Compare `api/obligations/diagrams-sets.kan-extension-comparison.md` with `tests/scenarios/laws/diagrams-sets.kan-extension-comparison/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U281: T30281
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T30281 id = "T30281"
    order = 424
    prerequisites = ["dzackgarza/lean-categories#279:T30426", "dzackgarza/lean-categories#279:T30427", "dzackgarza/lean-categories#279:T30428", "dzackgarza/lean-categories#279:T30429", "dzackgarza/lean-categories#279:T30430", "dzackgarza/lean-categories#279:T30431"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.77. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.77, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U282: T30282
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
Agent: standard
- [ ] T30282 id = "T30282"
    order = 425
    prerequisites = ["T30281"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover diagrams by Kan extension and compare finite limits with filtered colimits (`diagrams-sets.kan-extension-comparison`). Role: contract. Items: `diagrams-sets.yoneda`, `diagrams-sets.representable`, `diagrams-sets.restriction`, `diagrams-sets.left-kan-extension`, `diagrams-sets.right-kan-extension`, `diagrams-sets.kan-extension-comparison`, `diagrams-sets.exponential`, `diagrams-sets.subdiagrams-and-classifier`. The exported rows state the mathematics; the entries are in the category file [diagrams-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/diagrams-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U283: T30283
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T30283 id = "T30283"
    order = 426
    prerequisites = ["T30281", "T30282"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover diagrams by Kan extension and compare finite limits with filtered colimits (`diagrams-sets.coend-and-end`). Role: contract. Items: `diagrams-sets.coend-and-end`. The exported rows state the mathematics; the entries are in the category file [diagrams-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/diagrams-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.251: Pass from a retract of an infinite set to its idempotent
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `infinite-sets.closure-properties` (the equalizer of n↦n and n↦0 on ℕ is {0}, finite) from the public protocol. These obligations support the calculation “Pass from a retract of an infinite set to its idempotent”.
Inspect: Compare `api/obligations/infinite-sets.closure-properties.md` with `tests/scenarios/laws/infinite-sets.closure-properties/example.json`. Check the request, answer and admitted region against the reference implementation. Check `retracts-sets.to-idempotent` (the number of idempotent maps on [3] is 10). Run every listed wire scenario.
Acceptance: just test-push

### Unit U398: T38050
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: weaker
- [ ] T38050 id = "T38050"
    order = 427
    prerequisites = ["dzackgarza/lean-categories#279:T30432", "dzackgarza/lean-categories#279:T30433"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.251. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.251, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U284: T30284
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
Agent: standard
- [ ] T30284 id = "T30284"
    order = 428
    prerequisites = ["T38050", "T30002"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to pass from a retract of an infinite set to its idempotent (`infinite-sets.closure-properties`). Role: contract. Items: `infinite-sets.forget-to-sets`, `infinite-sets.closure-properties`. The exported rows state the mathematics; the entries are in the category file [infinite-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/infinite-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U285: T30285
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T30285 id = "T30285"
    order = 429
    prerequisites = ["T38050", "T30004"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to pass from a retract of an infinite set to its idempotent (`retracts-sets.to-idempotent`). Role: contract. Items: `retracts-sets.to-idempotent`. The exported rows state the mathematics; the entries are in the category file [retracts-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/retracts-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.78: Generate a topology from a preorder and recover the specialization order
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `082.generated-topology` (open rays generate the usual topology of ℝ) from the public protocol. These obligations support the calculation “Generate a topology from a preorder and recover the specialization order”.
Inspect: Compare `api/obligations/082.generated-topology.md` with `tests/scenarios/laws/082.generated-topology/example.json`. Check the request, answer and admitted region against the reference implementation. Check `082.specialization` (in the Sierpiński space {0,1} with {1} open: 0 ≤ 1). Run every listed wire scenario.
Acceptance: just test-push

### Unit U286: T30286
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T30286 id = "T30286"
    order = 430
    prerequisites = ["dzackgarza/lean-categories#279:T30434", "dzackgarza/lean-categories#279:T30435", "dzackgarza/lean-categories#279:T30436", "dzackgarza/lean-categories#279:T30437"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.78. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.78, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U287: T30287
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.5h
Agent: standard
- [ ] T30287 id = "T30287"
    order = 431
    prerequisites = ["T30286"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to generate a topology from a preorder and recover the specialization order. Role: contract. Items: `082.topological-space`, `082.generated-topology`, `082.continuous-map`, `082.specialization`, `082.limit`, `082.colimit`. The exported rows state the mathematics; the entries are in the category file [082-topological-spaces](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/082-topological-spaces.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.459: Recover separation properties and compactness after taking subspaces and quotients
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `082.separation-axioms` (ℝ is normal) from the public protocol. These obligations support the calculation “Recover separation properties and compactness after taking subspaces and quotients”.
Inspect: Compare `api/obligations/082.separation-axioms.md` with `tests/scenarios/laws/082.separation-axioms/example.json`. Check the request, answer and admitted region against the reference implementation. Check `082.kolmogorov-quotient` (Ind(X) ↦ point for X ≠ ∅). Run every listed wire scenario.
Acceptance: just test-push

### Unit U511: T39103
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T39103 id = "T39103"
    order = 432
    prerequisites = ["dzackgarza/lean-categories#279:T39053", "dzackgarza/lean-categories#279:T30438"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.459. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.459, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U454: T39046
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
Agent: standard
- [ ] T39046 id = "T39046"
    order = 433
    prerequisites = ["T39103", "T30287"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover separation properties and compactness after taking subspaces and quotients (`082.subspace`). Role: contract. Items: `082.subspace`, `082.closure-interior`. The exported rows state the mathematics; the entries are in the category file [082-topological-spaces](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/082-topological-spaces.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U288: T30288
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.25h
Agent: standard
- [ ] T30288 id = "T30288"
    order = 434
    prerequisites = ["T39103", "T39046"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover separation properties and compactness after taking subspaces and quotients (`082.separation-axioms`). Role: contract. Items: `082.homeomorphism`, `082.separation-axioms`, `082.kolmogorov-quotient`, `082.is-compact`, `082.map-classes`. The exported rows state the mathematics; the entries are in the category file [082-topological-spaces](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/082-topological-spaces.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.79: Distinguish components by paths and singular homology
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `082.components` (ℚ has one component per point) from the public protocol. These obligations support the calculation “Distinguish components by paths and singular homology”.
Inspect: Compare `api/obligations/082.components.md` with `tests/scenarios/laws/082.components/example.json`. Check the request, answer and admitted region against the reference implementation. Check `082.homotopy` (ℝ^n is homotopy equivalent to a point), `082.singular-homology` (H₁ of the circle is ℤ and z↦z² induces multiplication by 2). Run every listed wire scenario.
Acceptance: just test-push

### Unit U289: T30289
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T30289 id = "T30289"
    order = 435
    prerequisites = ["dzackgarza/lean-categories#279:T30439", "dzackgarza/lean-categories#279:T30440"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.79. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.79, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U290: T30290
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
Agent: standard
- [ ] T30290 id = "T30290"
    order = 436
    prerequisites = ["T30289", "T30288"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to distinguish components by paths and singular homology. Role: contract. Items: `082.is-connected`, `082.components`, `082.local-properties`, `082.countability`, `082.mapping-space`, `082.krull-dimension`, `082.homotopy`, `082.singular-homology`. The exported rows state the mathematics; the entries are in the category file [082-topological-spaces](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/082-topological-spaces.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.460: Recover a sober space from its frame of opens and compare finite ordered spaces
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `082.is-sober` (spectra of commutative rings) from the public protocol. These obligations support the calculation “Recover a sober space from its frame of opens and compare finite ordered spaces”.
Inspect: Compare `api/obligations/082.is-sober.md` with `tests/scenarios/laws/082.is-sober/example.json`. Check the request, answer and admitted region against the reference implementation. Check `frames.opens` (O(Sierpiński space) is a 3-chain), `009.order-topology` (on ℤ it is discrete). Run every listed wire scenario.
Acceptance: just test-push

### Unit U512: T39104
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T39104 id = "T39104"
    order = 437
    prerequisites = ["dzackgarza/lean-categories#279:T30441", "dzackgarza/lean-categories#279:T30442", "dzackgarza/lean-categories#279:T30443", "dzackgarza/lean-categories#279:T30445"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.460. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.460, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U291: T30291
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
Agent: standard
- [ ] T30291 id = "T30291"
    order = 438
    prerequisites = ["T39104", "T30290"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover a sober space from its frame of opens and compare finite ordered spaces (`082.is-sober`). Role: contract. Items: `082.is-sober`, `082.sheaf-cohomology`. The exported rows state the mathematics; the entries are in the category file [082-topological-spaces](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/082-topological-spaces.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U292: T30292
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
Agent: standard
- [ ] T30292 id = "T30292"
    order = 439
    prerequisites = ["T39104"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover a sober space from its frame of opens and compare finite ordered spaces (`frames.opens`). Role: contract. Items: `frames.frame`, `frames.opens`. The exported rows state the mathematics; the entries are in the category file [frames](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/frames.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U293: T30293
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T30293 id = "T30293"
    order = 440
    prerequisites = ["T39104", "T39004"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover a sober space from its frame of opens and compare finite ordered spaces (`009.order-topology`). Role: contract. Items: `009.order-topology`. The exported rows state the mathematics; the entries are in the category file [009-linear-orders](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/009-linear-orders.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.80: Detect uniqueness of limits and compactness of intervals in Hausdorff spaces
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `hausdorff-spaces.limit-of-filter` (1/n → 0 in ℝ) from the public protocol. These obligations support the calculation “Detect uniqueness of limits and compactness of intervals in Hausdorff spaces”.
Inspect: Compare `api/obligations/hausdorff-spaces.limit-of-filter.md` with `tests/scenarios/laws/hausdorff-spaces.limit-of-filter/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U294: T30294
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T30294 id = "T30294"
    order = 441
    prerequisites = ["dzackgarza/lean-categories#279:T30446", "dzackgarza/lean-categories#279:T30447", "dzackgarza/lean-categories#279:T30448"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.80. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.80, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U295: T30295
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
Agent: standard
- [ ] T30295 id = "T30295"
    order = 442
    prerequisites = ["T30294"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to detect uniqueness of limits and compactness of intervals in Hausdorff spaces. Role: contract. Items: `hausdorff-spaces.is-hausdorff`, `hausdorff-spaces.limit-of-filter`. The exported rows state the mathematics; the entries are in the category file [hausdorff-spaces](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/hausdorff-spaces.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.253: Recover a smooth map’s Taylor data and check the integral of its derivative
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `smooth-maps.higher-derivatives` (d⁴/dx⁴ sin=sin) from the public protocol. These obligations support the calculation “Recover a smooth map’s Taylor data and check the integral of its derivative”.
Inspect: Compare `api/obligations/smooth-maps.higher-derivatives.md` with `tests/scenarios/laws/smooth-maps.higher-derivatives/example.json`. Check the request, answer and admitted region against the reference implementation. Check `smooth-maps.taylor` (T_0^3 sin=x−x³/6). Run every listed wire scenario.
Acceptance: just test-push

### Unit U399: T38051
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: weaker
- [ ] T38051 id = "T38051"
    order = 443
    prerequisites = ["dzackgarza/lean-categories#279:T30449", "dzackgarza/lean-categories#279:T30450", "dzackgarza/lean-categories#279:T30451"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.253. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.253, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U296: T30296
Paths: api/**, CasContract/**, tests/scenarios/laws/**, tests/scenarios/forms/**
Budget: 2h
Agent: standard
- [ ] T30296 id = "T30296"
    order = 444
    prerequisites = ["T38051"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover a smooth map’s Taylor data and check the integral of its derivative. Role: contract. Items: `smooth-maps.map`, `smooth-maps.derivative`, `smooth-maps.higher-derivatives`, `smooth-maps.exponential-and-trigonometric`, `smooth-maps.limit` (form: a limit as a registered function f: A → ℝ and a point a that is a real number, +∞ or −∞; a malformed one has a function without this point in the closure of its source), `smooth-maps.arctangent`, `smooth-maps.integral` (form: an integral as two real bounds and a registered real function; a malformed one has a function with another target), `smooth-maps.taylor`. The exported rows state the mathematics; the entries are in the category file [smooth-maps](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/smooth-maps.md). The value that stands in the bracket after an item needs a form of its own. Define it in `CasContract/Value.lean` with its encoder, decoder and round-trip check, describe it in `api/wire-examples.md` with one example, and write `tests/scenarios/forms/<item id>/accepted.json` and `malformed.json`; the second one breaks the condition that the bracket states. A map or a family is sent as a registered map or by its values on a finite index set, never as text of a program. Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `cas-peer run` accepts each `accepted.json` and prints `malformed` for each `malformed.json` below `tests/scenarios/forms/` of these items; `just test-commit` exits 0."

## Milestone v3.254: Compute the completion for the uniformity of a topological group
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `uniform-spaces.completion` (ℚ ↦ ℝ) from the public protocol. These obligations support the calculation “Compute the completion for the uniformity of a topological group”.
Inspect: Compare `api/obligations/uniform-spaces.completion.md` with `tests/scenarios/laws/uniform-spaces.completion/example.json`. Check the request, answer and admitted region against the reference implementation. Check `uniform-spaces.from-topological-group` (p-adic uniformity on ℤ from subgroups p^nℤ). Run every listed wire scenario.
Acceptance: just test-push

### Unit U400: T38052
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: weaker
- [ ] T38052 id = "T38052"
    order = 445
    prerequisites = ["dzackgarza/lean-categories#279:T30452", "dzackgarza/lean-categories#279:T30453"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.254. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.254, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U297: T30297
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
Agent: standard
- [ ] T30297 id = "T30297"
    order = 446
    prerequisites = ["T38052"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compute the completion for the uniformity of a topological group. Role: contract. Items: `uniform-spaces.uniform-space`, `uniform-spaces.limit`, `uniform-spaces.completion`, `uniform-spaces.from-topological-group`. The exported rows state the mathematics; the entries are in the category file [uniform-spaces](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/uniform-spaces.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.81: Detect summability and compare regrouped infinite sums and products
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `038.summable-families` (every family in ([0,∞],+) is summable) from the public protocol. These obligations support the calculation “Detect summability and compare regrouped infinite sums and products”.
Inspect: Compare `api/obligations/038.summable-families.md` with `tests/scenarios/laws/038.summable-families/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U298: T30298
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T30298 id = "T30298"
    order = 447
    prerequisites = ["dzackgarza/lean-categories#279:T30454", "dzackgarza/lean-categories#279:T30455", "dzackgarza/lean-categories#279:T30456", "dzackgarza/lean-categories#279:T30457"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.81. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.81, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U299: T30299
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.75h
Agent: standard
- [ ] T30299 id = "T30299"
    order = 448
    prerequisites = ["T30298"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to detect summability and compare regrouped infinite sums and products. Role: contract. Items: `038.topological-commutative-monoid`, `038.finite-biproduct`, `038.has-sum`, `038.summable-families`, `038.sum`, `038.locally-finite-family`, `038.power-series-object`. The exported rows state the mathematics; the entries are in the category file [038-hausdorff-topological-commutative-monoids](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/038-hausdorff-topological-commutative-monoids.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.461: Compute the adic completion of a topological ring and its quotients
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `topological-rings.topological-ring` (ℝ and ℚ_p with their usual topologies are topological rings) from the public protocol. These obligations support the calculation “Compute the adic completion of a topological ring and its quotients”.
Inspect: Compare `api/obligations/topological-rings.topological-ring.md` with `tests/scenarios/laws/topological-rings.topological-ring/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U513: T39105
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T39105 id = "T39105"
    order = 449
    prerequisites = ["dzackgarza/lean-categories#279:T30458", "dzackgarza/lean-categories#279:T30459"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.461. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.461, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U300: T30300
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T30300 id = "T30300"
    order = 450
    prerequisites = ["T39105"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compute the adic completion of a topological ring and its quotients. Role: contract. Items: `topological-rings.topological-ring`. The exported rows state the mathematics; the entries are in the category file [topological-rings](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/topological-rings.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.82: Separate closed sets and extend functions on a compactification
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `compact-hausdorff-spaces.one-point-compactification` (ℝ^n ↦ the n-sphere) from the public protocol. These obligations support the calculation “Separate closed sets and extend functions on a compactification”.
Inspect: Compare `api/obligations/compact-hausdorff-spaces.one-point-compactification.md` with `tests/scenarios/laws/compact-hausdorff-spaces.one-point-compactification/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U301: T30301
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T30301 id = "T30301"
    order = 451
    prerequisites = ["dzackgarza/lean-categories#279:T30460", "dzackgarza/lean-categories#279:T30461", "dzackgarza/lean-categories#279:T30462"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.82. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.82, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U302: T30302
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
Agent: standard
- [ ] T30302 id = "T30302"
    order = 452
    prerequisites = ["T30301"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to separate closed sets and extend functions on a compactification. Role: contract. Items: `compact-hausdorff-spaces.stone-cech`, `compact-hausdorff-spaces.one-point-compactification`, `compact-hausdorff-spaces.forget-to-uniform-spaces`. The exported rows state the mathematics; the entries are in the category file [compact-hausdorff-spaces](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/compact-hausdorff-spaces.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.255: Recover finite-distance components and the separation quotient of an extended pseudometric
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `extended-pseudometric-spaces.generated-pseudometric` (path graph 0–1–2 with unit weights: d(0,2) = 2) from the public protocol. These obligations support the calculation “Recover finite-distance components and the separation quotient of an extended pseudometric”.
Inspect: Compare `api/obligations/extended-pseudometric-spaces.generated-pseudometric.md` with `tests/scenarios/laws/extended-pseudometric-spaces.generated-pseudometric/example.json`. Check the request, answer and admitted region against the reference implementation. Check `extended-pseudometric-spaces.separation-quotient` (L^p seminorm functions modulo null functions), `extended-pseudometric-spaces.finite-components` (a graph with shortest-path distance: its connected components). Run every listed wire scenario.
Acceptance: just test-push

### Unit U401: T38053
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: weaker
- [ ] T38053 id = "T38053"
    order = 453
    prerequisites = ["dzackgarza/lean-categories#279:T30463", "dzackgarza/lean-categories#279:T30464", "dzackgarza/lean-categories#279:T30465", "dzackgarza/lean-categories#279:T30466"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.255. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.255, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U303: T30303
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
Agent: standard
- [ ] T30303 id = "T30303"
    order = 454
    prerequisites = ["T38053"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover finite-distance components and the separation quotient of an extended pseudometric (`extended-pseudometric-spaces.generated-pseudometric`). Role: contract. Items: `extended-pseudometric-spaces.extended-pseudometric-space`, `extended-pseudometric-spaces.generated-pseudometric`, `extended-pseudometric-spaces.nonexpansive-map`, `extended-pseudometric-spaces.to-uniform-spaces`, `extended-pseudometric-spaces.limit`, `extended-pseudometric-spaces.colimit`, `extended-pseudometric-spaces.tensor-and-hom`, `extended-pseudometric-spaces.separation-quotient`. The exported rows state the mathematics; the entries are in the category file [extended-pseudometric-spaces](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/extended-pseudometric-spaces.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U304: T30304
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T30304 id = "T30304"
    order = 455
    prerequisites = ["T38053", "T30303"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover finite-distance components and the separation quotient of an extended pseudometric (`extended-pseudometric-spaces.finite-components`). Role: contract. Items: `extended-pseudometric-spaces.finite-components`. The exported rows state the mathematics; the entries are in the category file [extended-pseudometric-spaces](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/extended-pseudometric-spaces.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.83: Compare metrics on a product by their open sets and Lipschitz maps
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `083.lipschitz-map` (Lip(x ↦ 3x on ℝ) = 3) from the public protocol. These obligations support the calculation “Compare metrics on a product by their open sets and Lipschitz maps”.
Inspect: Compare `api/obligations/083.lipschitz-map.md` with `tests/scenarios/laws/083.lipschitz-map/example.json`. Check the request, answer and admitted region against the reference implementation. Check `083.other-product-metrics` (ℝ² with d_2 is Euclidean). Run every listed wire scenario.
Acceptance: just test-push

### Unit U305: T30305
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T30305 id = "T30305"
    order = 456
    prerequisites = ["dzackgarza/lean-categories#279:T30467", "dzackgarza/lean-categories#279:T30468", "dzackgarza/lean-categories#279:T30469"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.83. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.83, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U306: T30306
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
Agent: standard
- [ ] T30306 id = "T30306"
    order = 457
    prerequisites = ["T30305"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compare metrics on a product by their open sets and Lipschitz maps. Role: contract. Items: `083.metric-space`, `083.dist`, `083.isometry`, `083.lipschitz-map`, `083.to-topological-spaces`, `083.balls`, `083.subspace`, `083.other-product-metrics`. The exported rows state the mathematics; the entries are in the category file [083-metric-spaces](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/083-metric-spaces.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.462: Recover a metric space from distance functions and compute Hausdorff distances
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `083.distance-to-subset` (d(0,[1,2]) = 1) from the public protocol. These obligations support the calculation “Recover a metric space from distance functions and compute Hausdorff distances”.
Inspect: Compare `api/obligations/083.distance-to-subset.md` with `tests/scenarios/laws/083.distance-to-subset/example.json`. Check the request, answer and admitted region against the reference implementation. Check `083.hausdorff-distance` (d_H({0},{0,1}) = 1), `083.kuratowski-embedding` (finite X with n points embeds in ℝ^n with max distance). Run every listed wire scenario.
Acceptance: just test-push

### Unit U514: T39106
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T39106 id = "T39106"
    order = 458
    prerequisites = ["dzackgarza/lean-categories#279:T39054", "dzackgarza/lean-categories#279:T30470", "dzackgarza/lean-categories#279:T30471"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.462. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.462, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U307: T30307
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.5h
Agent: standard
- [ ] T30307 id = "T30307"
    order = 459
    prerequisites = ["T39106", "T30306"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover a metric space from distance functions and compute Hausdorff distances. Role: contract. Items: `083.inductive-limit`, `083.distance-to-subset`, `083.hausdorff-distance`, `083.is-ultrametric`, `083.kuratowski-embedding`, `083.dimension`. The exported rows state the mathematics; the entries are in the category file [083-metric-spaces](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/083-metric-spaces.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.84: Find fixed points of contractions on completions and test total boundedness
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `complete-metric-spaces.completion` (ℚ ↦ ℝ and ℤ with the p-adic distance ↦ ℤ_p) from the public protocol. These obligations support the calculation “Find fixed points of contractions on completions and test total boundedness”.
Inspect: Compare `api/obligations/complete-metric-spaces.completion.md` with `tests/scenarios/laws/complete-metric-spaces.completion/example.json`. Check the request, answer and admitted region against the reference implementation. Check `083.is-totally-bounded` ((0,1)). Run every listed wire scenario.
Acceptance: just test-push

### Unit U308: T30308
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T30308 id = "T30308"
    order = 460
    prerequisites = ["dzackgarza/lean-categories#279:T30472", "dzackgarza/lean-categories#279:T30473", "dzackgarza/lean-categories#279:T30474", "dzackgarza/lean-categories#279:T30475"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.84. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.84, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U309: T30309
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
Agent: standard
- [ ] T30309 id = "T30309"
    order = 461
    prerequisites = ["T30308"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to find fixed points of contractions on completions and test total boundedness (`complete-metric-spaces.completion`). Role: contract. Items: `complete-metric-spaces.is-complete`, `complete-metric-spaces.completion`, `complete-metric-spaces.polish`, `complete-metric-spaces.inverse-limit`. The exported rows state the mathematics; the entries are in the category file [complete-metric-spaces](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/complete-metric-spaces.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U310: T30310
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T30310 id = "T30310"
    order = 462
    prerequisites = ["T30308", "T30307"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to find fixed points of contractions on completions and test total boundedness (`083.is-totally-bounded`). Role: contract. Items: `083.is-totally-bounded`. The exported rows state the mathematics; the entries are in the category file [083-metric-spaces](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/083-metric-spaces.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.256: Compute kernels and distances of Berkovich seminorms
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `berkovich-spaces.points` (Gauss point ζ(0,1): type II) from the public protocol. These obligations support the calculation “Compute kernels and distances of Berkovich seminorms”.
Inspect: Compare `api/obligations/berkovich-spaces.points.md` with `tests/scenarios/laws/berkovich-spaces.points/example.json`. Check the request, answer and admitted region against the reference implementation. Check `berkovich-spaces.kernels` (x, y ∈ K: δ(x,y)_∞ = |x−y|), `berkovich-spaces.metrics` (ρ(ζ(0,1),ζ(0,1/p)) = 1). Run every listed wire scenario.
Acceptance: just test-push

### Unit U402: T38054
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: weaker
- [ ] T38054 id = "T38054"
    order = 463
    prerequisites = ["dzackgarza/lean-categories#279:T30476", "dzackgarza/lean-categories#279:T30477"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.256. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.256, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U311: T30311
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.5h
Agent: standard
- [ ] T30311 id = "T30311"
    order = 464
    prerequisites = ["T38054"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compute kernels and distances of Berkovich seminorms. Role: contract. Items: `berkovich-spaces.seminorm-space`, `berkovich-spaces.points`, `berkovich-spaces.order-and-join`, `berkovich-spaces.kernels`, `berkovich-spaces.metrics`, `berkovich-spaces.to-topological-spaces`. The exported rows state the mathematics; the entries are in the category file [berkovich-spaces](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/berkovich-spaces.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.85: Enclose real functions and certify roots and integrals with rounding error bounds
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `real-enclosures.elementary-functions` (exp([0,1]) ⊆ [1,2.7183]) from the public protocol. These obligations support the calculation “Enclose real functions and certify roots and integrals with rounding error bounds”.
Inspect: Compare `api/obligations/real-enclosures.elementary-functions.md` with `tests/scenarios/laws/real-enclosures.elementary-functions/example.json`. Check the request, answer and admitted region against the reference implementation. Check `real-enclosures.verified-root` (x²−2 on [1,2] has one certified root), `ordered-fields.elementary-functions` (log_2(8)=3 exactly, Γ(5)=24, exp(1)∈[2.718,2.719]). Run every listed wire scenario.
Acceptance: just test-push

### Unit U312: T30312
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T30312 id = "T30312"
    order = 465
    prerequisites = ["dzackgarza/lean-categories#279:T30478", "dzackgarza/lean-categories#279:T30479", "dzackgarza/lean-categories#279:T30480", "dzackgarza/lean-categories#279:T30481", "dzackgarza/lean-categories#279:T30482"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.85. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.85, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U313: T30313
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
Agent: standard
- [ ] T30313 id = "T30313"
    order = 466
    prerequisites = ["T30312"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to enclose real functions and certify roots and integrals with rounding error bounds (`real-enclosures.elementary-functions`). Role: contract. Items: `real-enclosures.enclosure`, `real-enclosures.extension`, `real-enclosures.arithmetic`, `real-enclosures.set-operations`, `real-enclosures.measures`, `real-enclosures.decided-values`, `real-enclosures.elementary-functions`, `real-enclosures.verified-root`. The exported rows state the mathematics; the entries are in the category file [real-enclosures](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/real-enclosures.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U314: T30314
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
Agent: standard
- [ ] T30314 id = "T30314"
    order = 467
    prerequisites = ["T30312", "T30313"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to enclose real functions and certify roots and integrals with rounding error bounds (`real-enclosures.verified-integral`). Role: contract. Items: `real-enclosures.verified-integral`, `real-enclosures.limit-of-enclosures`. The exported rows state the mathematics; the entries are in the category file [real-enclosures](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/real-enclosures.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U315: T30315
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T30315 id = "T30315"
    order = 468
    prerequisites = ["T30312", "T30138"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to enclose real functions and certify roots and integrals with rounding error bounds (`ordered-fields.elementary-functions`). Role: contract. Items: `ordered-fields.elementary-functions`. The exported rows state the mathematics; the entries are in the category file [ordered-fields](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/ordered-fields.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.257: Recover a Boolean algebra as the clopens of its Stone space
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `stone-spaces.clopens` (Clop(ℝ) = {0,1}) from the public protocol. These obligations support the calculation “Recover a Boolean algebra as the clopens of its Stone space”.
Inspect: Compare `api/obligations/stone-spaces.clopens.md` with `tests/scenarios/laws/stone-spaces.clopens/example.json`. Check the request, answer and admitted region against the reference implementation. Check `007.stone-duality` (St(finite–cofinite algebra of ℕ) = one-point compactification of ℕ). Run every listed wire scenario.
Acceptance: just test-push

### Unit U403: T38055
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: weaker
- [ ] T38055 id = "T38055"
    order = 469
    prerequisites = ["dzackgarza/lean-categories#279:T30483", "dzackgarza/lean-categories#279:T30484", "dzackgarza/lean-categories#279:T30485"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.257. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.257, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U316: T30316
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
Agent: standard
- [ ] T30316 id = "T30316"
    order = 470
    prerequisites = ["T38055"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover a Boolean algebra as the clopens of its Stone space (`stone-spaces.clopens`). Role: contract. Items: `stone-spaces.stone-space`, `stone-spaces.clopens`. The exported rows state the mathematics; the entries are in the category file [stone-spaces](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/stone-spaces.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U317: T30317
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T30317 id = "T30317"
    order = 471
    prerequisites = ["T38055", "T30038"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover a Boolean algebra as the clopens of its Stone space (`007.stone-duality`). Role: contract. Items: `007.stone-duality`. The exported rows state the mathematics; the entries are in the category file [007-boolean-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/007-boolean-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.258: Complete a valued field and construct a local extension of prescribed degree
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `valued-fields.completion` ((ℚ,v_p) gives ℚ_p with residue field F_p) from the public protocol. These obligations support the calculation “Complete a valued field and construct a local extension of prescribed degree”.
Inspect: Compare `api/obligations/valued-fields.completion.md` with `tests/scenarios/laws/valued-fields.completion/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U404: T38056
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: weaker
- [ ] T38056 id = "T38056"
    order = 472
    prerequisites = ["dzackgarza/lean-categories#279:T30444", "dzackgarza/lean-categories#279:T30486"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.258. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.258, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U318: T30318
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T30318 id = "T30318"
    order = 473
    prerequisites = ["T38056", "T30124"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to complete a valued field and construct a local extension of prescribed degree. Role: contract. Items: `valued-fields.completion`. The exported rows state the mathematics; the entries are in the category file [valued-fields](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/valued-fields.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.87: Recover the dual of a rational cone from its generators
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `rational-cones.from-generators` (cone{(1,0),(1,1),(0,1)} = first quadrant) from the public protocol. These obligations support the calculation “Recover the dual of a rational cone from its generators”.
Inspect: Compare `api/obligations/rational-cones.from-generators.md` with `tests/scenarios/laws/rational-cones.from-generators/example.json`. Check the request, answer and admitted region against the reference implementation. Check `rational-cones.dual` (Quadrant is self-dual). Run every listed wire scenario.
Acceptance: just test-push

### Unit U319: T30319
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T30319 id = "T30319"
    order = 474
    prerequisites = ["dzackgarza/lean-categories#279:T30487"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.87. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.87, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U320: T30320
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
Agent: standard
- [ ] T30320 id = "T30320"
    order = 475
    prerequisites = ["T30319"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover the dual of a rational cone from its generators. Role: contract. Items: `rational-cones.from-generators`, `rational-cones.dual`. The exported rows state the mathematics; the entries are in the category file [rational-cones](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/rational-cones.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.259: Recover an affine scheme from its global sections and compare its points
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `036.spec-gamma` (Hom(X,Spec ℤ[t]) ≅ Γ(X)) from the public protocol. These obligations support the calculation “Recover an affine scheme from its global sections and compare its points”.
Inspect: Compare `api/obligations/036.spec-gamma.md` with `tests/scenarios/laws/036.spec-gamma/example.json`. Check the request, answer and admitted region against the reference implementation. Check `036.closed-points` (Closed points of 𝔸¹_ℝ: ℝ ⊔ upper half plane), `036.functor-of-points` (h_{𝔾_m}(R) = R^×). Run every listed wire scenario.
Acceptance: just test-push

### Unit U405: T38057
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: weaker
- [ ] T38057 id = "T38057"
    order = 476
    prerequisites = ["dzackgarza/lean-categories#279:T30488", "dzackgarza/lean-categories#279:T30489", "dzackgarza/lean-categories#279:T30490"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.259. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.259, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U321: T30321
Paths: api/**, CasContract/**, tests/scenarios/laws/**, tests/scenarios/forms/**
Budget: 2h
Agent: standard
- [ ] T30321 id = "T30321"
    order = 477
    prerequisites = ["T38057"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover an affine scheme from its global sections and compare its points. Role: contract. Items: `036.spec`, `036.global-sections`, `036.spec-gamma`, `036.is-affine`, `036.underlying-space`, `036.point`, `036.closed-points` (form: a point x of a scheme X as the open affine set with the prime ideal of its ring that x stands for, with its residue field κ(x); the map Spec κ(x) → X can stand in the place of any map; a malformed point has an ideal of another ring; this is the last form of issue #14 of this repository, which is closed with links to all of them), `036.functor-of-points`. The exported rows state the mathematics; the entries are in the category file [036-schemes](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/036-schemes.md). The value that stands in the bracket after an item needs a form of its own. Define it in `CasContract/Value.lean` with its encoder, decoder and round-trip check, describe it in `api/wire-examples.md` with one example, and write `tests/scenarios/forms/<item id>/accepted.json` and `malformed.json`; the second one breaks the condition that the bracket states. A map or a family is sent as a registered map or by its values on a finite index set, never as text of a program. Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `cas-peer run` accepts each `accepted.json` and prints `malformed` for each `malformed.json` below `tests/scenarios/forms/` of these items; `just test-commit` exits 0."

## Milestone v3.463: Glue schemes along opens and compute scheme images and reductions
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `036.glue` (Two copies of 𝔸¹ along t ↦ t⁻¹ give ℙ¹) from the public protocol. These obligations support the calculation “Glue schemes along opens and compute scheme images and reductions”.
Inspect: Compare `api/obligations/036.glue.md` with `tests/scenarios/laws/036.glue/example.json`. Check the request, answer and admitted region against the reference implementation. Check `036.fibre-product` ({x=0}×_{𝔸²}{x²=y} = Spec k[y]/(y)), `036.reduced` ((Spec k[x]/x²)_red = Spec k). Run every listed wire scenario.
Acceptance: just test-push

### Unit U515: T39107
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T39107 id = "T39107"
    order = 478
    prerequisites = ["dzackgarza/lean-categories#279:T39055", "dzackgarza/lean-categories#279:T30491", "dzackgarza/lean-categories#279:T30492"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.463. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.463, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U322: T30322
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.75h
Agent: standard
- [ ] T30322 id = "T30322"
    order = 479
    prerequisites = ["T39107", "T30321"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to glue schemes along opens and compute scheme images and reductions. Role: contract. Items: `036.open-subscheme`, `036.quasi-compact`, `036.glue`, `036.fibre-product`, `036.closed-subscheme`, `036.scheme-image`, `036.reduced`. The exported rows state the mathematics; the entries are in the category file [036-schemes](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/036-schemes.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.88: Distinguish connectedness, irreducibility and regularity on a union of components
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `036.components` (V(xy) has 2 components and is connected) from the public protocol. These obligations support the calculation “Distinguish connectedness, irreducibility and regularity on a union of components”.
Inspect: Compare `api/obligations/036.components.md` with `tests/scenarios/laws/036.components/example.json`. Check the request, answer and admitted region against the reference implementation. Check `036.integral` (𝔸^n over a domain is integral), `036.regular` (y² = x³ is singular at 0 with dim T_0 = 2). Run every listed wire scenario.
Acceptance: just test-push

### Unit U323: T30323
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T30323 id = "T30323"
    order = 480
    prerequisites = ["dzackgarza/lean-categories#279:T30493", "dzackgarza/lean-categories#279:T30494"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.88. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.88, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U324: T30324
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.75h
Agent: standard
- [ ] T30324 id = "T30324"
    order = 481
    prerequisites = ["T30323", "T30322"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to distinguish connectedness, irreducibility and regularity on a union of components. Role: contract. Items: `036.components`, `036.dimension`, `036.integral`, `036.noetherian`, `036.normal`, `036.regular`, `036.proj`. The exported rows state the mathematics; the entries are in the category file [036-schemes](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/036-schemes.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.89: Recover a quasicoherent sheaf and its support from a module and its annihilator
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `quasicoherent-sheaves.support-and-annihilator` (Supp (R/I)~ = V(I)) from the public protocol. These obligations support the calculation “Recover a quasicoherent sheaf and its support from a module and its annihilator”.
Inspect: Compare `api/obligations/quasicoherent-sheaves.support-and-annihilator.md` with `tests/scenarios/laws/quasicoherent-sheaves.support-and-annihilator/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U325: T30325
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T30325 id = "T30325"
    order = 482
    prerequisites = ["dzackgarza/lean-categories#279:T30495", "dzackgarza/lean-categories#279:T30496", "dzackgarza/lean-categories#279:T30497", "dzackgarza/lean-categories#279:T30498"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.89. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.89, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U326: T30326
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
Agent: standard
- [ ] T30326 id = "T30326"
    order = 483
    prerequisites = ["T30325"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover a quasicoherent sheaf and its support from a module and its annihilator. Role: contract. Items: `quasicoherent-sheaves.module`, `quasicoherent-sheaves.quasi-coherent`, `quasicoherent-sheaves.pullback`, `quasicoherent-sheaves.cohomology`, `quasicoherent-sheaves.differentials`, `quasicoherent-sheaves.locally-free`, `quasicoherent-sheaves.sheaf-hom-and-ext`, `quasicoherent-sheaves.support-and-annihilator`. The exported rows state the mathematics; the entries are in the category file [quasicoherent-sheaves](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/quasicoherent-sheaves.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.464: Compute duals and cohomology of sheaf twists by Serre duality
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `quasicoherent-sheaves.twist` (h⁰(ℙ^n,O(m)) = C(n+m,n) for m ≥ 0) from the public protocol. These obligations support the calculation “Compute duals and cohomology of sheaf twists by Serre duality”.
Inspect: Compare `api/obligations/quasicoherent-sheaves.twist.md` with `tests/scenarios/laws/quasicoherent-sheaves.twist/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U516: T39108
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T39108 id = "T39108"
    order = 484
    prerequisites = ["dzackgarza/lean-categories#279:T39056", "dzackgarza/lean-categories#279:T30499"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.464. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.464, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U327: T30327
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
Agent: standard
- [ ] T30327 id = "T30327"
    order = 485
    prerequisites = ["T39108", "T30326"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compute duals and cohomology of sheaf twists by Serre duality. Role: contract. Items: `quasicoherent-sheaves.reflexive`, `quasicoherent-sheaves.dualizing`, `quasicoherent-sheaves.twist`, `quasicoherent-sheaves.regularity`. The exported rows state the mathematics; the entries are in the category file [quasicoherent-sheaves](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/quasicoherent-sheaves.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.90: Recover the fibres of an affine family by base change on its coordinate algebra
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `037.affine-antiequivalence` (Aut_R(𝔸¹_R) = Aut_R(R[x])^op; for R a domain x ↦ ux+c) from the public protocol. These obligations support the calculation “Recover the fibres of an affine family by base change on its coordinate algebra”.
Inspect: Compare `api/obligations/037.affine-antiequivalence.md` with `tests/scenarios/laws/037.affine-antiequivalence/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U328: T30328
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T30328 id = "T30328"
    order = 486
    prerequisites = ["dzackgarza/lean-categories#279:T30500", "dzackgarza/lean-categories#279:T30501", "dzackgarza/lean-categories#279:T30502"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.90. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.90, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U329: T30329
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.5h
Agent: standard
- [ ] T30329 id = "T30329"
    order = 487
    prerequisites = ["T30328"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover the fibres of an affine family by base change on its coordinate algebra. Role: contract. Items: `037.over`, `037.affine-morphism`, `037.affine-antiequivalence`, `037.affine-space`, `037.base-change`, `037.section`. The exported rows state the mathematics; the entries are in the category file [037-schemes-over-ring](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/037-schemes-over-ring.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.465: Test flatness, smoothness and étaleness in a family after base change
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `037.flat` (xy = t over k[t] is flat) from the public protocol. These obligations support the calculation “Test flatness, smoothness and étaleness in a family after base change”.
Inspect: Compare `api/obligations/037.flat.md` with `tests/scenarios/laws/037.flat/example.json`. Check the request, answer and admitted region against the reference implementation. Check `037.etale` (Spec K_1 → Spec K for finite separable K_1/K), `037.cover-and-family` (Spec ℤ[i] → Spec ℤ: degree 2, ramified at 2). Run every listed wire scenario.
Acceptance: just test-push

### Unit U517: T39109
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T39109 id = "T39109"
    order = 488
    prerequisites = ["dzackgarza/lean-categories#279:T30503", "dzackgarza/lean-categories#279:T30504"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.465. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.465, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U455: T39047
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
Agent: standard
- [ ] T39047 id = "T39047"
    order = 489
    prerequisites = ["T39109", "T30329"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to test flatness, smoothness and étaleness in a family after base change (`037.finite-type`). Role: contract. Items: `037.finite-type`, `037.separated`. The exported rows state the mathematics; the entries are in the category file [037-schemes-over-ring](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/037-schemes-over-ring.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U330: T30330
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.75h
Agent: standard
- [ ] T30330 id = "T30330"
    order = 490
    prerequisites = ["T39109", "T39047"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to test flatness, smoothness and étaleness in a family after base change (`037.flat`). Role: contract. Items: `037.proper`, `037.finite`, `037.flat`, `037.smooth`, `037.etale`, `037.cover-and-family`, `037.hom-scheme`. The exported rows state the mathematics; the entries are in the category file [037-schemes-over-ring](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/037-schemes-over-ring.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.91: Compute Frobenius and a finite quotient of a group scheme
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `037.finite-quotient` (𝔸²/±1 = V(xz−y²) over a field of characteristic ≠ 2) from the public protocol. These obligations support the calculation “Compute Frobenius and a finite quotient of a group scheme”.
Inspect: Compare `api/obligations/037.finite-quotient.md` with `tests/scenarios/laws/037.finite-quotient/example.json`. Check the request, answer and admitted region against the reference implementation. Check `037.frobenius` (On 𝔸¹: x ↦ x^p). Run every listed wire scenario.
Acceptance: just test-push

### Unit U331: T30331
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T30331 id = "T30331"
    order = 491
    prerequisites = ["dzackgarza/lean-categories#279:T30505"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.91. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.91, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U332: T30332
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
Agent: standard
- [ ] T30332 id = "T30332"
    order = 492
    prerequisites = ["T30331", "T30330"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compute Frobenius and a finite quotient of a group scheme. Role: contract. Items: `037.group-scheme`, `037.finite-quotient`, `037.frobenius`. The exported rows state the mathematics; the entries are in the category file [037-schemes-over-ring](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/037-schemes-over-ring.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.260: Construct a cyclic cover from a divisor and compute intersection numbers of its line bundle
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `divisors-line-bundles.cartier-to-line-bundle` (O(H) = O(1)) from the public protocol. These obligations support the calculation “Construct a cyclic cover from a divisor and compute intersection numbers of its line bundle”.
Inspect: Compare `api/obligations/divisors-line-bundles.cartier-to-line-bundle.md` with `tests/scenarios/laws/divisors-line-bundles.cartier-to-line-bundle/example.json`. Check the request, answer and admitted region against the reference implementation. Check `divisors-line-bundles.intersection-number` (Bézout: degrees multiply on ℙ^n), `divisors-line-bundles.cyclic-cover` (Double plane branched on a sextic: K3). Run every listed wire scenario.
Acceptance: just test-push

### Unit U406: T38058
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: weaker
- [ ] T38058 id = "T38058"
    order = 493
    prerequisites = ["dzackgarza/lean-categories#279:T30506", "dzackgarza/lean-categories#279:T30507", "dzackgarza/lean-categories#279:T30508", "dzackgarza/lean-categories#279:T30509", "dzackgarza/lean-categories#279:T30510"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.260. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.260, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U333: T30333
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
Agent: standard
- [ ] T30333 id = "T30333"
    order = 494
    prerequisites = ["T38058"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to construct a cyclic cover from a divisor and compute intersection numbers of its line bundle (`divisors-line-bundles.cartier-to-line-bundle`). Role: contract. Items: `divisors-line-bundles.line-bundle`, `divisors-line-bundles.weil`, `divisors-line-bundles.cartier`, `divisors-line-bundles.cartier-to-line-bundle`, `divisors-line-bundles.cartier-to-weil`, `divisors-line-bundles.q-divisor`, `divisors-line-bundles.linear-system`, `divisors-line-bundles.intersection-number`. The exported rows state the mathematics; the entries are in the category file [divisors-line-bundles](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/divisors-line-bundles.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U334: T30334
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
Agent: standard
- [ ] T30334 id = "T30334"
    order = 495
    prerequisites = ["T38058", "T30333"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to construct a cyclic cover from a divisor and compute intersection numbers of its line bundle (`divisors-line-bundles.cyclic-cover`). Role: contract. Items: `divisors-line-bundles.positivity`, `divisors-line-bundles.numerical-group`, `divisors-line-bundles.chow-ring`, `divisors-line-bundles.cyclic-cover`. The exported rows state the mathematics; the entries are in the category file [divisors-line-bundles](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/divisors-line-bundles.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.92: Compare a variety with a blowup and a resolution by their rational maps
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `036.blow-up` (Bl_0𝔸² has E ≅ ℙ¹, E² = −1) from the public protocol. These obligations support the calculation “Compare a variety with a blowup and a resolution by their rational maps”.
Inspect: Compare `api/obligations/036.blow-up.md` with `tests/scenarios/laws/036.blow-up/example.json`. Check the request, answer and admitted region against the reference implementation. Check `algebraic-varieties.birational` (A smooth quadric with a k-point is rational), `algebraic-varieties.resolution` (Cusp: three blow-ups for normal crossings). Run every listed wire scenario.
Acceptance: just test-push

### Unit U335: T30335
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T30335 id = "T30335"
    order = 496
    prerequisites = ["dzackgarza/lean-categories#279:T30511", "dzackgarza/lean-categories#279:T30512", "dzackgarza/lean-categories#279:T30513", "dzackgarza/lean-categories#279:T30514"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.92. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.92, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U336: T30336
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
Agent: standard
- [ ] T30336 id = "T30336"
    order = 497
    prerequisites = ["T30335", "T30324"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compare a variety with a blowup and a resolution by their rational maps (`036.blow-up`). Role: contract. Items: `036.blow-up`, `036.etale-topology`. The exported rows state the mathematics; the entries are in the category file [036-schemes](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/036-schemes.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U337: T30337
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.75h
Agent: standard
- [ ] T30337 id = "T30337"
    order = 498
    prerequisites = ["T30335"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compare a variety with a blowup and a resolution by their rational maps (`algebraic-varieties.birational`). Role: contract. Items: `algebraic-varieties.variety`, `algebraic-varieties.rational-map`, `algebraic-varieties.function-field`, `algebraic-varieties.birational`, `algebraic-varieties.resolution`, `algebraic-varieties.plurigenera`, `algebraic-varieties.rational-connected`. The exported rows state the mathematics; the entries are in the category file [algebraic-varieties](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/algebraic-varieties.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.93: Recover a projective subscheme and its Hilbert polynomial from homogeneous equations
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `embedded-projective-schemes.hilbert-polynomial` (Plane curve of degree d: dm+1−(d−1)(d−2)/2) from the public protocol. These obligations support the calculation “Recover a projective subscheme and its Hilbert polynomial from homogeneous equations”.
Inspect: Compare `api/obligations/embedded-projective-schemes.hilbert-polynomial.md` with `tests/scenarios/laws/embedded-projective-schemes.hilbert-polynomial/example.json`. Check the request, answer and admitted region against the reference implementation. Check `embedded-projective-schemes.hyperplane-sections` (The dual of a smooth conic is a smooth conic (char ≠ 2)). Run every listed wire scenario.
Acceptance: just test-push

### Unit U338: T30338
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T30338 id = "T30338"
    order = 499
    prerequisites = ["dzackgarza/lean-categories#279:T30515", "dzackgarza/lean-categories#279:T30516", "dzackgarza/lean-categories#279:T30517", "dzackgarza/lean-categories#279:T30518", "dzackgarza/lean-categories#279:T30519"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.93. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.93, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U339: T30339
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
Agent: standard
- [ ] T30339 id = "T30339"
    order = 500
    prerequisites = ["T30338"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover a projective subscheme and its Hilbert polynomial from homogeneous equations (`embedded-projective-schemes.hilbert-polynomial`). Role: contract. Items: `embedded-projective-schemes.subscheme`, `embedded-projective-schemes.homogeneous-ring`, `embedded-projective-schemes.points`, `embedded-projective-schemes.height`, `embedded-projective-schemes.morphism`, `embedded-projective-schemes.hilbert-polynomial`, `embedded-projective-schemes.segre`, `embedded-projective-schemes.veronese`. The exported rows state the mathematics; the entries are in the category file [embedded-projective-schemes](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/embedded-projective-schemes.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U340: T30340
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.25h
Agent: standard
- [ ] T30340 id = "T30340"
    order = 501
    prerequisites = ["T30338", "T30339"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover a projective subscheme and its Hilbert polynomial from homogeneous equations (`embedded-projective-schemes.hyperplane-sections`). Role: contract. Items: `embedded-projective-schemes.weighted`, `embedded-projective-schemes.grassmannian`, `embedded-projective-schemes.hyperplane-sections`, `embedded-projective-schemes.projective-equivalence`, `embedded-projective-schemes.point-count`. The exported rows state the mathematics; the entries are in the category file [embedded-projective-schemes](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/embedded-projective-schemes.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.94: Compare affine patches, tangent cones and the projective closure of an embedded scheme
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `embedded-affine-schemes.coordinate-ring` (For V(xy−1): R[x,x⁻¹]) from the public protocol. These obligations support the calculation “Compare affine patches, tangent cones and the projective closure of an embedded scheme”.
Inspect: Compare `api/obligations/embedded-affine-schemes.coordinate-ring.md` with `tests/scenarios/laws/embedded-affine-schemes.coordinate-ring/example.json`. Check the request, answer and admitted region against the reference implementation. Check `embedded-affine-schemes.tangent-cone` (y² = x³ at 0 (char 0): cone y² = 0, multiplicity 2, μ = 2), `embedded-affine-schemes.projective-closure` (y = x² has closure yz = x² in ℙ²). Run every listed wire scenario.
Acceptance: just test-push

### Unit U341: T30341
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T30341 id = "T30341"
    order = 502
    prerequisites = ["dzackgarza/lean-categories#279:T30520", "dzackgarza/lean-categories#279:T30521", "dzackgarza/lean-categories#279:T30522", "dzackgarza/lean-categories#279:T30523", "dzackgarza/lean-categories#279:T30524"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.94. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.94, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U342: T30342
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
Agent: standard
- [ ] T30342 id = "T30342"
    order = 503
    prerequisites = ["T30341"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compare affine patches, tangent cones and the projective closure of an embedded scheme (`embedded-affine-schemes.coordinate-ring`). Role: contract. Items: `embedded-affine-schemes.subscheme`, `embedded-affine-schemes.coordinate-ring`, `embedded-affine-schemes.morphism`, `embedded-affine-schemes.points`, `embedded-affine-schemes.jacobian`, `embedded-affine-schemes.tangent-cone`, `embedded-affine-schemes.decomposition`, `embedded-affine-schemes.projective-closure`. The exported rows state the mathematics; the entries are in the category file [embedded-affine-schemes](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/embedded-affine-schemes.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U343: T30343
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T30343 id = "T30343"
    order = 504
    prerequisites = ["T30341", "T30340"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compare affine patches, tangent cones and the projective closure of an embedded scheme (`embedded-projective-schemes.affine-patches`). Role: contract. Items: `embedded-projective-schemes.affine-patches`. The exported rows state the mathematics; the entries are in the category file [embedded-projective-schemes](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/embedded-projective-schemes.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.261: Compare sheaf cohomology under direct image with the Riemann–Roch calculation
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `quasicoherent-sheaves.higher-direct-image` (Bl_0𝔸²: R¹f_*O = 0) from the public protocol. These obligations support the calculation “Compare sheaf cohomology under direct image with the Riemann–Roch calculation”.
Inspect: Compare `api/obligations/quasicoherent-sheaves.higher-direct-image.md` with `tests/scenarios/laws/quasicoherent-sheaves.higher-direct-image/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U407: T38059
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: weaker
- [ ] T38059 id = "T38059"
    order = 505
    prerequisites = ["dzackgarza/lean-categories#279:T30525", "dzackgarza/lean-categories#279:T30526"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.261. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.261, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U344: T30344
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
Agent: standard
- [ ] T30344 id = "T30344"
    order = 506
    prerequisites = ["T38059", "T30327"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compare sheaf cohomology under direct image with the Riemann–Roch calculation. Role: contract. Items: `quasicoherent-sheaves.higher-direct-image`, `quasicoherent-sheaves.quot-and-hilbert`. The exported rows state the mathematics; the entries are in the category file [quasicoherent-sheaves](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/quasicoherent-sheaves.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.262: Compute a rational map on the Berkovich projective line
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `berkovich-spaces.projective-line` (ζ(0,p) ↦ ζ(0,1/p)) from the public protocol. These obligations support the calculation “Compute a rational map on the Berkovich projective line”.
Inspect: Compare `api/obligations/berkovich-spaces.projective-line.md` with `tests/scenarios/laws/berkovich-spaces.projective-line/example.json`. Check the request, answer and admitted region against the reference implementation. Check `berkovich-spaces.rational-action` (z ↦ z² with p ≠ 2: ζ(1,r) ↦ ζ(1,r) for r < 1). Run every listed wire scenario.
Acceptance: just test-push

### Unit U408: T38060
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: weaker
- [ ] T38060 id = "T38060"
    order = 507
    prerequisites = ["dzackgarza/lean-categories#279:T30527"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.262. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.262, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U345: T30345
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
Agent: standard
- [ ] T30345 id = "T30345"
    order = 508
    prerequisites = ["T38060", "T30311"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compute a rational map on the Berkovich projective line. Role: contract. Items: `berkovich-spaces.projective-line`, `berkovich-spaces.rational-action`. The exported rows state the mathematics; the entries are in the category file [berkovich-spaces](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/berkovich-spaces.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.118: Determine the requests and expected replies for nine additions from the public contract
Deliverable: Obligation pages and wire scenarios for quandles, commuting pairs, Heisenberg groups, central involutions, comparisons of squares, double covers, two presentations of ℤ[√2], indices of disjoint families and lifts of homomorphisms.
Inspect: `cat tests/scenarios/additions/heisenberg.json` holds the request for (1,0,0) · (0,1,0) in the Heisenberg group modulo 2 with the reply (1,1,1); `git diff --stat` between this revision and the one of `baseline-v3` in cas-dsl lists files below `api/` and `tests/` and the two files of the revision only.
Acceptance: just test-ci

### Unit U346: T502
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.5h
Agent: weaker
- [ ] T502 id = "T502"
    order = 509
    prerequisites = ["dzackgarza/lean-categories#30:T616", "dzackgarza/lean-cas-dsl-leaf-contracts#16:T011"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Export the nine formal additions at one pinned revision without changing CasContract. Role: integration. Agent: weaker. Proves: the public obligation pages and primitive or derived addresses for all nine additions are available to an independent scenario author. Full text: [records/V3-BASE.md](records/V3-BASE.md), section T502."
    acceptance = "- `just check-export` exits 0.\n- `git diff --name-only HEAD~1 -- CasContract | wc -l` prints `0`."

### Unit U347: T503
Paths: tests/scenarios/additions/**
Budget: 2h
Agent: frontier
- [ ] T503 id = "T503"
    order = 510
    prerequisites = ["T502"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Author nine independent wire scenarios from the public obligation pages, including the specified positive values and invalid cases, without changing the exported interface or contract library. Role: contract. Agent: frontier. Proves: each addition has a runnable public request and expected result, including derived calls expressed through existing operations. Full text: [records/V3-BASE.md](records/V3-BASE.md), section T503."
    acceptance = "- `ls tests/scenarios/additions | wc -l` prints `9`.\n- The reference leaf passes all nine addition scenarios.\n- `git diff --name-only HEAD~1 -- CasContract | wc -l` prints `0`."

### Unit U348: T501
Paths: api/**, tests/scenarios/additions/**, docs/releases/additions-v3.md
Budget: 0.5h
Agent: weaker
- [ ] T501 id = "T501"
    order = 511
    prerequisites = ["T502", "T503"]
    requirements = ["FR-001", "FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Independently qualify and document the nine additions against the pinned public export and the reference leaf. Role: integration. Agent: weaker. Proves: new mathematics is published to the leaves without a change of the contract library. The original T501 acceptance remains the milestone's final check. Full text: [records/V3-BASE.md](records/V3-BASE.md), section T501."
    acceptance = "- `just test-ci` exits with status 0.\n- `ls tests/scenarios/additions | wc -l` prints `9`.\n- `git diff --name-only HEAD~1 -- CasContract | wc -l` prints `0`."

<!-- itree-task-document:v1:end -->
