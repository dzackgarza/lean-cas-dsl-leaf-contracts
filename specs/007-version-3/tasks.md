# Tasks for [Version 3: contract of algebras, presented groups, commutative algebra, topology, geometry](https://github.com/dzackgarza/lean-cas-dsl-leaf-contracts/issues/21)

The tasks below are the authority for the work of this feature. The first list was produced by `scripts/plan_versions.py` of cas-dsl from the category catalogue and from the records in [records/](records/). Boxes and evidence are changed by the workflow only; ids are never reused. The [roadmap](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/roadmap.md) lists the milestones of all versions, and [plan/milestones.tsv](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/plan/milestones.tsv) has one row for each milestone with its title, its features and its task counts. The repository is pushed after the last task of each `## Milestone` section, when `just test-push` has passed, and at no other point.

<!-- itree-task-document:v1:start -->
## Milestone v3.3: Infinite sets (1 of 2); Subquotients of sets; Sets with a chosen retraction (1 of 2)
Deliverable: the obligation pages and the wire scenarios of 9 obligations of `infinite-sets`, `subquotients-sets` and `retracts-sets`
Inspect: open `api/obligations/infinite-sets.is-infinite.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/infinite-sets.is-infinite/example.json` holds the request and the answer of the example: the set of primes is infinite
Acceptance: just test-push

### Unit 1: T30001
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T30001 id = "T30001"
    order = 0
    prerequisites = ["dzackgarza/lean-categories#279:T30001", "dzackgarza/lean-categories#279:T30004", "dzackgarza/lean-categories#279:T30006"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.3. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.3, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 2: T30002
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T30002 id = "T30002"
    order = 1
    prerequisites = ["T30001"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Infinite sets (infinite-sets). Role: contract. Items: `infinite-sets.is-infinite`, `infinite-sets.absorb`. The exported rows state the mathematics; the entries are in the category file [infinite-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/infinite-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 3: T30003
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.25h
- [ ] T30003 id = "T30003"
    order = 2
    prerequisites = ["T30002"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Subquotients of sets (subquotients-sets). Role: contract. Items: `subquotients-sets.presentation`, `subquotients-sets.ambient`, `subquotients-sets.descend-along-a-subquotient`, `subquotients-sets.compose`, `subquotients-sets.order-and-cardinality`. The exported rows state the mathematics; the entries are in the category file [subquotients-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/subquotients-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 4: T30004
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T30004 id = "T30004"
    order = 3
    prerequisites = ["T30003"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Sets with a chosen retraction (retracts-sets). Role: contract. Items: `retracts-sets.retract`, `retracts-sets.to-subobject`. The exported rows state the mathematics; the entries are in the category file [retracts-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/retracts-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.4: Finite unions of intervals in a linear order (1 of 2); Sets (6 of 6); Cardinals (3 of 3); and 1 more category
Deliverable: the obligation pages and the wire scenarios of 18 obligations of `interval-unions`, `001-sets`, `003-cardinals` and `004-cardinalities`
Inspect: open `api/obligations/interval-unions.interval.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/interval-unions.interval/example.json` holds the request and the answer of the example: [0,1)∩[1,2]=∅ and 1∈(0,1]
Acceptance: just test-push

### Unit 5: T30005
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T30005 id = "T30005"
    order = 4
    prerequisites = ["dzackgarza/lean-categories#279:T30010", "dzackgarza/lean-categories#279:T30011", "dzackgarza/lean-categories#279:T30012", "dzackgarza/lean-categories#279:T30013"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.4. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.4, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 6: T30006
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T30006 id = "T30006"
    order = 5
    prerequisites = ["T30005"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Finite unions of intervals in a linear order (interval-unions), part 1 of 2. Role: contract. Items: `interval-unions.interval`, `interval-unions.normal-form`, `interval-unions.contains`, `interval-unions.boolean-operations`, `interval-unions.to-subobjects`, `interval-unions.connected`, `interval-unions.interior-closure-boundary`, `interval-unions.convex-hull`. The exported rows state the mathematics; the entries are in the category file [interval-unions](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/interval-unions.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 7: T30007
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.25h
- [ ] T30007 id = "T30007"
    order = 6
    prerequisites = ["T30006"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Finite unions of intervals in a linear order (interval-unions), part 2 of 2. Role: contract. Items: `interval-unions.infimum-supremum`, `interval-unions.length`, `interval-unions.image`, `interval-unions.solution-set`, `interval-unions.simplest-rational`. The exported rows state the mathematics; the entries are in the category file [interval-unions](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/interval-unions.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 8: T30008
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
- [ ] T30008 id = "T30008"
    order = 7
    prerequisites = ["T30007"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Sets (001-sets). Role: contract. Items: `001.filtered-colimit`, `001.extensivity`, `001.extended-reals`. The exported rows state the mathematics; the entries are in the category file [001-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/001-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 9: T30009
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T30009 id = "T30009"
    order = 8
    prerequisites = ["T30008"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Cardinals (003-cardinals). Role: contract. Items: `003.cofinality`. The exported rows state the mathematics; the entries are in the category file [003-cardinals](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/003-cardinals.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 10: T30010
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T30010 id = "T30010"
    order = 9
    prerequisites = ["T30009"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Cardinalities (004-cardinalities). Role: contract. Items: `004.suprema`. The exported rows state the mathematics; the entries are in the category file [004-cardinalities](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/004-cardinalities.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.5: Finite sets (3 of 4); Partially ordered sets (5 of 5)
Deliverable: the obligation pages and the wire scenarios of 17 obligations of `005-finite-sets` and `008-partial-orders`
Inspect: open `api/obligations/005.uniform-element.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/005.uniform-element/example.json` holds the request and the answer of the example: n=3, b=2: the blocks 00,01,10 return x_0,x_1,x_2, and 11 asks for the next block
Acceptance: just test-push

### Unit 11: T30011
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T30011 id = "T30011"
    order = 10
    prerequisites = ["dzackgarza/lean-categories#279:T30014", "dzackgarza/lean-categories#279:T30018"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.5. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.5, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 12: T30012
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
- [ ] T30012 id = "T30012"
    order = 11
    prerequisites = ["T30011"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Finite sets (005-finite-sets). Role: contract. Items: `005.uniform-element`, `005.skeleton`, `005.extremum-by`. The exported rows state the mathematics; the entries are in the category file [005-finite-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/005-finite-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 13: T30013
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T30013 id = "T30013"
    order = 12
    prerequisites = ["T30012"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Partially ordered sets (008-partial-orders), part 1 of 2. Role: contract. Items: `008.generated-poset`, `008.embeds-in`, `008.directed-completeness`, `008.directed-ideals`, `008.intervals-poset`, `008.cofinal-subset`, `008.maximal-chains`, `008.maximal-antichains`. The exported rows state the mathematics; the entries are in the category file [008-partial-orders](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/008-partial-orders.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 14: T30014
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.5h
- [ ] T30014 id = "T30014"
    order = 13
    prerequisites = ["T30013"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Partially ordered sets (008-partial-orders), part 2 of 2. Role: contract. Items: `008.connected-components`, `008.dedekind-macneille`, `008.has-linear-extension`, `008.well-founded-rank`, `008.height-of-element`, `008.toggle`. The exported rows state the mathematics; the entries are in the category file [008-partial-orders](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/008-partial-orders.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.6: Linearly ordered sets (5 of 6); Magmas (4 of 5); Monoids (4 of 5); and 1 more category
Deliverable: the obligation pages and the wire scenarios of 15 obligations of `009-linear-orders`, `010-magmas`, `011-semigroups` and `012-monoids`
Inspect: open `api/obligations/009.matrix-order.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/009.matrix-order/example.json` holds the request and the answer of the example: rows (1,1),(1,0): deglex on ℕ²
Acceptance: just test-push

### Unit 15: T30015
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T30015 id = "T30015"
    order = 14
    prerequisites = ["dzackgarza/lean-categories#279:T30020", "dzackgarza/lean-categories#279:T30022", "dzackgarza/lean-categories#279:T30025"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.6. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.6, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 16: T30016
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
- [ ] T30016 id = "T30016"
    order = 15
    prerequisites = ["T30015"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Linearly ordered sets (009-linear-orders). Role: contract. Items: `009.forget-to-distributive-lattices`, `009.is-dense`, `009.matrix-order`, `009.local-monomial-order`. The exported rows state the mathematics; the entries are in the category file [009-linear-orders](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/009-linear-orders.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 17: T30017
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
- [ ] T30017 id = "T30017"
    order = 16
    prerequisites = ["T30016"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Magmas (010-magmas). Role: contract. Items: `010.coproduct`, `010.power-magma`, `010.subquotient`, `010.automorphism-group`. The exported rows state the mathematics; the entries are in the category file [010-magmas](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/010-magmas.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 18: T30018
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
- [ ] T30018 id = "T30018"
    order = 17
    prerequisites = ["T30017"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Semigroups (011-semigroups). Role: contract. Items: `011.reflection-from-magmas`, `011.colimit`, `011.index-period`, `011.semidirect-product`. The exported rows state the mathematics; the entries are in the category file [011-semigroups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/011-semigroups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 19: T30019
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
- [ ] T30019 id = "T30019"
    order = 18
    prerequisites = ["T30018"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Monoids (012-monoids). Role: contract. Items: `012.group-completion`, `012.localization`, `012.dedekind-finite`. The exported rows state the mathematics; the entries are in the category file [012-monoids](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/012-monoids.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.7: Commutative monoids (3 of 5); Arrows of sets (3 of 3); Enumerated sets (3 of 3); and 5 more categories
Deliverable: the obligation pages and the wire scenarios of 11 obligations of `021-commutative-monoids`, `041-arrows-sets`, `006-subobjects-sets` and `046-enumerated-sets`
Inspect: open `api/obligations/041.functor-action.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/041.functor-action/example.json` holds the request and the answer of the example: Arr(P) sends f to the direct image map P(X)→P(Y)
Acceptance: just test-push

### Unit 20: T30020
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T30020 id = "T30020"
    order = 19
    prerequisites = ["dzackgarza/lean-categories#279:T30026", "dzackgarza/lean-categories#279:T30027", "dzackgarza/lean-categories#279:T30029", "dzackgarza/lean-categories#279:T30030", "dzackgarza/lean-categories#279:T30032", "dzackgarza/lean-categories#279:T30033", "dzackgarza/lean-categories#279:T30035"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.7. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.7, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 21: T30021
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T30021 id = "T30021"
    order = 20
    prerequisites = ["T30020"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Commutative monoids (021-commutative-monoids). Role: contract. Items: `021.colimit`, `021.tensor`. The exported rows state the mathematics; the entries are in the category file [021-commutative-monoids](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/021-commutative-monoids.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 22: T30022
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T30022 id = "T30022"
    order = 21
    prerequisites = ["T30021"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Arrows of sets (041-arrows-sets). Role: contract. Items: `041.functor-action`, `041.fibres-family`. The exported rows state the mathematics; the entries are in the category file [041-arrows-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/041-arrows-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 23: T30023
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T30023 id = "T30023"
    order = 22
    prerequisites = ["T30022"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Subobjects of sets (006-subobjects-sets). Role: contract. Items: `006.limits-and-colimits`, `006.generated-cover`. The exported rows state the mathematics; the entries are in the category file [006-subobjects-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/006-subobjects-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 24: T30024
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.25h
- [ ] T30024 id = "T30024"
    order = 23
    prerequisites = ["T30023"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Enumerated sets (046-enumerated-sets). Role: contract. Items: `046.increasing-union-traversal`, `046.shortlex-traversal`, `046.k-subsets-traversal`, `046.permutations-traversal`, `046.set-partitions-traversal`. The exported rows state the mathematics; the entries are in the category file [046-enumerated-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/046-enumerated-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.8: Finite selections (1 of 4); Slice of sets over B (2 of 2); Endofunctors of sets (3 of 4); and 2 more categories
Deliverable: the obligation pages and the wire scenarios of 13 obligations of `finite-selections`, `060-slice-sets`, `062-pointed-sets`, `064-endofunctors-sets` and `065-well-ordered-sets`
Inspect: open `api/obligations/finite-selections.k-multisets.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/finite-selections.k-multisets/example.json` holds the request and the answer of the example: |Sym^k([n])|=binom(n+k−1,k) for n≥1
Acceptance: just test-push

### Unit 25: T30025
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T30025 id = "T30025"
    order = 24
    prerequisites = ["dzackgarza/lean-categories#279:T30037", "dzackgarza/lean-categories#279:T30039", "dzackgarza/lean-categories#279:T30040", "dzackgarza/lean-categories#279:T30043", "dzackgarza/lean-categories#279:T30044"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.8. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.8, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 26: T30026
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
- [ ] T30026 id = "T30026"
    order = 25
    prerequisites = ["T30025"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Finite selections (finite-selections). Role: contract. Items: `finite-selections.k-multisets`, `finite-selections.k-tuples-and-arrangements`, `finite-selections.gray-codes`, `finite-selections.backtracking`. The exported rows state the mathematics; the entries are in the category file [finite-selections](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/finite-selections.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 27: T30027
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T30027 id = "T30027"
    order = 26
    prerequisites = ["T30026"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Slice of sets over B (060-slice-sets). Role: contract. Items: `060.generating-series`. The exported rows state the mathematics; the entries are in the category file [060-slice-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/060-slice-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 28: T30028
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T30028 id = "T30028"
    order = 27
    prerequisites = ["T30027"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Pointed sets (062-pointed-sets). Role: contract. Items: `062.support`. The exported rows state the mathematics; the entries are in the category file [062-pointed-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/062-pointed-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 29: T30029
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.5h
- [ ] T30029 id = "T30029"
    order = 28
    prerequisites = ["T30028"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Endofunctors of sets (064-endofunctors-sets). Role: contract. Items: `064.polynomial`, `064.algebras`, `064.distributive-law`, `064.initial-algebra`, `064.final-coalgebra`, `064.strength`. The exported rows state the mathematics; the entries are in the category file [064-endofunctors-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/064-endofunctors-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 30: T30030
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T30030 id = "T30030"
    order = 29
    prerequisites = ["T30029"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Well-ordered sets (065-well-ordered-sets). Role: contract. Items: `065.transfinite-recursion`. The exported rows state the mathematics; the entries are in the category file [065-well-ordered-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/065-well-ordered-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.9: Ordinals (2 of 2); Quotients of sets (3 of 3); Lattices (2 of 3); and 3 more categories
Deliverable: the obligation pages and the wire scenarios of 13 obligations of `067-enumerated-monotone-sets`, `068-ordinals`, `073-quotients-sets`, `enumeration-preserving-sets` and `order-lattices`
Inspect: open `api/obligations/067.simplex-category.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/067.simplex-category/example.json` holds the request and the answer of the example: the map [3]→[3] with values 0,2,2 is a degeneracy followed by the face omitting 1
Acceptance: just test-push

### Unit 31: T30031
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T30031 id = "T30031"
    order = 30
    prerequisites = ["dzackgarza/lean-categories#279:T30045", "dzackgarza/lean-categories#279:T30046", "dzackgarza/lean-categories#279:T30048", "dzackgarza/lean-categories#279:T30049", "dzackgarza/lean-categories#279:T30050", "dzackgarza/lean-categories#279:T30051"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.9. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.9, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 32: T30032
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T30032 id = "T30032"
    order = 31
    prerequisites = ["T30031"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Enumerated sets with monotone maps (067-enumerated-monotone-sets). Role: contract. Items: `067.simplex-category`. The exported rows state the mathematics; the entries are in the category file [067-enumerated-monotone-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/067-enumerated-monotone-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 33: T30033
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.5h
- [ ] T30033 id = "T30033"
    order = 32
    prerequisites = ["T30032"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Ordinals (068-ordinals). Role: contract. Items: `068.to-well-ordered-sets`, `068.successor`, `068.cofinality`, `068.normal-functions`, `068.principal-ordinals`, `068.fundamental-sequence`. The exported rows state the mathematics; the entries are in the category file [068-ordinals](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/068-ordinals.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 34: T30034
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T30034 id = "T30034"
    order = 33
    prerequisites = ["T30033"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Quotients of sets (073-quotients-sets). Role: contract. Items: `073.quotient-lattice`, `073.partitions`. The exported rows state the mathematics; the entries are in the category file [073-quotients-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/073-quotients-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 35: T30035
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T30035 id = "T30035"
    order = 34
    prerequisites = ["T30034"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Enumerated sets with enumeration-preserving maps (enumeration-preserving-sets). Role: contract. Items: `enumeration-preserving-sets.colimits`, `enumeration-preserving-sets.limits`. The exported rows state the mathematics; the entries are in the category file [enumeration-preserving-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/enumeration-preserving-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 36: T30036
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T30036 id = "T30036"
    order = 35
    prerequisites = ["T30035"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Lattices (order-lattices). Role: contract. Items: `order-lattices.is-prime-ideal`, `order-lattices.join-irreducible`. The exported rows state the mathematics; the entries are in the category file [order-lattices](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/order-lattices.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.10: Boolean algebras (2 of 5); Sets with partial maps (2 of 2); Preordered sets (3 of 3); and 2 more categories
Deliverable: the obligation pages and the wire scenarios of 13 obligations of `007-boolean-algebras`, `distributive-lattices`, `partial-maps-sets`, `preorders` and `presented-monoids`
Inspect: open `api/obligations/007.forget-to-boolean-rings.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/007.forget-to-boolean-rings/example.json` holds the request and the answer of the example: in 𝒫(X), {1,2}+{2,3} = {1,3}
Acceptance: just test-push

### Unit 37: T30037
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T30037 id = "T30037"
    order = 36
    prerequisites = ["dzackgarza/lean-categories#279:T30054", "dzackgarza/lean-categories#279:T30055", "dzackgarza/lean-categories#279:T30056", "dzackgarza/lean-categories#279:T30057", "dzackgarza/lean-categories#279:T30058"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.10. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.10, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 38: T30038
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.75h
- [ ] T30038 id = "T30038"
    order = 37
    prerequisites = ["T30037"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Boolean algebras (007-boolean-algebras). Role: contract. Items: `007.forget-to-boolean-rings`, `007.finite-cofinite`, `007.free`, `007.symbolic-subsets`, `007.normal-forms`, `007.colimit`, `007.subalgebra`. The exported rows state the mathematics; the entries are in the category file [007-boolean-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/007-boolean-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 39: T30039
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T30039 id = "T30039"
    order = 38
    prerequisites = ["T30038"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Distributive lattices (distributive-lattices). Role: contract. Items: `distributive-lattices.birkhoff-duality`. The exported rows state the mathematics; the entries are in the category file [distributive-lattices](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/distributive-lattices.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 40: T30040
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T30040 id = "T30040"
    order = 39
    prerequisites = ["T30039"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Sets with partial maps (partial-maps-sets). Role: contract. Items: `partial-maps-sets.restrict-extend`. The exported rows state the mathematics; the entries are in the category file [partial-maps-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/partial-maps-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 41: T30041
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
- [ ] T30041 id = "T30041"
    order = 40
    prerequisites = ["T30040"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Preordered sets (preorders). Role: contract. Items: `preorders.to-thin-categories`, `preorders.closure-operator`, `preorders.is-well-quasi-ordered`. The exported rows state the mathematics; the entries are in the category file [preorders](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/preorders.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 42: T30042
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T30042 id = "T30042"
    order = 41
    prerequisites = ["T30041"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Monoids with chosen generators and relations (presented-monoids). Role: contract. Items: `presented-monoids.irreducible-word-automaton`. The exported rows state the mathematics; the entries are in the category file [presented-monoids](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/presented-monoids.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.11: Sets with relations (3 of 3); Unital magmas (3 of 3)
Deliverable: the obligation pages and the wire scenarios of 3 obligations of `relations-sets` and `unital-magmas`
Inspect: open `api/obligations/relations-sets.power.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/relations-sets.power/example.json` holds the request and the answer of the example: divisibility: {2,3}↦2ℕ∪3ℕ
Acceptance: just test-push

### Unit 43: T30043
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T30043 id = "T30043"
    order = 42
    prerequisites = ["dzackgarza/lean-categories#279:T30060", "dzackgarza/lean-categories#279:T30061"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.11. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.11, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 44: T30044
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T30044 id = "T30044"
    order = 43
    prerequisites = ["T30043"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Sets with relations (relations-sets). Role: contract. Items: `relations-sets.power`, `relations-sets.closures`. The exported rows state the mathematics; the entries are in the category file [relations-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/relations-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 45: T30045
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T30045 id = "T30045"
    order = 44
    prerequisites = ["T30044"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Unital magmas (unital-magmas). Role: contract. Items: `unital-magmas.inverses`. The exported rows state the mathematics; the entries are in the category file [unital-magmas](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/unital-magmas.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.12: Subgroups (4 of 5); Groups with operators
Deliverable: the obligation pages and the wire scenarios of 14 obligations of `040-subobjects-groups` and `operator-groups`
Inspect: open `api/obligations/040.subgroup-classes.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/040.subgroup-classes/example.json` holds the request and the answer of the example: S₄ has 30 subgroups in 11 classes
Acceptance: just test-push

### Unit 46: T30046
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T30046 id = "T30046"
    order = 45
    prerequisites = ["dzackgarza/lean-categories#279:T30064", "dzackgarza/lean-categories#279:T30067"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.12. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.12, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 47: T30047
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T30047 id = "T30047"
    order = 46
    prerequisites = ["T30046"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Subgroups (040-subobjects-groups), part 1 of 2. Role: contract. Items: `040.subgroup-classes`, `040.maximal-and-minimal`, `040.upper-central-series`, `040.p-central-and-jennings-series`, `040.frattini`, `040.composition-series`, `040.complement`, `040.commensurability`. The exported rows state the mathematics; the entries are in the category file [040-subobjects-groups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/040-subobjects-groups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 48: T30048
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T30048 id = "T30048"
    order = 47
    prerequisites = ["T30047"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Subgroups (040-subobjects-groups), part 2 of 2. Role: contract. Items: `040.goursat`. The exported rows state the mathematics; the entries are in the category file [040-subobjects-groups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/040-subobjects-groups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 49: T30049
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.25h
- [ ] T30049 id = "T30049"
    order = 48
    prerequisites = ["T30048"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Groups with operators (operator-groups). Role: contract. Items: `operator-groups.a-group`, `operator-groups.semidirect`, `operator-groups.crossed-homomorphisms`, `operator-groups.nonabelian-h1`, `operator-groups.operator-subgroups`. The exported rows state the mathematics; the entries are in the category file [operator-groups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/operator-groups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.13: Groups (4 of 6); Groups and isomorphisms (2 of 2); Core of pointed sets (2 of 2); and 1 more category
Deliverable: the obligation pages and the wire scenarios of 18 obligations of `013-groups`, `040-subobjects-groups`, `024-core-groups` and `063-core-pointed-sets`
Inspect: open `api/obligations/013.amalgam.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/013.amalgam/example.json` holds the request and the answer of the example: ℤ/4∗_{ℤ/2}ℤ/6≅SL₂(ℤ)
Acceptance: just test-push

### Unit 50: T30050
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T30050 id = "T30050"
    order = 49
    prerequisites = ["dzackgarza/lean-categories#279:T30071", "dzackgarza/lean-categories#279:T30072", "dzackgarza/lean-categories#279:T30073", "dzackgarza/lean-categories#279:T30074"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.13. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.13, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 51: T30051
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T30051 id = "T30051"
    order = 50
    prerequisites = ["T30050"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Groups (013-groups), part 1 of 2. Role: contract. Items: `013.amalgam`, `013.epimorphism-theorem`, `013.hnn-extension`, `013.nielsen-schreier`, `013.automorphisms-of-free-group`, `013.is-perfect`, `013.is-nilpotent`, `013.is-supersolvable`. The exported rows state the mathematics; the entries are in the category file [013-groups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/013-groups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 52: T30052
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.5h
- [ ] T30052 id = "T30052"
    order = 51
    prerequisites = ["T30051"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Groups (013-groups), part 2 of 2. Role: contract. Items: `013.is-polycyclic`, `013.residually-finite`, `013.cayley-theorem`, `013.classifying-space-invariants`, `013.schur-cover`, `013.wreath-product`. The exported rows state the mathematics; the entries are in the category file [013-groups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/013-groups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 53: T30053
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T30053 id = "T30053"
    order = 52
    prerequisites = ["T30052"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Subgroups (040-subobjects-groups). Role: contract. Items: `040.fitting-and-radicals`. The exported rows state the mathematics; the entries are in the category file [040-subobjects-groups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/040-subobjects-groups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 54: T30054
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T30054 id = "T30054"
    order = 53
    prerequisites = ["T30053"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Groups and isomorphisms (024-core-groups). Role: contract. Items: `024.fixed-and-orbits-of-automorphisms`. The exported rows state the mathematics; the entries are in the category file [024-core-groups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/024-core-groups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 55: T30055
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T30055 id = "T30055"
    order = 54
    prerequisites = ["T30054"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Core of pointed sets (063-core-pointed-sets). Role: contract. Items: `063.stabilizer`, `063.remove-point`. The exported rows state the mathematics; the entries are in the category file [063-core-pointed-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/063-core-pointed-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.14: Sets with group action (3 of 3); Abelian groups (3 of 4); Additive abelian groups; and 1 more category
Deliverable: the obligation pages and the wire scenarios of 10 obligations of `074-group-actions-sets`, `088-abelian-groups` and `additive-abelian-groups`
Inspect: open `api/obligations/074.cofree.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/074.cofree/example.json` holds the request and the answer of the example: Hom_G(X,C(S))≅Map(X,S)
Acceptance: just test-push

### Unit 56: T30056
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T30056 id = "T30056"
    order = 55
    prerequisites = ["dzackgarza/lean-categories#279:T30076", "dzackgarza/lean-categories#279:T30077", "dzackgarza/lean-categories#279:T30078", "dzackgarza/lean-categories#279:T30080"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.14. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.14, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 57: T30057
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
- [ ] T30057 id = "T30057"
    order = 56
    prerequisites = ["T30056"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Sets with group action (074-group-actions-sets). Role: contract. Items: `074.cofree`, `074.exponential-and-subobjects`, `074.blocks-and-primitivity`, `074.burnside-ring`. The exported rows state the mathematics; the entries are in the category file [074-group-actions-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/074-group-actions-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 58: T30058
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
- [ ] T30058 id = "T30058"
    order = 57
    prerequisites = ["T30057"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Abelian groups (088-abelian-groups). Role: contract. Items: `088.divisible`, `088.roots-of-unity`, `088.characters`, `088.rationals-mod-n`. The exported rows state the mathematics; the entries are in the category file [088-abelian-groups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/088-abelian-groups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 59: T30059
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T30059 id = "T30059"
    order = 58
    prerequisites = ["T30058"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Additive abelian groups (additive-abelian-groups). Role: contract. Items: `additive-abelian-groups.additive-abelian-group`, `additive-abelian-groups.multiplicative`. The exported rows state the mathematics; the entries are in the category file [additive-abelian-groups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/additive-abelian-groups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.15: Groups with chosen generators; Abelian groups with chosen cyclic decomposition (2 of 3)
Deliverable: the obligation pages and the wire scenarios of 9 obligations of `generated-groups` and `decomposed-abelian-groups`
Inspect: open `api/obligations/generated-groups.to-presentation-surjection.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/generated-groups.to-presentation-surjection/example.json` holds the request and the answer of the example: for ℤ/3 with one generator ker π=⟨a³⟩
Acceptance: just test-push

### Unit 60: T30060
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T30060 id = "T30060"
    order = 59
    prerequisites = ["dzackgarza/lean-categories#279:T30084", "dzackgarza/lean-categories#279:T30085"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.15. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.15, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 61: T30061
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T30061 id = "T30061"
    order = 60
    prerequisites = ["T30060"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Groups with chosen generators (generated-groups). Role: contract. Items: `generated-groups.generated-group`, `generated-groups.to-presentation-surjection`, `generated-groups.factorization`, `generated-groups.cayley-graph`, `generated-groups.growth`, `generated-groups.minimal-generators`, `generated-groups.schreier-lemma`, `generated-groups.random-elements`. The exported rows state the mathematics; the entries are in the category file [generated-groups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/generated-groups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 62: T30062
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T30062 id = "T30062"
    order = 61
    prerequisites = ["T30061"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Abelian groups with chosen cyclic decomposition (decomposed-abelian-groups). Role: contract. Items: `decomposed-abelian-groups.forget-to-generated-groups`. The exported rows state the mathematics; the entries are in the category file [decomposed-abelian-groups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/decomposed-abelian-groups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.16: Groups with chosen generators and relators (1 of 3)
Deliverable: the obligation pages and the wire scenarios of 9 obligations of `presented-groups`
Inspect: open `api/obligations/presented-groups.presentation.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/presented-groups.presentation/example.json` holds the request and the answer of the example: ⟨a,b|a²,b²,(ab)³⟩≅S₃
Acceptance: just test-push

### Unit 63: T30063
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T30063 id = "T30063"
    order = 62
    prerequisites = ["dzackgarza/lean-categories#279:T30090"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.16. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.16, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 64: T30064
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T30064 id = "T30064"
    order = 63
    prerequisites = ["T30063"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Groups with chosen generators and relators (presented-groups), part 1 of 2. Role: contract. Items: `presented-groups.presentation`, `presented-groups.lift`, `presented-groups.automatic-structure`, `presented-groups.tietze`, `presented-groups.reidemeister-schreier`, `presented-groups.low-index-subgroups`, `presented-groups.product-presentations`, `presented-groups.named-presentations`. The exported rows state the mathematics; the entries are in the category file [presented-groups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/presented-groups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 65: T30065
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T30065 id = "T30065"
    order = 64
    prerequisites = ["T30064"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Groups with chosen generators and relators (presented-groups), part 2 of 2. Role: contract. Items: `presented-groups.presentation-from-group`. The exported rows state the mathematics; the entries are in the category file [presented-groups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/presented-groups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.17: Finite groups (1 of 3)
Deliverable: the obligation pages and the wire scenarios of 10 obligations of `finite-groups`
Inspect: open `api/obligations/finite-groups.forget-to-groups.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/finite-groups.forget-to-groups/example.json` holds the request and the answer of the example: a subgroup of a finite group is finite
Acceptance: just test-push

### Unit 66: T30066
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T30066 id = "T30066"
    order = 65
    prerequisites = ["dzackgarza/lean-categories#279:T30094"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.17. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.17, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 67: T30067
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T30067 id = "T30067"
    order = 66
    prerequisites = ["T30066"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Finite groups (finite-groups), part 1 of 2. Role: contract. Items: `finite-groups.forget-to-groups`, `finite-groups.sylow`, `finite-groups.hall-and-pi`, `finite-groups.p-groups`, `finite-groups.normal-p-complement`, `finite-groups.monomial-and-cut`, `finite-groups.identification`, `finite-groups.simple-factors-and-recognition`. The exported rows state the mathematics; the entries are in the category file [finite-groups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/finite-groups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 68: T30068
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T30068 id = "T30068"
    order = 67
    prerequisites = ["T30067"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Finite groups (finite-groups), part 2 of 2. Role: contract. Items: `finite-groups.subgroup-lattice`, `finite-groups.minimal-permutation-degree`. The exported rows state the mathematics; the entries are in the category file [finite-groups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/finite-groups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.18: Extensions of groups; Groups with chosen polycyclic sequence; Groups with chosen generators and relators (2 of 3)
Deliverable: the obligation pages and the wire scenarios of 13 obligations of `group-extensions` and `polycyclic-groups`
Inspect: open `api/obligations/group-extensions.ends.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/group-extensions.ends/example.json` holds the request and the answer of the example: central extension iff N abelian with trivial action
Acceptance: just test-push

### Unit 69: T30069
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T30069 id = "T30069"
    order = 68
    prerequisites = ["dzackgarza/lean-categories#279:T30097", "dzackgarza/lean-categories#279:T30100", "dzackgarza/lean-categories#279:T30101"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.18. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.18, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 70: T30070
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.75h
- [ ] T30070 id = "T30070"
    order = 69
    prerequisites = ["T30069"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Extensions of groups (group-extensions). Role: contract. Items: `group-extensions.extension`, `group-extensions.ends`, `group-extensions.splitting`, `group-extensions.second-cohomology`, `group-extensions.baer-sum`, `group-extensions.nonabelian`, `group-extensions.isomorphism-classes-by-compatible-pairs`. The exported rows state the mathematics; the entries are in the category file [group-extensions](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/group-extensions.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 71: T30071
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.5h
- [ ] T30071 id = "T30071"
    order = 70
    prerequisites = ["T30070"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Groups with chosen polycyclic sequence (polycyclic-groups). Role: contract. Items: `polycyclic-groups.pc-group`, `polycyclic-groups.to-presented-groups`, `polycyclic-groups.collection`, `polycyclic-groups.induced-sequence`, `polycyclic-groups.structure-methods`, `polycyclic-groups.hirsch-and-hulls`. The exported rows state the mathematics; the entries are in the category file [polycyclic-groups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/polycyclic-groups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.19: Groups with chosen inclusion in a symmetric group (1 of 3)
Deliverable: the obligation pages and the wire scenarios of 12 obligations of `permutation-groups`
Inspect: open `api/obligations/permutation-groups.permutation-group.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/permutation-groups.permutation-group/example.json` holds the request and the answer of the example: ⟨(123),(12)⟩≤Sym({1,2,3})
Acceptance: just test-push

### Unit 72: T30072
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T30072 id = "T30072"
    order = 71
    prerequisites = ["dzackgarza/lean-categories#279:T30106"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.19. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.19, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 73: T30073
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T30073 id = "T30073"
    order = 72
    prerequisites = ["T30072"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Groups with chosen inclusion in a symmetric group (permutation-groups), part 1 of 2. Role: contract. Items: `permutation-groups.permutation-group`, `permutation-groups.domain`, `permutation-groups.permutation-element`, `permutation-groups.cycles`, `permutation-groups.symmetric-class-sizes`, `permutation-groups.symmetric-and-alternating`, `permutation-groups.stabilizer-chain`, `permutation-groups.regular-subgroup`. The exported rows state the mathematics; the entries are in the category file [permutation-groups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/permutation-groups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 74: T30074
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
- [ ] T30074 id = "T30074"
    order = 73
    prerequisites = ["T30073"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Groups with chosen inclusion in a symmetric group (permutation-groups), part 2 of 2. Role: contract. Items: `permutation-groups.permutation-isomorphism`, `permutation-groups.products-of-actions`, `permutation-groups.cycle-index`, `permutation-groups.transitive-groups-library`. The exported rows state the mathematics; the entries are in the category file [permutation-groups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/permutation-groups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.20: Groups with chosen inclusion in a symmetric group (2 of 3); Finite groups (2 of 3)
Deliverable: the obligation pages and the wire scenarios of 5 obligations of `permutation-groups` and `finite-groups`
Inspect: open `api/obligations/permutation-groups.small-named-groups.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/permutation-groups.small-named-groups/example.json` holds the request and the answer of the example: generalized dihedral of ℤ/n is dihedral
Acceptance: just test-push

### Unit 75: T30075
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T30075 id = "T30075"
    order = 74
    prerequisites = ["dzackgarza/lean-categories#279:T30108", "dzackgarza/lean-categories#279:T30109"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.20. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.20, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 76: T30076
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
- [ ] T30076 id = "T30076"
    order = 75
    prerequisites = ["T30075"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Groups with chosen inclusion in a symmetric group (permutation-groups). Role: contract. Items: `permutation-groups.primitive-groups-library`, `permutation-groups.small-named-groups`, `permutation-groups.sporadic-groups`, `permutation-groups.puzzle-group`. The exported rows state the mathematics; the entries are in the category file [permutation-groups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/permutation-groups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 77: T30077
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T30077 id = "T30077"
    order = 76
    prerequisites = ["T30076"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Finite groups (finite-groups). Role: contract. Items: `finite-groups.representations-by-subgroups`. The exported rows state the mathematics; the entries are in the category file [finite-groups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/finite-groups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.21: Groups with chosen embedding in a general linear group; Groups with chosen inclusion in a symmetric group (3 of 3)
Deliverable: the obligation pages and the wire scenarios of 14 obligations of `matrix-groups` and `permutation-groups`
Inspect: open `api/obligations/matrix-groups.matrix-group.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/matrix-groups.matrix-group/example.json` holds the request and the answer of the example: ⟨[[1,1],[0,1]]⟩≅ℤ over ℤ
Acceptance: just test-push

### Unit 78: T30078
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T30078 id = "T30078"
    order = 77
    prerequisites = ["dzackgarza/lean-categories#279:T30116"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.21. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.21, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 79: T30079
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T30079 id = "T30079"
    order = 78
    prerequisites = ["T30078"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Groups with chosen embedding in a general linear group (matrix-groups), part 1 of 2. Role: contract. Items: `matrix-groups.matrix-group`, `matrix-groups.natural-module`, `matrix-groups.general-linear`, `matrix-groups.isometry-groups`, `matrix-groups.base-change`, `matrix-groups.projective-action`, `matrix-groups.invariants-and-molien`, `matrix-groups.affine-groups`. The exported rows state the mathematics; the entries are in the category file [matrix-groups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/matrix-groups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 80: T30080
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.25h
- [ ] T30080 id = "T30080"
    order = 79
    prerequisites = ["T30079"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Groups with chosen embedding in a general linear group (matrix-groups), part 2 of 2. Role: contract. Items: `matrix-groups.crystallographic`, `matrix-groups.unitriangular-and-heisenberg`, `matrix-groups.binary-dihedral`, `matrix-groups.semimonomial`, `matrix-groups.finite-subgroups-of-pgl2`. The exported rows state the mathematics; the entries are in the category file [matrix-groups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/matrix-groups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 81: T30081
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T30081 id = "T30081"
    order = 80
    prerequisites = ["T30080"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Groups with chosen inclusion in a symmetric group (permutation-groups). Role: contract. Items: `permutation-groups.projective-linear-groups`. The exported rows state the mathematics; the entries are in the category file [permutation-groups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/permutation-groups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.22: Crossed modules of groups; Hecke triangle groups and their forms (1 of 3); Permutations and their combinatorics (1 of 2); and 2 more categories
Deliverable: the obligation pages and the wire scenarios of 16 obligations of `crossed-modules`, `hecke-triangle-groups`, `integer-partitions`, `permutations` and `finite-selections`
Inspect: open `api/obligations/crossed-modules.to-operator-groups.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/crossed-modules.to-operator-groups/example.json` holds the request and the answer of the example: N⊴G ↦ N with conjugation by G
Acceptance: just test-push

### Unit 82: T30082
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T30082 id = "T30082"
    order = 81
    prerequisites = ["dzackgarza/lean-categories#279:T30119", "dzackgarza/lean-categories#279:T30120", "dzackgarza/lean-categories#279:T30124", "dzackgarza/lean-categories#279:T30125"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.22. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.22, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 83: T30083
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.5h
- [ ] T30083 id = "T30083"
    order = 82
    prerequisites = ["T30082"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Crossed modules of groups (crossed-modules). Role: contract. Items: `crossed-modules.crossed-module`, `crossed-modules.to-operator-groups`, `crossed-modules.homotopy-groups`, `crossed-modules.cat1-equivalence`, `crossed-modules.free-and-colimits`, `crossed-modules.actor`. The exported rows state the mathematics; the entries are in the category file [crossed-modules](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/crossed-modules.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 84: T30084
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T30084 id = "T30084"
    order = 83
    prerequisites = ["T30083"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Hecke triangle groups and their forms (hecke-triangle-groups). Role: contract. Items: `hecke-triangle-groups.group`. The exported rows state the mathematics; the entries are in the category file [hecke-triangle-groups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/hecke-triangle-groups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 85: T30085
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T30085 id = "T30085"
    order = 84
    prerequisites = ["T30084"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Integer partitions (integer-partitions). Role: contract. Items: `integer-partitions.partition`. The exported rows state the mathematics; the entries are in the category file [integer-partitions](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/integer-partitions.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 86: T30086
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.75h
- [ ] T30086 id = "T30086"
    order = 85
    prerequisites = ["T30085"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Permutations and their combinatorics (permutations). Role: contract. Items: `permutations.permutation`, `permutations.cycle-structure`, `permutations.group-action`, `permutations.patterns`, `permutations.classes`, `permutations.enumeration`, `permutations.statistic-search`. The exported rows state the mathematics; the entries are in the category file [permutations](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/permutations.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 87: T30087
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T30087 id = "T30087"
    order = 86
    prerequisites = ["T30086"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Finite selections (finite-selections). Role: contract. Items: `finite-selections.cyclic-sieving`. The exported rows state the mathematics; the entries are in the category file [finite-selections](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/finite-selections.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.23: Semirings (3 of 3)
Deliverable: the obligation pages and the wire scenarios of 6 obligations of `019-semirings`
Inspect: open `api/obligations/019.colimit.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/019.colimit/example.json` holds the request and the answer of the example: The coproduct of ℕ with S is S
Acceptance: just test-push

### Unit 88: T30088
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T30088 id = "T30088"
    order = 87
    prerequisites = ["dzackgarza/lean-categories#279:T30127"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.23. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.23, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 89: T30089
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.5h
- [ ] T30089 id = "T30089"
    order = 88
    prerequisites = ["T30088"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Semirings (019-semirings). Role: contract. Items: `019.colimit`, `019.natural-order`, `019.tropical-units`, `019.kleene-star`, `019.cycle-mean`, `019.subset-semiring`. The exported rows state the mathematics; the entries are in the category file [019-semirings](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/019-semirings.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.24: Rings (5 of 5)
Deliverable: the obligation pages and the wire scenarios of 13 obligations of `020-rings`
Inspect: open `api/obligations/020.constant-one-transformation.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/020.constant-one-transformation/example.json` holds the request and the answer of the example: c_ℤ(x+y)=1=c_ℤ(x)c_ℤ(y)
Acceptance: just test-push

### Unit 90: T30090
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T30090 id = "T30090"
    order = 89
    prerequisites = ["dzackgarza/lean-categories#279:T30131"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.24. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.24, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 91: T30091
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T30091 id = "T30091"
    order = 90
    prerequisites = ["T30090"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Rings (020-rings), part 1 of 2. Role: contract. Items: `020.constant-one-transformation`, `020.colimit`, `020.epimorphism`, `020.corner-ring`, `020.jacobson-radical`, `020.prime-ideal`, `020.ore-localization`, `020.skew-polynomial-ring`. The exported rows state the mathematics; the entries are in the category file [020-rings](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/020-rings.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 92: T30092
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.25h
- [ ] T30092 id = "T30092"
    order = 91
    prerequisites = ["T30091"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Rings (020-rings), part 2 of 2. Role: contract. Items: `020.is-simple`, `020.semisimple-decomposition`, `020.chain-conditions`, `020.finite-ring-from-table`, `020.finite-ring-classification`. The exported rows state the mathematics; the entries are in the category file [020-rings](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/020-rings.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.25: Commutative rings (4 of 4)
Deliverable: the obligation pages and the wire scenarios of 11 obligations and 1 new value form of `022-commutative-rings`
Inspect: open `api/obligations/022.spectrum.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/022.spectrum/example.json` holds the request and the answer of the example: Spec ℤ/12={(2),(3)}; Spec of ℤ→ℤ[i] sends (2+i) to (5)
Acceptance: just test-push

### Unit 93: T30093
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T30093 id = "T30093"
    order = 92
    prerequisites = ["dzackgarza/lean-categories#279:T30135"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.25. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.25, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 94: T30094
Paths: api/**, CasContract/**, tests/scenarios/laws/**, tests/scenarios/forms/**
Budget: 2h
- [ ] T30094 id = "T30094"
    order = 93
    prerequisites = ["T30093"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Commutative rings (022-commutative-rings), part 1 of 2. Role: contract. Items: `022.spectrum`, `022.krull-dimension`, `022.boolean-rings`, `022.integral-closure-in`, `022.integral-morphisms`, `022.finiteness-of-morphisms`, `022.witt-vectors`, `022.kahler-differentials` (derived; form: an element of Ω for the ring A[x_i, i ∈ I]/P over A as a function of finite support from I to the ring, i ↦ a_i, which stands for the sum of the a_i·dx_i; a malformed element has an index outside I). The exported rows state the mathematics; the entries are in the category file [022-commutative-rings](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/022-commutative-rings.md). The value that stands in the bracket after an item needs a form of its own. Define it in `CasContract/Value.lean` with its encoder, decoder and round-trip check, describe it in `api/wire-examples.md` with one example, and write `tests/scenarios/forms/<item id>/accepted.json` and `malformed.json`; the second one breaks the condition that the bracket states. A map or a family is sent as a registered map or by its values on a finite index set, never as text of a program. An item marked derived is composed by the kernel. It gets its value form and no page below `api/obligations/`. Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `cas-peer run` accepts each `accepted.json` and prints `malformed` for each `malformed.json` below `tests/scenarios/forms/` of these items; `just test-commit` exits 0."

### Unit 95: T30095
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
- [ ] T30095 id = "T30095"
    order = 94
    prerequisites = ["T30094"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Commutative rings (022-commutative-rings), part 2 of 2. Role: contract. Items: `022.picard-group`, `022.continuant`, `022.etale-decision`, `022.weil-restriction`. The exported rows state the mathematics; the entries are in the category file [022-commutative-rings](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/022-commutative-rings.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.26: Ideals of a ring R (5 of 5); Magmas with two operations (2 of 2); Division rings (2 of 2); and 1 more category
Deliverable: the obligation pages and the wire scenarios of 12 obligations of `047-ideals-r`, `069-magmas-with-two-operations`, `070-division-rings` and `continued-fractions`
Inspect: open `api/obligations/047.is-primary.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/047.is-primary/example.json` holds the request and the answer of the example: (4)⊂ℤ and (x,y²)⊂ℚ[x,y] are primary
Acceptance: just test-push

### Unit 96: T30096
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T30096 id = "T30096"
    order = 95
    prerequisites = ["dzackgarza/lean-categories#279:T30137", "dzackgarza/lean-categories#279:T30138", "dzackgarza/lean-categories#279:T30139", "dzackgarza/lean-categories#279:T30141"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.26. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.26, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 97: T30097
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.25h
- [ ] T30097 id = "T30097"
    order = 96
    prerequisites = ["T30096"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Ideals of a ring R (047-ideals-r). Role: contract. Items: `047.is-primary`, `047.minimal-primes`, `047.associated-primes`, `047.primary-decomposition`, `047.integral-closure-of-ideal`. The exported rows state the mathematics; the entries are in the category file [047-ideals-r](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/047-ideals-r.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 98: T30098
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T30098 id = "T30098"
    order = 97
    prerequisites = ["T30097"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Magmas with two operations (069-magmas-with-two-operations). Role: contract. Items: `069.exchange`, `069.free-object`. The exported rows state the mathematics; the entries are in the category file [069-magmas-with-two-operations](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/069-magmas-with-two-operations.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 99: T30099
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T30099 id = "T30099"
    order = 98
    prerequisites = ["T30098"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Division rings (070-division-rings). Role: contract. Items: `070.linear-algebra-over`, `070.quaternion-algebra`. The exported rows state the mathematics; the entries are in the category file [070-division-rings](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/070-division-rings.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 100: T30100
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
- [ ] T30100 id = "T30100"
    order = 99
    prerequisites = ["T30099"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Continued fractions (continued-fractions). Role: contract. Items: `continued-fractions.expansion`, `continued-fractions.convergents`, `continued-fractions.homography`. The exported rows state the mathematics; the entries are in the category file [continued-fractions](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/continued-fractions.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.27: Euclidean domains with chosen function and division (2 of 2); Ideals with a chosen generating family (3 of 3)
Deliverable: the obligation pages and the wire scenarios of 8 obligations of `euclidean-domains-with-function` and `generated-ideals`
Inspect: open `api/obligations/euclidean-domains-with-function.from-fields.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/euclidean-domains-with-function.from-fields/example.json` holds the request and the answer of the example: in ℚ: quo(7,3)=7/3 and rem(7,3)=0
Acceptance: just test-push

### Unit 101: T30101
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T30101 id = "T30101"
    order = 100
    prerequisites = ["dzackgarza/lean-categories#279:T30142", "dzackgarza/lean-categories#279:T30144"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.27. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.27, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 102: T30102
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T30102 id = "T30102"
    order = 101
    prerequisites = ["T30101"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Euclidean domains with chosen function and division (euclidean-domains-with-function). Role: contract. Items: `euclidean-domains-with-function.from-fields`, `euclidean-domains-with-function.rational-reconstruction`. The exported rows state the mathematics; the entries are in the category file [euclidean-domains-with-function](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/euclidean-domains-with-function.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 103: T30103
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.5h
- [ ] T30103 id = "T30103"
    order = 102
    prerequisites = ["T30102"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Ideals with a chosen generating family (generated-ideals). Role: contract. Items: `generated-ideals.free-resolution`, `generated-ideals.koszul-and-regular-sequences`, `generated-ideals.base-change-of-generators`, `generated-ideals.minimal-generators`, `generated-ideals.determinantal-ideals`, `generated-ideals.named-families`. The exported rows state the mathematics; the entries are in the category file [generated-ideals](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/generated-ideals.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.28: Ideals of polynomial rings with a chosen monomial order and Gröbner basis (5 of 5); Hecke triangle groups and their forms (2 of 3); Integral domains (2 of 2)
Deliverable: the obligation pages and the wire scenarios of 15 obligations of `groebner-ideals`, `hecke-triangle-groups` and `integral-domains`
Inspect: open `api/obligations/groebner-ideals.global-and-local-orders.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/groebner-ideals.global-and-local-orders/example.json` holds the request and the answer of the example: degrevlex is global and negdegrevlex is local
Acceptance: just test-push

### Unit 104: T30104
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T30104 id = "T30104"
    order = 103
    prerequisites = ["dzackgarza/lean-categories#279:T30148", "dzackgarza/lean-categories#279:T30149", "dzackgarza/lean-categories#279:T30150"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.28. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.28, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 105: T30105
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T30105 id = "T30105"
    order = 104
    prerequisites = ["T30104"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Ideals of polynomial rings with a chosen monomial order and Gröbner basis (groebner-ideals), part 1 of 2. Role: contract. Items: `groebner-ideals.global-and-local-orders`, `groebner-ideals.hilbert-series`, `groebner-ideals.regularity-degrees`, `groebner-ideals.groebner-fan`, `groebner-ideals.comprehensive-basis`, `groebner-ideals.triangular-decomposition`, `groebner-ideals.solution-set`, `groebner-ideals.strong-basis-over-pid`. The exported rows state the mathematics; the entries are in the category file [groebner-ideals](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/groebner-ideals.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 106: T30106
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.25h
- [ ] T30106 id = "T30106"
    order = 105
    prerequisites = ["T30105"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Ideals of polynomial rings with a chosen monomial order and Gröbner basis (groebner-ideals), part 2 of 2. Role: contract. Items: `groebner-ideals.standard-basis-local`, `groebner-ideals.subalgebra-bases`, `groebner-ideals.toric-ideals`, `groebner-ideals.noether-normalisation`, `groebner-ideals.noncommutative-basis`. The exported rows state the mathematics; the entries are in the category file [groebner-ideals](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/groebner-ideals.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 107: T30107
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T30107 id = "T30107"
    order = 106
    prerequisites = ["T30106"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Hecke triangle groups and their forms (hecke-triangle-groups). Role: contract. Items: `hecke-triangle-groups.elements`. The exported rows state the mathematics; the entries are in the category file [hecke-triangle-groups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/hecke-triangle-groups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 108: T30108
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T30108 id = "T30108"
    order = 107
    prerequisites = ["T30107"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Integral domains (integral-domains). Role: contract. Items: `integral-domains.fractional-ideal`. The exported rows state the mathematics; the entries are in the category file [integral-domains](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/integral-domains.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.29: GCD domains (2 of 2); Local rings and local morphisms; Commutative Noetherian rings; and 1 more category
Deliverable: the obligation pages and the wire scenarios of 15 obligations of `gcd-domains`, `local-rings`, `bezout-domains` and `noetherian-rings`
Inspect: open `api/obligations/gcd-domains.coprimality.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/gcd-domains.coprimality/example.json` holds the request and the answer of the example: 2,x∈ℤ[x] are relatively prime
Acceptance: just test-push

### Unit 109: T30109
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T30109 id = "T30109"
    order = 108
    prerequisites = ["dzackgarza/lean-categories#279:T30153", "dzackgarza/lean-categories#279:T30154", "dzackgarza/lean-categories#279:T30156"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.29. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.29, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 110: T30110
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T30110 id = "T30110"
    order = 109
    prerequisites = ["T30109"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of GCD domains (gcd-domains). Role: contract. Items: `gcd-domains.coprimality`, `gcd-domains.gcd-preserving`. The exported rows state the mathematics; the entries are in the category file [gcd-domains](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/gcd-domains.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 111: T30111
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.5h
- [ ] T30111 id = "T30111"
    order = 110
    prerequisites = ["T30110"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Local rings and local morphisms (local-rings). Role: contract. Items: `local-rings.is-local`, `local-rings.local-hom`, `local-rings.from-prime`, `local-rings.nakayama`, `local-rings.tangent-and-embedding-dimension`, `local-rings.henselian`. The exported rows state the mathematics; the entries are in the category file [local-rings](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/local-rings.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 112: T30112
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T30112 id = "T30112"
    order = 111
    prerequisites = ["T30111"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Bézout domains (bezout-domains). Role: contract. Items: `bezout-domains.unimodular-completion`, `bezout-domains.is-valuation-ring`. The exported rows state the mathematics; the entries are in the category file [bezout-domains](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/bezout-domains.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 113: T30113
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.25h
- [ ] T30113 id = "T30113"
    order = 112
    prerequisites = ["T30112"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Commutative Noetherian rings (noetherian-rings). Role: contract. Items: `noetherian-rings.is-noetherian`, `noetherian-rings.modules-over`, `noetherian-rings.minimal-primes-finite`, `noetherian-rings.krull-height`, `noetherian-rings.is-artinian`. The exported rows state the mathematics; the entries are in the category file [noetherian-rings](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/noetherian-rings.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.30: Rings without required unit (2 of 2); GCD domains with a chosen unit-normal form (2 of 2); Unique factorisation domains (2 of 2)
Deliverable: the obligation pages and the wire scenarios of 12 obligations of `nonunital-rings`, `normalized-gcd-domains` and `unique-factorization-domains`
Inspect: open `api/obligations/nonunital-rings.unitization.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/nonunital-rings.unitization/example.json` holds the request and the answer of the example: The unitization of the zero ring {0} is ℤ
Acceptance: just test-push

### Unit 114: T30114
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T30114 id = "T30114"
    order = 113
    prerequisites = ["dzackgarza/lean-categories#279:T30158", "dzackgarza/lean-categories#279:T30159", "dzackgarza/lean-categories#279:T30161"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.30. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.30, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 115: T30115
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.25h
- [ ] T30115 id = "T30115"
    order = 114
    prerequisites = ["T30114"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Rings without required unit (nonunital-rings). Role: contract. Items: `nonunital-rings.unitization`, `nonunital-rings.split-extension`, `nonunital-rings.zero-multiplication`, `nonunital-rings.tensor-and-matrices`, `nonunital-rings.jacobson-radical`. The exported rows state the mathematics; the entries are in the category file [nonunital-rings](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/nonunital-rings.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 116: T30116
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T30116 id = "T30116"
    order = 115
    prerequisites = ["T30115"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of GCD domains with a chosen unit-normal form (normalized-gcd-domains). Role: contract. Items: `normalized-gcd-domains.gcd-free-basis`. The exported rows state the mathematics; the entries are in the category file [normalized-gcd-domains](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/normalized-gcd-domains.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 117: T30117
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.5h
- [ ] T30117 id = "T30117"
    order = 116
    prerequisites = ["T30116"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Unique factorisation domains (unique-factorization-domains). Role: contract. Items: `unique-factorization-domains.to-gcd-domains`, `unique-factorization-domains.multiplicity`, `unique-factorization-domains.squarefree`, `unique-factorization-domains.coprime-parts`, `unique-factorization-domains.element-category`, `unique-factorization-domains.factorisation-presentation`. The exported rows state the mathematics; the entries are in the category file [unique-factorization-domains](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/unique-factorization-domains.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.31: Dedekind domains (1 of 2); Principal ideal domains (2 of 2)
Deliverable: the obligation pages and the wire scenarios of 13 obligations of `dedekind-domains` and `principal-ideal-domains`
Inspect: open `api/obligations/dedekind-domains.is-dedekind.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/dedekind-domains.is-dedekind/example.json` holds the request and the answer of the example: ℤ[√−5] is Dedekind and not a PID
Acceptance: just test-push

### Unit 118: T30118
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T30118 id = "T30118"
    order = 117
    prerequisites = ["dzackgarza/lean-categories#279:T30165", "dzackgarza/lean-categories#279:T30167"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.31. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.31, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 119: T30119
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T30119 id = "T30119"
    order = 118
    prerequisites = ["T30118"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Dedekind domains (dedekind-domains), part 1 of 2. Role: contract. Items: `dedekind-domains.is-dedekind`, `dedekind-domains.fractional-ideal`, `dedekind-domains.ideal-factorisation`, `dedekind-domains.class-group`, `dedekind-domains.two-generators`, `dedekind-domains.extension-and-ramification`, `dedekind-domains.norm-of-ideals`, `dedekind-domains.different-and-discriminant`. The exported rows state the mathematics; the entries are in the category file [dedekind-domains](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/dedekind-domains.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 120: T30120
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
- [ ] T30120 id = "T30120"
    order = 119
    prerequisites = ["T30119"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Dedekind domains (dedekind-domains), part 2 of 2. Role: contract. Items: `dedekind-domains.modules-over`, `dedekind-domains.s-integers-and-s-units`, `dedekind-domains.order-in-field`. The exported rows state the mathematics; the entries are in the category file [dedekind-domains](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/dedekind-domains.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 121: T30121
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T30121 id = "T30121"
    order = 120
    prerequisites = ["T30120"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Principal ideal domains (principal-ideal-domains). Role: contract. Items: `principal-ideal-domains.to-dedekind`, `principal-ideal-domains.finitely-generated-modules`. The exported rows state the mathematics; the entries are in the category file [principal-ideal-domains](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/principal-ideal-domains.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.32: Fields with a chosen valuation (1 of 2)
Deliverable: the obligation pages and the wire scenarios of 12 obligations of `valued-fields`
Inspect: open `api/obligations/valued-fields.valuation.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/valued-fields.valuation/example.json` holds the request and the answer of the example: On ℚ: v_p for each prime and the trivial one
Acceptance: just test-push

### Unit 122: T30122
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T30122 id = "T30122"
    order = 121
    prerequisites = ["dzackgarza/lean-categories#279:T30171"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.32. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.32, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 123: T30123
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T30123 id = "T30123"
    order = 122
    prerequisites = ["T30122"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Fields with a chosen valuation (valued-fields), part 1 of 2. Role: contract. Items: `valued-fields.valuation`, `valued-fields.valuation-subring`, `valued-fields.residue-map-and-lift`, `valued-fields.rank-and-discreteness`, `valued-fields.discrete`, `valued-fields.absolute-value`, `valued-fields.ostrowski-and-product-formula`, `valued-fields.weak-approximation`. The exported rows state the mathematics; the entries are in the category file [valued-fields](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/valued-fields.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 124: T30124
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
- [ ] T30124 id = "T30124"
    order = 123
    prerequisites = ["T30123"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Fields with a chosen valuation (valued-fields), part 2 of 2. Role: contract. Items: `valued-fields.extension-of-valuations`, `valued-fields.valuations-on-polynomial-rings`, `valued-fields.newton-polygon`, `valued-fields.coarsening-and-composition`. The exported rows state the mathematics; the entries are in the category file [valued-fields](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/valued-fields.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.33: Discrete valuation rings; Fields (5 of 6); Dedekind domains (2 of 2)
Deliverable: the obligation pages and the wire scenarios of 15 obligations of `discrete-valuation-rings`, `023-fields` and `dedekind-domains`
Inspect: open `api/obligations/discrete-valuation-rings.is-dvr.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/discrete-valuation-rings.is-dvr/example.json` holds the request and the answer of the example: ℤ_(p), ℤ_p, k[[x]], k[x]_{(x)} are ones
Acceptance: just test-push

### Unit 125: T30125
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T30125 id = "T30125"
    order = 124
    prerequisites = ["dzackgarza/lean-categories#279:T30174", "dzackgarza/lean-categories#279:T30177", "dzackgarza/lean-categories#279:T30178"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.33. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.33, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 126: T30126
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.5h
- [ ] T30126 id = "T30126"
    order = 125
    prerequisites = ["T30125"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Discrete valuation rings (discrete-valuation-rings). Role: contract. Items: `discrete-valuation-rings.is-dvr`, `discrete-valuation-rings.valuation`, `discrete-valuation-rings.to-pid`, `discrete-valuation-rings.uniformizer`, `discrete-valuation-rings.fraction-valued-field`, `discrete-valuation-rings.extensions`. The exported rows state the mathematics; the entries are in the category file [discrete-valuation-rings](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/discrete-valuation-rings.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 127: T30127
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T30127 id = "T30127"
    order = 126
    prerequisites = ["T30126"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Fields (023-fields). Role: contract. Items: `023.subfield-lattice`, `023.tower`, `023.galois-correspondence`, `023.primitive-element`, `023.transcendence-degree`, `023.linearly-disjoint`, `023.kummer-theory`, `023.artin-schreier`. The exported rows state the mathematics; the entries are in the category file [023-fields](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/023-fields.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 128: T30128
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T30128 id = "T30128"
    order = 127
    prerequisites = ["T30127"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Dedekind domains (dedekind-domains). Role: contract. Items: `dedekind-domains.decomposition-groups`. The exported rows state the mathematics; the entries are in the category file [dedekind-domains](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/dedekind-domains.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.34: Polynomial rings with chosen variables (4 of 5); Fields (6 of 6)
Deliverable: the obligation pages and the wire scenarios of 18 obligations of `polynomial-rings`
Inspect: open `api/obligations/polynomial-rings.forget-variables.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/polynomial-rings.forget-variables/example.json` holds the request and the answer of the example: k[x] with variable x and with x+1 are isomorphic objects with different variables
Acceptance: just test-push

### Unit 129: T30129
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T30129 id = "T30129"
    order = 128
    prerequisites = ["dzackgarza/lean-categories#279:T30183", "dzackgarza/lean-categories#279:T30184"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.34. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.34, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 130: T30130
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T30130 id = "T30130"
    order = 129
    prerequisites = ["T30129"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Polynomial rings with chosen variables (polynomial-rings), part 1 of 3. Role: contract. Items: `polynomial-rings.forget-variables`, `polynomial-rings.homogeneous-components`, `polynomial-rings.flattening`, `polynomial-rings.sylvester-matrix`, `polynomial-rings.resultant`, `polynomial-rings.discriminant`, `polynomial-rings.subresultants`, `polynomial-rings.multivariate-resultant`. The exported rows state the mathematics; the entries are in the category file [polynomial-rings](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/polynomial-rings.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 131: T30131
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T30131 id = "T30131"
    order = 130
    prerequisites = ["T30130"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Polynomial rings with chosen variables (polynomial-rings), part 2 of 3. Role: contract. Items: `polynomial-rings.newton-iteration`, `polynomial-rings.composition-and-decomposition`, `polynomial-rings.symmetric-and-newton`, `polynomial-rings.operations-on-roots`, `polynomial-rings.interpolation`, `polynomial-rings.dispersion`, `polynomial-rings.newton-polytope`, `polynomial-rings.cyclotomic`. The exported rows state the mathematics; the entries are in the category file [polynomial-rings](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/polynomial-rings.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 132: T30132
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T30132 id = "T30132"
    order = 131
    prerequisites = ["T30131"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Polynomial rings with chosen variables (polynomial-rings), part 3 of 3. Role: contract. Items: `polynomial-rings.invariants-of-forms`, `polynomial-rings.primitive-fibre`. The exported rows state the mathematics; the entries are in the category file [polynomial-rings](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/polynomial-rings.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.35: Number fields (1 of 2)
Deliverable: the obligation pages and the wire scenarios of 15 obligations of `number-fields`
Inspect: open `api/obligations/number-fields.embeddings.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/number-fields.embeddings/example.json` holds the request and the answer of the example: x³−2: signature (1,1); ℚ(√5): (2,0)
Acceptance: just test-push

### Unit 133: T30133
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T30133 id = "T30133"
    order = 132
    prerequisites = ["dzackgarza/lean-categories#279:T30189"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.35. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.35, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 134: T30134
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T30134 id = "T30134"
    order = 133
    prerequisites = ["T30133"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Number fields (number-fields), part 1 of 2. Role: contract. Items: `number-fields.is-number-field`, `number-fields.embeddings`, `number-fields.places`, `number-fields.ideals-enumerated`, `number-fields.units`, `number-fields.selmer-group`, `number-fields.norm-equation`, `number-fields.galois-and-frobenius`. The exported rows state the mathematics; the entries are in the category file [number-fields](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/number-fields.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 135: T30135
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.75h
- [ ] T30135 id = "T30135"
    order = 134
    prerequisites = ["T30134"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Number fields (number-fields), part 2 of 2. Role: contract. Items: `number-fields.dedekind-zeta`, `number-fields.class-field-theory`, `number-fields.quadratic-and-cyclotomic`, `number-fields.heights`, `number-fields.totally-real-and-cm`, `number-fields.s-unit-equation`, `number-fields.algebraic-dependency`. The exported rows state the mathematics; the entries are in the category file [number-fields](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/number-fields.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.36: Ordered fields (1 of 2); Floating-point formats and rounded arithmetic (1 of 2); Polynomial rings with chosen variables (5 of 5)
Deliverable: the obligation pages and the wire scenarios of 17 obligations of `ordered-fields`, `floating-point-numbers` and `polynomial-rings`
Inspect: open `api/obligations/ordered-fields.ordering.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/ordered-fields.ordering/example.json` holds the request and the answer of the example: ℚ and ℝ have exactly one order, ℚ(√2) two
Acceptance: just test-push

### Unit 136: T30136
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T30136 id = "T30136"
    order = 135
    prerequisites = ["dzackgarza/lean-categories#279:T30194", "dzackgarza/lean-categories#279:T30195", "dzackgarza/lean-categories#279:T30196"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.36. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.36, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 137: T30137
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T30137 id = "T30137"
    order = 136
    prerequisites = ["T30136"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Ordered fields (ordered-fields), part 1 of 2. Role: contract. Items: `ordered-fields.ordering`, `ordered-fields.to-linear-orders`, `ordered-fields.rounding`, `ordered-fields.real-closed`, `ordered-fields.real-root-count`, `ordered-fields.real-root-isolation`, `ordered-fields.real-rooted`, `ordered-fields.lorentzian-polynomials`. The exported rows state the mathematics; the entries are in the category file [ordered-fields](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/ordered-fields.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 138: T30138
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T30138 id = "T30138"
    order = 137
    prerequisites = ["T30137"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Ordered fields (ordered-fields), part 2 of 2. Role: contract. Items: `ordered-fields.sum-of-squares`. The exported rows state the mathematics; the entries are in the category file [ordered-fields](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/ordered-fields.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 139: T30139
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.5h
- [ ] T30139 id = "T30139"
    order = 138
    prerequisites = ["T30138"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Floating-point formats and rounded arithmetic (floating-point-numbers). Role: contract. Items: `floating-point-numbers.format`, `floating-point-numbers.rounding`, `floating-point-numbers.rounded-operations`, `floating-point-numbers.neighbours`, `floating-point-numbers.decomposition`, `floating-point-numbers.exceptional-values`. The exported rows state the mathematics; the entries are in the category file [floating-point-numbers](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/floating-point-numbers.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 140: T30140
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T30140 id = "T30140"
    order = 139
    prerequisites = ["T30139"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Polynomial rings with chosen variables (polynomial-rings). Role: contract. Items: `polynomial-rings.weil-polynomials`, `polynomial-rings.integer-polynomial-heights`. The exported rows state the mathematics; the entries are in the category file [polynomial-rings](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/polynomial-rings.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.37: Power series rings with chosen variables (1 of 2)
Deliverable: the obligation pages and the wire scenarios of 12 obligations of `power-series-rings`
Inspect: open `api/obligations/power-series-rings.reversion.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/power-series-rings.reversion/example.json` holds the request and the answer of the example: x−x² ↦Σ C_{n−1}x^n with Catalan numbers C_n
Acceptance: just test-push

### Unit 141: T30141
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T30141 id = "T30141"
    order = 140
    prerequisites = ["dzackgarza/lean-categories#279:T30200"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.37. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.37, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 142: T30142
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T30142 id = "T30142"
    order = 141
    prerequisites = ["T30141"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Power series rings with chosen variables (power-series-rings), part 1 of 2. Role: contract. Items: `power-series-rings.power-series-ring`, `power-series-rings.coefficient-and-order`, `power-series-rings.inverse-of-series`, `power-series-rings.composition`, `power-series-rings.reversion`, `power-series-rings.derivative-and-integral`, `power-series-rings.exponential-and-logarithm`, `power-series-rings.roots-of-series`. The exported rows state the mathematics; the entries are in the category file [power-series-rings](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/power-series-rings.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 143: T30143
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
- [ ] T30143 id = "T30143"
    order = 142
    prerequisites = ["T30142"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Power series rings with chosen variables (power-series-rings), part 2 of 2. Role: contract. Items: `power-series-rings.differential-equations`, `power-series-rings.rational-and-algebraic-series`, `power-series-rings.laurent-and-puiseux`, `power-series-rings.dirichlet-and-exponential-generating`. The exported rows state the mathematics; the entries are in the category file [power-series-rings](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/power-series-rings.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.38: Complete discretely valued fields (1 of 2); Number fields (2 of 2); Power series rings with chosen variables (2 of 2)
Deliverable: the obligation pages and the wire scenarios of 15 obligations of `complete-discretely-valued-fields`, `number-fields` and `power-series-rings`
Inspect: open `api/obligations/complete-discretely-valued-fields.is-complete.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/complete-discretely-valued-fields.is-complete/example.json` holds the request and the answer of the example: ℚ_p, k((x)) are complete
Acceptance: just test-push

### Unit 144: T30144
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T30144 id = "T30144"
    order = 143
    prerequisites = ["dzackgarza/lean-categories#279:T30204", "dzackgarza/lean-categories#279:T30205", "dzackgarza/lean-categories#279:T30206"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.38. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.38, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 145: T30145
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T30145 id = "T30145"
    order = 144
    prerequisites = ["T30144"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Complete discretely valued fields (complete-discretely-valued-fields), part 1 of 2. Role: contract. Items: `complete-discretely-valued-fields.is-complete`, `complete-discretely-valued-fields.integer-ring`, `complete-discretely-valued-fields.p-adic-numbers`, `complete-discretely-valued-fields.precision-models`, `complete-discretely-valued-fields.digit-expansion`, `complete-discretely-valued-fields.hensel-lifting`, `complete-discretely-valued-fields.unit-filtration`, `complete-discretely-valued-fields.extensions-and-ramification`. The exported rows state the mathematics; the entries are in the category file [complete-discretely-valued-fields](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/complete-discretely-valued-fields.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 146: T30146
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
- [ ] T30146 id = "T30146"
    order = 145
    prerequisites = ["T30145"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Complete discretely valued fields (complete-discretely-valued-fields), part 2 of 2. Role: contract. Items: `complete-discretely-valued-fields.local-hilbert-symbol`, `complete-discretely-valued-fields.quadratic-defect`, `complete-discretely-valued-fields.galois-and-local-class-field`, `complete-discretely-valued-fields.recursive-elements`. The exported rows state the mathematics; the entries are in the category file [complete-discretely-valued-fields](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/complete-discretely-valued-fields.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 147: T30147
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T30147 id = "T30147"
    order = 146
    prerequisites = ["T30146"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Number fields (number-fields). Role: contract. Items: `number-fields.hilbert-symbol-global`. The exported rows state the mathematics; the entries are in the category file [number-fields](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/number-fields.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 148: T30148
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T30148 id = "T30148"
    order = 147
    prerequisites = ["T30147"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Power series rings with chosen variables (power-series-rings). Role: contract. Items: `power-series-rings.hahn-and-restricted-series`, `power-series-rings.tate-groebner-basis`. The exported rows state the mathematics; the entries are in the category file [power-series-rings](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/power-series-rings.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.39: Eventually periodic sets of integers (2 of 2); Real and complex numbers given by approximation procedures (1 of 2); Euclidean domains (2 of 2)
Deliverable: the obligation pages and the wire scenarios of 16 obligations of `congruence-sets`, `effective-reals` and `euclidean-domains`
Inspect: open `api/obligations/congruence-sets.prime-subset.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/congruence-sets.prime-subset/example.json` holds the request and the answer of the example: the primes ≡1 mod 4 begin 5,13,17,29
Acceptance: just test-push

### Unit 149: T30149
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T30149 id = "T30149"
    order = 148
    prerequisites = ["dzackgarza/lean-categories#279:T30208", "dzackgarza/lean-categories#279:T30211", "dzackgarza/lean-categories#279:T30212"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.39. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.39, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 150: T30150
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.5h
- [ ] T30150 id = "T30150"
    order = 149
    prerequisites = ["T30149"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Eventually periodic sets of integers (congruence-sets). Role: contract. Items: `congruence-sets.to-subobjects`, `congruence-sets.almost-equal`, `congruence-sets.natural-density`, `congruence-sets.prime-subset`, `congruence-sets.prime-subset-operations`, `congruence-sets.prime-density`. The exported rows state the mathematics; the entries are in the category file [congruence-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/congruence-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 151: T30151
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T30151 id = "T30151"
    order = 150
    prerequisites = ["T30150"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Real and complex numbers given by approximation procedures (effective-reals), part 1 of 2. Role: contract. Items: `effective-reals.name`, `effective-reals.arithmetic`, `effective-reals.comparison`, `effective-reals.complex-parts`, `effective-reals.constants`, `effective-reals.agm`, `effective-reals.rational-approximation`, `effective-reals.roots-of-unity-and-order`. The exported rows state the mathematics; the entries are in the category file [effective-reals](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/effective-reals.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 152: T30152
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T30152 id = "T30152"
    order = 151
    prerequisites = ["T30151"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Real and complex numbers given by approximation procedures (effective-reals), part 2 of 2. Role: contract. Items: `effective-reals.algebraic-closure`. The exported rows state the mathematics; the entries are in the category file [effective-reals](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/effective-reals.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 153: T30153
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T30153 id = "T30153"
    order = 152
    prerequisites = ["T30152"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Euclidean domains (euclidean-domains). Role: contract. Items: `euclidean-domains.elementary-matrices`. The exported rows state the mathematics; the entries are in the category file [euclidean-domains](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/euclidean-domains.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.40: Finite fields (2 of 2); Function fields of one variable; Function fields with chosen coordinate and generator
Deliverable: the obligation pages and the wire scenarios of 17 obligations of `finite-fields`, `function-fields` and `function-fields-with-coordinate`
Inspect: open `api/obligations/finite-fields.trace-norm-and-duality.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/finite-fields.trace-norm-and-duality/example.json` holds the request and the answer of the example: F_4/F2: Tr(ω)=1, N(ω)=1
Acceptance: just test-push

### Unit 154: T30154
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T30154 id = "T30154"
    order = 153
    prerequisites = ["dzackgarza/lean-categories#279:T30213", "dzackgarza/lean-categories#279:T30218"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.40. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.40, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 155: T30155
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
- [ ] T30155 id = "T30155"
    order = 154
    prerequisites = ["T30154"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Finite fields (finite-fields). Role: contract. Items: `finite-fields.trace-norm-and-duality`, `finite-fields.normal-basis`, `finite-fields.gauss-and-jacobi-sums`. The exported rows state the mathematics; the entries are in the category file [finite-fields](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/finite-fields.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 156: T30156
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T30156 id = "T30156"
    order = 155
    prerequisites = ["T30155"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Function fields of one variable (function-fields), part 1 of 2. Role: contract. Items: `function-fields.is-function-field`, `function-fields.constant-field`, `function-fields.places`, `function-fields.divisors`, `function-fields.riemann-roch`, `function-fields.genus`, `function-fields.zeta-function`, `function-fields.jacobian-group`. The exported rows state the mathematics; the entries are in the category file [function-fields](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/function-fields.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 157: T30157
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T30157 id = "T30157"
    order = 156
    prerequisites = ["T30156"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Function fields of one variable (function-fields), part 2 of 2. Role: contract. Items: `function-fields.orders-and-ideals`, `function-fields.curve-equivalence`. The exported rows state the mathematics; the entries are in the category file [function-fields](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/function-fields.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 158: T30158
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
- [ ] T30158 id = "T30158"
    order = 157
    prerequisites = ["T30157"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Function fields with chosen coordinate and generator (function-fields-with-coordinate). Role: contract. Items: `function-fields-with-coordinate.defining-equation`, `function-fields-with-coordinate.finite-and-infinite-orders`, `function-fields-with-coordinate.rational-function-field`, `function-fields-with-coordinate.derivation-by-coordinate`. The exported rows state the mathematics; the entries are in the category file [function-fields-with-coordinate](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/function-fields-with-coordinate.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.41: The integers and their residue rings (4 of 4); Number fields with a chosen primitive element
Deliverable: the obligation pages and the wire scenarios of 14 obligations of `integer-ring` and `number-fields-with-generator`
Inspect: open `api/obligations/integer-ring.probable-prime.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/integer-ring.probable-prime/example.json` holds the request and the answer of the example: 2047=23·89 is a strong pseudoprime to base 2
Acceptance: just test-push

### Unit 159: T30159
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T30159 id = "T30159"
    order = 158
    prerequisites = ["dzackgarza/lean-categories#279:T30221", "dzackgarza/lean-categories#279:T30223"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.41. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.41, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 160: T30160
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T30160 id = "T30160"
    order = 159
    prerequisites = ["T30159"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of The integers and their residue rings (integer-ring), part 1 of 2. Role: contract. Items: `integer-ring.probable-prime`, `integer-ring.special-form-factors`, `integer-ring.multiplicative-functions`, `integer-ring.unit-group-mod-n`, `integer-ring.primitive-root`, `integer-ring.roots-mod-n`, `integer-ring.bernoulli-numbers`, `integer-ring.bernoulli-mod-p`. The exported rows state the mathematics; the entries are in the category file [integer-ring](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/integer-ring.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 161: T30161
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T30161 id = "T30161"
    order = 160
    prerequisites = ["T30160"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of The integers and their residue rings (integer-ring), part 2 of 2. Role: contract. Items: `integer-ring.dedekind-sums`. The exported rows state the mathematics; the entries are in the category file [integer-ring](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/integer-ring.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 162: T30162
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.25h
- [ ] T30162 id = "T30162"
    order = 161
    prerequisites = ["T30161"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Number fields with a chosen primitive element (number-fields-with-generator). Role: contract. Items: `number-fields-with-generator.defining-polynomial`, `number-fields-with-generator.power-basis`, `number-fields-with-generator.isomorphism-and-inclusion`, `number-fields-with-generator.ordered-embedding-data`, `number-fields-with-generator.canonical-generator`. The exported rows state the mathematics; the entries are in the category file [number-fields-with-generator](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/number-fields-with-generator.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.42: Puiseux series
Deliverable: the obligation pages and the wire scenarios of 4 obligations of `puiseux-series`
Inspect: open `api/obligations/puiseux-series.ring.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/puiseux-series.ring/example.json` holds the request and the answer of the example: x^{1/2}·x^{1/3} = x^{5/6}
Acceptance: just test-push

### Unit 163: T30163
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T30163 id = "T30163"
    order = 162
    prerequisites = ["dzackgarza/lean-categories#279:T30225"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.42. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.42, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 164: T30164
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
- [ ] T30164 id = "T30164"
    order = 163
    prerequisites = ["T30163"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Puiseux series (puiseux-series). Role: contract. Items: `puiseux-series.ring`, `puiseux-series.coefficients-and-ramification`, `puiseux-series.inverse-and-powers`, `puiseux-series.newton-puiseux`. The exported rows state the mathematics; the entries are in the category file [puiseux-series](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/puiseux-series.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.43: Left modules over a ring (7 of 9)
Deliverable: the obligation pages and the wire scenarios of 12 obligations of `025-modules-r`
Inspect: open `api/obligations/025.filtered-colimit.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/025.filtered-colimit/example.json` holds the request and the answer of the example: Q=colim over n under divisibility of (1/n)Z, and colim(Z/2-0->Z/2-0->...)=0
Acceptance: just test-push

### Unit 165: T30165
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T30165 id = "T30165"
    order = 164
    prerequisites = ["dzackgarza/lean-categories#279:T30231"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.43. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.43, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 166: T30166
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T30166 id = "T30166"
    order = 165
    prerequisites = ["T30165"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Left modules over a ring (025-modules-r), part 1 of 2. Role: contract. Items: `025.filtered-colimit`, `025.compact-module`, `025.inverse-limit-derived`, `025.hom-tensor-comparison`, `025.multilinear-map`, `025.divided-power`, `025.power-comparisons`, `025.schur-functor`. The exported rows state the mathematics; the entries are in the category file [025-modules-r](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/025-modules-r.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 167: T30167
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
- [ ] T30167 id = "T30167"
    order = 166
    prerequisites = ["T30166"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Left modules over a ring (025-modules-r), part 2 of 2. Role: contract. Items: `025.localization`, `025.support`, `025.associated-primes`, `025.torsion-definitions`. The exported rows state the mathematics; the entries are in the category file [025-modules-r](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/025-modules-r.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.44: Left modules over a ring (8 of 9)
Deliverable: the obligation pages and the wire scenarios of 14 obligations of `025-modules-r`
Inspect: open `api/obligations/025.semisimple.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/025.semisimple/example.json` holds the request and the answer of the example: Z/6 is semisimple over Z and Z/4 is not
Acceptance: just test-push

### Unit 168: T30168
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T30168 id = "T30168"
    order = 167
    prerequisites = ["dzackgarza/lean-categories#279:T30236"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.44. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.44, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 169: T30169
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T30169 id = "T30169"
    order = 168
    prerequisites = ["T30168"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Left modules over a ring (025-modules-r), part 1 of 2. Role: contract. Items: `025.semisimple`, `025.socle`, `025.noetherian`, `025.artinian`, `025.indecomposable`, `025.krull-schmidt`, `025.essential-superfluous`, `025.projective-cover`. The exported rows state the mathematics; the entries are in the category file [025-modules-r](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/025-modules-r.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 170: T30170
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.5h
- [ ] T30170 id = "T30170"
    order = 169
    prerequisites = ["T30169"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Left modules over a ring (025-modules-r), part 2 of 2. Role: contract. Items: `025.pure-submodule`, `025.uniform-dimension`, `025.is-injective-module`, `025.character-module`, `025.generator`, `025.double-centralizer`. The exported rows state the mathematics; the entries are in the category file [025-modules-r](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/025-modules-r.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.45: Left modules over a ring (9 of 9); Submodules and monomorphisms (4 of 4)
Deliverable: the obligation pages and the wire scenarios of 12 obligations of `025-modules-r` and `028-subobjects-modules-r`
Inspect: open `api/obligations/025.injective-hull.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/025.injective-hull/example.json` holds the request and the answer of the example: E(Z)=Q and E(Z/p)=Z[1/p]/Z
Acceptance: just test-push

### Unit 171: T30171
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T30171 id = "T30171"
    order = 170
    prerequisites = ["dzackgarza/lean-categories#279:T30242", "dzackgarza/lean-categories#279:T30243"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.45. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.45, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 172: T30172
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T30172 id = "T30172"
    order = 171
    prerequisites = ["T30171"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Left modules over a ring (025-modules-r). Role: contract. Items: `025.injective-hull`, `025.is-flat`, `025.free-resolution`, `025.ext`, `025.tor`, `025.homological-dimensions`, `025.regular-sequence-and-depth`, `025.radical`. The exported rows state the mathematics; the entries are in the category file [025-modules-r](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/025-modules-r.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 173: T30173
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
- [ ] T30173 id = "T30173"
    order = 172
    prerequisites = ["T30172"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Submodules and monomorphisms (028-subobjects-modules-r). Role: contract. Items: `028.maximal-submodule`, `028.minimal-submodule`, `028.all-submodules`, `028.primary-decomposition`. The exported rows state the mathematics; the entries are in the category file [028-subobjects-modules-r](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/028-subobjects-modules-r.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.46: Torsion-free modules; Noetherian modules; Torsion modules; and 2 more categories
Deliverable: the obligation pages and the wire scenarios of 7 obligations of `072-torsion-free-modules`, `noetherian-modules-r`, `torsion-modules-r` and `027-arrows-modules-r`
Inspect: open `api/obligations/072.torsion-free-module.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/072.torsion-free-module/example.json` holds the request and the answer of the example: Q, Z^N, (x,y) in K[x,y]
Acceptance: just test-push

### Unit 174: T30174
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T30174 id = "T30174"
    order = 173
    prerequisites = ["dzackgarza/lean-categories#279:T30246", "dzackgarza/lean-categories#279:T30248", "dzackgarza/lean-categories#279:T30250", "dzackgarza/lean-categories#279:T30251", "dzackgarza/lean-categories#279:T30252"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.46. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.46, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 175: T30175
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T30175 id = "T30175"
    order = 174
    prerequisites = ["T30174"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Torsion-free modules (072-torsion-free-modules). Role: contract. Items: `072.torsion-free-module`, `072.flat-versus-torsion-free`. The exported rows state the mathematics; the entries are in the category file [072-torsion-free-modules](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/072-torsion-free-modules.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 176: T30176
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
- [ ] T30176 id = "T30176"
    order = 175
    prerequisites = ["T30175"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Noetherian modules (noetherian-modules-r). Role: contract. Items: `noetherian-modules-r.noetherian-module`, `noetherian-modules-r.noetherian-induction`, `noetherian-modules-r.stationary-value`. The exported rows state the mathematics; the entries are in the category file [noetherian-modules-r](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/noetherian-modules-r.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 177: T30177
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T30177 id = "T30177"
    order = 176
    prerequisites = ["T30176"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Torsion modules (torsion-modules-r). Role: contract. Items: `torsion-modules-r.torsion-module`. The exported rows state the mathematics; the entries are in the category file [torsion-modules-r](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/torsion-modules-r.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 178: T30178
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T30178 id = "T30178"
    order = 177
    prerequisites = ["T30177"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Linear maps as objects (027-arrows-modules-r). Role: contract. Items: `027.equivalence-and-conjugacy`. The exported rows state the mathematics; the entries are in the category file [027-arrows-modules-r](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/027-arrows-modules-r.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.47: Modules up to isomorphism and their invariants (3 of 3); Simple modules; Semisimple modules; and 3 more categories
Deliverable: the obligation pages and the wire scenarios of 4 obligations of `029-core-subobjects-modules-r`, `071-modules-over-rings-ext` and `simple-modules-r`
Inspect: open `api/obligations/029.generalized-index.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/029.generalized-index/example.json` holds the request and the answer of the example: [Z:2Z]=(2) and [2Z:Z]=(2)^{-1}
Acceptance: just test-push

### Unit 179: T30179
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T30179 id = "T30179"
    order = 178
    prerequisites = ["dzackgarza/lean-categories#279:T30253", "dzackgarza/lean-categories#279:T30256", "dzackgarza/lean-categories#279:T30258", "dzackgarza/lean-categories#279:T30260", "dzackgarza/lean-categories#279:T30261"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.47. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.47, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 180: T30180
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T30180 id = "T30180"
    order = 179
    prerequisites = ["T30179"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Submodules up to isomorphism of pairs (029-core-subobjects-modules-r). Role: contract. Items: `029.generalized-index`, `029.relative-position`. The exported rows state the mathematics; the entries are in the category file [029-core-subobjects-modules-r](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/029-core-subobjects-modules-r.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 181: T30181
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T30181 id = "T30181"
    order = 180
    prerequisites = ["T30180"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Modules over varying rings (071-modules-over-rings-ext). Role: contract. Items: `071.cocartesian-sections`. The exported rows state the mathematics; the entries are in the category file [071-modules-over-rings-ext](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/071-modules-over-rings-ext.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 182: T30182
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T30182 id = "T30182"
    order = 181
    prerequisites = ["T30181"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Simple modules (simple-modules-r). Role: contract. Items: `simple-modules-r.all-simple-modules`. The exported rows state the mathematics; the entries are in the category file [simple-modules-r](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/simple-modules-r.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.48: Short complexes and short exact sequences; Modules with a chosen element (2 of 2); Modules with a chosen finite ordered basis and all linear maps (2 of 2); and 2 more categories
Deliverable: the obligation pages and the wire scenarios of 4 obligations of `short-complexes-modules-r`, `049-module-points`, `051-free-cover-indexed` and `057-free-modules`
Inspect: open `api/obligations/049.orbit-of-point.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/049.orbit-of-point/example.json` holds the request and the answer of the example: (2,4) and (0,2) in Z^2 are in one orbit
Acceptance: just test-push

### Unit 183: T30183
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T30183 id = "T30183"
    order = 182
    prerequisites = ["dzackgarza/lean-categories#279:T30265", "dzackgarza/lean-categories#279:T30266", "dzackgarza/lean-categories#279:T30267", "dzackgarza/lean-categories#279:T30268", "dzackgarza/lean-categories#279:T30269"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.48. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.48, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 184: T30184
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T30184 id = "T30184"
    order = 183
    prerequisites = ["T30183"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Short complexes and short exact sequences (short-complexes-modules-r). Role: contract. Items: `short-complexes-modules-r.short-complex`. The exported rows state the mathematics; the entries are in the category file [short-complexes-modules-r](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/short-complexes-modules-r.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 185: T30185
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T30185 id = "T30185"
    order = 184
    prerequisites = ["T30184"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Modules with a chosen element (049-module-points). Role: contract. Items: `049.orbit-of-point`. The exported rows state the mathematics; the entries are in the category file [049-module-points](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/049-module-points.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 186: T30186
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T30186 id = "T30186"
    order = 185
    prerequisites = ["T30185"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Modules with a chosen generating family (051-free-cover-indexed). Role: contract. Items: `051.free-resolution`. The exported rows state the mathematics; the entries are in the category file [051-free-cover-indexed](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/051-free-cover-indexed.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 187: T30187
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T30187 id = "T30187"
    order = 186
    prerequisites = ["T30186"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Free modules (057-free-modules). Role: contract. Items: `057.quillen-suslin`. The exported rows state the mathematics; the entries are in the category file [057-free-modules](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/057-free-modules.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.49: Projective modules; Flat and faithfully flat modules; Finitely generated modules (3 of 3); and 2 more categories
Deliverable: the obligation pages and the wire scenarios of 7 obligations of `projective-modules-r`, `flat-modules-r` and `058-finitely-generated-modules`
Inspect: open `api/obligations/projective-modules-r.projective-module.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/projective-modules-r.projective-module/example.json` holds the request and the answer of the example: Image of an idempotent endomorphism of R^(X)
Acceptance: just test-push

### Unit 188: T30188
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T30188 id = "T30188"
    order = 187
    prerequisites = ["dzackgarza/lean-categories#279:T30272", "dzackgarza/lean-categories#279:T30274", "dzackgarza/lean-categories#279:T30275", "dzackgarza/lean-categories#279:T30276", "dzackgarza/lean-categories#279:T30277"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.49. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.49, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 189: T30189
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T30189 id = "T30189"
    order = 188
    prerequisites = ["T30188"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Projective modules (projective-modules-r). Role: contract. Items: `projective-modules-r.projective-module`, `projective-modules-r.locally-free`. The exported rows state the mathematics; the entries are in the category file [projective-modules-r](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/projective-modules-r.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 190: T30190
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
- [ ] T30190 id = "T30190"
    order = 189
    prerequisites = ["T30189"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Flat and faithfully flat modules (flat-modules-r). Role: contract. Items: `flat-modules-r.flat-module`, `flat-modules-r.faithfully-flat`, `flat-modules-r.flat-cover`. The exported rows state the mathematics; the entries are in the category file [flat-modules-r](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/flat-modules-r.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 191: T30191
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T30191 id = "T30191"
    order = 190
    prerequisites = ["T30190"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Finitely generated modules (058-finitely-generated-modules). Role: contract. Items: `058.surjective-endomorphism`, `058.dedekind-structure`. The exported rows state the mathematics; the entries are in the category file [058-finitely-generated-modules](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/058-finitely-generated-modules.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.50: Modules with an endomorphism (2 of 2); Finitely generated abelian groups (2 of 2); Modules of finite length (1 of 2); and 1 more category
Deliverable: the obligation pages and the wire scenarios of 9 obligations of `endomorphism-modules`, `fg-abelian-groups` and `finite-length-modules-r`
Inspect: open `api/obligations/endomorphism-modules.jordan-chevalley.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/endomorphism-modules.jordan-chevalley/example.json` holds the request and the answer of the example: J_2(3) = 3·1_2+J_2(0)
Acceptance: just test-push

### Unit 192: T30192
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T30192 id = "T30192"
    order = 191
    prerequisites = ["dzackgarza/lean-categories#279:T30279", "dzackgarza/lean-categories#279:T30280", "dzackgarza/lean-categories#279:T30284"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.50. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.50, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 193: T30193
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
- [ ] T30193 id = "T30193"
    order = 192
    prerequisites = ["T30192"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Modules with an endomorphism (endomorphism-modules). Role: contract. Items: `endomorphism-modules.jordan-chevalley`, `endomorphism-modules.triangularizable`, `endomorphism-modules.pseudolinear`. The exported rows state the mathematics; the entries are in the category file [endomorphism-modules](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/endomorphism-modules.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 194: T30194
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T30194 id = "T30194"
    order = 193
    prerequisites = ["T30193"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Finitely generated abelian groups (fg-abelian-groups). Role: contract. Items: `fg-abelian-groups.subgroup-counts`, `fg-abelian-groups.elementary-decisions`. The exported rows state the mathematics; the entries are in the category file [fg-abelian-groups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/fg-abelian-groups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 195: T30195
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
- [ ] T30195 id = "T30195"
    order = 194
    prerequisites = ["T30194"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Modules of finite length (finite-length-modules-r). Role: contract. Items: `finite-length-modules-r.finite-length-module`, `finite-length-modules-r.duality`, `finite-length-modules-r.approximations`, `finite-length-modules-r.tilting-module`. The exported rows state the mathematics; the entries are in the category file [finite-length-modules-r](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/finite-length-modules-r.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.51: Injective modules; Artinian modules; Modules of finite length (2 of 2)
Deliverable: the obligation pages and the wire scenarios of 5 obligations of `injective-modules-r` and `artinian-modules-r`
Inspect: open `api/obligations/injective-modules-r.self-injective-rings.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/injective-modules-r.self-injective-rings/example.json` holds the request and the answer of the example: Z/4 over itself is injective
Acceptance: just test-push

### Unit 196: T30196
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T30196 id = "T30196"
    order = 195
    prerequisites = ["dzackgarza/lean-categories#279:T30289", "dzackgarza/lean-categories#279:T30291"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.51. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.51, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 197: T30197
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
- [ ] T30197 id = "T30197"
    order = 196
    prerequisites = ["T30196"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Injective modules (injective-modules-r). Role: contract. Items: `injective-modules-r.injective-module`, `injective-modules-r.divisible`, `injective-modules-r.self-injective-rings`. The exported rows state the mathematics; the entries are in the category file [injective-modules-r](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/injective-modules-r.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 198: T30198
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T30198 id = "T30198"
    order = 197
    prerequisites = ["T30197"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Artinian modules (artinian-modules-r). Role: contract. Items: `artinian-modules-r.artinian-module`, `artinian-modules-r.attached-primes`. The exported rows state the mathematics; the entries are in the category file [artinian-modules-r](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/artinian-modules-r.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.52: Matrices over a ring R (5 of 6)
Deliverable: the obligation pages and the wire scenarios of 8 obligations of `matrices-r`
Inspect: open `api/obligations/matrices-r.lu-decomposition.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/matrices-r.lu-decomposition/example.json` holds the request and the answer of the example: [[2,1],[4,5]] = [[1,0],[2,1]]·[[2,1],[0,3]]
Acceptance: just test-push

### Unit 199: T30199
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T30199 id = "T30199"
    order = 198
    prerequisites = ["dzackgarza/lean-categories#279:T30297"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.52. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.52, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 200: T30200
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T30200 id = "T30200"
    order = 199
    prerequisites = ["T30199"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Matrices over a ring R (matrices-r). Role: contract. Items: `matrices-r.lu-decomposition`, `matrices-r.howell-form`, `matrices-r.popov-form`, `matrices-r.pseudo-hermite-form`, `matrices-r.null-ideal`, `matrices-r.hessenberg-form`, `matrices-r.zigzag-form`, `matrices-r.pseudolinear-matrix`. The exported rows state the mathematics; the entries are in the category file [matrices-r](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/matrices-r.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.53: Tensors on finite free modules; Tensors with components in a chosen basis; Vector spaces over a division ring (2 of 2); and 2 more categories
Deliverable: the obligation pages and the wire scenarios of 1 obligation of `059-finite-rank-modules`
Inspect: open `api/obligations/059.rank-one.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/059.rank-one/example.json` holds the request and the answer of the example: Aut(ℤ) = {±1}
Acceptance: just test-push

### Unit 201: T30201
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T30201 id = "T30201"
    order = 200
    prerequisites = ["dzackgarza/lean-categories#279:T30303", "dzackgarza/lean-categories#279:T30304", "dzackgarza/lean-categories#279:T30305"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.53. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.53, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 202: T30202
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T30202 id = "T30202"
    order = 201
    prerequisites = ["T30201"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Finite free modules (059-finite-rank-modules). Role: contract. Items: `059.rank-one`. The exported rows state the mathematics; the entries are in the category file [059-finite-rank-modules](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/059-finite-rank-modules.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.54: Associative unital algebras over a commutative ring R (1 of 3)
Deliverable: the obligation pages and the wire scenarios of 12 obligations of `075-associative-unital-algebras`
Inspect: open `api/obligations/075.from-central-map.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/075.from-central-map/example.json` holds the request and the answer of the example: The quaternions ℍ are an ℝ-algebra
Acceptance: just test-push

### Unit 203: T30203
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T30203 id = "T30203"
    order = 202
    prerequisites = ["dzackgarza/lean-categories#279:T30310"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.54. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.54, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 204: T30204
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T30204 id = "T30204"
    order = 203
    prerequisites = ["T30203"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Associative unital algebras over a commutative ring R (075-associative-unital-algebras), part 1 of 2. Role: contract. Items: `075.from-central-map`, `075.hom`, `075.free-algebra`, `075.tensor-algebra`, `075.left-regular-representation`, `075.opposite`, `075.involution`, `075.commutator-quotient`. The exported rows state the mathematics; the entries are in the category file [075-associative-unital-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/075-associative-unital-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 205: T30205
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
- [ ] T30205 id = "T30205"
    order = 204
    prerequisites = ["T30204"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Associative unital algebras over a commutative ring R (075-associative-unital-algebras), part 2 of 2. Role: contract. Items: `075.two-sided-ideal`, `075.quotient`, `075.exterior-algebra`, `075.interior-product`. The exported rows state the mathematics; the entries are in the category file [075-associative-unital-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/075-associative-unital-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.55: Associative unital algebras over a commutative ring R (2 of 3)
Deliverable: the obligation pages and the wire scenarios of 15 obligations of `075-associative-unital-algebras`
Inspect: open `api/obligations/075.clifford-algebra.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/075.clifford-algebra/example.json` holds the request and the answer of the example: Cl(ℝ,−x²)≅ℂ, Cl(ℝ,x²)≅ℝ×ℝ
Acceptance: just test-push

### Unit 206: T30206
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T30206 id = "T30206"
    order = 205
    prerequisites = ["dzackgarza/lean-categories#279:T30315"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.55. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.55, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 207: T30207
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T30207 id = "T30207"
    order = 206
    prerequisites = ["T30206"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Associative unital algebras over a commutative ring R (075-associative-unital-algebras), part 1 of 2. Role: contract. Items: `075.clifford-algebra`, `075.clifford-even-subalgebra`, `075.clifford-spin-group`, `075.commutativization`, `075.commutator-lie-algebra`, `075.presentation`, `075.subalgebra`, `075.center`. The exported rows state the mathematics; the entries are in the category file [075-associative-unital-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/075-associative-unital-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 208: T30208
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.75h
- [ ] T30208 id = "T30208"
    order = 207
    prerequisites = ["T30207"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Associative unital algebras over a commutative ring R (075-associative-unital-algebras), part 2 of 2. Role: contract. Items: `075.product`, `075.coproduct`, `075.tensor-product`, `075.matrix-algebra`, `075.coequalizer`, `075.extension-of-scalars`, `075.corner-algebra`. The exported rows state the mathematics; the entries are in the category file [075-associative-unital-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/075-associative-unital-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.56: (R,S)-bimodules over rings R (1 of 2)
Deliverable: the obligation pages and the wire scenarios of 9 obligations of `077-bimodules`
Inspect: open `api/obligations/077.object.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/077.object/example.json` holds the request and the answer of the example: ℤ^{m×n} is an (M_m(ℤ),M_n(ℤ))-bimodule
Acceptance: just test-push

### Unit 209: T30209
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T30209 id = "T30209"
    order = 208
    prerequisites = ["dzackgarza/lean-categories#279:T30320"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.56. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.56, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 210: T30210
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T30210 id = "T30210"
    order = 209
    prerequisites = ["T30209"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of (R,S)-bimodules over rings R (077-bimodules), part 1 of 2. Role: contract. Items: `077.object`, `077.hom`, `077.enveloping-ring`, `077.tensor`, `077.tensor-hom-adjunction`, `077.central-bimodules`, `077.invertible-and-picard`, `077.morita-equivalence`. The exported rows state the mathematics; the entries are in the category file [077-bimodules](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/077-bimodules.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 211: T30211
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T30211 id = "T30211"
    order = 210
    prerequisites = ["T30210"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of (R,S)-bimodules over rings R (077-bimodules), part 2 of 2. Role: contract. Items: `077.tensor-ring`. The exported rows state the mathematics; the entries are in the category file [077-bimodules](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/077-bimodules.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.57: Not necessarily associative or unital algebras over a commutative ring R (1 of 3)
Deliverable: the obligation pages and the wire scenarios of 13 obligations of `magmatic-algebras`
Inspect: open `api/obligations/magmatic-algebras.from-bilinear-map.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/magmatic-algebras.from-bilinear-map/example.json` holds the request and the answer of the example: ℝ³ with the cross product: (e₁×e₂)×e₂=−e₁ and e₁×(e₂×e₂)=0
Acceptance: just test-push

### Unit 212: T30212
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T30212 id = "T30212"
    order = 211
    prerequisites = ["dzackgarza/lean-categories#279:T30325"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.57. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.57, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 213: T30213
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T30213 id = "T30213"
    order = 212
    prerequisites = ["T30212"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Not necessarily associative or unital algebras over a commutative ring R (magmatic-algebras), part 1 of 2. Role: contract. Items: `magmatic-algebras.from-bilinear-map`, `magmatic-algebras.hom`, `magmatic-algebras.free-on-set`, `magmatic-algebras.free-on-module`, `magmatic-algebras.generated-subalgebra`, `magmatic-algebras.quotient`, `magmatic-algebras.associative-inclusion`, `magmatic-algebras.product`. The exported rows state the mathematics; the entries are in the category file [magmatic-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/magmatic-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 214: T30214
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.25h
- [ ] T30214 id = "T30214"
    order = 213
    prerequisites = ["T30213"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Not necessarily associative or unital algebras over a commutative ring R (magmatic-algebras), part 2 of 2. Role: contract. Items: `magmatic-algebras.tensor-with-commutative`, `magmatic-algebras.opposite`, `magmatic-algebras.associator-commutator`, `magmatic-algebras.nucleus-center`, `magmatic-algebras.unital-algebras`. The exported rows state the mathematics; the entries are in the category file [magmatic-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/magmatic-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.58: Not necessarily associative or unital algebras over a commutative ring R (2 of 3)
Deliverable: the obligation pages and the wire scenarios of 9 obligations of `magmatic-algebras`
Inspect: open `api/obligations/magmatic-algebras.multiplication-algebra.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/magmatic-algebras.multiplication-algebra/example.json` holds the request and the answer of the example: for M_n(k), M(A)=End_k(A) of dimension n⁴
Acceptance: just test-push

### Unit 215: T30215
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T30215 id = "T30215"
    order = 214
    prerequisites = ["dzackgarza/lean-categories#279:T30328"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.58. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.58, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 216: T30216
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T30216 id = "T30216"
    order = 215
    prerequisites = ["T30215"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Not necessarily associative or unital algebras over a commutative ring R (magmatic-algebras), part 1 of 2. Role: contract. Items: `magmatic-algebras.unitization`, `magmatic-algebras.multiplication-algebra`, `magmatic-algebras.derivations`, `magmatic-algebras.is-alternative`, `magmatic-algebras.composition-algebra`, `magmatic-algebras.cayley-dickson`, `magmatic-algebras.jordan-algebra`, `magmatic-algebras.zinbiel-algebra`. The exported rows state the mathematics; the entries are in the category file [magmatic-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/magmatic-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 217: T30217
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T30217 id = "T30217"
    order = 216
    prerequisites = ["T30216"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Not necessarily associative or unital algebras over a commutative ring R (magmatic-algebras), part 2 of 2. Role: contract. Items: `magmatic-algebras.simple-solvable-radical`. The exported rows state the mathematics; the entries are in the category file [magmatic-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/magmatic-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.59: Algebras with a chosen module basis (1 of 2); Quaternion algebras over a commutative ring R (1 of 2); Not necessarily associative or unital algebras over a commutative ring R (3 of 3)
Deliverable: the obligation pages and the wire scenarios of 13 obligations of `algebras-with-basis`, `quaternion-algebras` and `magmatic-algebras`
Inspect: open `api/obligations/algebras-with-basis.from-structure-constants.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/algebras-with-basis.from-structure-constants/example.json` holds the request and the answer of the example: c: b₁b₁=b₁, b₁b₂=b₂b₁=b₂, b₂b₂=−b₁ over ℝ gives ℂ
Acceptance: just test-push

### Unit 218: T30218
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T30218 id = "T30218"
    order = 217
    prerequisites = ["dzackgarza/lean-categories#279:T30332", "dzackgarza/lean-categories#279:T30334"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.59. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.59, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 219: T30219
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T30219 id = "T30219"
    order = 218
    prerequisites = ["T30218"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Algebras with a chosen module basis (algebras-with-basis), part 1 of 2. Role: contract. Items: `algebras-with-basis.from-structure-constants`, `algebras-with-basis.forget-to-based-modules`, `algebras-with-basis.unit-coordinates`, `algebras-with-basis.change-of-basis`, `algebras-with-basis.product-basis`, `algebras-with-basis.tensor-basis`, `algebras-with-basis.quotient-basis`, `algebras-with-basis.incidence-algebra`. The exported rows state the mathematics; the entries are in the category file [algebras-with-basis](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/algebras-with-basis.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 220: T30220
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T30220 id = "T30220"
    order = 219
    prerequisites = ["T30219"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Algebras with a chosen module basis (algebras-with-basis), part 2 of 2. Role: contract. Items: `algebras-with-basis.zeta-moebius`, `algebras-with-basis.reduced-incidence-algebra`. The exported rows state the mathematics; the entries are in the category file [algebras-with-basis](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/algebras-with-basis.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 221: T30221
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T30221 id = "T30221"
    order = 220
    prerequisites = ["T30220"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Quaternion algebras over a commutative ring R (quaternion-algebras). Role: contract. Items: `quaternion-algebras.from-parameters`. The exported rows state the mathematics; the entries are in the category file [quaternion-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/quaternion-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 222: T30222
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T30222 id = "T30222"
    order = 221
    prerequisites = ["T30221"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Not necessarily associative or unital algebras over a commutative ring R (magmatic-algebras). Role: contract. Items: `magmatic-algebras.octonions`, `magmatic-algebras.jordan-of-form`. The exported rows state the mathematics; the entries are in the category file [magmatic-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/magmatic-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.60: Commutative algebras over a commutative ring R (1 of 4)
Deliverable: the obligation pages and the wire scenarios of 12 obligations of `035-algebras`
Inspect: open `api/obligations/035.from-structure-map.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/035.from-structure-map/example.json` holds the request and the answer of the example: For φ:ℤ→ℤ/6, 7·[1]=[1] in the algebra (ℤ/6,φ)
Acceptance: just test-push

### Unit 223: T30223
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T30223 id = "T30223"
    order = 222
    prerequisites = ["dzackgarza/lean-categories#279:T30340"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.60. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.60, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 224: T30224
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T30224 id = "T30224"
    order = 223
    prerequisites = ["T30223"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Commutative algebras over a commutative ring R (035-algebras), part 1 of 2. Role: contract. Items: `035.from-structure-map`, `035.hom`, `035.forget-to-commutative-rings`, `035.forget-to-modules`, `035.forget-to-associative-algebras`, `035.free-commutative-algebra`, `035.free-underlying-module`, `035.product`. The exported rows state the mathematics; the entries are in the category file [035-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/035-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 225: T30225
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
- [ ] T30225 id = "T30225"
    order = 224
    prerequisites = ["T30224"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Commutative algebras over a commutative ring R (035-algebras), part 2 of 2. Role: contract. Items: `035.coproduct`, `035.quotient-by-ideal`, `035.symmetric-algebra`, `035.divided-power-algebra`. The exported rows state the mathematics; the entries are in the category file [035-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/035-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.61: Commutative algebras over a commutative ring R (2 of 4)
Deliverable: the obligation pages and the wire scenarios of 13 obligations of `035-algebras`
Inspect: open `api/obligations/035.pushout.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/035.pushout/example.json` holds the request and the answer of the example: ℤ[x]/(x²)⊗_{ℤ[x]}ℤ[x]/(x³)≅ℤ[x]/(x²)
Acceptance: just test-push

### Unit 226: T30226
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T30226 id = "T30226"
    order = 225
    prerequisites = ["dzackgarza/lean-categories#279:T30345"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.61. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.61, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 227: T30227
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T30227 id = "T30227"
    order = 226
    prerequisites = ["T30226"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Commutative algebras over a commutative ring R (035-algebras), part 1 of 2. Role: contract. Items: `035.pushout`, `035.coequalizer`, `035.image-factorization`, `035.presentation`, `035.points-functor`, `035.finite-presentation`, `035.filtered-colimit`, `035.scalar-algebras`. The exported rows state the mathematics; the entries are in the category file [035-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/035-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 228: T30228
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.25h
- [ ] T30228 id = "T30228"
    order = 227
    prerequisites = ["T30227"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Commutative algebras over a commutative ring R (035-algebras), part 2 of 2. Role: contract. Items: `035.polynomial-law`, `035.localization`, `035.derivations`, `035.differential-sequences`, `035.trace-form-discriminant`. The exported rows state the mathematics; the entries are in the category file [035-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/035-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.62: Commutative algebras over a commutative ring R (3 of 4)
Deliverable: the obligation pages and the wire scenarios of 4 obligations of `035-algebras`
Inspect: open `api/obligations/035.noether-normalization.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/035.noether-normalization/example.json` holds the request and the answer of the example: ℚ[x,y]/(xy−1) is finite over ℚ[x+y]
Acceptance: just test-push

### Unit 229: T30229
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T30229 id = "T30229"
    order = 228
    prerequisites = ["dzackgarza/lean-categories#279:T30347"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.62. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.62, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 230: T30230
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
- [ ] T30230 id = "T30230"
    order = 229
    prerequisites = ["T30229"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Commutative algebras over a commutative ring R (035-algebras). Role: contract. Items: `035.noether-normalization`, `035.idempotents-decomposition`, `035.splitting-algebra`, `035.augmented-algebras`. The exported rows state the mathematics; the entries are in the category file [035-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/035-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.63: Coalgebras over a commutative ring R (1 of 2)
Deliverable: the obligation pages and the wire scenarios of 13 obligations of `coalgebras-r`
Inspect: open `api/obligations/coalgebras-r.object.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/coalgebras-r.object/example.json` holds the request and the answer of the example: the matrix coalgebra: basis e_{ij}, Δe_{ij}=Σ_ke_{ik}⊗e_{kj}, εe_{ij}=δ_{ij}
Acceptance: just test-push

### Unit 231: T30231
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T30231 id = "T30231"
    order = 230
    prerequisites = ["dzackgarza/lean-categories#279:T30352"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.63. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.63, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 232: T30232
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T30232 id = "T30232"
    order = 231
    prerequisites = ["T30231"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Coalgebras over a commutative ring R (coalgebras-r), part 1 of 2. Role: contract. Items: `coalgebras-r.object`, `coalgebras-r.hom`, `coalgebras-r.iterated-coproduct`, `coalgebras-r.tensor-product`, `coalgebras-r.is-cocommutative`, `coalgebras-r.colimits`, `coalgebras-r.quotient-by-coideal`, `coalgebras-r.subcoalgebra`. The exported rows state the mathematics; the entries are in the category file [coalgebras-r](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/coalgebras-r.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 233: T30233
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.25h
- [ ] T30233 id = "T30233"
    order = 232
    prerequisites = ["T30232"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Coalgebras over a commutative ring R (coalgebras-r), part 2 of 2. Role: contract. Items: `coalgebras-r.dual-of-algebra`, `coalgebras-r.convolution`, `coalgebras-r.group-like-elements`, `coalgebras-r.primitive-elements`, `coalgebras-r.comodules`. The exported rows state the mathematics; the entries are in the category file [coalgebras-r](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/coalgebras-r.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.64: I-graded modules over a commutative ring R (1 of 2)
Deliverable: the obligation pages and the wire scenarios of 12 obligations of `078-graded-modules`
Inspect: open `api/obligations/078.hom.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/078.hom/example.json` holds the request and the answer of the example: multiplication by x on R[x] is not of degree 0
Acceptance: just test-push

### Unit 234: T30234
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T30234 id = "T30234"
    order = 233
    prerequisites = ["dzackgarza/lean-categories#279:T30357"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.64. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.64, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 235: T30235
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T30235 id = "T30235"
    order = 234
    prerequisites = ["T30234"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of I-graded modules over a commutative ring R (078-graded-modules), part 1 of 2. Role: contract. Items: `078.object`, `078.hom`, `078.evaluation`, `078.shift`, `078.tensor`, `078.internal-hom`, `078.graded-free`, `078.homogeneous-basis`. The exported rows state the mathematics; the entries are in the category file [078-graded-modules](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/078-graded-modules.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 236: T30236
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
- [ ] T30236 id = "T30236"
    order = 235
    prerequisites = ["T30235"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of I-graded modules over a commutative ring R (078-graded-modules), part 2 of 2. Role: contract. Items: `078.scaling-action`, `078.graded-submodule-quotient`, `078.change-of-grading`, `078.hilbert-series`. The exported rows state the mathematics; the entries are in the category file [078-graded-modules](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/078-graded-modules.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.65: Super modules over a commutative ring R (1 of 2); I-graded algebras over R (1 of 2)
Deliverable: the obligation pages and the wire scenarios of 8 obligations of `080-super-modules` and `graded-algebras`
Inspect: open `api/obligations/080.tensor-and-symmetry.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/080.tensor-and-symmetry/example.json` holds the request and the answer of the example: R^{0|1}⊗R^{0|1}=R^{1|0} with τ=−1
Acceptance: just test-push

### Unit 237: T30237
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T30237 id = "T30237"
    order = 236
    prerequisites = ["dzackgarza/lean-categories#279:T30361", "dzackgarza/lean-categories#279:T30362"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.65. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.65, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 238: T30238
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.75h
- [ ] T30238 id = "T30238"
    order = 237
    prerequisites = ["T30237"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Super modules over a commutative ring R (080-super-modules). Role: contract. Items: `080.object`, `080.tensor-and-symmetry`, `080.parity-shift`, `080.internal-hom`, `080.supertrace`, `080.super-symmetric-and-exterior`, `080.change-of-rings`. The exported rows state the mathematics; the entries are in the category file [080-super-modules](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/080-super-modules.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 239: T30239
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T30239 id = "T30239"
    order = 238
    prerequisites = ["T30238"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of I-graded algebras over R (graded-algebras). Role: contract. Items: `graded-algebras.object`. The exported rows state the mathematics; the entries are in the category file [graded-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/graded-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.66: I-filtered modules over a commutative ring R (1 of 2)
Deliverable: the obligation pages and the wire scenarios of 15 obligations of `079-filtered-modules`
Inspect: open `api/obligations/079.object.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/079.object/example.json` holds the request and the answer of the example: F_n=polynomials of degree ≤n in R[x]
Acceptance: just test-push

### Unit 240: T30240
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T30240 id = "T30240"
    order = 239
    prerequisites = ["dzackgarza/lean-categories#279:T30367"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.66. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.66, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 241: T30241
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T30241 id = "T30241"
    order = 240
    prerequisites = ["T30240"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of I-filtered modules over a commutative ring R (079-filtered-modules), part 1 of 2. Role: contract. Items: `079.object`, `079.hom`, `079.filtration-step`, `079.order-of-element`, `079.associated-graded`, `079.exhaustive-separated-complete`, `079.strict-maps`, `079.induced-filtrations`. The exported rows state the mathematics; the entries are in the category file [079-filtered-modules](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/079-filtered-modules.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 242: T30242
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.75h
- [ ] T30242 id = "T30242"
    order = 241
    prerequisites = ["T30241"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of I-filtered modules over a commutative ring R (079-filtered-modules), part 2 of 2. Role: contract. Items: `079.filtration-from-grading`, `079.splitting`, `079.filtered-basis`, `079.connected`, `079.completion`, `079.multi-filtration`, `079.tensor-filtration`. The exported rows state the mathematics; the entries are in the category file [079-filtered-modules](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/079-filtered-modules.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.67: Chain complexes of modules over a commutative ring R (1 of 2)
Deliverable: the obligation pages and the wire scenarios of 14 obligations of `081-complexes-modules`
Inspect: open `api/obligations/081.hom.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/081.hom/example.json` holds the request and the answer of the example: multiplication by r is a chain map
Acceptance: just test-push

### Unit 243: T30243
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T30243 id = "T30243"
    order = 242
    prerequisites = ["dzackgarza/lean-categories#279:T30372"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.67. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.67, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 244: T30244
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T30244 id = "T30244"
    order = 243
    prerequisites = ["T30243"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Chain complexes of modules over a commutative ring R (081-complexes-modules), part 1 of 2. Role: contract. Items: `081.object`, `081.hom`, `081.cycles-boundaries`, `081.homology`, `081.homology-representatives`, `081.shift`, `081.homotopy`, `081.homotopy-category`. The exported rows state the mathematics; the entries are in the category file [081-complexes-modules](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/081-complexes-modules.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 245: T30245
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.5h
- [ ] T30245 id = "T30245"
    order = 244
    prerequisites = ["T30244"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Chain complexes of modules over a commutative ring R (081-complexes-modules), part 2 of 2. Role: contract. Items: `081.contraction`, `081.cone`, `081.quasi-isomorphism`, `081.cylinder-and-cocone`, `081.long-exact-sequence`, `081.truncation`. The exported rows state the mathematics; the entries are in the category file [081-complexes-modules](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/081-complexes-modules.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.68: Chain complexes of modules over a commutative ring R (2 of 2)
Deliverable: the obligation pages and the wire scenarios of 17 obligations of `081-complexes-modules`
Inspect: open `api/obligations/081.tensor-complex.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/081.tensor-complex/example.json` holds the request and the answer of the example: (ℤ→²ℤ)⊗(ℤ→²ℤ) has H_1=ℤ/2
Acceptance: just test-push

### Unit 246: T30246
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T30246 id = "T30246"
    order = 245
    prerequisites = ["dzackgarza/lean-categories#279:T30378"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.68. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.68, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 247: T30247
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T30247 id = "T30247"
    order = 246
    prerequisites = ["T30246"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Chain complexes of modules over a commutative ring R (081-complexes-modules), part 1 of 3. Role: contract. Items: `081.tensor-complex`, `081.hom-complex`, `081.free-resolution`, `081.horseshoe`, `081.ext-tor`, `081.homological-dimension`, `081.k-projective-and-derived`, `081.perfect-complex`. The exported rows state the mathematics; the entries are in the category file [081-complexes-modules](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/081-complexes-modules.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 248: T30248
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T30248 id = "T30248"
    order = 247
    prerequisites = ["T30247"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Chain complexes of modules over a commutative ring R (081-complexes-modules), part 2 of 3. Role: contract. Items: `081.double-complex`, `081.filtered-complex`, `081.spectral-sequence`, `081.standard-spectral-sequences`, `081.euler-characteristic`, `081.koszul-complex`, `081.change-of-rings`, `081.dold-kan`. The exported rows state the mathematics; the entries are in the category file [081-complexes-modules](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/081-complexes-modules.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 249: T30249
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T30249 id = "T30249"
    order = 248
    prerequisites = ["T30248"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Chain complexes of modules over a commutative ring R (081-complexes-modules), part 3 of 3. Role: contract. Items: `081.minimal-and-split-complexes`. The exported rows state the mathematics; the entries are in the category file [081-complexes-modules](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/081-complexes-modules.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.69: I-graded modules over a commutative ring R (2 of 2); Coalgebras over a commutative ring R (2 of 2); Algebras with a cell datum (1 of 2); and 1 more category
Deliverable: the obligation pages and the wire scenarios of 16 obligations of `078-graded-modules`, `079-filtered-modules`, `coalgebras-r` and `cellular-algebras`
Inspect: open `api/obligations/078.minimal-generators.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/078.minimal-generators/example.json` holds the request and the answer of the example: k[x,y]: 𝔪 has 2 minimal generators
Acceptance: just test-push

### Unit 250: T30250
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T30250 id = "T30250"
    order = 249
    prerequisites = ["dzackgarza/lean-categories#279:T30380", "dzackgarza/lean-categories#279:T30381", "dzackgarza/lean-categories#279:T30383", "dzackgarza/lean-categories#279:T30385"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.69. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.69, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 251: T30251
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.25h
- [ ] T30251 id = "T30251"
    order = 250
    prerequisites = ["T30250"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of I-graded modules over a commutative ring R (078-graded-modules). Role: contract. Items: `078.modules-over-graded-ring`, `078.minimal-generators`, `078.fp-graded-modules`, `078.betti-numbers`, `078.truncation-and-veronese`. The exported rows state the mathematics; the entries are in the category file [078-graded-modules](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/078-graded-modules.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 252: T30252
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T30252 id = "T30252"
    order = 251
    prerequisites = ["T30251"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of I-filtered modules over a commutative ring R (079-filtered-modules). Role: contract. Items: `079.rees-module`. The exported rows state the mathematics; the entries are in the category file [079-filtered-modules](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/079-filtered-modules.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 253: T30253
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
- [ ] T30253 id = "T30253"
    order = 252
    prerequisites = ["T30252"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Coalgebras over a commutative ring R (coalgebras-r). Role: contract. Items: `coalgebras-r.filtered-and-connected`, `coalgebras-r.graded-coalgebra`, `coalgebras-r.super-coalgebra`, `coalgebras-r.cofree-coalgebra`. The exported rows state the mathematics; the entries are in the category file [coalgebras-r](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/coalgebras-r.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 254: T30254
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.5h
- [ ] T30254 id = "T30254"
    order = 253
    prerequisites = ["T30253"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Algebras with a cell datum (cellular-algebras). Role: contract. Items: `cellular-algebras.cell-datum`, `cellular-algebras.forget-to-based-algebras`, `cellular-algebras.cellular-involution`, `cellular-algebras.cell-module`, `cellular-algebras.cell-form`, `cellular-algebras.tensor-product`. The exported rows state the mathematics; the entries are in the category file [cellular-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/cellular-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.70: (R,S)-bimodules over rings R (2 of 2); I-filtered associative unital R-algebras (1 of 2); Bialgebras and Hopf algebras over a commutative ring R (1 of 2)
Deliverable: the obligation pages and the wire scenarios of 14 obligations of `077-bimodules`, `filtered-algebras` and `076-bialgebras-and-hopf-algebras`
Inspect: open `api/obligations/077.derivations-and-hochschild.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/077.derivations-and-hochschild/example.json` holds the request and the answer of the example: HH_0(M_n(k),M_n(k))≅k and HH_n=0 for n>0
Acceptance: just test-push

### Unit 255: T30255
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T30255 id = "T30255"
    order = 254
    prerequisites = ["dzackgarza/lean-categories#279:T30386", "dzackgarza/lean-categories#279:T30387", "dzackgarza/lean-categories#279:T30392"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.70. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.70, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 256: T30256
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T30256 id = "T30256"
    order = 255
    prerequisites = ["T30255"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of (R,S)-bimodules over rings R (077-bimodules). Role: contract. Items: `077.derivations-and-hochschild`, `077.square-zero-extension`. The exported rows state the mathematics; the entries are in the category file [077-bimodules](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/077-bimodules.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 257: T30257
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T30257 id = "T30257"
    order = 256
    prerequisites = ["T30256"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of I-filtered associative unital R-algebras (filtered-algebras). Role: contract. Items: `filtered-algebras.object`, `filtered-algebras.associated-graded-algebra`. The exported rows state the mathematics; the entries are in the category file [filtered-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/filtered-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 258: T30258
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T30258 id = "T30258"
    order = 257
    prerequisites = ["T30257"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Bialgebras and Hopf algebras over a commutative ring R (076-bialgebras-and-hopf-algebras), part 1 of 2. Role: contract. Items: `076.bialgebra`, `076.hom`, `076.monoid-algebra`, `076.monoid-algebra-adjunction`, `076.group-like-monoid`, `076.primitive-lie-algebra`, `076.antipode`, `076.is-hopf`. The exported rows state the mathematics; the entries are in the category file [076-bialgebras-and-hopf-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/076-bialgebras-and-hopf-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 259: T30259
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T30259 id = "T30259"
    order = 258
    prerequisites = ["T30258"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Bialgebras and Hopf algebras over a commutative ring R (076-bialgebras-and-hopf-algebras), part 2 of 2. Role: contract. Items: `076.augmentation-ideal`, `076.group-algebra-is-domain`. The exported rows state the mathematics; the entries are in the category file [076-bialgebras-and-hopf-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/076-bialgebras-and-hopf-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.71: Bialgebras and Hopf algebras over a commutative ring R (2 of 2)
Deliverable: the obligation pages and the wire scenarios of 11 obligations of `076-bialgebras-and-hopf-algebras`
Inspect: open `api/obligations/076.quotient.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/076.quotient/example.json` holds the request and the answer of the example: R[G]·I_N gives R[G/N]
Acceptance: just test-push

### Unit 260: T30260
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T30260 id = "T30260"
    order = 259
    prerequisites = ["dzackgarza/lean-categories#279:T30396"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.71. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.71, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 261: T30261
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T30261 id = "T30261"
    order = 260
    prerequisites = ["T30260"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Bialgebras and Hopf algebras over a commutative ring R (076-bialgebras-and-hopf-algebras), part 1 of 2. Role: contract. Items: `076.quotient`, `076.affine-group-schemes`, `076.tensor-hopf-algebra`, `076.shuffle-hopf-algebra`, `076.graded-filtered-connected`, `076.antipode-of-connected`, `076.integrals`, `076.modules-monoidal`. The exported rows state the mathematics; the entries are in the category file [076-bialgebras-and-hopf-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/076-bialgebras-and-hopf-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 262: T30262
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
- [ ] T30262 id = "T30262"
    order = 261
    prerequisites = ["T30261"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Bialgebras and Hopf algebras over a commutative ring R (076-bialgebras-and-hopf-algebras), part 2 of 2. Role: contract. Items: `076.module-algebra-smash`, `076.quasitriangular`, `076.twist`. The exported rows state the mathematics; the entries are in the category file [076-bialgebras-and-hopf-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/076-bialgebras-and-hopf-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.72: Representations of a group G on modules over a commutative ring R (1 of 3)
Deliverable: the obligation pages and the wire scenarios of 13 obligations of `084-group-modules`
Inspect: open `api/obligations/084.group-algebra-modules.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/084.group-algebra-modules/example.json` holds the request and the answer of the example: regular representation = left regular module
Acceptance: just test-push

### Unit 263: T30263
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T30263 id = "T30263"
    order = 262
    prerequisites = ["dzackgarza/lean-categories#279:T30401"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.72. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.72, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 264: T30264
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T30264 id = "T30264"
    order = 263
    prerequisites = ["T30263"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Representations of a group G on modules over a commutative ring R (084-group-modules), part 1 of 2. Role: contract. Items: `084.object`, `084.hom`, `084.group-algebra-modules`, `084.forget-to-g-sets`, `084.trivial-representation`, `084.invariants`, `084.coinvariants`, `084.hom-and-dual`. The exported rows state the mathematics; the entries are in the category file [084-group-modules](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/084-group-modules.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 265: T30265
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.25h
- [ ] T30265 id = "T30265"
    order = 264
    prerequisites = ["T30264"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Representations of a group G on modules over a commutative ring R (084-group-modules), part 2 of 2. Role: contract. Items: `084.direct-sums`, `084.schur-functors`, `084.coinduction`, `084.projection-formula-mackey`, `084.irreducible-and-semisimple`. The exported rows state the mathematics; the entries are in the category file [084-group-modules](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/084-group-modules.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.73: Representations of a group G on modules over a commutative ring R (2 of 3); Groups (5 of 6); Associative unital algebras over a commutative ring R (3 of 3); and 1 more category
Deliverable: the obligation pages and the wire scenarios of 11 obligations of `084-group-modules`, `013-groups` and `075-associative-unital-algebras`
Inspect: open `api/obligations/084.character.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/084.character/example.json` holds the request and the answer of the example: permutation representation: fixed points of g
Acceptance: just test-push

### Unit 266: T30266
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T30266 id = "T30266"
    order = 265
    prerequisites = ["dzackgarza/lean-categories#279:T30404", "dzackgarza/lean-categories#279:T30405", "dzackgarza/lean-categories#279:T30406", "dzackgarza/lean-categories#279:T30407"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.73. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.73, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 267: T30267
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T30267 id = "T30267"
    order = 266
    prerequisites = ["T30266"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Representations of a group G on modules over a commutative ring R (084-group-modules). Role: contract. Items: `084.character`, `084.character-orthogonality`, `084.character-table`, `084.operations-on-characters`, `084.frobenius-schur`, `084.scalar-change`, `084.group-cohomology`, `084.projective-and-relative`. The exported rows state the mathematics; the entries are in the category file [084-group-modules](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/084-group-modules.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 268: T30268
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T30268 id = "T30268"
    order = 267
    prerequisites = ["T30267"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Groups (013-groups). Role: contract. Items: `013.fox-derivative`. The exported rows state the mathematics; the entries are in the category file [013-groups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/013-groups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 269: T30269
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T30269 id = "T30269"
    order = 268
    prerequisites = ["T30268"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Associative unital algebras over a commutative ring R (075-associative-unital-algebras). Role: contract. Items: `075.free-algebra-basis`, `075.groebner-basis`. The exported rows state the mathematics; the entries are in the category file [075-associative-unital-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/075-associative-unital-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.74: Algebras with a chosen module basis (2 of 2); Skew polynomial rings A[x;σ,δ] and their modules (1 of 2); Groups with chosen generators and relators (3 of 3)
Deliverable: the obligation pages and the wire scenarios of 17 obligations of `algebras-with-basis`, `ore-modules` and `presented-groups`
Inspect: open `api/obligations/algebras-with-basis.moebius-algebra.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/algebras-with-basis.moebius-algebra/example.json` holds the request and the answer of the example: L={0<1}: I₀=E₀−E₁, I₁=E₁
Acceptance: just test-push

### Unit 270: T30270
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T30270 id = "T30270"
    order = 269
    prerequisites = ["dzackgarza/lean-categories#279:T30408", "dzackgarza/lean-categories#279:T30412", "dzackgarza/lean-categories#279:T30413"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.74. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.74, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 271: T30271
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T30271 id = "T30271"
    order = 270
    prerequisites = ["T30270"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Algebras with a chosen module basis (algebras-with-basis). Role: contract. Items: `algebras-with-basis.moebius-algebra`, `algebras-with-basis.quantum-moebius-algebra`. The exported rows state the mathematics; the entries are in the category file [algebras-with-basis](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/algebras-with-basis.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 272: T30272
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T30272 id = "T30272"
    order = 271
    prerequisites = ["T30271"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Skew polynomial rings A[x;σ,δ] and their modules (ore-modules), part 1 of 2. Role: contract. Items: `ore-modules.object`, `ore-modules.ore-polynomial-arithmetic`, `ore-modules.division-gcd`, `ore-modules.operator-action-and-evaluation`, `ore-modules.hom`, `ore-modules.submodules-and-saturation`, `ore-modules.companion-module`, `ore-modules.tensor-and-dual`. The exported rows state the mathematics; the entries are in the category file [ore-modules](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/ore-modules.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 273: T30273
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
- [ ] T30273 id = "T30273"
    order = 272
    prerequisites = ["T30272"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Skew polynomial rings A[x;σ,δ] and their modules (ore-modules), part 2 of 2. Role: contract. Items: `ore-modules.iterated-and-g-algebra`, `ore-modules.weyl-algebra`, `ore-modules.q-commuting`, `ore-modules.frobenius-modules`. The exported rows state the mathematics; the entries are in the category file [ore-modules](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/ore-modules.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 274: T30274
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
- [ ] T30274 id = "T30274"
    order = 273
    prerequisites = ["T30273"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Groups with chosen generators and relators (presented-groups). Role: contract. Items: `presented-groups.alexander-matrix`, `presented-groups.characteristic-varieties`, `presented-groups.cohomology-from-presentation`. The exported rows state the mathematics; the entries are in the category file [presented-groups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/presented-groups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.75: Categories (4 of 5)
Deliverable: the obligation pages and the wire scenarios of 15 obligations of `categories`
Inspect: open `api/obligations/categories.functor-value.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/categories.functor-value/example.json` holds the request and the answer of the example: P_direct(k↦k+1:[2]→[3])({0,1})={1,2}
Acceptance: just test-push

### Unit 275: T30275
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T30275 id = "T30275"
    order = 274
    prerequisites = ["dzackgarza/lean-categories#279:T30420"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.75. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.75, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 276: T30276
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T30276 id = "T30276"
    order = 275
    prerequisites = ["T30275"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Categories (categories), part 1 of 2. Role: contract. Items: `categories.functor-value`, `categories.identity-and-composite`, `categories.vertical-and-horizontal-composition`, `categories.connected-components`, `categories.arrow`, `categories.slice`, `categories.iso-comma`, `categories.elements`. The exported rows state the mathematics; the entries are in the category file [categories](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/categories.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 277: T30277
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.75h
- [ ] T30277 id = "T30277"
    order = 276
    prerequisites = ["T30276"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Categories (categories), part 2 of 2. Role: contract. Items: `categories.grothendieck`, `categories.full-subcategory`, `categories.wide-subcategory`, `categories.subcategory-order`, `categories.quotient`, `categories.localization`, `categories.delooping`. The exported rows state the mathematics; the entries are in the category file [categories](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/categories.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.76: Categories (5 of 5)
Deliverable: the obligation pages and the wire scenarios of 13 obligations of `categories`
Inspect: open `api/obligations/categories.groupoid.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/categories.groupoid/example.json` holds the request and the answer of the example: the action groupoid of S_3 on [3] is equivalent to B(ℤ/2)
Acceptance: just test-push

### Unit 278: T30278
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T30278 id = "T30278"
    order = 277
    prerequisites = ["dzackgarza/lean-categories#279:T30425"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.76. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.76, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 279: T30279
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T30279 id = "T30279"
    order = 278
    prerequisites = ["T30278"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Categories (categories), part 1 of 2. Role: contract. Items: `categories.groupoid`, `categories.core`, `categories.full-faithful-essentially-surjective`, `categories.equivalence`, `categories.skeleton`, `categories.adjunction-monad`, `categories.idempotent-completion`, `categories.limit-of-a-diagram`. The exported rows state the mathematics; the entries are in the category file [categories](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/categories.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 280: T30280
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.25h
- [ ] T30280 id = "T30280"
    order = 279
    prerequisites = ["T30279"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Categories (categories), part 2 of 2. Role: contract. Items: `categories.final-functor`, `categories.monoidal-structure`, `categories.monoidal-functor`, `categories.monomorphism-epimorphism-isomorphism`, `categories.abelian`. The exported rows state the mathematics; the entries are in the category file [categories](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/categories.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.77: Diagrams of sets (2 of 2); Finite sets (4 of 4); Infinite sets (2 of 2); and 2 more categories
Deliverable: the obligation pages and the wire scenarios of 12 obligations of `diagrams-sets`, `infinite-sets` and `retracts-sets`
Inspect: open `api/obligations/diagrams-sets.yoneda.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/diagrams-sets.yoneda/example.json` holds the request and the answer of the example: natural transformations from Sets(1,−) to P_direct correspond to the 2 elements of P(1)
Acceptance: just test-push

### Unit 281: T30281
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T30281 id = "T30281"
    order = 280
    prerequisites = ["dzackgarza/lean-categories#279:T30429", "dzackgarza/lean-categories#279:T30431", "dzackgarza/lean-categories#279:T30432", "dzackgarza/lean-categories#279:T30433"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.77. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.77, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 282: T30282
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T30282 id = "T30282"
    order = 281
    prerequisites = ["T30281"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Diagrams of sets (diagrams-sets), part 1 of 2. Role: contract. Items: `diagrams-sets.yoneda`, `diagrams-sets.representable`, `diagrams-sets.restriction`, `diagrams-sets.left-kan-extension`, `diagrams-sets.right-kan-extension`, `diagrams-sets.kan-extension-comparison`, `diagrams-sets.exponential`, `diagrams-sets.subdiagrams-and-classifier`. The exported rows state the mathematics; the entries are in the category file [diagrams-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/diagrams-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 283: T30283
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T30283 id = "T30283"
    order = 282
    prerequisites = ["T30282"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Diagrams of sets (diagrams-sets), part 2 of 2. Role: contract. Items: `diagrams-sets.coend-and-end`. The exported rows state the mathematics; the entries are in the category file [diagrams-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/diagrams-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 284: T30284
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T30284 id = "T30284"
    order = 283
    prerequisites = ["T30283"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Infinite sets (infinite-sets). Role: contract. Items: `infinite-sets.forget-to-sets`, `infinite-sets.closure-properties`. The exported rows state the mathematics; the entries are in the category file [infinite-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/infinite-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 285: T30285
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T30285 id = "T30285"
    order = 284
    prerequisites = ["T30284"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Sets with a chosen retraction (retracts-sets). Role: contract. Items: `retracts-sets.to-idempotent`. The exported rows state the mathematics; the entries are in the category file [retracts-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/retracts-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.78: Topological spaces (1 of 2)
Deliverable: the obligation pages and the wire scenarios of 13 obligations of `082-topological-spaces`
Inspect: open `api/obligations/082.topological-space.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/082.topological-space/example.json` holds the request and the answer of the example: {∅,{1},{1,2}} on {1,2}
Acceptance: just test-push

### Unit 286: T30286
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T30286 id = "T30286"
    order = 285
    prerequisites = ["dzackgarza/lean-categories#279:T30438"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.78. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.78, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 287: T30287
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T30287 id = "T30287"
    order = 286
    prerequisites = ["T30286"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Topological spaces (082-topological-spaces), part 1 of 2. Role: contract. Items: `082.topological-space`, `082.generated-topology`, `082.continuous-map`, `082.specialization`, `082.limit`, `082.colimit`, `082.subspace`, `082.closure-interior`. The exported rows state the mathematics; the entries are in the category file [082-topological-spaces](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/082-topological-spaces.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 288: T30288
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.25h
- [ ] T30288 id = "T30288"
    order = 287
    prerequisites = ["T30287"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Topological spaces (082-topological-spaces), part 2 of 2. Role: contract. Items: `082.homeomorphism`, `082.separation-axioms`, `082.kolmogorov-quotient`, `082.is-compact`, `082.map-classes`. The exported rows state the mathematics; the entries are in the category file [082-topological-spaces](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/082-topological-spaces.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.79: Topological spaces (2 of 2); Frames and locales (1 of 2); Complete discretely valued fields (2 of 2); and 2 more categories
Deliverable: the obligation pages and the wire scenarios of 13 obligations of `082-topological-spaces`, `frames` and `009-linear-orders`
Inspect: open `api/obligations/082.components.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/082.components/example.json` holds the request and the answer of the example: ℚ has one component per point
Acceptance: just test-push

### Unit 289: T30289
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T30289 id = "T30289"
    order = 288
    prerequisites = ["dzackgarza/lean-categories#279:T30442", "dzackgarza/lean-categories#279:T30443", "dzackgarza/lean-categories#279:T30444", "dzackgarza/lean-categories#279:T30445"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.79. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.79, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 290: T30290
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T30290 id = "T30290"
    order = 289
    prerequisites = ["T30289"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Topological spaces (082-topological-spaces), part 1 of 2. Role: contract. Items: `082.is-connected`, `082.components`, `082.local-properties`, `082.countability`, `082.mapping-space`, `082.krull-dimension`, `082.homotopy`, `082.singular-homology`. The exported rows state the mathematics; the entries are in the category file [082-topological-spaces](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/082-topological-spaces.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 291: T30291
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T30291 id = "T30291"
    order = 290
    prerequisites = ["T30290"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Topological spaces (082-topological-spaces), part 2 of 2. Role: contract. Items: `082.is-sober`, `082.sheaf-cohomology`. The exported rows state the mathematics; the entries are in the category file [082-topological-spaces](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/082-topological-spaces.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 292: T30292
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T30292 id = "T30292"
    order = 291
    prerequisites = ["T30291"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Frames and locales (frames). Role: contract. Items: `frames.frame`, `frames.opens`. The exported rows state the mathematics; the entries are in the category file [frames](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/frames.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 293: T30293
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T30293 id = "T30293"
    order = 292
    prerequisites = ["T30292"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Linearly ordered sets (009-linear-orders). Role: contract. Items: `009.order-topology`. The exported rows state the mathematics; the entries are in the category file [009-linear-orders](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/009-linear-orders.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.80: Hausdorff spaces; Open subsets of real vector spaces and smooth maps (1 of 2); Uniform spaces; and 1 more category
Deliverable: the obligation pages and the wire scenarios of 14 obligations and 2 new value forms of `hausdorff-spaces`, `smooth-maps` and `uniform-spaces`
Inspect: open `api/obligations/smooth-maps.map.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/smooth-maps.map/example.json` holds the request and the answer of the example: x↦x/(1+x²) is a map ℝ→ℝ
Acceptance: just test-push

### Unit 294: T30294
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T30294 id = "T30294"
    order = 293
    prerequisites = ["dzackgarza/lean-categories#279:T30447", "dzackgarza/lean-categories#279:T30448", "dzackgarza/lean-categories#279:T30451", "dzackgarza/lean-categories#279:T30453"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.80. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.80, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 295: T30295
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T30295 id = "T30295"
    order = 294
    prerequisites = ["T30294"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Hausdorff spaces (hausdorff-spaces). Role: contract. Items: `hausdorff-spaces.is-hausdorff`, `hausdorff-spaces.limit-of-filter`. The exported rows state the mathematics; the entries are in the category file [hausdorff-spaces](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/hausdorff-spaces.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 296: T30296
Paths: api/**, CasContract/**, tests/scenarios/laws/**, tests/scenarios/forms/**
Budget: 2h
- [ ] T30296 id = "T30296"
    order = 295
    prerequisites = ["T30295"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Open subsets of real vector spaces and smooth maps (smooth-maps). Role: contract. Items: `smooth-maps.map`, `smooth-maps.derivative`, `smooth-maps.higher-derivatives`, `smooth-maps.exponential-and-trigonometric`, `smooth-maps.limit` (form: a limit as a registered function f: A → ℝ and a point a that is a real number, +∞ or −∞; a malformed one has a function without this point in the closure of its source), `smooth-maps.arctangent`, `smooth-maps.integral` (form: an integral as two real bounds and a registered real function; a malformed one has a function with another target), `smooth-maps.taylor`. The exported rows state the mathematics; the entries are in the category file [smooth-maps](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/smooth-maps.md). The value that stands in the bracket after an item needs a form of its own. Define it in `CasContract/Value.lean` with its encoder, decoder and round-trip check, describe it in `api/wire-examples.md` with one example, and write `tests/scenarios/forms/<item id>/accepted.json` and `malformed.json`; the second one breaks the condition that the bracket states. A map or a family is sent as a registered map or by its values on a finite index set, never as text of a program. Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `cas-peer run` accepts each `accepted.json` and prints `malformed` for each `malformed.json` below `tests/scenarios/forms/` of these items; `just test-commit` exits 0."

### Unit 297: T30297
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
- [ ] T30297 id = "T30297"
    order = 296
    prerequisites = ["T30296"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Uniform spaces (uniform-spaces). Role: contract. Items: `uniform-spaces.uniform-space`, `uniform-spaces.limit`, `uniform-spaces.completion`, `uniform-spaces.from-topological-group`. The exported rows state the mathematics; the entries are in the category file [uniform-spaces](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/uniform-spaces.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.81: Hausdorff topological commutative monoids; Topological rings
Deliverable: the obligation pages and the wire scenarios of 8 obligations of `038-hausdorff-topological-commutative-monoids` and `topological-rings`
Inspect: open `api/obligations/038.finite-biproduct.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/038.finite-biproduct/example.json` holds the request and the answer of the example: + : Y×Y → Y is the map extending (id,id)
Acceptance: just test-push

### Unit 298: T30298
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T30298 id = "T30298"
    order = 297
    prerequisites = ["dzackgarza/lean-categories#279:T30459"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.81. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.81, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 299: T30299
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.75h
- [ ] T30299 id = "T30299"
    order = 298
    prerequisites = ["T30298"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Hausdorff topological commutative monoids (038-hausdorff-topological-commutative-monoids). Role: contract. Items: `038.topological-commutative-monoid`, `038.finite-biproduct`, `038.has-sum`, `038.summable-families`, `038.sum`, `038.locally-finite-family`, `038.power-series-object`. The exported rows state the mathematics; the entries are in the category file [038-hausdorff-topological-commutative-monoids](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/038-hausdorff-topological-commutative-monoids.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 300: T30300
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T30300 id = "T30300"
    order = 299
    prerequisites = ["T30299"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Topological rings (topological-rings). Role: contract. Items: `topological-rings.topological-ring`. The exported rows state the mathematics; the entries are in the category file [topological-rings](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/topological-rings.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.82: Compact Hausdorff spaces; Extended pseudometric spaces
Deliverable: the obligation pages and the wire scenarios of 12 obligations of `compact-hausdorff-spaces` and `extended-pseudometric-spaces`
Inspect: open `api/obligations/compact-hausdorff-spaces.stone-cech.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/compact-hausdorff-spaces.stone-cech/example.json` holds the request and the answer of the example: β(ℕ) = ultrafilters on ℕ
Acceptance: just test-push

### Unit 301: T30301
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T30301 id = "T30301"
    order = 300
    prerequisites = ["dzackgarza/lean-categories#279:T30462", "dzackgarza/lean-categories#279:T30466"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.82. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.82, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 302: T30302
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
- [ ] T30302 id = "T30302"
    order = 301
    prerequisites = ["T30301"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Compact Hausdorff spaces (compact-hausdorff-spaces). Role: contract. Items: `compact-hausdorff-spaces.stone-cech`, `compact-hausdorff-spaces.one-point-compactification`, `compact-hausdorff-spaces.forget-to-uniform-spaces`. The exported rows state the mathematics; the entries are in the category file [compact-hausdorff-spaces](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/compact-hausdorff-spaces.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 303: T30303
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T30303 id = "T30303"
    order = 302
    prerequisites = ["T30302"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Extended pseudometric spaces (extended-pseudometric-spaces), part 1 of 2. Role: contract. Items: `extended-pseudometric-spaces.extended-pseudometric-space`, `extended-pseudometric-spaces.generated-pseudometric`, `extended-pseudometric-spaces.nonexpansive-map`, `extended-pseudometric-spaces.to-uniform-spaces`, `extended-pseudometric-spaces.limit`, `extended-pseudometric-spaces.colimit`, `extended-pseudometric-spaces.tensor-and-hom`, `extended-pseudometric-spaces.separation-quotient`. The exported rows state the mathematics; the entries are in the category file [extended-pseudometric-spaces](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/extended-pseudometric-spaces.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 304: T30304
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T30304 id = "T30304"
    order = 303
    prerequisites = ["T30303"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Extended pseudometric spaces (extended-pseudometric-spaces), part 2 of 2. Role: contract. Items: `extended-pseudometric-spaces.finite-components`. The exported rows state the mathematics; the entries are in the category file [extended-pseudometric-spaces](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/extended-pseudometric-spaces.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.83: Metric spaces (1 of 2)
Deliverable: the obligation pages and the wire scenarios of 14 obligations of `083-metric-spaces`
Inspect: open `api/obligations/083.metric-space.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/083.metric-space/example.json` holds the request and the answer of the example: p-adic distance on ℚ
Acceptance: just test-push

### Unit 305: T30305
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T30305 id = "T30305"
    order = 304
    prerequisites = ["dzackgarza/lean-categories#279:T30471"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.83. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.83, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 306: T30306
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T30306 id = "T30306"
    order = 305
    prerequisites = ["T30305"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Metric spaces (083-metric-spaces), part 1 of 2. Role: contract. Items: `083.metric-space`, `083.dist`, `083.isometry`, `083.lipschitz-map`, `083.to-topological-spaces`, `083.balls`, `083.subspace`, `083.other-product-metrics`. The exported rows state the mathematics; the entries are in the category file [083-metric-spaces](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/083-metric-spaces.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 307: T30307
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.5h
- [ ] T30307 id = "T30307"
    order = 306
    prerequisites = ["T30306"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Metric spaces (083-metric-spaces), part 2 of 2. Role: contract. Items: `083.inductive-limit`, `083.distance-to-subset`, `083.hausdorff-distance`, `083.is-ultrametric`, `083.kuratowski-embedding`, `083.dimension`. The exported rows state the mathematics; the entries are in the category file [083-metric-spaces](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/083-metric-spaces.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.84: Complete metric spaces; Metric spaces (2 of 2); Berkovich analytic spaces over a nonarchimedean field (1 of 4)
Deliverable: the obligation pages and the wire scenarios of 11 obligations of `complete-metric-spaces`, `083-metric-spaces` and `berkovich-spaces`
Inspect: open `api/obligations/complete-metric-spaces.completion.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/complete-metric-spaces.completion/example.json` holds the request and the answer of the example: ℚ ↦ ℝ and ℤ with the p-adic distance ↦ ℤ_p
Acceptance: just test-push

### Unit 308: T30308
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T30308 id = "T30308"
    order = 307
    prerequisites = ["dzackgarza/lean-categories#279:T30474", "dzackgarza/lean-categories#279:T30475", "dzackgarza/lean-categories#279:T30477"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.84. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.84, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 309: T30309
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
- [ ] T30309 id = "T30309"
    order = 308
    prerequisites = ["T30308"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Complete metric spaces (complete-metric-spaces). Role: contract. Items: `complete-metric-spaces.is-complete`, `complete-metric-spaces.completion`, `complete-metric-spaces.polish`, `complete-metric-spaces.inverse-limit`. The exported rows state the mathematics; the entries are in the category file [complete-metric-spaces](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/complete-metric-spaces.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 310: T30310
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T30310 id = "T30310"
    order = 309
    prerequisites = ["T30309"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Metric spaces (083-metric-spaces). Role: contract. Items: `083.is-totally-bounded`. The exported rows state the mathematics; the entries are in the category file [083-metric-spaces](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/083-metric-spaces.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 311: T30311
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.5h
- [ ] T30311 id = "T30311"
    order = 310
    prerequisites = ["T30310"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Berkovich analytic spaces over a nonarchimedean field (berkovich-spaces). Role: contract. Items: `berkovich-spaces.seminorm-space`, `berkovich-spaces.points`, `berkovich-spaces.order-and-join`, `berkovich-spaces.kernels`, `berkovich-spaces.metrics`, `berkovich-spaces.to-topological-spaces`. The exported rows state the mathematics; the entries are in the category file [berkovich-spaces](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/berkovich-spaces.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.85: Enclosures (1 of 2); Ordered fields (2 of 2); Stone spaces; and 3 more categories
Deliverable: the obligation pages and the wire scenarios of 15 obligations of `real-enclosures`, `ordered-fields`, `stone-spaces`, `007-boolean-algebras` and `valued-fields`
Inspect: open `api/obligations/real-enclosures.enclosure.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/real-enclosures.enclosure/example.json` holds the request and the answer of the example: the 53-bit ball around 1/3 has positive radius
Acceptance: just test-push

### Unit 312: T30312
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T30312 id = "T30312"
    order = 311
    prerequisites = ["dzackgarza/lean-categories#279:T30480", "dzackgarza/lean-categories#279:T30481", "dzackgarza/lean-categories#279:T30482", "dzackgarza/lean-categories#279:T30485", "dzackgarza/lean-categories#279:T30486"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.85. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.85, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 313: T30313
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T30313 id = "T30313"
    order = 312
    prerequisites = ["T30312"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Enclosures (real-enclosures), part 1 of 2. Role: contract. Items: `real-enclosures.enclosure`, `real-enclosures.extension`, `real-enclosures.arithmetic`, `real-enclosures.set-operations`, `real-enclosures.measures`, `real-enclosures.decided-values`, `real-enclosures.elementary-functions`, `real-enclosures.verified-root`. The exported rows state the mathematics; the entries are in the category file [real-enclosures](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/real-enclosures.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 314: T30314
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T30314 id = "T30314"
    order = 313
    prerequisites = ["T30313"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Enclosures (real-enclosures), part 2 of 2. Role: contract. Items: `real-enclosures.verified-integral`, `real-enclosures.limit-of-enclosures`. The exported rows state the mathematics; the entries are in the category file [real-enclosures](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/real-enclosures.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 315: T30315
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T30315 id = "T30315"
    order = 314
    prerequisites = ["T30314"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Ordered fields (ordered-fields). Role: contract. Items: `ordered-fields.elementary-functions`. The exported rows state the mathematics; the entries are in the category file [ordered-fields](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/ordered-fields.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 316: T30316
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T30316 id = "T30316"
    order = 315
    prerequisites = ["T30315"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Stone spaces (stone-spaces). Role: contract. Items: `stone-spaces.stone-space`, `stone-spaces.clopens`. The exported rows state the mathematics; the entries are in the category file [stone-spaces](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/stone-spaces.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 317: T30317
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T30317 id = "T30317"
    order = 316
    prerequisites = ["T30316"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Boolean algebras (007-boolean-algebras). Role: contract. Items: `007.stone-duality`. The exported rows state the mathematics; the entries are in the category file [007-boolean-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/007-boolean-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 318: T30318
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T30318 id = "T30318"
    order = 317
    prerequisites = ["T30317"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Fields with a chosen valuation (valued-fields). Role: contract. Items: `valued-fields.completion`. The exported rows state the mathematics; the entries are in the category file [valued-fields](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/valued-fields.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.87: Rational polyhedral cones in lattices (1 of 3); Schemes (1 of 3)
Deliverable: the obligation pages and the wire scenarios of 17 obligations and 1 new value form of `rational-cones` and `036-schemes`
Inspect: open `api/obligations/rational-cones.from-generators.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/rational-cones.from-generators/example.json` holds the request and the answer of the example: cone{(1,0),(1,1),(0,1)} = first quadrant
Acceptance: just test-push

### Unit 319: T30319
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T30319 id = "T30319"
    order = 318
    prerequisites = ["dzackgarza/lean-categories#279:T30487", "dzackgarza/lean-categories#279:T30492"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.87. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.87, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 320: T30320
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T30320 id = "T30320"
    order = 319
    prerequisites = ["T30319"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Rational polyhedral cones in lattices (rational-cones). Role: contract. Items: `rational-cones.from-generators`, `rational-cones.dual`. The exported rows state the mathematics; the entries are in the category file [rational-cones](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/rational-cones.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 321: T30321
Paths: api/**, CasContract/**, tests/scenarios/laws/**, tests/scenarios/forms/**
Budget: 2h
- [ ] T30321 id = "T30321"
    order = 320
    prerequisites = ["T30320"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Schemes (036-schemes), part 1 of 2. Role: contract. Items: `036.spec`, `036.global-sections`, `036.spec-gamma`, `036.is-affine`, `036.underlying-space`, `036.point`, `036.closed-points` (form: a point x of a scheme X as the open affine set with the prime ideal of its ring that x stands for, with its residue field κ(x); the map Spec κ(x) → X can stand in the place of any map; a malformed point has an ideal of another ring; this is the last form of issue #14 of this repository, which is closed with links to all of them), `036.functor-of-points`. The exported rows state the mathematics; the entries are in the category file [036-schemes](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/036-schemes.md). The value that stands in the bracket after an item needs a form of its own. Define it in `CasContract/Value.lean` with its encoder, decoder and round-trip check, describe it in `api/wire-examples.md` with one example, and write `tests/scenarios/forms/<item id>/accepted.json` and `malformed.json`; the second one breaks the condition that the bracket states. A map or a family is sent as a registered map or by its values on a finite index set, never as text of a program. Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `cas-peer run` accepts each `accepted.json` and prints `malformed` for each `malformed.json` below `tests/scenarios/forms/` of these items; `just test-commit` exits 0."

### Unit 322: T30322
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.75h
- [ ] T30322 id = "T30322"
    order = 321
    prerequisites = ["T30321"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Schemes (036-schemes), part 2 of 2. Role: contract. Items: `036.open-subscheme`, `036.quasi-compact`, `036.glue`, `036.fibre-product`, `036.closed-subscheme`, `036.scheme-image`, `036.reduced`. The exported rows state the mathematics; the entries are in the category file [036-schemes](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/036-schemes.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.88: Schemes (2 of 3)
Deliverable: the obligation pages and the wire scenarios of 7 obligations of `036-schemes`
Inspect: open `api/obligations/036.components.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/036.components/example.json` holds the request and the answer of the example: V(xy) has 2 components and is connected
Acceptance: just test-push

### Unit 323: T30323
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T30323 id = "T30323"
    order = 322
    prerequisites = ["dzackgarza/lean-categories#279:T30494"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.88. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.88, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 324: T30324
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.75h
- [ ] T30324 id = "T30324"
    order = 323
    prerequisites = ["T30323"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Schemes (036-schemes). Role: contract. Items: `036.components`, `036.dimension`, `036.integral`, `036.noetherian`, `036.normal`, `036.regular`, `036.proj`. The exported rows state the mathematics; the entries are in the category file [036-schemes](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/036-schemes.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.89: Sheaves of modules on schemes (1 of 2)
Deliverable: the obligation pages and the wire scenarios of 12 obligations of `quasicoherent-sheaves`
Inspect: open `api/obligations/quasicoherent-sheaves.quasi-coherent.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/quasicoherent-sheaves.quasi-coherent/example.json` holds the request and the answer of the example: Ideal sheaves of closed subschemes are quasi-coherent
Acceptance: just test-push

### Unit 325: T30325
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T30325 id = "T30325"
    order = 324
    prerequisites = ["dzackgarza/lean-categories#279:T30499"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.89. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.89, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 326: T30326
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T30326 id = "T30326"
    order = 325
    prerequisites = ["T30325"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Sheaves of modules on schemes (quasicoherent-sheaves), part 1 of 2. Role: contract. Items: `quasicoherent-sheaves.module`, `quasicoherent-sheaves.quasi-coherent`, `quasicoherent-sheaves.pullback`, `quasicoherent-sheaves.cohomology`, `quasicoherent-sheaves.differentials`, `quasicoherent-sheaves.locally-free`, `quasicoherent-sheaves.sheaf-hom-and-ext`, `quasicoherent-sheaves.support-and-annihilator`. The exported rows state the mathematics; the entries are in the category file [quasicoherent-sheaves](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/quasicoherent-sheaves.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 327: T30327
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
- [ ] T30327 id = "T30327"
    order = 326
    prerequisites = ["T30326"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Sheaves of modules on schemes (quasicoherent-sheaves), part 2 of 2. Role: contract. Items: `quasicoherent-sheaves.reflexive`, `quasicoherent-sheaves.dualizing`, `quasicoherent-sheaves.twist`, `quasicoherent-sheaves.regularity`. The exported rows state the mathematics; the entries are in the category file [quasicoherent-sheaves](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/quasicoherent-sheaves.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.90: Schemes over a base (1 of 2)
Deliverable: the obligation pages and the wire scenarios of 15 obligations of `037-schemes-over-ring`
Inspect: open `api/obligations/037.affine-morphism.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/037.affine-morphism/example.json` holds the request and the answer of the example: 𝔸¹∖0 → 𝔸¹ is affine, with algebra k[t,t⁻¹]
Acceptance: just test-push

### Unit 328: T30328
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T30328 id = "T30328"
    order = 327
    prerequisites = ["dzackgarza/lean-categories#279:T30504"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.90. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.90, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 329: T30329
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T30329 id = "T30329"
    order = 328
    prerequisites = ["T30328"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Schemes over a base (037-schemes-over-ring), part 1 of 2. Role: contract. Items: `037.over`, `037.affine-morphism`, `037.affine-antiequivalence`, `037.affine-space`, `037.base-change`, `037.section`, `037.finite-type`, `037.separated`. The exported rows state the mathematics; the entries are in the category file [037-schemes-over-ring](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/037-schemes-over-ring.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 330: T30330
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.75h
- [ ] T30330 id = "T30330"
    order = 329
    prerequisites = ["T30329"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Schemes over a base (037-schemes-over-ring), part 2 of 2. Role: contract. Items: `037.proper`, `037.finite`, `037.flat`, `037.smooth`, `037.etale`, `037.cover-and-family`, `037.hom-scheme`. The exported rows state the mathematics; the entries are in the category file [037-schemes-over-ring](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/037-schemes-over-ring.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.91: Schemes over a base (2 of 2); Divisors (1 of 2)
Deliverable: the obligation pages and the wire scenarios of 15 obligations of `037-schemes-over-ring` and `divisors-line-bundles`
Inspect: open `api/obligations/037.group-scheme.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/037.group-scheme/example.json` holds the request and the answer of the example: 𝔾_a, 𝔾_m, GL_n, μ_n; in characteristic p μ_p is nonreduced
Acceptance: just test-push

### Unit 331: T30331
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T30331 id = "T30331"
    order = 330
    prerequisites = ["dzackgarza/lean-categories#279:T30505", "dzackgarza/lean-categories#279:T30510"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.91. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.91, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 332: T30332
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
- [ ] T30332 id = "T30332"
    order = 331
    prerequisites = ["T30331"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Schemes over a base (037-schemes-over-ring). Role: contract. Items: `037.group-scheme`, `037.finite-quotient`, `037.frobenius`. The exported rows state the mathematics; the entries are in the category file [037-schemes-over-ring](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/037-schemes-over-ring.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 333: T30333
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T30333 id = "T30333"
    order = 332
    prerequisites = ["T30332"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Divisors (divisors-line-bundles), part 1 of 2. Role: contract. Items: `divisors-line-bundles.line-bundle`, `divisors-line-bundles.weil`, `divisors-line-bundles.cartier`, `divisors-line-bundles.cartier-to-line-bundle`, `divisors-line-bundles.cartier-to-weil`, `divisors-line-bundles.q-divisor`, `divisors-line-bundles.linear-system`, `divisors-line-bundles.intersection-number`. The exported rows state the mathematics; the entries are in the category file [divisors-line-bundles](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/divisors-line-bundles.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 334: T30334
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
- [ ] T30334 id = "T30334"
    order = 333
    prerequisites = ["T30333"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Divisors (divisors-line-bundles), part 2 of 2. Role: contract. Items: `divisors-line-bundles.positivity`, `divisors-line-bundles.numerical-group`, `divisors-line-bundles.chow-ring`, `divisors-line-bundles.cyclic-cover`. The exported rows state the mathematics; the entries are in the category file [divisors-line-bundles](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/divisors-line-bundles.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.92: Schemes (3 of 3); Varieties over a field (1 of 2)
Deliverable: the obligation pages and the wire scenarios of 9 obligations of `036-schemes` and `algebraic-varieties`
Inspect: open `api/obligations/036.blow-up.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/036.blow-up/example.json` holds the request and the answer of the example: Bl_0𝔸² has E ≅ ℙ¹, E² = −1
Acceptance: just test-push

### Unit 335: T30335
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T30335 id = "T30335"
    order = 334
    prerequisites = ["dzackgarza/lean-categories#279:T30514"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.92. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.92, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 336: T30336
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T30336 id = "T30336"
    order = 335
    prerequisites = ["T30335"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Schemes (036-schemes). Role: contract. Items: `036.blow-up`, `036.etale-topology`. The exported rows state the mathematics; the entries are in the category file [036-schemes](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/036-schemes.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 337: T30337
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.75h
- [ ] T30337 id = "T30337"
    order = 336
    prerequisites = ["T30336"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Varieties over a field (algebraic-varieties). Role: contract. Items: `algebraic-varieties.variety`, `algebraic-varieties.rational-map`, `algebraic-varieties.function-field`, `algebraic-varieties.birational`, `algebraic-varieties.resolution`, `algebraic-varieties.plurigenera`, `algebraic-varieties.rational-connected`. The exported rows state the mathematics; the entries are in the category file [algebraic-varieties](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/algebraic-varieties.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.93: Projective schemes with chosen equations (1 of 2)
Deliverable: the obligation pages and the wire scenarios of 13 obligations of `embedded-projective-schemes`
Inspect: open `api/obligations/embedded-projective-schemes.subscheme.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/embedded-projective-schemes.subscheme/example.json` holds the request and the answer of the example: In ℙ¹: V_+(x_0²,x_0x_1) = V_+(x_0), a reduced point
Acceptance: just test-push

### Unit 338: T30338
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T30338 id = "T30338"
    order = 337
    prerequisites = ["dzackgarza/lean-categories#279:T30519"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.93. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.93, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 339: T30339
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T30339 id = "T30339"
    order = 338
    prerequisites = ["T30338"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Projective schemes with chosen equations (embedded-projective-schemes), part 1 of 2. Role: contract. Items: `embedded-projective-schemes.subscheme`, `embedded-projective-schemes.homogeneous-ring`, `embedded-projective-schemes.points`, `embedded-projective-schemes.height`, `embedded-projective-schemes.morphism`, `embedded-projective-schemes.hilbert-polynomial`, `embedded-projective-schemes.segre`, `embedded-projective-schemes.veronese`. The exported rows state the mathematics; the entries are in the category file [embedded-projective-schemes](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/embedded-projective-schemes.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 340: T30340
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.25h
- [ ] T30340 id = "T30340"
    order = 339
    prerequisites = ["T30339"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Projective schemes with chosen equations (embedded-projective-schemes), part 2 of 2. Role: contract. Items: `embedded-projective-schemes.weighted`, `embedded-projective-schemes.grassmannian`, `embedded-projective-schemes.hyperplane-sections`, `embedded-projective-schemes.projective-equivalence`, `embedded-projective-schemes.point-count`. The exported rows state the mathematics; the entries are in the category file [embedded-projective-schemes](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/embedded-projective-schemes.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.94: Affine schemes with chosen equations; Sheaves of modules on schemes (2 of 2); Berkovich analytic spaces over a nonarchimedean field (2 of 4); and 2 more categories
Deliverable: the obligation pages and the wire scenarios of 13 obligations of `embedded-affine-schemes`, `embedded-projective-schemes`, `quasicoherent-sheaves` and `berkovich-spaces`
Inspect: open `api/obligations/embedded-affine-schemes.coordinate-ring.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/embedded-affine-schemes.coordinate-ring/example.json` holds the request and the answer of the example: For V(xy−1): R[x,x⁻¹]
Acceptance: just test-push

### Unit 341: T30341
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T30341 id = "T30341"
    order = 340
    prerequisites = ["dzackgarza/lean-categories#279:T30523", "dzackgarza/lean-categories#279:T30524", "dzackgarza/lean-categories#279:T30526", "dzackgarza/lean-categories#279:T30527"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v3.94. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 016 v3.94, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 342: T30342
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T30342 id = "T30342"
    order = 341
    prerequisites = ["T30341"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Affine schemes with chosen equations (embedded-affine-schemes). Role: contract. Items: `embedded-affine-schemes.subscheme`, `embedded-affine-schemes.coordinate-ring`, `embedded-affine-schemes.morphism`, `embedded-affine-schemes.points`, `embedded-affine-schemes.jacobian`, `embedded-affine-schemes.tangent-cone`, `embedded-affine-schemes.decomposition`, `embedded-affine-schemes.projective-closure`. The exported rows state the mathematics; the entries are in the category file [embedded-affine-schemes](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/embedded-affine-schemes.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 343: T30343
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T30343 id = "T30343"
    order = 342
    prerequisites = ["T30342"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Projective schemes with chosen equations (embedded-projective-schemes). Role: contract. Items: `embedded-projective-schemes.affine-patches`. The exported rows state the mathematics; the entries are in the category file [embedded-projective-schemes](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/embedded-projective-schemes.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 344: T30344
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T30344 id = "T30344"
    order = 343
    prerequisites = ["T30343"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Sheaves of modules on schemes (quasicoherent-sheaves). Role: contract. Items: `quasicoherent-sheaves.higher-direct-image`, `quasicoherent-sheaves.quot-and-hilbert`. The exported rows state the mathematics; the entries are in the category file [quasicoherent-sheaves](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/quasicoherent-sheaves.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 345: T30345
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T30345 id = "T30345"
    order = 344
    prerequisites = ["T30344"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Berkovich analytic spaces over a nonarchimedean field (berkovich-spaces). Role: contract. Items: `berkovich-spaces.projective-line`, `berkovich-spaces.rational-action`. The exported rows state the mathematics; the entries are in the category file [berkovich-spaces](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/berkovich-spaces.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v3.116: The nine additions of new mathematics are published as obligations
Deliverable: Obligation pages and wire scenarios for quandles, commuting pairs, Heisenberg groups, central involutions, comparisons of squares, double covers, two presentations of ℤ[√2], indices of disjoint families and lifts of homomorphisms.
Inspect: `cat tests/scenarios/additions/heisenberg.json` holds the request for (1,0,0) · (0,1,0) in the Heisenberg group modulo 2 with the reply (1,1,1); `git diff --stat` between this revision and the one of `baseline-v3` in cas-dsl lists files below `api/` and `tests/` and the two files of the revision only.
Acceptance: just test-ci

### Unit 346: T501
Paths: lakefile.lean, lake-manifest.json, api/**, tests/scenarios/additions/**, docs/releases/additions-v3.md
Budget: 3h
- [ ] T501 id = "T501"
    order = 345
    prerequisites = ["dzackgarza/lean-categories#30:T616", "dzackgarza/lean-cas-dsl-leaf-contracts#16:T011"]
    requirements = ["FR-001", "FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Export the nine additions and write their wire scenarios. Role: integration. Agent: weaker. Proves: new mathematics is published to the leaves without a change of the contract library. Full text: [records/V3-BASE.md](records/V3-BASE.md), section T501."
    acceptance = "- `just test-ci` exits with status 0.\n- `ls tests/scenarios/additions | wc -l` prints `9`.\n- `git diff --name-only HEAD~1 -- CasContract | wc -l` prints `0`."

<!-- itree-task-document:v1:end -->
