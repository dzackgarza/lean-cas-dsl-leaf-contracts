# Tasks for [Version 5: contract of the Sage families, comparison and closing obligations](https://github.com/dzackgarza/lean-cas-dsl-leaf-contracts/issues/23)

The tasks below are the authority for the work of this feature. The first list was produced by `scripts/plan_versions.py` of cas-dsl from the category catalogue. Boxes and evidence are changed by the workflow only; ids are never reused. The [roadmap](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/roadmap.md) lists the milestones of all versions, and [plan/milestones.tsv](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/plan/milestones.tsv) has one row for each milestone with its title, its features and its task counts. The repository is pushed after the last task of each `## Milestone` section, when `just test-push` has passed, and at no other point.

<!-- itree-task-document:v1:start -->
## Milestone v5.1: Bounded posets (2 of 2); Complete lattices (2 of 2); Frames and locales (2 of 2)
Deliverable: the obligation pages and the wire scenarios of 12 obligations of `bounded-posets`, `complete-lattices` and `frames`
Inspect: open `api/obligations/bounded-posets.bounds-need-not-be-preserved.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/bounded-posets.bounds-need-not-be-preserved/example.json` holds the request and the answer of the example: every surjective monotone map of bounded posets preserves bounds
Acceptance: just test-push

### Unit 1: T50001
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50001 id = "T50001"
    order = 0
    prerequisites = ["dzackgarza/lean-categories#281:T50002", "dzackgarza/lean-categories#281:T50005", "dzackgarza/lean-categories#281:T50007"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.1. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.1, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 2: T50002
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
- [ ] T50002 id = "T50002"
    order = 1
    prerequisites = ["T50001"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Bounded posets (bounded-posets). Role: contract. Items: `bounded-posets.bounds-need-not-be-preserved`, `bounded-posets.without-bounds`, `bounded-posets.atoms`, `bounded-posets.vertical-decomposition`. The exported rows state the mathematics; the entries are in the category file [bounded-posets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/bounded-posets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 3: T50003
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
- [ ] T50003 id = "T50003"
    order = 2
    prerequisites = ["T50002"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Complete lattices (complete-lattices). Role: contract. Items: `complete-lattices.forget-to-sup`, `complete-lattices.concept-lattice`, `complete-lattices.compact-element`, `complete-lattices.is-continuous-lattice`. The exported rows state the mathematics; the entries are in the category file [complete-lattices](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/complete-lattices.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 4: T50004
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
- [ ] T50004 id = "T50004"
    order = 3
    prerequisites = ["T50003"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Frames and locales (frames). Role: contract. Items: `frames.to-heyting`, `frames.points`, `frames.nucleus`, `frames.limit-and-colimit`. The exported rows state the mathematics; the entries are in the category file [frames](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/frames.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.2: Join-semilattices (2 of 2); Posets with a chosen linear extension (2 of 2)
Deliverable: the obligation pages and the wire scenarios of 13 obligations of `join-semilattices` and `linear-extensions`
Inspect: open `api/obligations/join-semilattices.join.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/join-semilattices.join/example.json` holds the request and the answer of the example: lcm(4,6) = 12 in divisibility on ℕ_{>0}
Acceptance: just test-push

### Unit 5: T50005
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50005 id = "T50005"
    order = 4
    prerequisites = ["dzackgarza/lean-categories#281:T50010", "dzackgarza/lean-categories#281:T50013"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.2. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.2, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 6: T50006
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.25h
- [ ] T50006 id = "T50006"
    order = 5
    prerequisites = ["T50005"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Join-semilattices (join-semilattices). Role: contract. Items: `join-semilattices.join`, `join-semilattices.free`, `join-semilattices.subsemilattice`, `join-semilattices.quotient`, `join-semilattices.colimit`. The exported rows state the mathematics; the entries are in the category file [join-semilattices](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/join-semilattices.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 7: T50007
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T50007 id = "T50007"
    order = 6
    prerequisites = ["T50006"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Posets with a chosen linear extension (linear-extensions). Role: contract. Items: `linear-extensions.linear-extensions-set`, `linear-extensions.count`, `linear-extensions.position-spectrum`, `linear-extensions.tau`, `linear-extensions.jumps`, `linear-extensions.is-greedy`, `linear-extensions.extension-graph`, `linear-extensions.markov-chain`. The exported rows state the mathematics; the entries are in the category file [linear-extensions](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/linear-extensions.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.3: Finite posets (3 of 4)
Deliverable: the obligation pages and the wire scenarios of 17 obligations of `finite-posets`
Inspect: open `api/obligations/finite-posets.comparability-graph.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/finite-posets.comparability-graph/example.json` holds the request and the answer of the example: of a chain: complete graph
Acceptance: just test-push

### Unit 8: T50008
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50008 id = "T50008"
    order = 7
    prerequisites = ["dzackgarza/lean-categories#281:T50017"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.3. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.3, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 9: T50009
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T50009 id = "T50009"
    order = 8
    prerequisites = ["T50008"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Finite posets (finite-posets), part 1 of 3. Role: contract. Items: `finite-posets.comparability-graph`, `finite-posets.chains-and-order-complex`, `finite-posets.antichains-as-ideals`, `finite-posets.rowmotion`, `finite-posets.toggle-orbits`, `finite-posets.birational-labelling`, `finite-posets.birational-toggle`, `finite-posets.width`. The exported rows state the mathematics; the entries are in the category file [finite-posets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/finite-posets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 10: T50010
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T50010 id = "T50010"
    order = 9
    prerequisites = ["T50009"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Finite posets (finite-posets), part 2 of 3. Role: contract. Items: `finite-posets.greene-shape`, `finite-posets.dimension`, `finite-posets.chain-free-tests`, `finite-posets.series-parallel`, `finite-posets.skeleton-poset-counts`, `finite-posets.p-partitions`, `finite-posets.is-d-complete`, `finite-posets.jump-number`. The exported rows state the mathematics; the entries are in the category file [finite-posets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/finite-posets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 11: T50011
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T50011 id = "T50011"
    order = 10
    prerequisites = ["T50010"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Finite posets (finite-posets), part 3 of 3. Role: contract. Items: `finite-posets.greedy-posets`. The exported rows state the mathematics; the entries are in the category file [finite-posets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/finite-posets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.4: Finite posets (4 of 4); Locally finite posets
Deliverable: the obligation pages and the wire scenarios of 14 obligations of `finite-posets` and `locally-finite-posets`
Inspect: open `api/obligations/finite-posets.random-elements.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/finite-posets.random-elements/example.json` holds the request and the answer of the example: each of the 3 lower sets of the 2-chain has probability 1/3
Acceptance: just test-push

### Unit 12: T50012
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50012 id = "T50012"
    order = 11
    prerequisites = ["dzackgarza/lean-categories#281:T50021", "dzackgarza/lean-categories#281:T50022"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.4. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.4, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 13: T50013
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.5h
- [ ] T50013 id = "T50013"
    order = 12
    prerequisites = ["T50012"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Finite posets (finite-posets). Role: contract. Items: `finite-posets.diamonds`, `finite-posets.random-elements`, `finite-posets.standard-examples`, `finite-posets.order-polynomial`, `finite-posets.order-polytope`, `finite-posets.coxeter-transformation`. The exported rows state the mathematics; the entries are in the category file [finite-posets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/finite-posets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 14: T50014
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T50014 id = "T50014"
    order = 13
    prerequisites = ["T50013"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Locally finite posets (locally-finite-posets). Role: contract. Items: `locally-finite-posets.is-locally-finite`, `locally-finite-posets.interval-list`, `locally-finite-posets.zeta-function`, `locally-finite-posets.moebius`, `locally-finite-posets.zeta-polynomial`, `locally-finite-posets.chain-polynomials`, `locally-finite-posets.magnitude`, `locally-finite-posets.linear-intervals`. The exported rows state the mathematics; the entries are in the category file [locally-finite-posets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/locally-finite-posets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.5: Graded posets
Deliverable: the obligation pages and the wire scenarios of 14 obligations of `graded-posets`
Inspect: open `api/obligations/graded-posets.graded-poset.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/graded-posets.graded-poset/example.json` holds the request and the answer of the example: (ℕ_{>0},∣) with ρ = number of prime factors with multiplicity
Acceptance: just test-push

### Unit 15: T50015
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50015 id = "T50015"
    order = 14
    prerequisites = ["dzackgarza/lean-categories#281:T50026"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.5. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.5, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 16: T50016
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T50016 id = "T50016"
    order = 15
    prerequisites = ["T50015"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Graded posets (graded-posets), part 1 of 2. Role: contract. Items: `graded-posets.graded-poset`, `graded-posets.is-ranked`, `graded-posets.rank-function`, `graded-posets.rank-sizes`, `graded-posets.is-sperner`, `graded-posets.is-slender`, `graded-posets.is-eulerian`, `graded-posets.characteristic-polynomial`. The exported rows state the mathematics; the entries are in the category file [graded-posets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/graded-posets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 17: T50017
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.5h
- [ ] T50017 id = "T50017"
    order = 16
    prerequisites = ["T50016"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Graded posets (graded-posets), part 2 of 2. Role: contract. Items: `graded-posets.flag-polynomials`, `graded-posets.rees-product`, `graded-posets.kazhdan-lusztig`, `graded-posets.m-triangle`, `graded-posets.apozeta-polynomial`, `graded-posets.el-labelling`. The exported rows state the mathematics; the entries are in the category file [graded-posets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/graded-posets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.6: Lattices (3 of 3)
Deliverable: the obligation pages and the wire scenarios of 14 obligations of `order-lattices`
Inspect: open `api/obligations/order-lattices.is-lattice-morphism.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/order-lattices.is-lattice-morphism/example.json` holds the request and the answer of the example: d ↦ gcd(d,4) from divisors of 12 to divisors of 4
Acceptance: just test-push

### Unit 18: T50018
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50018 id = "T50018"
    order = 17
    prerequisites = ["dzackgarza/lean-categories#281:T50031"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.6. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.6, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 19: T50019
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T50019 id = "T50019"
    order = 18
    prerequisites = ["T50018"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Lattices (order-lattices), part 1 of 2. Role: contract. Items: `order-lattices.is-lattice-morphism`, `order-lattices.sublattice`, `order-lattices.sublattices-lattice`, `order-lattices.embeds-lattice`, `order-lattices.congruence`, `order-lattices.quotient`, `order-lattices.congruence-lattice`, `order-lattices.free`. The exported rows state the mathematics; the entries are in the category file [order-lattices](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/order-lattices.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 20: T50020
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.5h
- [ ] T50020 id = "T50020"
    order = 19
    prerequisites = ["T50019"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Lattices (order-lattices), part 2 of 2. Role: contract. Items: `order-lattices.colimit`, `order-lattices.is-modular-element`, `order-lattices.neutral-elements`, `order-lattices.is-simple`, `order-lattices.congruence-shape`, `order-lattices.subdirect-decomposition`. The exported rows state the mathematics; the entries are in the category file [order-lattices](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/order-lattices.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.7: Bounded lattices (2 of 2); Boolean algebras (4 of 5)
Deliverable: the obligation pages and the wire scenarios of 7 obligations of `bounded-lattices` and `007-boolean-algebras`
Inspect: open `api/obligations/bounded-lattices.is-relatively-complemented.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/bounded-lattices.is-relatively-complemented/example.json` holds the request and the answer of the example: Boolean lattices and geometric lattices are relatively complemented
Acceptance: just test-push

### Unit 21: T50021
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50021 id = "T50021"
    order = 20
    prerequisites = ["dzackgarza/lean-categories#281:T50034", "dzackgarza/lean-categories#281:T50035"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.7. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.7, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 22: T50022
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.25h
- [ ] T50022 id = "T50022"
    order = 21
    prerequisites = ["T50021"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Bounded lattices (bounded-lattices). Role: contract. Items: `bounded-lattices.is-relatively-complemented`, `bounded-lattices.orthocomplementation`, `bounded-lattices.pseudocomplement`, `bounded-lattices.center`, `bounded-lattices.direct-decomposition`. The exported rows state the mathematics; the entries are in the category file [bounded-lattices](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/bounded-lattices.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 23: T50023
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T50023 id = "T50023"
    order = 22
    prerequisites = ["T50022"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Boolean algebras (007-boolean-algebras). Role: contract. Items: `007.complete-atomic-duality`, `007.finite-duality`. The exported rows state the mathematics; the entries are in the category file [007-boolean-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/007-boolean-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.8: Finite lattices; Modular lattices
Deliverable: the obligation pages and the wire scenarios of 14 obligations of `finite-lattices` and `modular-lattices`
Inspect: open `api/obligations/finite-lattices.is-finite.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/finite-lattices.is-finite/example.json` holds the request and the answer of the example: divisors of n for n ≥ 1
Acceptance: just test-push

### Unit 24: T50024
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50024 id = "T50024"
    order = 23
    prerequisites = ["dzackgarza/lean-categories#281:T50038", "dzackgarza/lean-categories#281:T50040"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.8. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.8, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 25: T50025
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T50025 id = "T50025"
    order = 24
    prerequisites = ["T50024"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Finite lattices (finite-lattices), part 1 of 2. Role: contract. Items: `finite-lattices.is-finite`, `finite-lattices.irreducibles-poset`, `finite-lattices.is-locally-distributive`, `finite-lattices.day-doubling`, `finite-lattices.adjunct`, `finite-lattices.is-dismantlable`, `finite-lattices.breadth`, `finite-lattices.maximal-sublattices`. The exported rows state the mathematics; the entries are in the category file [finite-lattices](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/finite-lattices.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 26: T50026
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T50026 id = "T50026"
    order = 25
    prerequisites = ["T50025"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Finite lattices (finite-lattices), part 2 of 2. Role: contract. Items: `finite-lattices.is-planar`, `finite-lattices.is-extremal`. The exported rows state the mathematics; the entries are in the category file [finite-lattices](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/finite-lattices.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 27: T50027
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
- [ ] T50027 id = "T50027"
    order = 26
    prerequisites = ["T50026"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Modular lattices (modular-lattices). Role: contract. Items: `modular-lattices.is-modular`, `modular-lattices.is-semimodular`, `modular-lattices.submodule-lattice`, `modular-lattices.free-modular`. The exported rows state the mathematics; the entries are in the category file [modular-lattices](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/modular-lattices.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.9: Distributive lattices (3 of 3); Geometric lattices; Semidistributive lattices
Deliverable: the obligation pages and the wire scenarios of 14 obligations of `distributive-lattices`, `geometric-lattices` and `semidistributive-lattices`
Inspect: open `api/obligations/distributive-lattices.reflection.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/distributive-lattices.reflection/example.json` holds the request and the answer of the example: the reflection of M₃ is one point
Acceptance: just test-push

### Unit 28: T50028
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50028 id = "T50028"
    order = 27
    prerequisites = ["dzackgarza/lean-categories#281:T50043", "dzackgarza/lean-categories#281:T50045", "dzackgarza/lean-categories#281:T50047"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.9. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.9, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 29: T50029
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
- [ ] T50029 id = "T50029"
    order = 28
    prerequisites = ["T50028"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Distributive lattices (distributive-lattices). Role: contract. Items: `distributive-lattices.reflection`, `distributive-lattices.spectral-representation`, `distributive-lattices.free`, `distributive-lattices.boolean-envelope`. The exported rows state the mathematics; the entries are in the category file [distributive-lattices](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/distributive-lattices.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 30: T50030
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.25h
- [ ] T50030 id = "T50030"
    order = 29
    prerequisites = ["T50029"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Geometric lattices (geometric-lattices). Role: contract. Items: `geometric-lattices.is-geometric`, `geometric-lattices.to-matroids`, `geometric-lattices.building-set-ring`, `geometric-lattices.moebius-algebra`, `geometric-lattices.is-supersolvable`. The exported rows state the mathematics; the entries are in the category file [geometric-lattices](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/geometric-lattices.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 31: T50031
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.25h
- [ ] T50031 id = "T50031"
    order = 30
    prerequisites = ["T50030"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Semidistributive lattices (semidistributive-lattices). Role: contract. Items: `semidistributive-lattices.is-semidistributive`, `semidistributive-lattices.canonical-join-representation`, `semidistributive-lattices.kappa`, `semidistributive-lattices.semidistributive-rowmotion`, `semidistributive-lattices.spine`. The exported rows state the mathematics; the entries are in the category file [semidistributive-lattices](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/semidistributive-lattices.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.10: Finite congruence-uniform lattices
Deliverable: the obligation pages and the wire scenarios of 4 obligations of `congruence-uniform-lattices`
Inspect: open `api/obligations/congruence-uniform-lattices.edge-labelling.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/congruence-uniform-lattices.edge-labelling/example.json` holds the request and the answer of the example: in 2^n the cover S ⋖ S∪{i} has label {i}
Acceptance: just test-push

### Unit 32: T50032
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50032 id = "T50032"
    order = 31
    prerequisites = ["dzackgarza/lean-categories#281:T50049"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.10. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.10, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 33: T50033
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
- [ ] T50033 id = "T50033"
    order = 32
    prerequisites = ["T50032"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Finite congruence-uniform lattices (congruence-uniform-lattices). Role: contract. Items: `congruence-uniform-lattices.is-congruence-uniform`, `congruence-uniform-lattices.edge-labelling`, `congruence-uniform-lattices.core-label-order`, `congruence-uniform-lattices.doubling-class`. The exported rows state the mathematics; the entries are in the category file [congruence-uniform-lattices](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/congruence-uniform-lattices.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.11: Magmas (5 of 5); Semigroups (4 of 4); Commutative monoids (4 of 5); and 1 more category
Deliverable: the obligation pages and the wire scenarios of 13 obligations of `010-magmas` and `011-semigroups`
Inspect: open `api/obligations/010.is-cancellative.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/010.is-cancellative/example.json` holds the request and the answer of the example: (ℤ_{>0},·) is cancellative
Acceptance: just test-push

### Unit 34: T50034
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50034 id = "T50034"
    order = 33
    prerequisites = ["dzackgarza/lean-categories#281:T50050", "dzackgarza/lean-categories#281:T50053", "dzackgarza/lean-categories#281:T50054", "dzackgarza/lean-categories#281:T50055"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.11. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.11, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 35: T50035
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T50035 id = "T50035"
    order = 34
    prerequisites = ["T50034"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Magmas (010-magmas). Role: contract. Items: `010.is-cancellative`. The exported rows state the mathematics; the entries are in the category file [010-magmas](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/010-magmas.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 36: T50036
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T50036 id = "T50036"
    order = 35
    prerequisites = ["T50035"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Semigroups (011-semigroups), part 1 of 2. Role: contract. Items: `011.rees-quotient`, `011.green-relations`, `011.green-lemma`, `011.green-trivial-subcategories`, `011.aperiodic`, `011.regular-elements`, `011.bands-and-semilattices`, `011.zero-element`. The exported rows state the mathematics; the entries are in the category file [011-semigroups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/011-semigroups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 37: T50037
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
- [ ] T50037 id = "T50037"
    order = 36
    prerequisites = ["T50036"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Semigroups (011-semigroups), part 2 of 2. Role: contract. Items: `011.simple`, `011.rees-matrix`, `011.regular-action`, `011.saturating-congruence`. The exported rows state the mathematics; the entries are in the category file [011-semigroups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/011-semigroups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.12: Finite semigroups; Finite groups (3 of 3); Semigroups with chosen generators; and 1 more category
Deliverable: the obligation pages and the wire scenarios of 12 obligations of `finite-semigroups`, `generated-semigroups` and `012-monoids`
Inspect: open `api/obligations/finite-semigroups.forget-to-semigroups.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/finite-semigroups.forget-to-semigroups/example.json` holds the request and the answer of the example: every quotient of a finite semigroup is finite
Acceptance: just test-push

### Unit 38: T50038
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50038 id = "T50038"
    order = 37
    prerequisites = ["dzackgarza/lean-categories#281:T50058", "dzackgarza/lean-categories#281:T50059", "dzackgarza/lean-categories#281:T50062", "dzackgarza/lean-categories#281:T50063"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.12. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.12, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 39: T50039
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.25h
- [ ] T50039 id = "T50039"
    order = 38
    prerequisites = ["T50038"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Finite semigroups (finite-semigroups). Role: contract. Items: `finite-semigroups.forget-to-semigroups`, `finite-semigroups.minimal-ideal`, `finite-semigroups.rees-theorem`, `finite-semigroups.krohn-rhodes`, `finite-semigroups.rhodes-radical`. The exported rows state the mathematics; the entries are in the category file [finite-semigroups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/finite-semigroups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 40: T50040
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.5h
- [ ] T50040 id = "T50040"
    order = 39
    prerequisites = ["T50039"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Semigroups with chosen generators (generated-semigroups). Role: contract. Items: `generated-semigroups.generated-semigroup`, `generated-semigroups.generators`, `generated-semigroups.factorization`, `generated-semigroups.cayley-graph`, `generated-semigroups.is-finite`, `generated-semigroups.minimal-generators`. The exported rows state the mathematics; the entries are in the category file [generated-semigroups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/generated-semigroups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 41: T50041
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T50041 id = "T50041"
    order = 40
    prerequisites = ["T50040"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Monoids (012-monoids). Role: contract. Items: `012.generators`. The exported rows state the mathematics; the entries are in the category file [012-monoids](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/012-monoids.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.13: Inverse semigroups
Deliverable: the obligation pages and the wire scenarios of 11 obligations of `inverse-semigroups`
Inspect: open `api/obligations/inverse-semigroups.inverse-semigroup.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/inverse-semigroups.inverse-semigroup/example.json` holds the request and the answer of the example: partial bijections of {1,2} (7 elements) are an inverse semigroup
Acceptance: just test-push

### Unit 42: T50042
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50042 id = "T50042"
    order = 41
    prerequisites = ["dzackgarza/lean-categories#281:T50067"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.13. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.13, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 43: T50043
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T50043 id = "T50043"
    order = 42
    prerequisites = ["T50042"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Inverse semigroups (inverse-semigroups), part 1 of 2. Role: contract. Items: `inverse-semigroups.inverse-semigroup`, `inverse-semigroups.inverse`, `inverse-semigroups.natural-order`, `inverse-semigroups.symmetric-inverse-monoid`, `inverse-semigroups.vagner-preston`, `inverse-semigroups.group-reflection`, `inverse-semigroups.munn-semigroup`, `inverse-semigroups.free-inverse-monoid`. The exported rows state the mathematics; the entries are in the category file [inverse-semigroups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/inverse-semigroups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 44: T50044
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
- [ ] T50044 id = "T50044"
    order = 43
    prerequisites = ["T50043"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Inverse semigroups (inverse-semigroups), part 2 of 2. Role: contract. Items: `inverse-semigroups.bicyclic-monoid`, `inverse-semigroups.inductive-groupoid`, `inverse-semigroups.clifford`. The exported rows state the mathematics; the entries are in the category file [inverse-semigroups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/inverse-semigroups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.14: Partially ordered monoids (2 of 2); Monoids with chosen generators and relations (3 of 3)
Deliverable: the obligation pages and the wire scenarios of 12 obligations of `ordered-monoids` and `presented-monoids`
Inspect: open `api/obligations/ordered-monoids.quotient.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/ordered-monoids.quotient/example.json` holds the request and the answer of the example: ℕ modulo 1 ≤ 0 and 0 ≤ 1 is one point
Acceptance: just test-push

### Unit 45: T50045
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50045 id = "T50045"
    order = 44
    prerequisites = ["dzackgarza/lean-categories#281:T50071", "dzackgarza/lean-categories#281:T50073"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.14. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.14, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 46: T50046
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.5h
- [ ] T50046 id = "T50046"
    order = 45
    prerequisites = ["T50045"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Partially ordered monoids (ordered-monoids). Role: contract. Items: `ordered-monoids.quotient`, `ordered-monoids.positive-cone`, `ordered-monoids.residuation`, `ordered-monoids.is-archimedean`, `ordered-monoids.numerical-gradings`, `ordered-monoids.lattice-ordered-group`. The exported rows state the mathematics; the entries are in the category file [ordered-monoids](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/ordered-monoids.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 47: T50047
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.5h
- [ ] T50047 id = "T50047"
    order = 46
    prerequisites = ["T50046"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Monoids with chosen generators and relations (presented-monoids). Role: contract. Items: `presented-monoids.trace-monoid`, `presented-monoids.trace-normal-forms`, `presented-monoids.trace-growth`, `presented-monoids.plactic-monoid`, `presented-monoids.hypoplactic-monoid`, `presented-monoids.zero-hecke-monoid`. The exported rows state the mathematics; the entries are in the category file [presented-monoids](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/presented-monoids.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.15: Quasigroups and loops; Groups (6 of 6)
Deliverable: the obligation pages and the wire scenarios of 10 obligations of `quasigroups` and `013-groups`
Inspect: open `api/obligations/quasigroups.quasigroup.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/quasigroups.quasigroup/example.json` holds the request and the answer of the example: (ℤ/3,−) is a quasigroup
Acceptance: just test-push

### Unit 48: T50048
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50048 id = "T50048"
    order = 47
    prerequisites = ["dzackgarza/lean-categories#281:T50077"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.15. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.15, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 49: T50049
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T50049 id = "T50049"
    order = 48
    prerequisites = ["T50048"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Quasigroups and loops (quasigroups). Role: contract. Items: `quasigroups.quasigroup`, `quasigroups.divisions`, `quasigroups.is-loop`, `quasigroups.isotopism`, `quasigroups.multiplication-group`, `quasigroups.nuclei`, `quasigroups.loop-identities`, `quasigroups.normal-subloop`. The exported rows state the mathematics; the entries are in the category file [quasigroups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/quasigroups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 50: T50050
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T50050 id = "T50050"
    order = 49
    prerequisites = ["T50049"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Groups (013-groups). Role: contract. Items: `013.to-inverse-semigroups`, `013.group-from-smaller-data`. The exported rows state the mathematics; the entries are in the category file [013-groups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/013-groups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.16: Cluster algebras (1 of 3); Combinatorial Hopf algebras (1 of 3)
Deliverable: the obligation pages and the wire scenarios of 13 obligations of `cluster-algebras` and `combinatorial-hopf-algebras`
Inspect: open `api/obligations/cluster-algebras.exchange-matrix-mutation.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/cluster-algebras.exchange-matrix-mutation/example.json` holds the request and the answer of the example: A_2: μ_1 reverses the arrow
Acceptance: just test-push

### Unit 51: T50051
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50051 id = "T50051"
    order = 50
    prerequisites = ["dzackgarza/lean-categories#281:T50080", "dzackgarza/lean-categories#281:T50081"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.16. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.16, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 52: T50052
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T50052 id = "T50052"
    order = 51
    prerequisites = ["T50051"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Cluster algebras (cluster-algebras), part 1 of 2. Role: contract. Items: `cluster-algebras.exchange-matrix-mutation`, `cluster-algebras.seed-mutation`, `cluster-algebras.laurent-phenomenon`, `cluster-algebras.g-c-d-vectors-f-polynomials`, `cluster-algebras.mutation-class`, `cluster-algebras.mutation-type`, `cluster-algebras.coefficients`, `cluster-algebras.upper-cluster-algebra`. The exported rows state the mathematics; the entries are in the category file [cluster-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/cluster-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 53: T50053
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
- [ ] T50053 id = "T50053"
    order = 52
    prerequisites = ["T50052"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Cluster algebras (cluster-algebras), part 2 of 2. Role: contract. Items: `cluster-algebras.bases-greedy-theta`, `cluster-algebras.green-mutations`, `cluster-algebras.from-geometry`. The exported rows state the mathematics; the entries are in the category file [cluster-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/cluster-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 54: T50054
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T50054 id = "T50054"
    order = 53
    prerequisites = ["T50053"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Combinatorial Hopf algebras (combinatorial-hopf-algebras). Role: contract. Items: `combinatorial-hopf-algebras.graded-dual`, `combinatorial-hopf-algebras.malvenuto-reutenauer`. The exported rows state the mathematics; the entries are in the category file [combinatorial-hopf-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/combinatorial-hopf-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.17: Algebras A over a field k with dim_kA<∞ (1 of 2)
Deliverable: the obligation pages and the wire scenarios of 8 obligations of `finite-dimensional-algebras`
Inspect: open `api/obligations/finite-dimensional-algebras.forget-to-algebras.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/finite-dimensional-algebras.forget-to-algebras/example.json` holds the request and the answer of the example: M_n(k), k[G] for finite G
Acceptance: just test-push

### Unit 55: T50055
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50055 id = "T50055"
    order = 54
    prerequisites = ["dzackgarza/lean-categories#281:T50084"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.17. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.17, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 56: T50056
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T50056 id = "T50056"
    order = 55
    prerequisites = ["T50055"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Algebras A over a field k with dim_kA<∞ (finite-dimensional-algebras). Role: contract. Items: `finite-dimensional-algebras.forget-to-algebras`, `finite-dimensional-algebras.minimal-polynomial-of-element`, `finite-dimensional-algebras.idempotent-lifting`, `finite-dimensional-algebras.modules-finite-length`, `finite-dimensional-algebras.frobenius-symmetric`, `finite-dimensional-algebras.generators-automorphisms`, `finite-dimensional-algebras.trace-form`, `finite-dimensional-algebras.filtered-graded-fd`. The exported rows state the mathematics; the entries are in the category file [finite-dimensional-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/finite-dimensional-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.18: Semisimple algebras over a commutative ring R
Deliverable: the obligation pages and the wire scenarios of 12 obligations of `semisimple-algebras`
Inspect: open `api/obligations/semisimple-algebras.central-idempotents.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/semisimple-algebras.central-idempotents/example.json` holds the request and the answer of the example: ℚ[ℤ/3]=ℚ×ℚ(ω): two idempotents
Acceptance: just test-push

### Unit 57: T50057
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50057 id = "T50057"
    order = 56
    prerequisites = ["dzackgarza/lean-categories#281:T50088"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.18. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.18, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 58: T50058
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T50058 id = "T50058"
    order = 57
    prerequisites = ["T50057"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Semisimple algebras over a commutative ring R (semisimple-algebras), part 1 of 2. Role: contract. Items: `semisimple-algebras.object`, `semisimple-algebras.wedderburn-artin`, `semisimple-algebras.central-idempotents`, `semisimple-algebras.separable-algebra`, `semisimple-algebras.central-simple`, `semisimple-algebras.skolem-noether-centralizer`, `semisimple-algebras.reduced-norm-trace`, `semisimple-algebras.brauer-group`. The exported rows state the mathematics; the entries are in the category file [semisimple-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/semisimple-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 59: T50059
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
- [ ] T50059 id = "T50059"
    order = 58
    prerequisites = ["T50058"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Semisimple algebras over a commutative ring R (semisimple-algebras), part 2 of 2. Role: contract. Items: `semisimple-algebras.azumaya`, `semisimple-algebras.crossed-product`, `semisimple-algebras.involutions`, `semisimple-algebras.maximal-orders`. The exported rows state the mathematics; the entries are in the category file [semisimple-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/semisimple-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.19: Algebras A over a field k with dim_kA<∞ (2 of 2); Algebras with a cell datum (2 of 2); Fusion rings and modular data (1 of 2)
Deliverable: the obligation pages and the wire scenarios of 11 obligations of `finite-dimensional-algebras`, `cellular-algebras` and `fusion-rings`
Inspect: open `api/obligations/finite-dimensional-algebras.wedderburn-malcev.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/finite-dimensional-algebras.wedderburn-malcev/example.json` holds the request and the answer of the example: T_n(k): S=diagonal matrices
Acceptance: just test-push

### Unit 60: T50060
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50060 id = "T50060"
    order = 59
    prerequisites = ["dzackgarza/lean-categories#281:T50091", "dzackgarza/lean-categories#281:T50093"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.19. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.19, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 61: T50061
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.75h
- [ ] T50061 id = "T50061"
    order = 60
    prerequisites = ["T50060"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Algebras A over a field k with dim_kA<∞ (finite-dimensional-algebras). Role: contract. Items: `finite-dimensional-algebras.semisimple-quotient`, `finite-dimensional-algebras.wedderburn-malcev`, `finite-dimensional-algebras.orthogonal-idempotents`, `finite-dimensional-algebras.peirce`, `finite-dimensional-algebras.projective-indecomposables`, `finite-dimensional-algebras.cartan-matrix`, `finite-dimensional-algebras.blocks`. The exported rows state the mathematics; the entries are in the category file [finite-dimensional-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/finite-dimensional-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 62: T50062
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T50062 id = "T50062"
    order = 61
    prerequisites = ["T50061"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Algebras with a cell datum (cellular-algebras). Role: contract. Items: `cellular-algebras.decomposition-matrix`. The exported rows state the mathematics; the entries are in the category file [cellular-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/cellular-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 63: T50063
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
- [ ] T50063 id = "T50063"
    order = 62
    prerequisites = ["T50062"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Fusion rings and modular data (fusion-rings). Role: contract. Items: `fusion-rings.from-fusion-coefficients`, `fusion-rings.frobenius-perron`, `fusion-rings.f-symbols`. The exported rows state the mathematics; the entries are in the category file [fusion-rings](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/fusion-rings.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.20: I-graded algebras over R (2 of 2); Representations of a group G on modules over a commutative ring R (3 of 3)
Deliverable: the obligation pages and the wire scenarios of 12 obligations of `graded-algebras` and `084-group-modules`
Inspect: open `api/obligations/graded-algebras.tensor-symmetric-exterior-grading.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/graded-algebras.tensor-symmetric-exterior-grading/example.json` holds the request and the answer of the example: degree 2 part of Λ(R³) has rank 3
Acceptance: just test-push

### Unit 64: T50064
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50064 id = "T50064"
    order = 63
    prerequisites = ["dzackgarza/lean-categories#281:T50097", "dzackgarza/lean-categories#281:T50098"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.20. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.20, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 65: T50065
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T50065 id = "T50065"
    order = 64
    prerequisites = ["T50064"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of I-graded algebras over R (graded-algebras), part 1 of 2. Role: contract. Items: `graded-algebras.homogeneous-ideal`, `graded-algebras.tensor-symmetric-exterior-grading`, `graded-algebras.signed-tensor-product`, `graded-algebras.graded-commutative`, `graded-algebras.graded-commutative-presented`, `graded-algebras.connected-and-indecomposables`, `graded-algebras.degree-completion`, `graded-algebras.koszul-quadratic`. The exported rows state the mathematics; the entries are in the category file [graded-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/graded-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 66: T50066
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T50066 id = "T50066"
    order = 65
    prerequisites = ["T50065"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of I-graded algebras over R (graded-algebras), part 2 of 2. Role: contract. Items: `graded-algebras.letterplace`, `graded-algebras.group-graded-structures`. The exported rows state the mathematics; the entries are in the category file [graded-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/graded-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 67: T50067
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T50067 id = "T50067"
    order = 66
    prerequisites = ["T50066"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Representations of a group G on modules over a commutative ring R (084-group-modules). Role: contract. Items: `084.isotypic-decomposition`, `084.brauer-characters`. The exported rows state the mathematics; the entries are in the category file [084-group-modules](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/084-group-modules.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.21: Differential graded algebras and modules over a commutative ring R
Deliverable: the obligation pages and the wire scenarios of 15 obligations of `dg-algebras`
Inspect: open `api/obligations/dg-algebras.object.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/dg-algebras.object/example.json` holds the request and the answer of the example: k[x], |x|=0, with Λ(dx): de Rham
Acceptance: just test-push

### Unit 68: T50068
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50068 id = "T50068"
    order = 67
    prerequisites = ["dzackgarza/lean-categories#281:T50103"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.21. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.21, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 69: T50069
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T50069 id = "T50069"
    order = 68
    prerequisites = ["T50068"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Differential graded algebras and modules over a commutative ring R (dg-algebras), part 1 of 2. Role: contract. Items: `dg-algebras.object`, `dg-algebras.forget-to-graded-algebras`, `dg-algebras.forget-to-complexes`, `dg-algebras.commutative`, `dg-algebras.tensor-quotient`, `dg-algebras.dg-modules`, `dg-algebras.derivation-complex`, `dg-algebras.koszul-and-exterior`. The exported rows state the mathematics; the entries are in the category file [dg-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/dg-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 70: T50070
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.75h
- [ ] T50070 id = "T50070"
    order = 69
    prerequisites = ["T50069"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Differential graded algebras and modules over a commutative ring R (dg-algebras), part 2 of 2. Role: contract. Items: `dg-algebras.exterior-groebner`, `dg-algebras.homotopy-and-quasi-isomorphism`, `dg-algebras.minimal-model`, `dg-algebras.formality-massey`, `dg-algebras.tor-algebra`, `dg-algebras.bar-cobar`, `dg-algebras.a-infinity`. The exported rows state the mathematics; the entries are in the category file [dg-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/dg-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.22: I-filtered associative unital R-algebras (2 of 2); Heyting algebras (2 of 2); Boolean algebras (5 of 5)
Deliverable: the obligation pages and the wire scenarios of 10 obligations of `filtered-algebras` and `heyting-algebras`
Inspect: open `api/obligations/filtered-algebras.symbols-of-ideal.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/filtered-algebras.symbols-of-ideal/example.json` holds the request and the answer of the example: J=(x²−y,x³) in k[x,y], |x|=|y|=1: gr contains y² and xy
Acceptance: just test-push

### Unit 71: T50071
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50071 id = "T50071"
    order = 70
    prerequisites = ["dzackgarza/lean-categories#281:T50106", "dzackgarza/lean-categories#281:T50108", "dzackgarza/lean-categories#281:T50109"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.22. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.22, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 72: T50072
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.25h
- [ ] T50072 id = "T50072"
    order = 71
    prerequisites = ["T50071"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of I-filtered associative unital R-algebras (filtered-algebras). Role: contract. Items: `filtered-algebras.gr-of-graded`, `filtered-algebras.symbols-of-ideal`, `filtered-algebras.rees-algebra`, `filtered-algebras.filtered-modules-over`, `filtered-algebras.universal-filtration-quotient`. The exported rows state the mathematics; the entries are in the category file [filtered-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/filtered-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 73: T50073
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.25h
- [ ] T50073 id = "T50073"
    order = 72
    prerequisites = ["T50072"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Heyting algebras (heyting-algebras). Role: contract. Items: `heyting-algebras.skeleton`, `heyting-algebras.is-stone`, `heyting-algebras.free`, `heyting-algebras.is-boolean`, `heyting-algebras.filter-quotient`. The exported rows state the mathematics; the entries are in the category file [heyting-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/heyting-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.23: Jordan algebras (1 of 2); Graded algebras with the Kähler package (1 of 2); Skew polynomial rings A[x;σ,δ] and their modules (2 of 2)
Deliverable: the obligation pages and the wire scenarios of 13 obligations of `jordan-algebras`, `kahler-package-algebras` and `ore-modules`
Inspect: open `api/obligations/jordan-algebras.is-jordan.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/jordan-algebras.is-jordan/example.json` holds the request and the answer of the example: symmetric matrices satisfy it
Acceptance: just test-push

### Unit 74: T50074
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50074 id = "T50074"
    order = 73
    prerequisites = ["dzackgarza/lean-categories#281:T50112", "dzackgarza/lean-categories#281:T50114", "dzackgarza/lean-categories#281:T50115"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.23. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.23, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 75: T50075
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.75h
- [ ] T50075 id = "T50075"
    order = 74
    prerequisites = ["T50074"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Jordan algebras (jordan-algebras). Role: contract. Items: `jordan-algebras.is-jordan`, `jordan-algebras.special`, `jordan-algebras.from-bilinear-form`, `jordan-algebras.exceptional`, `jordan-algebras.multiplication-operators`, `jordan-algebras.quadratic`, `jordan-algebras.peirce-decomposition`. The exported rows state the mathematics; the entries are in the category file [jordan-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/jordan-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 76: T50076
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
- [ ] T50076 id = "T50076"
    order = 75
    prerequisites = ["T50075"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Graded algebras with the Kähler package (kahler-package-algebras). Role: contract. Items: `kahler-package-algebras.kahler-algebra`, `kahler-package-algebras.poincare-pairing`, `kahler-package-algebras.lefschetz-element`, `kahler-package-algebras.hodge-riemann-form`. The exported rows state the mathematics; the entries are in the category file [kahler-package-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/kahler-package-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 77: T50077
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T50077 id = "T50077"
    order = 76
    prerequisites = ["T50076"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Skew polynomial rings A[x;σ,δ] and their modules (ore-modules). Role: contract. Items: `ore-modules.center-and-reduced-norm`, `ore-modules.factorization`. The exported rows state the mathematics; the entries are in the category file [ore-modules](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/ore-modules.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.24: Algebras with a PBW basis (1 of 2)
Deliverable: the obligation pages and the wire scenarios of 9 obligations of `pbw-algebras`
Inspect: open `api/obligations/pbw-algebras.from-relations.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/pbw-algebras.from-relations/example.json` holds the request and the answer of the example: U(g) with structure constants
Acceptance: just test-push

### Unit 78: T50078
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50078 id = "T50078"
    order = 77
    prerequisites = ["dzackgarza/lean-categories#281:T50118"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.24. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.24, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 79: T50079
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T50079 id = "T50079"
    order = 78
    prerequisites = ["T50078"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Algebras with a PBW basis (pbw-algebras), part 1 of 2. Role: contract. Items: `pbw-algebras.from-relations`, `pbw-algebras.normal-form-and-groebner`, `pbw-algebras.weyl-algebra`, `pbw-algebras.q-commuting`, `pbw-algebras.quantum-oscillator`, `pbw-algebras.down-up`, `pbw-algebras.askey-wilson`, `pbw-algebras.quantum-matrices`. The exported rows state the mathematics; the entries are in the category file [pbw-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/pbw-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 80: T50080
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T50080 id = "T50080"
    order = 79
    prerequisites = ["T50079"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Algebras with a PBW basis (pbw-algebras), part 2 of 2. Role: contract. Items: `pbw-algebras.quantum-clifford`. The exported rows state the mathematics; the entries are in the category file [pbw-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/pbw-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.25: Quaternion algebras over a commutative ring R (2 of 2); Schur algebras (1 of 3)
Deliverable: the obligation pages and the wire scenarios of 13 obligations of `quaternion-algebras` and `schur-and-hall-algebras`
Inspect: open `api/obligations/quaternion-algebras.coordinates.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/quaternion-algebras.coordinates/example.json` holds the request and the answer of the example: 1/2+i/3 ↦ (3,2,0,0)ᵗ, d=6
Acceptance: just test-push

### Unit 81: T50081
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50081 id = "T50081"
    order = 80
    prerequisites = ["dzackgarza/lean-categories#281:T50122", "dzackgarza/lean-categories#281:T50123"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.25. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.25, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 82: T50082
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T50082 id = "T50082"
    order = 81
    prerequisites = ["T50081"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Quaternion algebras over a commutative ring R (quaternion-algebras), part 1 of 2. Role: contract. Items: `quaternion-algebras.coordinates`, `quaternion-algebras.conjugation`, `quaternion-algebras.reduced-norm`, `quaternion-algebras.forget-to-quadratic-modules`, `quaternion-algebras.reduced-characteristic-polynomial`, `quaternion-algebras.trace-pairing`, `quaternion-algebras.splitting`, `quaternion-algebras.hilbert-ramification`. The exported rows state the mathematics; the entries are in the category file [quaternion-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/quaternion-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 83: T50083
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
- [ ] T50083 id = "T50083"
    order = 82
    prerequisites = ["T50082"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Quaternion algebras over a commutative ring R (quaternion-algebras), part 2 of 2. Role: contract. Items: `quaternion-algebras.rotations`, `quaternion-algebras.quadratic-calculus`, `quaternion-algebras.orders`, `quaternion-algebras.ideals-and-classes`. The exported rows state the mathematics; the entries are in the category file [quaternion-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/quaternion-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 84: T50084
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T50084 id = "T50084"
    order = 83
    prerequisites = ["T50083"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Schur algebras (schur-and-hall-algebras). Role: contract. Items: `schur-and-hall-algebras.splitting-algebra`. The exported rows state the mathematics; the entries are in the category file [schur-and-hall-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/schur-and-hall-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.26: Steenrod algebras; Associative unital super algebras over a commutative ring R; Super modules over a commutative ring R (2 of 2)
Deliverable: the obligation pages and the wire scenarios of 15 obligations of `steenrod-algebras`, `super-algebras` and `080-super-modules`
Inspect: open `api/obligations/steenrod-algebras.adem-relations.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/steenrod-algebras.adem-relations/example.json` holds the request and the answer of the example: Sq^1Sq^1 = 0 and Sq^1Sq^2 = Sq^3
Acceptance: just test-push

### Unit 85: T50085
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50085 id = "T50085"
    order = 84
    prerequisites = ["dzackgarza/lean-categories#281:T50126", "dzackgarza/lean-categories#281:T50130", "dzackgarza/lean-categories#281:T50131"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.26. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.26, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 86: T50086
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T50086 id = "T50086"
    order = 85
    prerequisites = ["T50085"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Steenrod algebras (steenrod-algebras). Role: contract. Items: `steenrod-algebras.forget-to-hopf-algebras`, `steenrod-algebras.adem-relations`, `steenrod-algebras.milnor-basis`, `steenrod-algebras.other-bases`, `steenrod-algebras.sub-hopf-algebras`, `steenrod-algebras.indecomposables-and-nilpotence`, `steenrod-algebras.modules-and-unstable`, `steenrod-algebras.finitely-presented-modules`. The exported rows state the mathematics; the entries are in the category file [steenrod-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/steenrod-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 87: T50087
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.5h
- [ ] T50087 id = "T50087"
    order = 86
    prerequisites = ["T50086"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Associative unital super algebras over a commutative ring R (super-algebras). Role: contract. Items: `super-algebras.object`, `super-algebras.supercommutator`, `super-algebras.supercommutative`, `super-algebras.supercenter`, `super-algebras.super-hopf-algebra`, `super-algebras.super-central-simple`. The exported rows state the mathematics; the entries are in the category file [super-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/super-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 88: T50088
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T50088 id = "T50088"
    order = 87
    prerequisites = ["T50087"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Super modules over a commutative ring R (080-super-modules). Role: contract. Items: `080.berezinian`. The exported rows state the mathematics; the entries are in the category file [080-super-modules](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/080-super-modules.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.28: Artin groups with chosen Coxeter matrix
Deliverable: the obligation pages and the wire scenarios of 9 obligations of `artin-groups`
Inspect: open `api/obligations/artin-groups.garside-normal-form.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/artin-groups.garside-normal-form/example.json` holds the request and the answer of the example: B₃: Δ=aba, Δ² central
Acceptance: just test-push

### Unit 89: T50089
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50089 id = "T50089"
    order = 88
    prerequisites = ["dzackgarza/lean-categories#281:T50134"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.28. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.28, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 90: T50090
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T50090 id = "T50090"
    order = 89
    prerequisites = ["T50089"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Artin groups with chosen Coxeter matrix (artin-groups), part 1 of 2. Role: contract. Items: `artin-groups.to-presented-groups`, `artin-groups.coxeter-quotient`, `artin-groups.garside-normal-form`, `artin-groups.braid-group`, `artin-groups.braid-actions`, `artin-groups.right-angled`, `artin-groups.cactus-group`, `artin-groups.cubic-braid`. The exported rows state the mathematics; the entries are in the category file [artin-groups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/artin-groups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 91: T50091
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T50091 id = "T50091"
    order = 90
    prerequisites = ["T50090"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Artin groups with chosen Coxeter matrix (artin-groups), part 2 of 2. Role: contract. Items: `artin-groups.cyclic-sliding`. The exported rows state the mathematics; the entries are in the category file [artin-groups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/artin-groups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.29: Cartan matrices (1 of 3); Cluster algebras (2 of 3)
Deliverable: the obligation pages and the wire scenarios of 12 obligations of `cartan-types` and `cluster-algebras`
Inspect: open `api/obligations/cartan-types.generalized-cartan-matrix.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/cartan-types.generalized-cartan-matrix/example.json` holds the request and the answer of the example: (2,-1;-3,2) has symmetrizer (3,1)
Acceptance: just test-push

### Unit 92: T50092
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50092 id = "T50092"
    order = 91
    prerequisites = ["dzackgarza/lean-categories#281:T50138", "dzackgarza/lean-categories#281:T50139"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.29. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.29, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 93: T50093
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T50093 id = "T50093"
    order = 92
    prerequisites = ["T50092"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Cartan matrices (cartan-types), part 1 of 2. Role: contract. Items: `cartan-types.generalized-cartan-matrix`, `cartan-types.cartan-matrix`, `cartan-types.coxeter-matrix`, `cartan-types.to-coxeter-matrix`, `cartan-types.to-dynkin-diagram`, `cartan-types.dual`, `cartan-types.finite-type-classification`, `cartan-types.folding`. The exported rows state the mathematics; the entries are in the category file [cartan-types](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/cartan-types.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 94: T50094
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
- [ ] T50094 id = "T50094"
    order = 93
    prerequisites = ["T50093"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Cartan matrices (cartan-types), part 2 of 2. Role: contract. Items: `cartan-types.infinite-type`, `cartan-types.super-type`, `cartan-types.mutation-type-and-names`. The exported rows state the mathematics; the entries are in the category file [cartan-types](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/cartan-types.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 95: T50095
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T50095 id = "T50095"
    order = 94
    prerequisites = ["T50094"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Cluster algebras (cluster-algebras). Role: contract. Items: `cluster-algebras.finite-type-classification`. The exported rows state the mathematics; the entries are in the category file [cluster-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/cluster-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.30: Root data and root systems (1 of 2)
Deliverable: the obligation pages and the wire scenarios of 10 obligations of `root-systems`
Inspect: open `api/obligations/root-systems.object.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/root-systems.object/example.json` holds the request and the answer of the example: {±1} ⊂ Q with coroots ±2 is type A1
Acceptance: just test-push

### Unit 96: T50096
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50096 id = "T50096"
    order = 95
    prerequisites = ["dzackgarza/lean-categories#281:T50143"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.30. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.30, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 97: T50097
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T50097 id = "T50097"
    order = 96
    prerequisites = ["T50096"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Root data and root systems (root-systems), part 1 of 2. Role: contract. Items: `root-systems.object`, `root-systems.forget-to-modules`, `root-systems.coroot-dual`, `root-systems.scalar-product`, `root-systems.reflection`, `root-systems.roots-and-coroots`, `root-systems.weight-lattice`, `root-systems.irreducible-components`. The exported rows state the mathematics; the entries are in the category file [root-systems](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/root-systems.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 98: T50098
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T50098 id = "T50098"
    order = 97
    prerequisites = ["T50097"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Root data and root systems (root-systems), part 2 of 2. Role: contract. Items: `root-systems.ambient-realization`, `root-systems.super-roots`. The exported rows state the mathematics; the entries are in the category file [root-systems](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/root-systems.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.31: Lie algebras over a commutative ring (1 of 4)
Deliverable: the obligation pages and the wire scenarios of 17 obligations of `lie-algebras`
Inspect: open `api/obligations/lie-algebras.forget-to-modules.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/lie-algebras.forget-to-modules/example.json` holds the request and the answer of the example: U applied to the identity of sl_2(Q) is the identity of Q^3
Acceptance: just test-push

### Unit 99: T50099
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50099 id = "T50099"
    order = 98
    prerequisites = ["dzackgarza/lean-categories#281:T50149"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.31. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.31, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 100: T50100
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T50100 id = "T50100"
    order = 99
    prerequisites = ["T50099"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Lie algebras over a commutative ring (lie-algebras), part 1 of 3. Role: contract. Items: `lie-algebras.forget-to-modules`, `lie-algebras.bracket`, `lie-algebras.from-associative-algebra`, `lie-algebras.universal-enveloping-algebra`, `lie-algebras.enveloping-hopf-structure`, `lie-algebras.free`, `lie-algebras.free-forgetful-adjunction`, `lie-algebras.subalgebra`. The exported rows state the mathematics; the entries are in the category file [lie-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/lie-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 101: T50101
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T50101 id = "T50101"
    order = 100
    prerequisites = ["T50100"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Lie algebras over a commutative ring (lie-algebras), part 2 of 3. Role: contract. Items: `lie-algebras.ideal`, `lie-algebras.is-ideal`, `lie-algebras.quotient`, `lie-algebras.hom-from-presentation`, `lie-algebras.coproduct`, `lie-algebras.base-change`, `lie-algebras.adjoint-action`, `lie-algebras.derivations`. The exported rows state the mathematics; the entries are in the category file [lie-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/lie-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 102: T50102
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T50102 id = "T50102"
    order = 101
    prerequisites = ["T50101"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Lie algebras over a commutative ring (lie-algebras), part 3 of 3. Role: contract. Items: `lie-algebras.semidirect-product`. The exported rows state the mathematics; the entries are in the category file [lie-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/lie-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.32: Lie algebras over a commutative ring (2 of 4)
Deliverable: the obligation pages and the wire scenarios of 17 obligations of `lie-algebras`
Inspect: open `api/obligations/lie-algebras.center.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/lie-algebras.center/example.json` holds the request and the answer of the example: Z(gl_n(Q)) is the scalar matrices, of dimension 1
Acceptance: just test-push

### Unit 103: T50103
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50103 id = "T50103"
    order = 102
    prerequisites = ["dzackgarza/lean-categories#281:T50153"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.32. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.32, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 104: T50104
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T50104 id = "T50104"
    order = 103
    prerequisites = ["T50103"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Lie algebras over a commutative ring (lie-algebras), part 1 of 3. Role: contract. Items: `lie-algebras.center`, `lie-algebras.centralizer`, `lie-algebras.normalizer`, `lie-algebras.derived-series`, `lie-algebras.lower-central-series`, `lie-algebras.upper-central-series`, `lie-algebras.is-abelian`, `lie-algebras.is-nilpotent`. The exported rows state the mathematics; the entries are in the category file [lie-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/lie-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 105: T50105
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T50105 id = "T50105"
    order = 104
    prerequisites = ["T50104"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Lie algebras over a commutative ring (lie-algebras), part 2 of 3. Role: contract. Items: `lie-algebras.is-solvable`, `lie-algebras.killing-form`, `lie-algebras.solvable-radical`, `lie-algebras.nilradical`, `lie-algebras.is-semisimple`, `lie-algebras.simple-decomposition`, `lie-algebras.cartan-subalgebra`, `lie-algebras.root-space-decomposition`. The exported rows state the mathematics; the entries are in the category file [lie-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/lie-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 106: T50106
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T50106 id = "T50106"
    order = 105
    prerequisites = ["T50105"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Lie algebras over a commutative ring (lie-algebras), part 3 of 3. Role: contract. Items: `lie-algebras.from-cartan-matrix`. The exported rows state the mathematics; the entries are in the category file [lie-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/lie-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.33: Lie algebras over a commutative ring (3 of 4)
Deliverable: the obligation pages and the wire scenarios of 13 obligations of `lie-algebras`
Inspect: open `api/obligations/lie-algebras.classical-families.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/lie-algebras.classical-families/example.json` holds the request and the answer of the example: dim so_5(Q) = dim sp_4(Q) = 10
Acceptance: just test-push

### Unit 107: T50107
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50107 id = "T50107"
    order = 106
    prerequisites = ["dzackgarza/lean-categories#281:T50157"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.33. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.33, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 108: T50108
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T50108 id = "T50108"
    order = 107
    prerequisites = ["T50107"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Lie algebras over a commutative ring (lie-algebras), part 1 of 2. Role: contract. Items: `lie-algebras.classical-families`, `lie-algebras.exceptional-matrix-algebras`, `lie-algebras.compact-real-form`, `lie-algebras.triangular-matrix-algebras`, `lie-algebras.vector-fields-on-torus`, `lie-algebras.onsager`, `lie-algebras.symplectic-derivations`, `lie-algebras.exponential`. The exported rows state the mathematics; the entries are in the category file [lie-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/lie-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 109: T50109
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.25h
- [ ] T50109 id = "T50109"
    order = 108
    prerequisites = ["T50108"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Lie algebras over a commutative ring (lie-algebras), part 2 of 2. Role: contract. Items: `lie-algebras.baker-campbell-hausdorff`, `lie-algebras.equality-of-maps`, `lie-algebras.universal-commutative-algebra`, `lie-algebras.invariant-ring-of-enveloping-algebra`, `lie-algebras.restricted-structure`. The exported rows state the mathematics; the entries are in the category file [lie-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/lie-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.34: Lie algebras with a chosen basis (1 of 2)
Deliverable: the obligation pages and the wire scenarios of 7 obligations of `lie-algebras-with-basis`
Inspect: open `api/obligations/lie-algebras-with-basis.forget-basis.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/lie-algebras-with-basis.forget-basis/example.json` holds the request and the answer of the example: the two based algebras (sl_2, (e,f,h)) and (sl_2, (f,e,h)) have the same image
Acceptance: just test-push

### Unit 110: T50110
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50110 id = "T50110"
    order = 109
    prerequisites = ["dzackgarza/lean-categories#281:T50160"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.34. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.34, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 111: T50111
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.75h
- [ ] T50111 id = "T50111"
    order = 110
    prerequisites = ["T50110"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Lie algebras with a chosen basis (lie-algebras-with-basis). Role: contract. Items: `lie-algebras-with-basis.forget-basis`, `lie-algebras-with-basis.forget-to-based-modules`, `lie-algebras-with-basis.from-structure-constants`, `lie-algebras-with-basis.pbw-basis`, `lie-algebras-with-basis.casimir-element`, `lie-algebras-with-basis.lyndon-hall-basis`, `lie-algebras-with-basis.as-associative-structure`. The exported rows state the mathematics; the entries are in the category file [lie-algebras-with-basis](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/lie-algebras-with-basis.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.35: Root systems with a chosen simple system (1 of 2); Cartan matrices (2 of 3)
Deliverable: the obligation pages and the wire scenarios of 13 obligations of `based-root-systems` and `cartan-types`
Inspect: open `api/obligations/based-root-systems.choose-base.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/based-root-systems.choose-base/example.json` holds the request and the answer of the example: f = (3,1) on A1×A1 = {±e1,±e2} gives {e1,e2}
Acceptance: just test-push

### Unit 112: T50112
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50112 id = "T50112"
    order = 111
    prerequisites = ["dzackgarza/lean-categories#281:T50164", "dzackgarza/lean-categories#281:T50165"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.35. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.35, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 113: T50113
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T50113 id = "T50113"
    order = 112
    prerequisites = ["T50112"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Root systems with a chosen simple system (based-root-systems), part 1 of 2. Role: contract. Items: `based-root-systems.choose-base`, `based-root-systems.cartan-matrix`, `based-root-systems.simple-roots-coroots`, `based-root-systems.positive-roots`, `based-root-systems.height`, `based-root-systems.highest-root`, `based-root-systems.fundamental-weights`, `based-root-systems.weyl-vector`. The exported rows state the mathematics; the entries are in the category file [based-root-systems](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/based-root-systems.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 114: T50114
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
- [ ] T50114 id = "T50114"
    order = 113
    prerequisites = ["T50113"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Root systems with a chosen simple system (based-root-systems), part 2 of 2. Role: contract. Items: `based-root-systems.dominance`, `based-root-systems.weight-action`, `based-root-systems.generalized-associahedron`. The exported rows state the mathematics; the entries are in the category file [based-root-systems](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/based-root-systems.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 115: T50115
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T50115 id = "T50115"
    order = 114
    prerequisites = ["T50114"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Cartan matrices (cartan-types). Role: contract. Items: `cartan-types.affinization`, `cartan-types.coxeter-numbers`. The exported rows state the mathematics; the entries are in the category file [cartan-types](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/cartan-types.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.36: Kac-Moody algebras (1 of 2); Root data and root systems (2 of 2); Lie algebras with a chosen triangular decomposition (1 of 2)
Deliverable: the obligation pages and the wire scenarios of 12 obligations of `kac-moody-algebras`, `root-systems` and `triangular-kac-moody-algebras`
Inspect: open `api/obligations/kac-moody-algebras.inclusion.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/kac-moody-algebras.inclusion/example.json` holds the request and the answer of the example: sl_2(Q) is in the subcategory
Acceptance: just test-push

### Unit 116: T50116
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50116 id = "T50116"
    order = 115
    prerequisites = ["dzackgarza/lean-categories#281:T50168", "dzackgarza/lean-categories#281:T50170"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.36. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.36, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 117: T50117
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.5h
- [ ] T50117 id = "T50117"
    order = 116
    prerequisites = ["T50116"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Kac-Moody algebras (kac-moody-algebras). Role: contract. Items: `kac-moody-algebras.inclusion`, `kac-moody-algebras.from-gcm`, `kac-moody-algebras.classification-by-type`, `kac-moody-algebras.invariant-form`, `kac-moody-algebras.root-multiplicities`, `kac-moody-algebras.borcherds`. The exported rows state the mathematics; the entries are in the category file [kac-moody-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/kac-moody-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 118: T50118
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T50118 id = "T50118"
    order = 117
    prerequisites = ["T50117"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Root data and root systems (root-systems). Role: contract. Items: `root-systems.real-and-imaginary-roots`. The exported rows state the mathematics; the entries are in the category file [root-systems](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/root-systems.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 119: T50119
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.25h
- [ ] T50119 id = "T50119"
    order = 118
    prerequisites = ["T50118"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Lie algebras with a chosen triangular decomposition (triangular-kac-moody-algebras). Role: contract. Items: `triangular-kac-moody-algebras.forget-triangular`, `triangular-kac-moody-algebras.triangular-decomposition`, `triangular-kac-moody-algebras.to-cartan-datum`, `triangular-kac-moody-algebras.chevalley-generators`, `triangular-kac-moody-algebras.transpose`. The exported rows state the mathematics; the entries are in the category file [triangular-kac-moody-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/triangular-kac-moody-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.37: Modules over a Lie algebra (1 of 3)
Deliverable: the obligation pages and the wire scenarios of 13 obligations of `lie-modules`
Inspect: open `api/obligations/lie-modules.forget-to-modules.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/lie-modules.forget-to-modules/example.json` holds the request and the answer of the example: the adjoint module of sl_2(Q) goes to Q³
Acceptance: just test-push

### Unit 120: T50120
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50120 id = "T50120"
    order = 119
    prerequisites = ["dzackgarza/lean-categories#281:T50175"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.37. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.37, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 121: T50121
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T50121 id = "T50121"
    order = 120
    prerequisites = ["T50120"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Modules over a Lie algebra (lie-modules), part 1 of 2. Role: contract. Items: `lie-modules.forget-to-modules`, `lie-modules.from-homomorphism`, `lie-modules.trivial-module`, `lie-modules.tensor-product`, `lie-modules.hom-module`, `lie-modules.is-irreducible`, `lie-modules.weyl-complete-reducibility`, `lie-modules.trace-form`. The exported rows state the mathematics; the entries are in the category file [lie-modules](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/lie-modules.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 122: T50122
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.25h
- [ ] T50122 id = "T50122"
    order = 121
    prerequisites = ["T50121"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Modules over a Lie algebra (lie-modules), part 2 of 2. Role: contract. Items: `lie-modules.weight-space`, `lie-modules.ado-iwasawa`, `lie-modules.cochain-complex`, `lie-modules.cohomology`, `lie-modules.homology`. The exported rows state the mathematics; the entries are in the category file [lie-modules](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/lie-modules.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.38: Modules over a Lie algebra (2 of 3); Lie algebras over a commutative ring (4 of 4); Kac-Moody algebras (2 of 2); and 1 more category
Deliverable: the obligation pages and the wire scenarios of 16 obligations of `lie-modules`, `lie-algebras`, `kac-moody-algebras` and `lie-algebras-with-basis`
Inspect: open `api/obligations/lie-modules.verma-module.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/lie-modules.verma-module/example.json` holds the request and the answer of the example: for sl_2 the weight λ-2k space of M(λ) has dimension 1 for every k ≥ 0
Acceptance: just test-push

### Unit 123: T50123
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50123 id = "T50123"
    order = 122
    prerequisites = ["dzackgarza/lean-categories#281:T50177", "dzackgarza/lean-categories#281:T50180", "dzackgarza/lean-categories#281:T50181"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.38. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.38, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 124: T50124
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.25h
- [ ] T50124 id = "T50124"
    order = 123
    prerequisites = ["T50123"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Modules over a Lie algebra (lie-modules). Role: contract. Items: `lie-modules.verma-module`, `lie-modules.verma-is-simple`, `lie-modules.contravariant-form`, `lie-modules.simple-highest-weight-module`, `lie-modules.category-o-dual`. The exported rows state the mathematics; the entries are in the category file [lie-modules](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/lie-modules.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 125: T50125
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T50125 id = "T50125"
    order = 124
    prerequisites = ["T50124"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Lie algebras over a commutative ring (lie-algebras). Role: contract. Items: `lie-algebras.extension-class`, `lie-algebras.levi-decomposition`, `lie-algebras.heisenberg`, `lie-algebras.three-dimensional`, `lie-algebras.universal-central-extension`, `lie-algebras.virasoro`, `lie-algebras.rank-two-heisenberg-virasoro`, `lie-algebras.is-isomorphic-finite-dimensional`. The exported rows state the mathematics; the entries are in the category file [lie-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/lie-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 126: T50126
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T50126 id = "T50126"
    order = 125
    prerequisites = ["T50125"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Kac-Moody algebras (kac-moody-algebras). Role: contract. Items: `kac-moody-algebras.affine`, `kac-moody-algebras.twisted-affine`. The exported rows state the mathematics; the entries are in the category file [kac-moody-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/kac-moody-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 127: T50127
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T50127 id = "T50127"
    order = 126
    prerequisites = ["T50126"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Lie algebras with a chosen basis (lie-algebras-with-basis). Role: contract. Items: `lie-algebras-with-basis.standard-bases-of-families`. The exported rows state the mathematics; the entries are in the category file [lie-algebras-with-basis](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/lie-algebras-with-basis.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.39: Character rings of root data (1 of 2)
Deliverable: the obligation pages and the wire scenarios of 9 obligations of `weyl-characters`
Inspect: open `api/obligations/weyl-characters.object.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/weyl-characters.object/example.json` holds the request and the answer of the example: for A1, χ_2 = e^2 + 1 + e^-2 (weights in units of ω)
Acceptance: just test-push

### Unit 128: T50128
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50128 id = "T50128"
    order = 127
    prerequisites = ["dzackgarza/lean-categories#281:T50184"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.39. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.39, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 129: T50129
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T50129 id = "T50129"
    order = 128
    prerequisites = ["T50128"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Character rings of root data (weyl-characters), part 1 of 2. Role: contract. Items: `weyl-characters.weight-ring`, `weyl-characters.object`, `weyl-characters.weight-multiplicities`, `weyl-characters.product`, `weyl-characters.inner-product-and-duality`, `weyl-characters.lambda-operations`, `weyl-characters.branching`, `weyl-characters.weyl-kac-formula`. The exported rows state the mathematics; the entries are in the category file [weyl-characters](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/weyl-characters.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 130: T50130
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T50130 id = "T50130"
    order = 129
    prerequisites = ["T50129"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Character rings of root data (weyl-characters), part 2 of 2. Role: contract. Items: `weyl-characters.string-functions`. The exported rows state the mathematics; the entries are in the category file [weyl-characters](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/weyl-characters.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.40: Coxeter systems (1 of 4)
Deliverable: the obligation pages and the wire scenarios of 15 obligations of `coxeter-systems`
Inspect: open `api/obligations/coxeter-systems.matrix-of.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/coxeter-systems.matrix-of/example.json` holds the request and the answer of the example: for S_4 with adjacent transpositions the entries are 3,3,2
Acceptance: just test-push

### Unit 131: T50131
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50131 id = "T50131"
    order = 130
    prerequisites = ["dzackgarza/lean-categories#281:T50189"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.40. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.40, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 132: T50132
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T50132 id = "T50132"
    order = 131
    prerequisites = ["T50131"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Coxeter systems (coxeter-systems), part 1 of 2. Role: contract. Items: `coxeter-systems.matrix-of`, `coxeter-systems.from-coxeter-matrix`, `coxeter-systems.simple-reflections`, `coxeter-systems.length`, `coxeter-systems.reduced-words`, `coxeter-systems.descents`, `coxeter-systems.reflections`, `coxeter-systems.geometric-representation`. The exported rows state the mathematics; the entries are in the category file [coxeter-systems](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/coxeter-systems.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 133: T50133
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.75h
- [ ] T50133 id = "T50133"
    order = 132
    prerequisites = ["T50132"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Coxeter systems (coxeter-systems), part 2 of 2. Role: contract. Items: `coxeter-systems.longest-element`, `coxeter-systems.parabolic-factorization`, `coxeter-systems.coxeter-elements`, `coxeter-systems.fully-commutative`, `coxeter-systems.coxeter-complex`, `coxeter-systems.sign-representation`, `coxeter-systems.bhr-traversal`. The exported rows state the mathematics; the entries are in the category file [coxeter-systems](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/coxeter-systems.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.41: Complex reflection groups (1 of 2)
Deliverable: the obligation pages and the wire scenarios of 13 obligations of `complex-reflection-groups`
Inspect: open `api/obligations/complex-reflection-groups.reflection-representation.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/complex-reflection-groups.reflection-representation/example.json` holds the request and the answer of the example: G(3,1,1) = μ_3 acts on K = Q(ζ_3) with rank 1
Acceptance: just test-push

### Unit 134: T50134
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50134 id = "T50134"
    order = 133
    prerequisites = ["dzackgarza/lean-categories#281:T50193"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.41. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.41, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 135: T50135
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T50135 id = "T50135"
    order = 134
    prerequisites = ["T50134"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Complex reflection groups (complex-reflection-groups), part 1 of 2. Role: contract. Items: `complex-reflection-groups.reflection-representation`, `complex-reflection-groups.reflections-and-hyperplanes`, `complex-reflection-groups.presentation`, `complex-reflection-groups.coloured-permutations`, `complex-reflection-groups.classification`, `complex-reflection-groups.invariants-and-degrees`, `complex-reflection-groups.codegrees-and-vector-fields`, `complex-reflection-groups.invariant-form`. The exported rows state the mathematics; the entries are in the category file [complex-reflection-groups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/complex-reflection-groups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 136: T50136
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.25h
- [ ] T50136 id = "T50136"
    order = 135
    prerequisites = ["T50135"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Complex reflection groups (complex-reflection-groups), part 2 of 2. Role: contract. Items: `complex-reflection-groups.eigenvalues-and-regular-elements`, `complex-reflection-groups.reflection-length`, `complex-reflection-groups.noncrossing-partitions`, `complex-reflection-groups.milnor-fiber-complex`, `complex-reflection-groups.conjugacy-characters-fake-degrees`. The exported rows state the mathematics; the entries are in the category file [complex-reflection-groups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/complex-reflection-groups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.42: Coxeter groups (1 of 2); Modules over a Lie algebra (3 of 3); Weyl groups of root data (1 of 2)
Deliverable: the obligation pages and the wire scenarios of 18 obligations of `coxeter-groups`, `lie-modules` and `weyl-groups`
Inspect: open `api/obligations/coxeter-groups.inclusion.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/coxeter-groups.inclusion/example.json` holds the request and the answer of the example: S_n is a Coxeter group
Acceptance: just test-push

### Unit 137: T50137
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50137 id = "T50137"
    order = 136
    prerequisites = ["dzackgarza/lean-categories#281:T50196", "dzackgarza/lean-categories#281:T50197", "dzackgarza/lean-categories#281:T50200"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.42. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.42, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 138: T50138
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T50138 id = "T50138"
    order = 137
    prerequisites = ["T50137"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Coxeter groups (coxeter-groups). Role: contract. Items: `coxeter-groups.inclusion`, `coxeter-groups.bruhat-order`, `coxeter-groups.weak-order`, `coxeter-groups.sorting-and-cambrian`, `coxeter-groups.shard-and-bhz-orders`, `coxeter-groups.absolute-order`, `coxeter-groups.is-finite`, `coxeter-groups.isomorphism`. The exported rows state the mathematics; the entries are in the category file [coxeter-groups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/coxeter-groups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 139: T50139
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
- [ ] T50139 id = "T50139"
    order = 138
    prerequisites = ["T50138"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Modules over a Lie algebra (lie-modules). Role: contract. Items: `lie-modules.verma-homomorphisms`, `lie-modules.bgg-resolution`, `lie-modules.virasoro-density-module`. The exported rows state the mathematics; the entries are in the category file [lie-modules](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/lie-modules.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 140: T50140
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.75h
- [ ] T50140 id = "T50140"
    order = 139
    prerequisites = ["T50139"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Weyl groups of root data (weyl-groups). Role: contract. Items: `weyl-groups.from-root-datum`, `weyl-groups.to-coxeter-groups`, `weyl-groups.reflection-action`, `weyl-groups.inversions-as-roots`, `weyl-groups.pieri-factors`, `weyl-groups.quantum-bruhat-graph`, `weyl-groups.conjugacy-and-characters`. The exported rows state the mathematics; the entries are in the category file [weyl-groups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/weyl-groups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.43: Lie algebras with a chosen triangular decomposition (2 of 2); Affine and extended affine Weyl groups (1 of 2); Root systems with a chosen simple system (2 of 2)
Deliverable: the obligation pages and the wire scenarios of 9 obligations of `affine-weyl-groups` and `based-root-systems`
Inspect: open `api/obligations/affine-weyl-groups.to-weyl-group.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/affine-weyl-groups.to-weyl-group/example.json` holds the request and the answer of the example: for A1, W_a is infinite dihedral
Acceptance: just test-push

### Unit 141: T50141
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50141 id = "T50141"
    order = 140
    prerequisites = ["dzackgarza/lean-categories#281:T50201", "dzackgarza/lean-categories#281:T50205"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.43. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.43, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 142: T50142
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.5h
- [ ] T50142 id = "T50142"
    order = 141
    prerequisites = ["T50141"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Affine and extended affine Weyl groups (affine-weyl-groups). Role: contract. Items: `affine-weyl-groups.to-weyl-group`, `affine-weyl-groups.translations`, `affine-weyl-groups.fundamental-group-omega`, `affine-weyl-groups.realization-isomorphisms`, `affine-weyl-groups.window-notation`, `affine-weyl-groups.action-on-weights`. The exported rows state the mathematics; the entries are in the category file [affine-weyl-groups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/affine-weyl-groups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 143: T50143
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
- [ ] T50143 id = "T50143"
    order = 142
    prerequisites = ["T50142"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Root systems with a chosen simple system (based-root-systems). Role: contract. Items: `based-root-systems.weyl-dimension-formula`, `based-root-systems.level-and-classical-projection`, `based-root-systems.alcove-geometry`. The exported rows state the mathematics; the entries are in the category file [based-root-systems](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/based-root-systems.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.44: Hecke-type algebras of Coxeter systems and reflection groups (1 of 3)
Deliverable: the obligation pages and the wire scenarios of 14 obligations of `hecke-algebras`
Inspect: open `api/obligations/hecke-algebras.forget-to-algebras.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/hecke-algebras.forget-to-algebras/example.json` holds the request and the answer of the example: for W = S_3 the rank is 6
Acceptance: just test-push

### Unit 144: T50144
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50144 id = "T50144"
    order = 143
    prerequisites = ["dzackgarza/lean-categories#281:T50209"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.44. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.44, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 145: T50145
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T50145 id = "T50145"
    order = 144
    prerequisites = ["T50144"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Hecke-type algebras of Coxeter systems and reflection groups (hecke-algebras), part 1 of 2. Role: contract. Items: `hecke-algebras.forget-to-algebras`, `hecke-algebras.iwahori-hecke`, `hecke-algebras.involutions`, `hecke-algebras.kazhdan-lusztig-basis`, `hecke-algebras.affine-nil-temperley-lieb`, `hecke-algebras.yokonuma`, `hecke-algebras.ariki-koike`, `hecke-algebras.jucys-murphy`. The exported rows state the mathematics; the entries are in the category file [hecke-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/hecke-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 146: T50146
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.5h
- [ ] T50146 id = "T50146"
    order = 145
    prerequisites = ["T50145"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Hecke-type algebras of Coxeter systems and reflection groups (hecke-algebras), part 2 of 2. Role: contract. Items: `hecke-algebras.centre-and-characters`, `hecke-algebras.cubic-hecke`, `hecke-algebras.markov-trace`, `hecke-algebras.is-semisimple`, `hecke-algebras.bernstein-presentation`, `hecke-algebras.parabolic-kazhdan-lusztig`. The exported rows state the mathematics; the entries are in the category file [hecke-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/hecke-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.45: Coxeter systems (2 of 4); Hecke-type algebras of Coxeter systems and reflection groups (2 of 3); Character rings of root data (2 of 2); and 1 more category
Deliverable: the obligation pages and the wire scenarios of 12 obligations of `coxeter-systems`, `coxeter-groups`, `hecke-algebras` and `weyl-characters`
Inspect: open `api/obligations/coxeter-systems.forget-generators.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/coxeter-systems.forget-generators/example.json` holds the request and the answer of the example: (S_3,{(12),(23)}) and (S_3,{(12),(13)}) map to the same group
Acceptance: just test-push

### Unit 147: T50147
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50147 id = "T50147"
    order = 146
    prerequisites = ["dzackgarza/lean-categories#281:T50212", "dzackgarza/lean-categories#281:T50215"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.45. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.45, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 148: T50148
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.75h
- [ ] T50148 id = "T50148"
    order = 147
    prerequisites = ["T50147"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Coxeter systems (coxeter-systems). Role: contract. Items: `coxeter-systems.forget-generators`, `coxeter-systems.demazure-product`, `coxeter-systems.deodhar-lift`, `coxeter-systems.bruhat-cone`, `coxeter-systems.kazhdan-lusztig-cells`, `coxeter-systems.group-algebra-operators`, `coxeter-systems.growth-series`. The exported rows state the mathematics; the entries are in the category file [coxeter-systems](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/coxeter-systems.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 149: T50149
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T50149 id = "T50149"
    order = 148
    prerequisites = ["T50148"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Coxeter groups (coxeter-groups). Role: contract. Items: `coxeter-groups.lower-interval-polynomial`. The exported rows state the mathematics; the entries are in the category file [coxeter-groups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/coxeter-groups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 150: T50150
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T50150 id = "T50150"
    order = 149
    prerequisites = ["T50149"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Hecke-type algebras of Coxeter systems and reflection groups (hecke-algebras). Role: contract. Items: `hecke-algebras.double-affine`. The exported rows state the mathematics; the entries are in the category file [hecke-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/hecke-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 151: T50151
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
- [ ] T50151 id = "T50151"
    order = 150
    prerequisites = ["T50150"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Character rings of root data (weyl-characters). Role: contract. Items: `weyl-characters.demazure-operators`, `weyl-characters.demazure-lusztig-operators`, `weyl-characters.nonsymmetric-macdonald`. The exported rows state the mathematics; the entries are in the category file [weyl-characters](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/weyl-characters.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.46: Crystals of a Cartan datum (1 of 3)
Deliverable: the obligation pages and the wire scenarios of 10 obligations of `crystals`
Inspect: open `api/obligations/crystals.forget-to-sets.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/crystals.forget-to-sets/example.json` holds the request and the answer of the example: a one-element crystal T_λ has e_i = f_i = 0
Acceptance: just test-push

### Unit 152: T50152
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50152 id = "T50152"
    order = 151
    prerequisites = ["dzackgarza/lean-categories#281:T50219"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.46. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.46, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 153: T50153
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T50153 id = "T50153"
    order = 152
    prerequisites = ["T50152"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Crystals of a Cartan datum (crystals), part 1 of 2. Role: contract. Items: `crystals.forget-to-sets`, `crystals.operators`, `crystals.direct-sum`, `crystals.tensor-product`, `crystals.elementary-crystals`, `crystals.subcrystal`, `crystals.induced-structure`, `crystals.virtualization`. The exported rows state the mathematics; the entries are in the category file [crystals](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/crystals.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 154: T50154
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T50154 id = "T50154"
    order = 153
    prerequisites = ["T50153"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Crystals of a Cartan datum (crystals), part 2 of 2. Role: contract. Items: `crystals.character`, `crystals.dual`. The exported rows state the mathematics; the entries are in the category file [crystals](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/crystals.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.47: Regular and highest weight crystals (1 of 3); Crystals of a Cartan datum (2 of 3); Crystals for affine types without highest weight (1 of 3)
Deliverable: the obligation pages and the wire scenarios of 16 obligations of `highest-weight-crystals`, `crystals` and `affine-crystals`
Inspect: open `api/obligations/highest-weight-crystals.forget-to-crystals.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/highest-weight-crystals.forget-to-crystals/example.json` holds the request and the answer of the example: B(1)⊗B(1) is regular
Acceptance: just test-push

### Unit 155: T50155
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50155 id = "T50155"
    order = 154
    prerequisites = ["dzackgarza/lean-categories#281:T50223", "dzackgarza/lean-categories#281:T50224", "dzackgarza/lean-categories#281:T50225"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.47. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.47, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 156: T50156
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T50156 id = "T50156"
    order = 155
    prerequisites = ["T50155"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Regular and highest weight crystals (highest-weight-crystals), part 1 of 2. Role: contract. Items: `highest-weight-crystals.forget-to-crystals`, `highest-weight-crystals.highest-weight-crystal`, `highest-weight-crystals.weyl-action`, `highest-weight-crystals.demazure-crystal`, `highest-weight-crystals.is-regular-stembridge`, `highest-weight-crystals.letters`, `highest-weight-crystals.littelmann-paths`, `highest-weight-crystals.alcove-paths`. The exported rows state the mathematics; the entries are in the category file [highest-weight-crystals](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/highest-weight-crystals.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 157: T50157
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.25h
- [ ] T50157 id = "T50157"
    order = 156
    prerequisites = ["T50156"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Regular and highest weight crystals (highest-weight-crystals), part 2 of 2. Role: contract. Items: `highest-weight-crystals.monomial-crystals`, `highest-weight-crystals.infinity-crystal`, `highest-weight-crystals.star-involution`, `highest-weight-crystals.pbw-lusztig-data`, `highest-weight-crystals.young-walls`. The exported rows state the mathematics; the entries are in the category file [highest-weight-crystals](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/highest-weight-crystals.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 158: T50158
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T50158 id = "T50158"
    order = 157
    prerequisites = ["T50157"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Crystals of a Cartan datum (crystals). Role: contract. Items: `crystals.crystal-morphism-from-generators`. The exported rows state the mathematics; the entries are in the category file [crystals](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/crystals.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 159: T50159
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T50159 id = "T50159"
    order = 158
    prerequisites = ["T50158"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Crystals for affine types without highest weight (affine-crystals). Role: contract. Items: `affine-crystals.forget-to-crystals`, `affine-crystals.affinization`. The exported rows state the mathematics; the entries are in the category file [affine-crystals](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/affine-crystals.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.48: Fusion rings and modular data (2 of 2); Lie algebras with a chosen grading; Jordan algebras (2 of 2)
Deliverable: the obligation pages and the wire scenarios of 14 obligations of `fusion-rings`, `graded-lie-algebras` and `jordan-algebras`
Inspect: open `api/obligations/fusion-rings.affine-lie-type.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/fusion-rings.affine-lie-type/example.json` holds the request and the answer of the example: A_1 level 1 is Z[Z/2]
Acceptance: just test-push

### Unit 160: T50160
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50160 id = "T50160"
    order = 159
    prerequisites = ["dzackgarza/lean-categories#281:T50227", "dzackgarza/lean-categories#281:T50230", "dzackgarza/lean-categories#281:T50231"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.48. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.48, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 161: T50161
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
- [ ] T50161 id = "T50161"
    order = 160
    prerequisites = ["T50160"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Fusion rings and modular data (fusion-rings). Role: contract. Items: `fusion-rings.affine-lie-type`, `fusion-rings.modular-data`, `fusion-rings.quantum-double`, `fusion-rings.r-symbols-and-braids`. The exported rows state the mathematics; the entries are in the category file [fusion-rings](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/fusion-rings.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 162: T50162
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T50162 id = "T50162"
    order = 161
    prerequisites = ["T50161"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Lie algebras with a chosen grading (graded-lie-algebras), part 1 of 2. Role: contract. Items: `graded-lie-algebras.forget-grading`, `graded-lie-algebras.forget-to-graded-modules`, `graded-lie-algebras.homogeneous-component`, `graded-lie-algebras.from-derivation`, `graded-lie-algebras.semisimple-automorphism-gradings`, `graded-lie-algebras.nilpotent-orbits`, `graded-lie-algebras.stratified`, `graded-lie-algebras.associated-graded`. The exported rows state the mathematics; the entries are in the category file [graded-lie-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/graded-lie-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 163: T50163
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T50163 id = "T50163"
    order = 162
    prerequisites = ["T50162"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Lie algebras with a chosen grading (graded-lie-algebras), part 2 of 2. Role: contract. Items: `graded-lie-algebras.regrade`. The exported rows state the mathematics; the entries are in the category file [graded-lie-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/graded-lie-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 164: T50164
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T50164 id = "T50164"
    order = 163
    prerequisites = ["T50163"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Jordan algebras (jordan-algebras). Role: contract. Items: `jordan-algebras.tits-kantor-koecher`. The exported rows state the mathematics; the entries are in the category file [jordan-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/jordan-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.49: Lie conformal algebras and λ-bracket algebras; Nilpotent Lie algebras
Deliverable: the obligation pages and the wire scenarios of 16 obligations of `lie-conformal-algebras` and `nilpotent-lie-algebras`
Inspect: open `api/obligations/lie-conformal-algebras.forget-to-modules.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/lie-conformal-algebras.forget-to-modules/example.json` holds the request and the answer of the example: the Virasoro conformal algebra goes to R[T] ⊕ R with T acting by 0 on R
Acceptance: just test-push

### Unit 165: T50165
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50165 id = "T50165"
    order = 164
    prerequisites = ["dzackgarza/lean-categories#281:T50235", "dzackgarza/lean-categories#281:T50237"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.49. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.49, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 166: T50166
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T50166 id = "T50166"
    order = 165
    prerequisites = ["T50165"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Lie conformal algebras and λ-bracket algebras (lie-conformal-algebras), part 1 of 2. Role: contract. Items: `lie-conformal-algebras.forget-to-modules`, `lie-conformal-algebras.lambda-bracket`, `lie-conformal-algebras.translation`, `lie-conformal-algebras.from-structure-coefficients`, `lie-conformal-algebras.freely-generated`, `lie-conformal-algebras.ideal-quotient`, `lie-conformal-algebras.annihilation-and-loop-lie-algebra`, `lie-conformal-algebras.abelian`. The exported rows state the mathematics; the entries are in the category file [lie-conformal-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/lie-conformal-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 167: T50167
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
- [ ] T50167 id = "T50167"
    order = 166
    prerequisites = ["T50166"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Lie conformal algebras and λ-bracket algebras (lie-conformal-algebras), part 2 of 2. Role: contract. Items: `lie-conformal-algebras.virasoro`, `lie-conformal-algebras.current-affine`, `lie-conformal-algebras.weyl-beta-gamma`, `lie-conformal-algebras.graded`. The exported rows state the mathematics; the entries are in the category file [lie-conformal-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/lie-conformal-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 168: T50168
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
- [ ] T50168 id = "T50168"
    order = 167
    prerequisites = ["T50167"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Nilpotent Lie algebras (nilpotent-lie-algebras). Role: contract. Items: `nilpotent-lie-algebras.inclusion`, `nilpotent-lie-algebras.from-presentation`, `nilpotent-lie-algebras.lie-group`, `nilpotent-lie-algebras.classification-low-dimension`. The exported rows state the mathematics; the entries are in the category file [nilpotent-lie-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/nilpotent-lie-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.50: Pre-Lie (1 of 2); Algebras with a PBW basis (2 of 2); Quantized enveloping algebras (1 of 2)
Deliverable: the obligation pages and the wire scenarios of 16 obligations of `operadic-free-algebras`, `pbw-algebras` and `quantum-groups`
Inspect: open `api/obligations/operadic-free-algebras.functors-to-lie-and-associative.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/operadic-free-algebras.functors-to-lie-and-associative/example.json` holds the request and the answer of the example: [x,y] satisfies Jacobi
Acceptance: just test-push

### Unit 169: T50169
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50169 id = "T50169"
    order = 168
    prerequisites = ["dzackgarza/lean-categories#281:T50238", "dzackgarza/lean-categories#281:T50239", "dzackgarza/lean-categories#281:T50243"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.50. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.50, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 170: T50170
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T50170 id = "T50170"
    order = 169
    prerequisites = ["T50169"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Pre-Lie (operadic-free-algebras). Role: contract. Items: `operadic-free-algebras.functors-to-lie-and-associative`, `operadic-free-algebras.free-lie-and-variants`. The exported rows state the mathematics; the entries are in the category file [operadic-free-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/operadic-free-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 171: T50171
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
- [ ] T50171 id = "T50171"
    order = 170
    prerequisites = ["T50170"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Algebras with a PBW basis (pbw-algebras). Role: contract. Items: `pbw-algebras.yangian`, `pbw-algebras.rational-cherednik`, `pbw-algebras.enveloping-and-ore-specializations`. The exported rows state the mathematics; the entries are in the category file [pbw-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/pbw-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 172: T50172
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T50172 id = "T50172"
    order = 171
    prerequisites = ["T50171"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Quantized enveloping algebras (quantum-groups), part 1 of 2. Role: contract. Items: `quantum-groups.forget-to-hopf-algebras`, `quantum-groups.generators-and-triangular`, `quantum-groups.pbw-basis`, `quantum-groups.braid-group-action`, `quantum-groups.involutions`, `quantum-groups.canonical-basis`, `quantum-groups.q-numbers`, `quantum-groups.q-onsager`. The exported rows state the mathematics; the entries are in the category file [quantum-groups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/quantum-groups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 173: T50173
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
- [ ] T50173 id = "T50173"
    order = 172
    prerequisites = ["T50172"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Quantized enveloping algebras (quantum-groups), part 2 of 2. Role: contract. Items: `quantum-groups.fock-space`, `quantum-groups.homomorphisms`, `quantum-groups.specialization`. The exported rows state the mathematics; the entries are in the category file [quantum-groups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/quantum-groups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.51: Representations of quantum groups; Quantized enveloping algebras (2 of 2)
Deliverable: the obligation pages and the wire scenarios of 9 obligations of `quantum-group-representations` and `quantum-groups`
Inspect: open `api/obligations/quantum-group-representations.action.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/quantum-group-representations.action/example.json` holds the request and the answer of the example: K_iE_iv = q^{(α_i|α_i)}E_iK_iv
Acceptance: just test-push

### Unit 174: T50174
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50174 id = "T50174"
    order = 173
    prerequisites = ["dzackgarza/lean-categories#281:T50246", "dzackgarza/lean-categories#281:T50247"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.51. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.51, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 175: T50175
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T50175 id = "T50175"
    order = 174
    prerequisites = ["T50174"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Representations of quantum groups (quantum-group-representations). Role: contract. Items: `quantum-group-representations.action`, `quantum-group-representations.from-crystal-data`, `quantum-group-representations.highest-weight-module`, `quantum-group-representations.tensor-product`, `quantum-group-representations.crystal-basis`, `quantum-group-representations.canonical-basis-of-module`, `quantum-group-representations.bilinear-form`, `quantum-group-representations.complete-reducibility`. The exported rows state the mathematics; the entries are in the category file [quantum-group-representations](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/quantum-group-representations.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 176: T50176
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T50176 id = "T50176"
    order = 175
    prerequisites = ["T50175"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Quantized enveloping algebras (quantum-groups). Role: contract. Items: `quantum-groups.r-matrix`. The exported rows state the mathematics; the entries are in the category file [quantum-groups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/quantum-groups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.52: Representations of a quiver Q over a commutative ring R
Deliverable: the obligation pages and the wire scenarios of 17 obligations of `quiver-representations`
Inspect: open `api/obligations/quiver-representations.path-algebra.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/quiver-representations.path-algebra/example.json` holds the request and the answer of the example: A₂: upper or lower triangular 2×2 matrices
Acceptance: just test-push

### Unit 177: T50177
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50177 id = "T50177"
    order = 176
    prerequisites = ["dzackgarza/lean-categories#281:T50253"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.52. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.52, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 178: T50178
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T50178 id = "T50178"
    order = 177
    prerequisites = ["T50177"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Representations of a quiver Q over a commutative ring R (quiver-representations), part 1 of 3. Role: contract. Items: `quiver-representations.quiver`, `quiver-representations.path-algebra`, `quiver-representations.relations`, `quiver-representations.object`, `quiver-representations.evaluation`, `quiver-representations.module-comparison`, `quiver-representations.hom`, `quiver-representations.radical-socle-top`. The exported rows state the mathematics; the entries are in the category file [quiver-representations](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/quiver-representations.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 179: T50179
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T50179 id = "T50179"
    order = 178
    prerequisites = ["T50178"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Representations of a quiver Q over a commutative ring R (quiver-representations), part 2 of 3. Role: contract. Items: `quiver-representations.standard-resolution`, `quiver-representations.dimension-vector-forms`, `quiver-representations.change-of-quiver`, `quiver-representations.gabriel-kac`, `quiver-representations.ar-translate`, `quiver-representations.ar-quiver`, `quiver-representations.special-classes`, `quiver-representations.moduli`. The exported rows state the mathematics; the entries are in the category file [quiver-representations](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/quiver-representations.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 180: T50180
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T50180 id = "T50180"
    order = 179
    prerequisites = ["T50179"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Representations of a quiver Q over a commutative ring R (quiver-representations), part 3 of 3. Role: contract. Items: `quiver-representations.reflection-functors`. The exported rows state the mathematics; the entries are in the category file [quiver-representations](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/quiver-representations.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.53: Rigged configurations (1 of 2); Super Lie conformal algebras; Crystals for Lie superalgebras (1 of 2); and 1 more category
Deliverable: the obligation pages and the wire scenarios of 17 obligations of `rigged-configurations`, `schur-and-hall-algebras`, `super-lie-conformal-algebras` and `supercrystals`
Inspect: open `api/obligations/rigged-configurations.forget-to-crystals.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/rigged-configurations.forget-to-crystals/example.json` holds the request and the answer of the example: the empty configuration is the generator of B(∞)
Acceptance: just test-push

### Unit 181: T50181
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50181 id = "T50181"
    order = 180
    prerequisites = ["dzackgarza/lean-categories#281:T50255", "dzackgarza/lean-categories#281:T50256", "dzackgarza/lean-categories#281:T50259", "dzackgarza/lean-categories#281:T50261"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.53. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.53, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 182: T50182
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
- [ ] T50182 id = "T50182"
    order = 181
    prerequisites = ["T50181"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Rigged configurations (rigged-configurations). Role: contract. Items: `rigged-configurations.forget-to-crystals`, `rigged-configurations.configurations`, `rigged-configurations.kleber-tree`, `rigged-configurations.infinity-to-tableaux`. The exported rows state the mathematics; the entries are in the category file [rigged-configurations](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/rigged-configurations.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 183: T50183
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T50183 id = "T50183"
    order = 182
    prerequisites = ["T50182"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Schur algebras (schur-and-hall-algebras). Role: contract. Items: `schur-and-hall-algebras.q-system`. The exported rows state the mathematics; the entries are in the category file [schur-and-hall-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/schur-and-hall-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 184: T50184
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.75h
- [ ] T50184 id = "T50184"
    order = 183
    prerequisites = ["T50183"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Super Lie conformal algebras (super-lie-conformal-algebras). Role: contract. Items: `super-lie-conformal-algebras.forget-to-super-modules`, `super-lie-conformal-algebras.from-even`, `super-lie-conformal-algebras.even-part`, `super-lie-conformal-algebras.parity`, `super-lie-conformal-algebras.free-fermions`, `super-lie-conformal-algebras.neveu-schwarz`, `super-lie-conformal-algebras.n2`. The exported rows state the mathematics; the entries are in the category file [super-lie-conformal-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/super-lie-conformal-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 185: T50185
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.25h
- [ ] T50185 id = "T50185"
    order = 184
    prerequisites = ["T50184"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Crystals for Lie superalgebras (supercrystals). Role: contract. Items: `supercrystals.forget-to-even-crystals`, `supercrystals.tensor-product`, `supercrystals.bkk-tableaux`, `supercrystals.kac-module-crystal`, `supercrystals.character`. The exported rows state the mathematics; the entries are in the category file [supercrystals](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/supercrystals.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.54: Representations of symmetric groups with combinatorial models (1 of 2)
Deliverable: the obligation pages and the wire scenarios of 1 obligation of `symmetric-group-representations`
Inspect: open `api/obligations/symmetric-group-representations.restriction-maps.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/symmetric-group-representations.restriction-maps/example.json` holds the request and the answer of the example: retract∘embedding = id for the plain one
Acceptance: just test-push

### Unit 186: T50186
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50186 id = "T50186"
    order = 185
    prerequisites = ["dzackgarza/lean-categories#281:T50262"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.54. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.54, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 187: T50187
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T50187 id = "T50187"
    order = 186
    prerequisites = ["T50186"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Representations of symmetric groups with combinatorial models (symmetric-group-representations). Role: contract. Items: `symmetric-group-representations.restriction-maps`. The exported rows state the mathematics; the entries are in the category file [symmetric-group-representations](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/symmetric-group-representations.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.55: Hyperplane arrangements; Propositional logic; Satisfiability problems; and 1 more category
Deliverable: the obligation pages and the wire scenarios of 13 obligations of `hyperplane-arrangements`, `complex-reflection-groups`, `propositional-logic` and `sat-problems`
Inspect: open `api/obligations/hyperplane-arrangements.from-normals.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/hyperplane-arrangements.from-normals/example.json` holds the request and the answer of the example: Braid A_2: x=y, y=z, x=z
Acceptance: just test-push

### Unit 188: T50188
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50188 id = "T50188"
    order = 187
    prerequisites = ["dzackgarza/lean-categories#281:T50264", "dzackgarza/lean-categories#281:T50265", "dzackgarza/lean-categories#281:T50269"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.55. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.55, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 189: T50189
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.5h
- [ ] T50189 id = "T50189"
    order = 188
    prerequisites = ["T50188"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Hyperplane arrangements (hyperplane-arrangements). Role: contract. Items: `hyperplane-arrangements.from-normals`, `hyperplane-arrangements.to-lattice`, `hyperplane-arrangements.characteristic-polynomial`, `hyperplane-arrangements.regions`, `hyperplane-arrangements.restriction`, `hyperplane-arrangements.freeness`. The exported rows state the mathematics; the entries are in the category file [hyperplane-arrangements](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/hyperplane-arrangements.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 190: T50190
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T50190 id = "T50190"
    order = 189
    prerequisites = ["T50189"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Complex reflection groups (complex-reflection-groups). Role: contract. Items: `complex-reflection-groups.parabolic-subgroups`. The exported rows state the mathematics; the entries are in the category file [complex-reflection-groups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/complex-reflection-groups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 191: T50191
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
- [ ] T50191 id = "T50191"
    order = 190
    prerequisites = ["T50190"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Propositional logic (propositional-logic). Role: contract. Items: `propositional-logic.formula`, `propositional-logic.semantics`, `propositional-logic.normal-forms`, `propositional-logic.consequence`. The exported rows state the mathematics; the entries are in the category file [propositional-logic](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/propositional-logic.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 192: T50192
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T50192 id = "T50192"
    order = 191
    prerequisites = ["T50191"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Satisfiability problems (sat-problems). Role: contract. Items: `sat-problems.satisfiability`, `sat-problems.polynomial-encoding`. The exported rows state the mathematics; the entries are in the category file [sat-problems](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/sat-problems.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.56: Boolean and vectorial Boolean functions; Encryption maps and commuting actions (1 of 3); Ribbon graphs
Deliverable: the obligation pages and the wire scenarios of 15 obligations of `boolean-functions`, `cryptographic-actions` and `ribbon-graphs`
Inspect: open `api/obligations/boolean-functions.function.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/boolean-functions.function/example.json` holds the request and the answer of the example: there are 2^{2^n} Boolean functions in n variables
Acceptance: just test-push

### Unit 193: T50193
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50193 id = "T50193"
    order = 192
    prerequisites = ["dzackgarza/lean-categories#281:T50271", "dzackgarza/lean-categories#281:T50273", "dzackgarza/lean-categories#281:T50275"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.56. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.56, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 194: T50194
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.5h
- [ ] T50194 id = "T50194"
    order = 193
    prerequisites = ["T50193"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Boolean and vectorial Boolean functions (boolean-functions). Role: contract. Items: `boolean-functions.function`, `boolean-functions.algebraic-degree`, `boolean-functions.walsh-spectrum`, `boolean-functions.differential-properties`, `boolean-functions.power-and-named-functions`, `boolean-functions.implicit-equations`. The exported rows state the mathematics; the entries are in the category file [boolean-functions](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/boolean-functions.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 195: T50195
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
- [ ] T50195 id = "T50195"
    order = 194
    prerequisites = ["T50194"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Encryption maps and commuting actions (cryptographic-actions). Role: contract. Items: `cryptographic-actions.keyed-permutation`, `cryptographic-actions.iterated-round-maps`, `cryptographic-actions.residuosity`. The exported rows state the mathematics; the entries are in the category file [cryptographic-actions](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/cryptographic-actions.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 196: T50196
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.5h
- [ ] T50196 id = "T50196"
    order = 195
    prerequisites = ["T50195"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Ribbon graphs (ribbon-graphs). Role: contract. Items: `ribbon-graphs.ribbon-graph`, `ribbon-graphs.to-graphs`, `ribbon-graphs.surface`, `ribbon-graphs.contract-extrude`, `ribbon-graphs.duality`, `ribbon-graphs.standard`. The exported rows state the mathematics; the entries are in the category file [ribbon-graphs](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/ribbon-graphs.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.57: Graphs (1 of 5)
Deliverable: the obligation pages and the wire scenarios of 19 obligations of `graphs`
Inspect: open `api/obligations/graphs.graph.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/graphs.graph/example.json` holds the request and the answer of the example: K_n has n(n−1)/2 edges
Acceptance: just test-push

### Unit 197: T50197
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50197 id = "T50197"
    order = 196
    prerequisites = ["dzackgarza/lean-categories#281:T50280"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.57. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.57, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 198: T50198
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T50198 id = "T50198"
    order = 197
    prerequisites = ["T50197"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Graphs (graphs), part 1 of 3. Role: contract. Items: `graphs.graph`, `graphs.simplicial-complex`, `graphs.homomorphisms`, `graphs.isomorphism`, `graphs.subgraphs`, `graphs.minors`, `graphs.operations`, `graphs.connected-components`. The exported rows state the mathematics; the entries are in the category file [graphs](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/graphs.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 199: T50199
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T50199 id = "T50199"
    order = 198
    prerequisites = ["T50198"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Graphs (graphs), part 2 of 3. Role: contract. Items: `graphs.connectivity`, `graphs.trees`, `graphs.cycle-space`, `graphs.distances`, `graphs.paths`, `graphs.eulerian`, `graphs.searches`, `graphs.colorings`. The exported rows state the mathematics; the entries are in the category file [graphs](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/graphs.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 200: T50200
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
- [ ] T50200 id = "T50200"
    order = 199
    prerequisites = ["T50199"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Graphs (graphs), part 3 of 3. Role: contract. Items: `graphs.cliques-and-independent-sets`, `graphs.matchings`, `graphs.dominating-sets`. The exported rows state the mathematics; the entries are in the category file [graphs](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/graphs.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.58: Graphs (2 of 5)
Deliverable: the obligation pages and the wire scenarios of 14 obligations of `graphs`
Inspect: open `api/obligations/graphs.bipartite.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/graphs.bipartite/example.json` holds the request and the answer of the example: a graph is bipartite iff it has no odd cycle
Acceptance: just test-push

### Unit 201: T50201
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50201 id = "T50201"
    order = 200
    prerequisites = ["dzackgarza/lean-categories#281:T50284"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.58. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.58, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 202: T50202
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T50202 id = "T50202"
    order = 201
    prerequisites = ["T50201"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Graphs (graphs), part 1 of 2. Role: contract. Items: `graphs.bipartite`, `graphs.planarity`, `graphs.projective-planarity`, `graphs.genus`, `graphs.spectral`, `graphs.polynomials`, `graphs.chordal-and-perfect`, `graphs.decompositions`. The exported rows state the mathematics; the entries are in the category file [graphs](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/graphs.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 203: T50203
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.5h
- [ ] T50203 id = "T50203"
    order = 202
    prerequisites = ["T50202"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Graphs (graphs), part 2 of 2. Role: contract. Items: `graphs.regularity`, `graphs.centrality`, `graphs.families`, `graphs.enumeration`, `graphs.weights-to-polytopes`, `graphs.layouts`. The exported rows state the mathematics; the entries are in the category file [graphs](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/graphs.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.59: Directed graphs; Graphs (3 of 5)
Deliverable: the obligation pages and the wire scenarios of 14 obligations of `digraphs` and `graphs`
Inspect: open `api/obligations/digraphs.digraph.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/digraphs.digraph/example.json` holds the request and the answer of the example: Σ in-degrees = Σ out-degrees = |A| for finite D
Acceptance: just test-push

### Unit 204: T50204
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50204 id = "T50204"
    order = 203
    prerequisites = ["dzackgarza/lean-categories#281:T50288", "dzackgarza/lean-categories#281:T50289"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.59. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.59, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 205: T50205
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T50205 id = "T50205"
    order = 204
    prerequisites = ["T50204"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Directed graphs (digraphs), part 1 of 2. Role: contract. Items: `digraphs.digraph`, `digraphs.symmetrization`, `digraphs.strong-components`, `digraphs.acyclic`, `digraphs.transitive-closure`, `digraphs.branchings`, `digraphs.feedback`, `digraphs.tournaments`. The exported rows state the mathematics; the entries are in the category file [digraphs](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/digraphs.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 206: T50206
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
- [ ] T50206 id = "T50206"
    order = 205
    prerequisites = ["T50205"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Directed graphs (digraphs), part 2 of 2. Role: contract. Items: `digraphs.families`, `digraphs.path-category`, `digraphs.eulerian-counts`, `digraphs.auslander-reiten`. The exported rows state the mathematics; the entries are in the category file [digraphs](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/digraphs.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 207: T50207
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T50207 id = "T50207"
    order = 206
    prerequisites = ["T50206"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Graphs (graphs). Role: contract. Items: `graphs.orientations`, `graphs.schnyder-woods`. The exported rows state the mathematics; the entries are in the category file [graphs](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/graphs.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.60: Matroids (1 of 2)
Deliverable: the obligation pages and the wire scenarios of 19 obligations of `matroids`
Inspect: open `api/obligations/matroids.matroid.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/matroids.matroid/example.json` holds the request and the answer of the example: all bases of a matroid have the same cardinality when one is finite
Acceptance: just test-push

### Unit 208: T50208
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50208 id = "T50208"
    order = 207
    prerequisites = ["dzackgarza/lean-categories#281:T50294"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.60. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.60, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 209: T50209
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T50209 id = "T50209"
    order = 208
    prerequisites = ["T50208"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Matroids (matroids), part 1 of 3. Role: contract. Items: `matroids.matroid`, `matroids.independence`, `matroids.rank`, `matroids.circuits`, `matroids.closure-and-flats`, `matroids.duality`, `matroids.minors`, `matroids.sums-and-unions`. The exported rows state the mathematics; the entries are in the category file [matroids](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/matroids.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 210: T50210
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T50210 id = "T50210"
    order = 209
    prerequisites = ["T50209"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Matroids (matroids), part 2 of 3. Role: contract. Items: `matroids.connectivity`, `matroids.loops-and-simplicity`, `matroids.isomorphism`, `matroids.represented`, `matroids.representability`, `matroids.graphic`, `matroids.transversal-and-gammoids`, `matroids.extensions`. The exported rows state the mathematics; the entries are in the category file [matroids](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/matroids.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 211: T50211
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
- [ ] T50211 id = "T50211"
    order = 210
    prerequisites = ["T50210"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Matroids (matroids), part 3 of 3. Role: contract. Items: `matroids.weighted-basis`, `matroids.characteristic-polynomial`, `matroids.tutte-polynomial`. The exported rows state the mathematics; the entries are in the category file [matroids](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/matroids.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.61: Matroids (2 of 2); Orlik-Solomon and Orlik-Terao algebras; Cartan matrices (3 of 3); and 2 more categories
Deliverable: the obligation pages and the wire scenarios of 12 obligations of `matroids`, `arrangement-algebras`, `cartan-types` and `coxeter-systems`
Inspect: open `api/obligations/matroids.chow-ring.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/matroids.chow-ring/example.json` holds the request and the answer of the example: for U_{3,3} the ranks are 1, 4, 1
Acceptance: just test-push

### Unit 212: T50212
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50212 id = "T50212"
    order = 211
    prerequisites = ["dzackgarza/lean-categories#281:T50298", "dzackgarza/lean-categories#281:T50299", "dzackgarza/lean-categories#281:T50301", "dzackgarza/lean-categories#281:T50302"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.61. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.61, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 213: T50213
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
- [ ] T50213 id = "T50213"
    order = 212
    prerequisites = ["T50212"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Matroids (matroids). Role: contract. Items: `matroids.chow-ring`, `matroids.complexes-and-polytopes`, `matroids.families`, `matroids.zonotopal-algebras`. The exported rows state the mathematics; the entries are in the category file [matroids](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/matroids.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 214: T50214
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.5h
- [ ] T50214 id = "T50214"
    order = 213
    prerequisites = ["T50213"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Orlik-Solomon and Orlik-Terao algebras (arrangement-algebras). Role: contract. Items: `arrangement-algebras.orlik-solomon`, `arrangement-algebras.orlik-terao`, `arrangement-algebras.aomoto-complex`, `arrangement-algebras.boundary-and-reduced`, `arrangement-algebras.invariant-subalgebra`, `arrangement-algebras.derivations-and-freeness`. The exported rows state the mathematics; the entries are in the category file [arrangement-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/arrangement-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 215: T50215
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T50215 id = "T50215"
    order = 214
    prerequisites = ["T50214"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Cartan matrices (cartan-types). Role: contract. Items: `cartan-types.subdiagram-and-components`. The exported rows state the mathematics; the entries are in the category file [cartan-types](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/cartan-types.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 216: T50216
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T50216 id = "T50216"
    order = 215
    prerequisites = ["T50215"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Coxeter systems (coxeter-systems). Role: contract. Items: `coxeter-systems.irreducible-components`. The exported rows state the mathematics; the entries are in the category file [coxeter-systems](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/coxeter-systems.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.62: Incidence structures and block designs (1 of 2); Latin squares and quasigroup arrays (1 of 2)
Deliverable: the obligation pages and the wire scenarios of 17 obligations of `incidence-structures` and `latin-squares`
Inspect: open `api/obligations/incidence-structures.incidence-structure.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/incidence-structures.incidence-structure/example.json` holds the request and the answer of the example: the incidence matrix M satisfies row sums = point degrees
Acceptance: just test-push

### Unit 217: T50217
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50217 id = "T50217"
    order = 216
    prerequisites = ["dzackgarza/lean-categories#281:T50306", "dzackgarza/lean-categories#281:T50308"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.62. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.62, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 218: T50218
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T50218 id = "T50218"
    order = 217
    prerequisites = ["T50217"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Incidence structures and block designs (incidence-structures), part 1 of 2. Role: contract. Items: `incidence-structures.incidence-structure`, `incidence-structures.duality`, `incidence-structures.isomorphism`, `incidence-structures.packing-and-coloring`, `incidence-structures.t-designs`, `incidence-structures.balanced-designs`, `incidence-structures.projective-planes`, `incidence-structures.group-divisible`. The exported rows state the mathematics; the entries are in the category file [incidence-structures](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/incidence-structures.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 219: T50219
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.25h
- [ ] T50219 id = "T50219"
    order = 218
    prerequisites = ["T50218"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Incidence structures and block designs (incidence-structures), part 2 of 2. Role: contract. Items: `incidence-structures.orthogonal-arrays`, `incidence-structures.covering`, `incidence-structures.difference-families`, `incidence-structures.generalized-quadrangles`, `incidence-structures.two-graphs`. The exported rows state the mathematics; the entries are in the category file [incidence-structures](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/incidence-structures.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 220: T50220
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
- [ ] T50220 id = "T50220"
    order = 219
    prerequisites = ["T50219"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Latin squares and quasigroup arrays (latin-squares). Role: contract. Items: `latin-squares.latin-square`, `latin-squares.conjugates`, `latin-squares.orthogonality`, `latin-squares.bitrades`. The exported rows state the mathematics; the entries are in the category file [latin-squares](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/latin-squares.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.63: Exact cover problems and tilings; Games in normal and coalition form (1 of 2); Hadamard; and 3 more categories
Deliverable: the obligation pages and the wire scenarios of 18 obligations of `exact-covers`, `incidence-structures`, `latin-squares`, `finite-selections`, `games` and `hadamard-matrices`
Inspect: open `api/obligations/exact-covers.exact-cover.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/exact-covers.exact-cover/example.json` holds the request and the answer of the example: {{1,2},{3},{2,3}} on {1,2,3} has the unique solution {{1,2},{3}}
Acceptance: just test-push

### Unit 221: T50221
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50221 id = "T50221"
    order = 220
    prerequisites = ["dzackgarza/lean-categories#281:T50310", "dzackgarza/lean-categories#281:T50312", "dzackgarza/lean-categories#281:T50313", "dzackgarza/lean-categories#281:T50315", "dzackgarza/lean-categories#281:T50317"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.63. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.63, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 222: T50222
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
- [ ] T50222 id = "T50222"
    order = 221
    prerequisites = ["T50221"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Exact cover problems and tilings (exact-covers). Role: contract. Items: `exact-covers.exact-cover`, `exact-covers.polyomino`, `exact-covers.tilings`, `exact-covers.puzzles`. The exported rows state the mathematics; the entries are in the category file [exact-covers](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/exact-covers.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 223: T50223
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T50223 id = "T50223"
    order = 222
    prerequisites = ["T50222"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Incidence structures and block designs (incidence-structures). Role: contract. Items: `incidence-structures.resolvable`. The exported rows state the mathematics; the entries are in the category file [incidence-structures](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/incidence-structures.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 224: T50224
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T50224 id = "T50224"
    order = 223
    prerequisites = ["T50223"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Latin squares and quasigroup arrays (latin-squares). Role: contract. Items: `latin-squares.completion`. The exported rows state the mathematics; the entries are in the category file [latin-squares](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/latin-squares.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 225: T50225
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T50225 id = "T50225"
    order = 224
    prerequisites = ["T50224"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Finite selections (finite-selections). Role: contract. Items: `finite-selections.de-bruijn-sequences`. The exported rows state the mathematics; the entries are in the category file [finite-selections](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/finite-selections.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 226: T50226
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.25h
- [ ] T50226 id = "T50226"
    order = 225
    prerequisites = ["T50225"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Games in normal and coalition form (games). Role: contract. Items: `games.normal-form-game`, `games.nash-equilibria`, `games.cooperative`, `games.stable-matchings`, `games.combinatorial-games`. The exported rows state the mathematics; the entries are in the category file [games](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/games.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 227: T50227
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.5h
- [ ] T50227 id = "T50227"
    order = 226
    prerequisites = ["T50226"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Hadamard (hadamard-matrices). Role: contract. Items: `hadamard-matrices.hadamard`, `hadamard-matrices.constructions`, `hadamard-matrices.skew-and-regular`, `hadamard-matrices.conference-matrices`, `hadamard-matrices.designs`, `hadamard-matrices.weighing-matrices`. The exported rows state the mathematics; the entries are in the category file [hadamard-matrices](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/hadamard-matrices.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.64: Regular and highest weight crystals (2 of 3); Crystals for affine types without highest weight (2 of 3)
Deliverable: the obligation pages and the wire scenarios of 10 obligations of `highest-weight-crystals` and `affine-crystals`
Inspect: open `api/obligations/highest-weight-crystals.highest-weight-elements.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/highest-weight-crystals.highest-weight-elements/example.json` holds the request and the answer of the example: u_λ⊗b is highest weight iff ε_i(b) ≤ <α_i^∨,λ> for all i
Acceptance: just test-push

### Unit 228: T50228
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50228 id = "T50228"
    order = 227
    prerequisites = ["dzackgarza/lean-categories#281:T50321"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.64. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.64, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 229: T50229
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T50229 id = "T50229"
    order = 228
    prerequisites = ["T50228"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Regular and highest weight crystals (highest-weight-crystals). Role: contract. Items: `highest-weight-crystals.highest-weight-elements`, `highest-weight-crystals.lusztig-involution`. The exported rows state the mathematics; the entries are in the category file [highest-weight-crystals](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/highest-weight-crystals.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 230: T50230
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T50230 id = "T50230"
    order = 229
    prerequisites = ["T50229"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Crystals for affine types without highest weight (affine-crystals). Role: contract. Items: `affine-crystals.classical-restriction`, `affine-crystals.from-promotion`, `affine-crystals.kirillov-reshetikhin`, `affine-crystals.level-and-perfectness`, `affine-crystals.combinatorial-r-matrix`, `affine-crystals.energy-function`, `affine-crystals.projected-level-zero-paths`, `affine-crystals.kyoto-path-model`. The exported rows state the mathematics; the entries are in the category file [affine-crystals](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/affine-crystals.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.65: Linear codes with Hamming metric (1 of 2)
Deliverable: the obligation pages and the wire scenarios of 15 obligations of `linear-codes`
Inspect: open `api/obligations/linear-codes.linear-code.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/linear-codes.linear-code/example.json` holds the request and the answer of the example: a k-dimensional code over F_q has q^k words
Acceptance: just test-push

### Unit 231: T50231
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50231 id = "T50231"
    order = 230
    prerequisites = ["dzackgarza/lean-categories#281:T50326"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.65. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.65, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 232: T50232
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T50232 id = "T50232"
    order = 231
    prerequisites = ["T50231"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Linear codes with Hamming metric (linear-codes), part 1 of 2. Role: contract. Items: `linear-codes.linear-code`, `linear-codes.encoder`, `linear-codes.hamming-metric`, `linear-codes.duality`, `linear-codes.weight-enumerator`, `linear-codes.equivalence`, `linear-codes.operations`, `linear-codes.bounds`. The exported rows state the mathematics; the entries are in the category file [linear-codes](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/linear-codes.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 233: T50233
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.75h
- [ ] T50233 id = "T50233"
    order = 232
    prerequisites = ["T50232"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Linear codes with Hamming metric (linear-codes), part 2 of 2. Role: contract. Items: `linear-codes.classical-families`, `linear-codes.reed-solomon`, `linear-codes.cyclic-codes`, `linear-codes.algebraic-geometry-codes`, `linear-codes.decoding`, `linear-codes.source-coding`, `linear-codes.binary-codes-as-lattices`. The exported rows state the mathematics; the entries are in the category file [linear-codes](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/linear-codes.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.66: Weighted graphs and flow networks; Rigged configurations (2 of 2); Abelian sandpiles and chip firing; and 1 more category
Deliverable: the obligation pages and the wire scenarios of 16 obligations of `networks`, `rank-metric-codes`, `rigged-configurations` and `sandpiles`
Inspect: open `api/obligations/networks.weighted-graph.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/networks.weighted-graph/example.json` holds the request and the answer of the example: weights identically one recover the graph metric
Acceptance: just test-push

### Unit 234: T50234
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50234 id = "T50234"
    order = 233
    prerequisites = ["dzackgarza/lean-categories#281:T50328", "dzackgarza/lean-categories#281:T50329", "dzackgarza/lean-categories#281:T50330", "dzackgarza/lean-categories#281:T50332"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.66. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.66, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 235: T50235
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.5h
- [ ] T50235 id = "T50235"
    order = 234
    prerequisites = ["T50234"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Weighted graphs and flow networks (networks). Role: contract. Items: `networks.weighted-graph`, `networks.shortest-paths`, `networks.minimum-spanning-tree`, `networks.maximum-flow`, `networks.group-flows`, `networks.steiner-tree`. The exported rows state the mathematics; the entries are in the category file [networks](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/networks.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 236: T50236
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T50236 id = "T50236"
    order = 235
    prerequisites = ["T50235"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Rank metric codes (rank-metric-codes). Role: contract. Items: `rank-metric-codes.rank-metric`, `rank-metric-codes.gabidulin`. The exported rows state the mathematics; the entries are in the category file [rank-metric-codes](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/rank-metric-codes.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 237: T50237
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
- [ ] T50237 id = "T50237"
    order = 236
    prerequisites = ["T50236"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Rigged configurations (rigged-configurations). Role: contract. Items: `rigged-configurations.charge-cocharge`, `rigged-configurations.bijection`, `rigged-configurations.splitting-operations`. The exported rows state the mathematics; the entries are in the category file [rigged-configurations](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/rigged-configurations.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 238: T50238
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.25h
- [ ] T50238 id = "T50238"
    order = 237
    prerequisites = ["T50237"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Abelian sandpiles and chip firing (sandpiles). Role: contract. Items: `sandpiles.laplacian`, `sandpiles.stabilization`, `sandpiles.recurrents-and-superstables`, `sandpiles.divisors-and-riemann-roch`, `sandpiles.toppling-ideal`. The exported rows state the mathematics; the entries are in the category file [sandpiles](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/sandpiles.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.67: Combinatorial numbers; Linear recurring sequences
Deliverable: the obligation pages and the wire scenarios of 12 obligations of `combinatorial-numbers` and `linear-recurring-sequences`
Inspect: open `api/obligations/combinatorial-numbers.q-analogues.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/combinatorial-numbers.q-analogues/example.json` holds the request and the answer of the example: binom[4,2]_q = 1+q+2q²+q³+q⁴
Acceptance: just test-push

### Unit 239: T50239
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50239 id = "T50239"
    order = 238
    prerequisites = ["dzackgarza/lean-categories#281:T50337", "dzackgarza/lean-categories#281:T50338"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.67. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.67, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 240: T50240
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T50240 id = "T50240"
    order = 239
    prerequisites = ["T50239"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Combinatorial numbers (combinatorial-numbers), part 1 of 2. Role: contract. Items: `combinatorial-numbers.factorial`, `combinatorial-numbers.binomial`, `combinatorial-numbers.counting-numbers`, `combinatorial-numbers.q-analogues`, `combinatorial-numbers.finite-difference`, `combinatorial-numbers.sloane-sequences`, `combinatorial-numbers.generating-functions`, `combinatorial-numbers.special-sets`. The exported rows state the mathematics; the entries are in the category file [combinatorial-numbers](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/combinatorial-numbers.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 241: T50241
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T50241 id = "T50241"
    order = 240
    prerequisites = ["T50240"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Combinatorial numbers (combinatorial-numbers), part 2 of 2. Role: contract. Items: `combinatorial-numbers.c-finite-sequences`. The exported rows state the mathematics; the entries are in the category file [combinatorial-numbers](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/combinatorial-numbers.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 242: T50242
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
- [ ] T50242 id = "T50242"
    order = 241
    prerequisites = ["T50241"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Linear recurring sequences (linear-recurring-sequences). Role: contract. Items: `linear-recurring-sequences.sequence`, `linear-recurring-sequences.minimal-polynomial`, `linear-recurring-sequences.period`. The exported rows state the mathematics; the entries are in the category file [linear-recurring-sequences](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/linear-recurring-sequences.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.68: Integer partitions (2 of 2); Affine and extended affine Weyl groups (2 of 2)
Deliverable: the obligation pages and the wire scenarios of 19 obligations of `integer-partitions` and `affine-weyl-groups`
Inspect: open `api/obligations/integer-partitions.to-composition.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/integer-partitions.to-composition/example.json` holds the request and the answer of the example: z_λ = Πi^{m_i}m_i!, class size n!/z_λ
Acceptance: just test-push

### Unit 243: T50243
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50243 id = "T50243"
    order = 242
    prerequisites = ["dzackgarza/lean-categories#281:T50343", "dzackgarza/lean-categories#281:T50344"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.68. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.68, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 244: T50244
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T50244 id = "T50244"
    order = 243
    prerequisites = ["T50243"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Integer partitions (integer-partitions), part 1 of 3. Role: contract. Items: `integer-partitions.to-composition`, `integer-partitions.conjugate`, `integer-partitions.young-lattice`, `integer-partitions.dominance-order`, `integer-partitions.cells-arms-legs-hooks`, `integer-partitions.border-strips`, `integer-partitions.cores`, `integer-partitions.regular-and-restricted`. The exported rows state the mathematics; the entries are in the category file [integer-partitions](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/integer-partitions.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 245: T50245
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T50245 id = "T50245"
    order = 244
    prerequisites = ["T50244"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Integer partitions (integer-partitions), part 2 of 3. Role: contract. Items: `integer-partitions.kleshchev`, `integer-partitions.counting`, `integer-partitions.enumeration`, `integer-partitions.skew-partition`, `integer-partitions.partition-tuples`, `integer-partitions.superpartitions`, `integer-partitions.vector-partitions`, `integer-partitions.similarity-class-types`. The exported rows state the mathematics; the entries are in the category file [integer-partitions](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/integer-partitions.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 246: T50246
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T50246 id = "T50246"
    order = 245
    prerequisites = ["T50245"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Integer partitions (integer-partitions), part 3 of 3. Role: contract. Items: `integer-partitions.k-schur-operations`, `integer-partitions.promotions-and-slides`. The exported rows state the mathematics; the entries are in the category file [integer-partitions](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/integer-partitions.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 247: T50247
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T50247 id = "T50247"
    order = 246
    prerequisites = ["T50246"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Affine and extended affine Weyl groups (affine-weyl-groups). Role: contract. Items: `affine-weyl-groups.grassmannian-elements`. The exported rows state the mathematics; the entries are in the category file [affine-weyl-groups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/affine-weyl-groups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.69: Coefficient asymptotics of rational functions in several variables (1 of 2); Subword complexes and brick polytopes; Cluster algebras (3 of 3)
Deliverable: the obligation pages and the wire scenarios of 11 obligations of `multivariate-generating-functions`, `subword-complexes` and `cluster-algebras`
Inspect: open `api/obligations/multivariate-generating-functions.factored-fraction.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/multivariate-generating-functions.factored-fraction/example.json` holds the request and the answer of the example: 1/(1−x−y) has coefficient binom(i+j,i) at x^iy^j
Acceptance: just test-push

### Unit 248: T50248
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50248 id = "T50248"
    order = 247
    prerequisites = ["dzackgarza/lean-categories#281:T50346", "dzackgarza/lean-categories#281:T50348", "dzackgarza/lean-categories#281:T50349"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.69. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.69, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 249: T50249
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
- [ ] T50249 id = "T50249"
    order = 248
    prerequisites = ["T50248"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Coefficient asymptotics of rational functions in several variables (multivariate-generating-functions). Role: contract. Items: `multivariate-generating-functions.factored-fraction`, `multivariate-generating-functions.leinartas-decomposition`, `multivariate-generating-functions.cohomology-decomposition`, `multivariate-generating-functions.critical-points`. The exported rows state the mathematics; the entries are in the category file [multivariate-generating-functions](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/multivariate-generating-functions.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 250: T50250
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.5h
- [ ] T50250 id = "T50250"
    order = 249
    prerequisites = ["T50249"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Subword complexes and brick polytopes (subword-complexes). Role: contract. Items: `subword-complexes.subword-complex`, `subword-complexes.topology`, `subword-complexes.flips`, `subword-complexes.brick-polytope`, `subword-complexes.cluster-complex`, `subword-complexes.kappa`. The exported rows state the mathematics; the entries are in the category file [subword-complexes](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/subword-complexes.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 251: T50251
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T50251 id = "T50251"
    order = 250
    prerequisites = ["T50250"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Cluster algebras (cluster-algebras). Role: contract. Items: `cluster-algebras.cluster-complex`. The exported rows state the mathematics; the entries are in the category file [cluster-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/cluster-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.70: Words and word morphisms
Deliverable: the obligation pages and the wire scenarios of 12 obligations of `words`
Inspect: open `api/obligations/words.factors-and-complexity.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/words.factors-and-complexity/example.json` holds the request and the answer of the example: Fibonacci word has p(n) = n+1
Acceptance: just test-push

### Unit 252: T50252
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50252 id = "T50252"
    order = 251
    prerequisites = ["dzackgarza/lean-categories#281:T50353"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.70. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.70, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 253: T50253
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T50253 id = "T50253"
    order = 252
    prerequisites = ["T50252"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Words and word morphisms (words), part 1 of 2. Role: contract. Items: `words.word`, `words.factors-and-complexity`, `words.periodicity-and-powers`, `words.palindromes`, `words.lyndon-words`, `words.morphisms`, `words.fixed-points`, `words.named-words`. The exported rows state the mathematics; the entries are in the category file [words](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/words.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 254: T50254
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
- [ ] T50254 id = "T50254"
    order = 253
    prerequisites = ["T50253"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Words and word morphisms (words), part 2 of 2. Role: contract. Items: `words.shuffles-and-subwords`, `words.orders-on-words`, `words.paths`, `words.smooth-and-delta`. The exported rows state the mathematics; the entries are in the category file [words](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/words.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.71: Finite automata (1 of 2); Compositions
Deliverable: the obligation pages and the wire scenarios of 16 obligations of `automata` and `compositions`
Inspect: open `api/obligations/automata.finite-state-machine.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/automata.finite-state-machine/example.json` holds the request and the answer of the example: trimming keeps the language
Acceptance: just test-push

### Unit 255: T50255
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50255 id = "T50255"
    order = 254
    prerequisites = ["dzackgarza/lean-categories#281:T50356", "dzackgarza/lean-categories#281:T50359"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.71. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.71, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 256: T50256
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T50256 id = "T50256"
    order = 255
    prerequisites = ["T50255"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Finite automata (automata). Role: contract. Items: `automata.finite-state-machine`, `automata.behaviour`, `automata.closure-operations`, `automata.determinize-minimize`, `automata.recognizable-series`, `automata.regular-sequences`, `automata.transducer-constructions`, `automata.regular-expressions`. The exported rows state the mathematics; the entries are in the category file [automata](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/automata.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 257: T50257
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T50257 id = "T50257"
    order = 256
    prerequisites = ["T50256"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Compositions (compositions). Role: contract. Items: `compositions.composition`, `compositions.forget-to-words`, `compositions.refinement-order`, `compositions.involutions`, `compositions.signed-and-weak`, `compositions.constrained-lists`, `compositions.margin-matrices`, `compositions.vectors-mod-group`. The exported rows state the mathematics; the entries are in the category file [compositions](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/compositions.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.72: Permutations and their combinatorics (2 of 2); Binary trees; Lattice paths; and 1 more category
Deliverable: the obligation pages and the wire scenarios of 18 obligations of `permutations`, `binary-trees`, `catalan-structures` and `finite-selections`
Inspect: open `api/obligations/permutations.bruhat-and-weak.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/permutations.bruhat-and-weak/example.json` holds the request and the answer of the example: weak order is a lattice
Acceptance: just test-push

### Unit 258: T50258
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50258 id = "T50258"
    order = 257
    prerequisites = ["dzackgarza/lean-categories#281:T50364", "dzackgarza/lean-categories#281:T50365", "dzackgarza/lean-categories#281:T50366", "dzackgarza/lean-categories#281:T50367"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.72. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.72, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 259: T50259
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.25h
- [ ] T50259 id = "T50259"
    order = 258
    prerequisites = ["T50258"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Permutations and their combinatorics (permutations). Role: contract. Items: `permutations.inversions-descents`, `permutations.bruhat-and-weak`, `permutations.reduced-words`, `permutations.yang-baxter-graph`, `permutations.trees-and-words`. The exported rows state the mathematics; the entries are in the category file [permutations](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/permutations.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 260: T50260
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
- [ ] T50260 id = "T50260"
    order = 259
    prerequisites = ["T50259"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Binary trees (binary-trees). Role: contract. Items: `binary-trees.binary-tree`, `binary-trees.tamari-lattice`, `binary-trees.search-and-insertion`, `binary-trees.operations`. The exported rows state the mathematics; the entries are in the category file [binary-trees](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/binary-trees.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 261: T50261
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.75h
- [ ] T50261 id = "T50261"
    order = 260
    prerequisites = ["T50260"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Lattice paths (catalan-structures). Role: contract. Items: `catalan-structures.dyck-path`, `catalan-structures.statistics`, `catalan-structures.bijections`, `catalan-structures.nu-dyck`, `catalan-structures.parallelogram-polyominoes`, `catalan-structures.parking-function`, `catalan-structures.tamari-intervals`. The exported rows state the mathematics; the entries are in the category file [catalan-structures](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/catalan-structures.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 262: T50262
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T50262 id = "T50262"
    order = 261
    prerequisites = ["T50261"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Finite selections (finite-selections). Role: contract. Items: `finite-selections.subwords`, `finite-selections.necklaces`. The exported rows state the mathematics; the entries are in the category file [finite-selections](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/finite-selections.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.73: Set partitions
Deliverable: the obligation pages and the wire scenarios of 9 obligations of `set-partitions`
Inspect: open `api/obligations/set-partitions.as-equivalence.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/set-partitions.as-equivalence/example.json` holds the request and the answer of the example: discrete relation ↔ singletons
Acceptance: just test-push

### Unit 263: T50263
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50263 id = "T50263"
    order = 262
    prerequisites = ["dzackgarza/lean-categories#281:T50370"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.73. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.73, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 264: T50264
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T50264 id = "T50264"
    order = 263
    prerequisites = ["T50263"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Set partitions (set-partitions), part 1 of 2. Role: contract. Items: `set-partitions.set-partition`, `set-partitions.as-equivalence`, `set-partitions.refinement-order`, `set-partitions.crossings-nestings`, `set-partitions.restricted-growth-words`, `set-partitions.counting`, `set-partitions.ordered-set-partition`, `set-partitions.multiset-partitions`. The exported rows state the mathematics; the entries are in the category file [set-partitions](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/set-partitions.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 265: T50265
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T50265 id = "T50265"
    order = 264
    prerequisites = ["T50264"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Set partitions (set-partitions), part 2 of 2. Role: contract. Items: `set-partitions.perfect-matchings`. The exported rows state the mathematics; the entries are in the category file [set-partitions](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/set-partitions.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.74: Diagram algebras
Deliverable: the obligation pages and the wire scenarios of 15 obligations of `diagram-algebras`
Inspect: open `api/obligations/diagram-algebras.forget-to-algebras.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/diagram-algebras.forget-to-algebras/example.json` holds the request and the answer of the example: P_1(δ) = R[e]/(e²-δe)
Acceptance: just test-push

### Unit 266: T50266
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50266 id = "T50266"
    order = 265
    prerequisites = ["dzackgarza/lean-categories#281:T50374"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.74. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.74, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 267: T50267
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T50267 id = "T50267"
    order = 266
    prerequisites = ["T50266"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Diagram algebras (diagram-algebras), part 1 of 2. Role: contract. Items: `diagram-algebras.forget-to-algebras`, `diagram-algebras.partition-algebra`, `diagram-algebras.orbit-basis`, `diagram-algebras.brauer-algebra`, `diagram-algebras.temperley-lieb`, `diagram-algebras.planar-algebra`, `diagram-algebras.rook-type-submonoids`, `diagram-algebras.propagating-ideal`. The exported rows state the mathematics; the entries are in the category file [diagram-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/diagram-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 268: T50268
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.75h
- [ ] T50268 id = "T50268"
    order = 267
    prerequisites = ["T50267"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Diagram algebras (diagram-algebras), part 2 of 2. Role: contract. Items: `diagram-algebras.jucys-murphy`, `diagram-algebras.potts-representation`, `diagram-algebras.brauer-schur-weyl`, `diagram-algebras.cellular-and-semisimple`, `diagram-algebras.blob-algebra`, `diagram-algebras.dual-and-symmetric`, `diagram-algebras.birman-murakami-wenzl`. The exported rows state the mathematics; the entries are in the category file [diagram-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/diagram-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.75: Young tableaux; Coxeter systems (4 of 4); Hecke-type algebras of Coxeter systems and reflection groups (3 of 3)
Deliverable: the obligation pages and the wire scenarios of 18 obligations of `young-tableaux`, `coxeter-systems` and `hecke-algebras`
Inspect: open `api/obligations/young-tableaux.tableau.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/young-tableaux.tableau/example.json` holds the request and the answer of the example: rows (1,2),(3): word 312
Acceptance: just test-push

### Unit 269: T50269
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50269 id = "T50269"
    order = 268
    prerequisites = ["dzackgarza/lean-categories#281:T50379", "dzackgarza/lean-categories#281:T50380", "dzackgarza/lean-categories#281:T50381"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.75. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.75, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 270: T50270
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T50270 id = "T50270"
    order = 269
    prerequisites = ["T50269"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Young tableaux (young-tableaux), part 1 of 2. Role: contract. Items: `young-tableaux.tableau`, `young-tableaux.standard`, `young-tableaux.semistandard`, `young-tableaux.skew-tableaux`, `young-tableaux.rsk`, `young-tableaux.edelman-greene`, `young-tableaux.plactic`, `young-tableaux.promotion-evacuation`. The exported rows state the mathematics; the entries are in the category file [young-tableaux](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/young-tableaux.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 271: T50271
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.75h
- [ ] T50271 id = "T50271"
    order = 270
    prerequisites = ["T50270"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Young tableaux (young-tableaux), part 2 of 2. Role: contract. Items: `young-tableaux.littlewood-richardson`, `young-tableaux.growth-diagrams`, `young-tableaux.ribbon-and-kstrong`, `young-tableaux.other-tableaux`, `young-tableaux.residues-and-tabloids`, `young-tableaux.tabloids`, `young-tableaux.hillman-grassl`. The exported rows state the mathematics; the entries are in the category file [young-tableaux](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/young-tableaux.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 272: T50272
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T50272 id = "T50272"
    order = 271
    prerequisites = ["T50271"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Coxeter systems (coxeter-systems). Role: contract. Items: `coxeter-systems.coxeter-knuth`. The exported rows state the mathematics; the entries are in the category file [coxeter-systems](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/coxeter-systems.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 273: T50273
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T50273 id = "T50273"
    order = 272
    prerequisites = ["T50272"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Hecke-type algebras of Coxeter systems and reflection groups (hecke-algebras). Role: contract. Items: `hecke-algebras.specht-modules`, `hecke-algebras.decomposition-numbers`. The exported rows state the mathematics; the entries are in the category file [hecke-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/hecke-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.76: Symmetric functions (1 of 2)
Deliverable: the obligation pages and the wire scenarios of 10 obligations of `symmetric-functions`
Inspect: open `api/obligations/symmetric-functions.hall-littlewood.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/symmetric-functions.hall-littlewood/example.json` holds the request and the answer of the example: K_{(3),(1,1,1)}(t) = t³
Acceptance: just test-push

### Unit 274: T50274
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50274 id = "T50274"
    order = 273
    prerequisites = ["dzackgarza/lean-categories#281:T50384"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.76. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.76, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 275: T50275
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T50275 id = "T50275"
    order = 274
    prerequisites = ["T50274"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Symmetric functions (symmetric-functions), part 1 of 2. Role: contract. Items: `symmetric-functions.ring`, `symmetric-functions.classical-bases`, `symmetric-functions.schur-basis`, `symmetric-functions.hall-form`, `symmetric-functions.hall-littlewood`, `symmetric-functions.jack-and-macdonald`, `symmetric-functions.k-schur-and-llt`, `symmetric-functions.plethysm`. The exported rows state the mathematics; the entries are in the category file [symmetric-functions](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/symmetric-functions.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 276: T50276
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T50276 id = "T50276"
    order = 275
    prerequisites = ["T50275"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Symmetric functions (symmetric-functions), part 2 of 2. Role: contract. Items: `symmetric-functions.specializations`, `symmetric-functions.operators-and-positivity`. The exported rows state the mathematics; the entries are in the category file [symmetric-functions](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/symmetric-functions.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.77: Representations of symmetric groups with combinatorial models (2 of 2); Symmetric functions (2 of 2); Regular and highest weight crystals (3 of 3)
Deliverable: the obligation pages and the wire scenarios of 15 obligations of `symmetric-group-representations`, `symmetric-functions` and `highest-weight-crystals`
Inspect: open `api/obligations/symmetric-group-representations.irreducibles.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/symmetric-group-representations.irreducibles/example.json` holds the request and the answer of the example: F_2, n = 3: two irreducibles, of dimensions 1 and 2
Acceptance: just test-push

### Unit 277: T50277
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50277 id = "T50277"
    order = 276
    prerequisites = ["dzackgarza/lean-categories#281:T50387", "dzackgarza/lean-categories#281:T50388", "dzackgarza/lean-categories#281:T50389"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.77. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.77, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 278: T50278
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T50278 id = "T50278"
    order = 277
    prerequisites = ["T50277"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Representations of symmetric groups with combinatorial models (symmetric-group-representations), part 1 of 2. Role: contract. Items: `symmetric-group-representations.permutation-modules`, `symmetric-group-representations.specht-module`, `symmetric-group-representations.irreducibles`, `symmetric-group-representations.young-idempotents`, `symmetric-group-representations.seminormal-and-orthogonal`, `symmetric-group-representations.cellular-bases`, `symmetric-group-representations.fourier-transform`, `symmetric-group-representations.frobenius-characteristic`. The exported rows state the mathematics; the entries are in the category file [symmetric-group-representations](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/symmetric-group-representations.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 279: T50279
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
- [ ] T50279 id = "T50279"
    order = 278
    prerequisites = ["T50278"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Representations of symmetric groups with combinatorial models (symmetric-group-representations), part 2 of 2. Role: contract. Items: `symmetric-group-representations.garsia-procesi`, `symmetric-group-representations.shuffling-elements`, `symmetric-group-representations.projective-representations`, `symmetric-group-representations.wreath-product-characters`. The exported rows state the mathematics; the entries are in the category file [symmetric-group-representations](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/symmetric-group-representations.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 280: T50280
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T50280 id = "T50280"
    order = 279
    prerequisites = ["T50279"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Symmetric functions (symmetric-functions). Role: contract. Items: `symmetric-functions.kronecker-and-reduced`. The exported rows state the mathematics; the entries are in the category file [symmetric-functions](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/symmetric-functions.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 281: T50281
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T50281 id = "T50281"
    order = 280
    prerequisites = ["T50280"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Regular and highest weight crystals (highest-weight-crystals). Role: contract. Items: `highest-weight-crystals.tableaux-model`, `highest-weight-crystals.factorization-crystals`. The exported rows state the mathematics; the entries are in the category file [highest-weight-crystals](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/highest-weight-crystals.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.78: Schubert; Alternating sign matrices; Schur algebras (3 of 3)
Deliverable: the obligation pages and the wire scenarios of 16 obligations of `schubert-polynomials`, `alternating-sign-matrices` and `schur-and-hall-algebras`
Inspect: open `api/obligations/schubert-polynomials.divided-differences.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/schubert-polynomials.divided-differences/example.json` holds the request and the answer of the example: ∂_i² = 0, π_i² = π_i
Acceptance: just test-push

### Unit 282: T50282
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50282 id = "T50282"
    order = 281
    prerequisites = ["dzackgarza/lean-categories#281:T50391", "dzackgarza/lean-categories#281:T50393", "dzackgarza/lean-categories#281:T50395"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.78. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.78, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 283: T50283
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.25h
- [ ] T50283 id = "T50283"
    order = 282
    prerequisites = ["T50282"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Schubert (schubert-polynomials). Role: contract. Items: `schubert-polynomials.schubert`, `schubert-polynomials.divided-differences`, `schubert-polynomials.key-and-atoms`, `schubert-polynomials.grothendieck`, `schubert-polynomials.stanley-stable`. The exported rows state the mathematics; the entries are in the category file [schubert-polynomials](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/schubert-polynomials.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 284: T50284
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.5h
- [ ] T50284 id = "T50284"
    order = 283
    prerequisites = ["T50283"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Alternating sign matrices (alternating-sign-matrices). Role: contract. Items: `alternating-sign-matrices.asm`, `alternating-sign-matrices.six-vertex-and-loops`, `alternating-sign-matrices.plane-partitions`, `alternating-sign-matrices.gelfand-tsetlin`, `alternating-sign-matrices.asm-varieties`, `alternating-sign-matrices.y-systems`. The exported rows state the mathematics; the entries are in the category file [alternating-sign-matrices](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/alternating-sign-matrices.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 285: T50285
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.25h
- [ ] T50285 id = "T50285"
    order = 284
    prerequisites = ["T50284"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Schur algebras (schur-and-hall-algebras). Role: contract. Items: `schur-and-hall-algebras.schur-algebra`, `schur-and-hall-algebras.irreducible-characters`, `schur-and-hall-algebras.schur-functor`, `schur-and-hall-algebras.hall-algebra`, `schur-and-hall-algebras.ringel-hall`. The exported rows state the mathematics; the entries are in the category file [schur-and-hall-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/schur-and-hall-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.79: Sub-bialgebras and Hopf algebras on set partitions; Combinatorial species; Rooted trees
Deliverable: the obligation pages and the wire scenarios of 17 obligations of `set-partition-algebras`, `species` and `rooted-trees`
Inspect: open `api/obligations/set-partition-algebras.coproducts.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/set-partition-algebras.coproducts/example.json` holds the request and the answer of the example: Δm_{12} = m_{12}⊗1+1⊗m_{12}
Acceptance: just test-push

### Unit 286: T50286
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50286 id = "T50286"
    order = 285
    prerequisites = ["dzackgarza/lean-categories#281:T50397", "dzackgarza/lean-categories#281:T50400", "dzackgarza/lean-categories#281:T50402"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.79. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.79, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 287: T50287
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.25h
- [ ] T50287 id = "T50287"
    order = 286
    prerequisites = ["T50286"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Sub-bialgebras and Hopf algebras on set partitions (set-partition-algebras). Role: contract. Items: `set-partition-algebras.forget-to-hopf-algebras`, `set-partition-algebras.bases`, `set-partition-algebras.coproducts`, `set-partition-algebras.to-symmetric-functions`, `set-partition-algebras.dual`. The exported rows state the mathematics; the entries are in the category file [set-partition-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/set-partition-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 288: T50288
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T50288 id = "T50288"
    order = 287
    prerequisites = ["T50287"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Combinatorial species (species). Role: contract. Items: `species.species-functor`, `species.algebra-of-species`, `species.generating-series`, `species.recursive`, `species.isomorphism-types`, `species.linear-species`, `species.multisort-molecular`, `species.polynomial-ring`. The exported rows state the mathematics; the entries are in the category file [species](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/species.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 289: T50289
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
- [ ] T50289 id = "T50289"
    order = 288
    prerequisites = ["T50288"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Rooted trees (rooted-trees). Role: contract. Items: `rooted-trees.rooted-tree`, `rooted-trees.ordered-tree`, `rooted-trees.traversals`, `rooted-trees.labelled-counting`. The exported rows state the mathematics; the entries are in the category file [rooted-trees](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/rooted-trees.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.80: Combinatorial Hopf algebras (2 of 3); Pre-Lie (2 of 2)
Deliverable: the obligation pages and the wire scenarios of 19 obligations of `combinatorial-hopf-algebras` and `operadic-free-algebras`
Inspect: open `api/obligations/combinatorial-hopf-algebras.universal-character.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/combinatorial-hopf-algebras.universal-character/example.json` holds the request and the answer of the example: the chromatic symmetric function arises from graphs
Acceptance: just test-push

### Unit 290: T50290
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50290 id = "T50290"
    order = 289
    prerequisites = ["dzackgarza/lean-categories#281:T50406", "dzackgarza/lean-categories#281:T50408"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.80. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.80, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 291: T50291
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T50291 id = "T50291"
    order = 290
    prerequisites = ["T50290"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Combinatorial Hopf algebras (combinatorial-hopf-algebras), part 1 of 2. Role: contract. Items: `combinatorial-hopf-algebras.quasisymmetric-functions`, `combinatorial-hopf-algebras.universal-character`, `combinatorial-hopf-algebras.noncommutative-symmetric-functions`, `combinatorial-hopf-algebras.to-and-from-sym`, `combinatorial-hopf-algebras.involutions`, `combinatorial-hopf-algebras.packed-words`, `combinatorial-hopf-algebras.poirier-reutenauer`, `combinatorial-hopf-algebras.loday-ronco`. The exported rows state the mathematics; the entries are in the category file [combinatorial-hopf-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/combinatorial-hopf-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 292: T50292
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.5h
- [ ] T50292 id = "T50292"
    order = 291
    prerequisites = ["T50291"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Combinatorial Hopf algebras (combinatorial-hopf-algebras), part 2 of 2. Role: contract. Items: `combinatorial-hopf-algebras.shuffle-algebra`, `combinatorial-hopf-algebras.dual-pbw-basis`, `combinatorial-hopf-algebras.descent-algebra`, `combinatorial-hopf-algebras.antipode`, `combinatorial-hopf-algebras.posets-and-graphs`, `combinatorial-hopf-algebras.shifting-operators`. The exported rows state the mathematics; the entries are in the category file [combinatorial-hopf-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/combinatorial-hopf-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 293: T50293
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.25h
- [ ] T50293 id = "T50293"
    order = 292
    prerequisites = ["T50292"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Pre-Lie (operadic-free-algebras). Role: contract. Items: `operadic-free-algebras.free-pre-lie`, `operadic-free-algebras.free-dendriform`, `operadic-free-algebras.free-zinbiel`, `operadic-free-algebras.enveloping-algebra`, `operadic-free-algebras.operad-dimensions`. The exported rows state the mathematics; the entries are in the category file [operadic-free-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/operadic-free-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.81: Combinatorial Hopf algebras (3 of 3); Crystals for Lie superalgebras (2 of 2); Weyl groups of root data (2 of 2)
Deliverable: the obligation pages and the wire scenarios of 3 obligations of `combinatorial-hopf-algebras`, `supercrystals` and `weyl-groups`
Inspect: open `api/obligations/combinatorial-hopf-algebras.rooted-tree-algebras.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/combinatorial-hopf-algebras.rooted-tree-algebras/example.json` holds the request and the answer of the example: Δ(ladder_2) = l_2⊗1+l_1⊗l_1+1⊗l_2
Acceptance: just test-push

### Unit 294: T50294
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50294 id = "T50294"
    order = 293
    prerequisites = ["dzackgarza/lean-categories#281:T50409", "dzackgarza/lean-categories#281:T50410", "dzackgarza/lean-categories#281:T50411"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.81. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.81, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 295: T50295
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T50295 id = "T50295"
    order = 294
    prerequisites = ["T50294"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Combinatorial Hopf algebras (combinatorial-hopf-algebras). Role: contract. Items: `combinatorial-hopf-algebras.rooted-tree-algebras`. The exported rows state the mathematics; the entries are in the category file [combinatorial-hopf-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/combinatorial-hopf-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 296: T50296
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T50296 id = "T50296"
    order = 295
    prerequisites = ["T50295"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Crystals for Lie superalgebras (supercrystals). Role: contract. Items: `supercrystals.queer-tableaux`. The exported rows state the mathematics; the entries are in the category file [supercrystals](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/supercrystals.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 297: T50297
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T50297 id = "T50297"
    order = 296
    prerequisites = ["T50296"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Weyl groups of root data (weyl-groups). Role: contract. Items: `weyl-groups.stanley-symmetric-function`. The exported rows state the mathematics; the entries are in the category file [weyl-groups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/weyl-groups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.82: Commutative monoids (5 of 5); Convex polyhedra over ordered fields (2 of 2); Graphs (4 of 5); and 1 more category
Deliverable: the obligation pages and the wire scenarios of 15 obligations of `021-commutative-monoids`, `convex-polyhedra` and `point-configurations`
Inspect: open `api/obligations/021.affine-monoid.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/021.affine-monoid/example.json` holds the request and the answer of the example: ⟨(2,0),(1,1),(0,2)⟩ is normal in its own group
Acceptance: just test-push

### Unit 298: T50298
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50298 id = "T50298"
    order = 297
    prerequisites = ["dzackgarza/lean-categories#281:T50412", "dzackgarza/lean-categories#281:T50415", "dzackgarza/lean-categories#281:T50416", "dzackgarza/lean-categories#281:T50417"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.82. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.82, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 299: T50299
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T50299 id = "T50299"
    order = 298
    prerequisites = ["T50298"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Commutative monoids (021-commutative-monoids). Role: contract. Items: `021.affine-monoid`, `021.numerical-semigroup`. The exported rows state the mathematics; the entries are in the category file [021-commutative-monoids](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/021-commutative-monoids.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 300: T50300
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T50300 id = "T50300"
    order = 299
    prerequisites = ["T50299"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Convex polyhedra over ordered fields (convex-polyhedra), part 1 of 2. Role: contract. Items: `convex-polyhedra.from-points`, `convex-polyhedra.minkowski-weyl`, `convex-polyhedra.to-sets`, `convex-polyhedra.face-lattice`, `convex-polyhedra.operations`, `convex-polyhedra.polar`, `convex-polyhedra.volume`, `convex-polyhedra.optimize`. The exported rows state the mathematics; the entries are in the category file [convex-polyhedra](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/convex-polyhedra.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 301: T50301
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
- [ ] T50301 id = "T50301"
    order = 300
    prerequisites = ["T50300"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Convex polyhedra over ordered fields (convex-polyhedra), part 2 of 2. Role: contract. Items: `convex-polyhedra.library`, `convex-polyhedra.properties`, `convex-polyhedra.recession-and-hull`. The exported rows state the mathematics; the entries are in the category file [convex-polyhedra](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/convex-polyhedra.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 302: T50302
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T50302 id = "T50302"
    order = 301
    prerequisites = ["T50301"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Point configurations (point-configurations). Role: contract. Items: `point-configurations.hull`, `point-configurations.circuits`. The exported rows state the mathematics; the entries are in the category file [point-configurations](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/point-configurations.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.83: Rational polyhedral cones in lattices (3 of 3); Lattice polytopes
Deliverable: the obligation pages and the wire scenarios of 13 obligations of `rational-cones` and `lattice-polytopes`
Inspect: open `api/obligations/rational-cones.to-monoids.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/rational-cones.to-monoids/example.json` holds the request and the answer of the example: cone{(1,0),(1,2)}: basis (1,0),(1,1),(1,2)
Acceptance: just test-push

### Unit 303: T50303
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50303 id = "T50303"
    order = 302
    prerequisites = ["dzackgarza/lean-categories#281:T50419", "dzackgarza/lean-categories#281:T50422"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.83. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.83, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 304: T50304
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.5h
- [ ] T50304 id = "T50304"
    order = 303
    prerequisites = ["T50303"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Rational polyhedral cones in lattices (rational-cones). Role: contract. Items: `rational-cones.to-lattices`, `rational-cones.to-monoids`, `rational-cones.predicates`, `rational-cones.operations`, `rational-cones.isomorphism`, `rational-cones.half-open-parallelotope`. The exported rows state the mathematics; the entries are in the category file [rational-cones](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/rational-cones.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 305: T50305
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.75h
- [ ] T50305 id = "T50305"
    order = 304
    prerequisites = ["T50304"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Lattice polytopes (lattice-polytopes). Role: contract. Items: `lattice-polytopes.from-points`, `lattice-polytopes.lattice-points`, `lattice-polytopes.ehrhart`, `lattice-polytopes.reflexive`, `lattice-polytopes.normal-form`, `lattice-polytopes.integer-hull`, `lattice-polytopes.nef-partition`. The exported rows state the mathematics; the entries are in the category file [lattice-polytopes](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/lattice-polytopes.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.84: Linear and mixed integer linear programs; Conic and semidefinite programs; Games in normal and coalition form (2 of 2)
Deliverable: the obligation pages and the wire scenarios of 16 obligations of `linear-programs`, `conic-programs` and `games`
Inspect: open `api/obligations/linear-programs.program.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/linear-programs.program/example.json` holds the request and the answer of the example: max x+y with x+2y ≤ 4, 3x+y ≤ 6, x,y ≥ 0 has two constraints and two bounds
Acceptance: just test-push

### Unit 306: T50306
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50306 id = "T50306"
    order = 305
    prerequisites = ["dzackgarza/lean-categories#281:T50428", "dzackgarza/lean-categories#281:T50429", "dzackgarza/lean-categories#281:T50430"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.84. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.84, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 307: T50307
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T50307 id = "T50307"
    order = 306
    prerequisites = ["T50306"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Linear and mixed integer linear programs (linear-programs), part 1 of 2. Role: contract. Items: `linear-programs.program`, `linear-programs.linear-functions`, `linear-programs.optimal-value`, `linear-programs.duality`, `linear-programs.certificate`, `linear-programs.dictionary`, `linear-programs.simplex-method`, `linear-programs.standard-form`. The exported rows state the mathematics; the entries are in the category file [linear-programs](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/linear-programs.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 308: T50308
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T50308 id = "T50308"
    order = 307
    prerequisites = ["T50307"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Linear and mixed integer linear programs (linear-programs), part 2 of 2. Role: contract. Items: `linear-programs.integer-programming`, `linear-programs.knapsack`. The exported rows state the mathematics; the entries are in the category file [linear-programs](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/linear-programs.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 309: T50309
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.25h
- [ ] T50309 id = "T50309"
    order = 308
    prerequisites = ["T50308"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Conic and semidefinite programs (conic-programs). Role: contract. Items: `conic-programs.conic-program`, `conic-programs.semidefinite-program`, `conic-programs.conic-duality`, `conic-programs.solve`, `conic-programs.sum-of-squares-relaxation`. The exported rows state the mathematics; the entries are in the category file [conic-programs](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/conic-programs.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 310: T50310
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T50310 id = "T50310"
    order = 309
    prerequisites = ["T50309"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Games in normal and coalition form (games). Role: contract. Items: `games.zero-sum`. The exported rows state the mathematics; the entries are in the category file [games](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/games.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.85: Fans and polyhedral complexes; Berkovich analytic spaces over a nonarchimedean field (3 of 4); Lattices of signature and reflective geometry (2 of 2)
Deliverable: the obligation pages and the wire scenarios of 13 obligations of `polyhedral-fans`, `berkovich-spaces` and `lorentzian-lattices`
Inspect: open `api/obligations/polyhedral-fans.from-cones.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/polyhedral-fans.from-cones/example.json` holds the request and the answer of the example: ℙ²: rays e_1,e_2,−e_1−e_2
Acceptance: just test-push

### Unit 311: T50311
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50311 id = "T50311"
    order = 310
    prerequisites = ["dzackgarza/lean-categories#281:T50435", "dzackgarza/lean-categories#281:T50436"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.85. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.85, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 312: T50312
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T50312 id = "T50312"
    order = 311
    prerequisites = ["T50311"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Fans and polyhedral complexes (polyhedral-fans), part 1 of 2. Role: contract. Items: `polyhedral-fans.from-cones`, `polyhedral-fans.fan`, `polyhedral-fans.semifan`, `polyhedral-fans.refines`, `polyhedral-fans.to-posets`, `polyhedral-fans.predicates`, `polyhedral-fans.fan-morphism`, `polyhedral-fans.subdivide`. The exported rows state the mathematics; the entries are in the category file [polyhedral-fans](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/polyhedral-fans.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 313: T50313
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
- [ ] T50313 id = "T50313"
    order = 312
    prerequisites = ["T50312"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Fans and polyhedral complexes (polyhedral-fans), part 2 of 2. Role: contract. Items: `polyhedral-fans.polyhedral-complex`, `polyhedral-fans.groebner-fan`, `polyhedral-fans.tropical-variety`. The exported rows state the mathematics; the entries are in the category file [polyhedral-fans](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/polyhedral-fans.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 314: T50314
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T50314 id = "T50314"
    order = 313
    prerequisites = ["T50313"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Berkovich analytic spaces over a nonarchimedean field (berkovich-spaces). Role: contract. Items: `berkovich-spaces.analytification`. The exported rows state the mathematics; the entries are in the category file [berkovich-spaces](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/berkovich-spaces.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 315: T50315
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T50315 id = "T50315"
    order = 314
    prerequisites = ["T50314"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Lattices of signature and reflective geometry (lorentzian-lattices). Role: contract. Items: `lorentzian-lattices.wythoff`. The exported rows state the mathematics; the entries are in the category file [lorentzian-lattices](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/lorentzian-lattices.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.86: Arithmetic subgroups of SL(2,Z); Drinfeld modules
Deliverable: the obligation pages and the wire scenarios of 15 obligations of `arithmetic-subgroups` and `drinfeld-modules`
Inspect: open `api/obligations/arithmetic-subgroups.subgroup.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/arithmetic-subgroups.subgroup/example.json` holds the request and the answer of the example: Γ(N) ⊂ Γ_1(N) ⊂ Γ_0(N)
Acceptance: just test-push

### Unit 316: T50316
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50316 id = "T50316"
    order = 315
    prerequisites = ["dzackgarza/lean-categories#281:T50439", "dzackgarza/lean-categories#281:T50442"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.86. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.86, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 317: T50317
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T50317 id = "T50317"
    order = 316
    prerequisites = ["T50316"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Arithmetic subgroups of SL(2,Z) (arithmetic-subgroups). Role: contract. Items: `arithmetic-subgroups.subgroup`, `arithmetic-subgroups.index-and-cosets`, `arithmetic-subgroups.congruence-test`, `arithmetic-subgroups.cusps`, `arithmetic-subgroups.elliptic-points-and-genus`, `arithmetic-subgroups.farey-symbols`, `arithmetic-subgroups.generators-word-problem`, `arithmetic-subgroups.degeneracy-cosets`. The exported rows state the mathematics; the entries are in the category file [arithmetic-subgroups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/arithmetic-subgroups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 318: T50318
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.75h
- [ ] T50318 id = "T50318"
    order = 317
    prerequisites = ["T50317"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Drinfeld modules (drinfeld-modules). Role: contract. Items: `drinfeld-modules.drinfeld-module`, `drinfeld-modules.action`, `drinfeld-modules.morphisms`, `drinfeld-modules.isomorphism-invariants`, `drinfeld-modules.finite-fields`, `drinfeld-modules.exponential-and-logarithm`, `drinfeld-modules.carlitz-arithmetic`. The exported rows state the mathematics; the entries are in the category file [drinfeld-modules](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/drinfeld-modules.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.87: Anderson motives; Drinfeld modular forms; Multiple zeta values; and 1 more category
Deliverable: the obligation pages and the wire scenarios of 12 obligations of `anderson-motives`, `drinfeld-modular-forms`, `heights` and `multiple-zeta-values`
Inspect: open `api/obligations/anderson-motives.motive.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/anderson-motives.motive/example.json` holds the request and the answer of the example: the Carlitz motive is K[T] with matrix (T − γ(T))
Acceptance: just test-push

### Unit 319: T50319
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50319 id = "T50319"
    order = 318
    prerequisites = ["dzackgarza/lean-categories#281:T50444", "dzackgarza/lean-categories#281:T50445", "dzackgarza/lean-categories#281:T50446", "dzackgarza/lean-categories#281:T50448"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.87. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.87, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 320: T50320
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.25h
- [ ] T50320 id = "T50320"
    order = 319
    prerequisites = ["T50319"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Anderson motives (anderson-motives). Role: contract. Items: `anderson-motives.motive`, `anderson-motives.hodge-pink-weights`, `anderson-motives.tensor-operations`, `anderson-motives.morphisms`, `anderson-motives.from-drinfeld`. The exported rows state the mathematics; the entries are in the category file [anderson-motives](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/anderson-motives.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 321: T50321
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T50321 id = "T50321"
    order = 320
    prerequisites = ["T50320"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Drinfeld modular forms (drinfeld-modular-forms). Role: contract. Items: `drinfeld-modular-forms.gamma0`, `drinfeld-modular-forms.ring-of-forms`. The exported rows state the mathematics; the entries are in the category file [drinfeld-modular-forms](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/drinfeld-modular-forms.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 322: T50322
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T50322 id = "T50322"
    order = 321
    prerequisites = ["T50321"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Heights (heights). Role: contract. Items: `heights.weil-height`, `heights.northcott`. The exported rows state the mathematics; the entries are in the category file [heights](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/heights.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 323: T50323
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
- [ ] T50323 id = "T50323"
    order = 322
    prerequisites = ["T50322"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Multiple zeta values (multiple-zeta-values). Role: contract. Items: `multiple-zeta-values.values`, `multiple-zeta-values.products`, `multiple-zeta-values.coaction`. The exported rows state the mathematics; the entries are in the category file [multiple-zeta-values](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/multiple-zeta-values.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.88: Weierstrass equations (1 of 2); Elliptic curves (1 of 3); Dirichlet characters (1 of 2)
Deliverable: the obligation pages and the wire scenarios of 14 obligations of `weierstrass-curves`, `elliptic-curves` and `dirichlet-characters`
Inspect: open `api/obligations/weierstrass-curves.curve.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/weierstrass-curves.curve/example.json` holds the request and the answer of the example: (0,−1,1,−10,−20): 11a1
Acceptance: just test-push

### Unit 324: T50324
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50324 id = "T50324"
    order = 323
    prerequisites = ["dzackgarza/lean-categories#281:T50452", "dzackgarza/lean-categories#281:T50454"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.88. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.88, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 325: T50325
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T50325 id = "T50325"
    order = 324
    prerequisites = ["T50324"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Weierstrass equations (weierstrass-curves), part 1 of 2. Role: contract. Items: `weierstrass-curves.curve`, `weierstrass-curves.coefficients`, `weierstrass-curves.change`, `weierstrass-curves.points`, `weierstrass-curves.division-polynomials`, `weierstrass-curves.integral-model`, `weierstrass-curves.reduction`, `weierstrass-curves.finite-field-points`. The exported rows state the mathematics; the entries are in the category file [weierstrass-curves](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/weierstrass-curves.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 326: T50326
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T50326 id = "T50326"
    order = 325
    prerequisites = ["T50325"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Weierstrass equations (weierstrass-curves), part 2 of 2. Role: contract. Items: `weierstrass-curves.search-points`. The exported rows state the mathematics; the entries are in the category file [weierstrass-curves](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/weierstrass-curves.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 327: T50327
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T50327 id = "T50327"
    order = 326
    prerequisites = ["T50326"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Elliptic curves (elliptic-curves). Role: contract. Items: `elliptic-curves.l-series`. The exported rows state the mathematics; the entries are in the category file [elliptic-curves](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/elliptic-curves.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 328: T50328
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
- [ ] T50328 id = "T50328"
    order = 327
    prerequisites = ["T50327"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Dirichlet characters (dirichlet-characters). Role: contract. Items: `dirichlet-characters.character`, `dirichlet-characters.conductor`, `dirichlet-characters.parity`, `dirichlet-characters.gauss-sums`. The exported rows state the mathematics; the entries are in the category file [dirichlet-characters](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/dirichlet-characters.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.89: Modules over Hecke algebras of level N; Classical modular forms (1 of 3)
Deliverable: the obligation pages and the wire scenarios of 17 obligations of `hecke-modules` and `modular-forms`
Inspect: open `api/obligations/hecke-modules.hecke-module.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/hecke-modules.hecke-module/example.json` holds the request and the answer of the example: T_4 = T_2² − 2^{k−1} in level one weight k
Acceptance: just test-push

### Unit 329: T50329
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50329 id = "T50329"
    order = 328
    prerequisites = ["dzackgarza/lean-categories#281:T50457", "dzackgarza/lean-categories#281:T50460"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.89. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.89, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 330: T50330
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.75h
- [ ] T50330 id = "T50330"
    order = 329
    prerequisites = ["T50329"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Modules over Hecke algebras of level N (hecke-modules). Role: contract. Items: `hecke-modules.hecke-module`, `hecke-modules.hecke-algebra`, `hecke-modules.submodules-and-decomposition`, `hecke-modules.degeneracy`, `hecke-modules.eigenvalues`, `hecke-modules.atkin-lehner`, `hecke-modules.homomorphisms`. The exported rows state the mathematics; the entries are in the category file [hecke-modules](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/hecke-modules.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 331: T50331
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T50331 id = "T50331"
    order = 330
    prerequisites = ["T50330"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Classical modular forms (modular-forms), part 1 of 2. Role: contract. Items: `modular-forms.space-of-forms`, `modular-forms.dimensions`, `modular-forms.q-expansion`, `modular-forms.special-forms`, `modular-forms.eta-quotients`, `modular-forms.hecke-operators`, `modular-forms.newforms`, `modular-forms.operations`. The exported rows state the mathematics; the entries are in the category file [modular-forms](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/modular-forms.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 332: T50332
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T50332 id = "T50332"
    order = 331
    prerequisites = ["T50331"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Classical modular forms (modular-forms), part 2 of 2. Role: contract. Items: `modular-forms.graded-ring`, `modular-forms.quasimodular`. The exported rows state the mathematics; the entries are in the category file [modular-forms](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/modular-forms.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.90: Brandt modules and supersingular modules (1 of 2); Quotients of the Bruhat–Tits tree; Hecke triangle groups and their forms (3 of 3); and 4 more categories
Deliverable: the obligation pages and the wire scenarios of 16 obligations of `l-functions`, `dirichlet-characters`, `modular-forms`, `brandt-modules`, `bruhat-tits-quotients`, `hecke-triangle-groups` and 1 more
Inspect: open `api/obligations/l-functions.motivic.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/l-functions.motivic/example.json` holds the request and the answer of the example: L(E,s) for rational E has functional equation s ↔ 2−s
Acceptance: just test-push

### Unit 333: T50333
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50333 id = "T50333"
    order = 332
    prerequisites = ["dzackgarza/lean-categories#281:T50463", "dzackgarza/lean-categories#281:T50464", "dzackgarza/lean-categories#281:T50466", "dzackgarza/lean-categories#281:T50467", "dzackgarza/lean-categories#281:T50468"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.90. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.90, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 334: T50334
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T50334 id = "T50334"
    order = 333
    prerequisites = ["T50333"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of L-functions (l-functions). Role: contract. Items: `l-functions.dirichlet`, `l-functions.motivic`. The exported rows state the mathematics; the entries are in the category file [l-functions](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/l-functions.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 335: T50335
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T50335 id = "T50335"
    order = 334
    prerequisites = ["T50334"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Dirichlet characters (dirichlet-characters). Role: contract. Items: `dirichlet-characters.bernoulli`. The exported rows state the mathematics; the entries are in the category file [dirichlet-characters](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/dirichlet-characters.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 336: T50336
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T50336 id = "T50336"
    order = 335
    prerequisites = ["T50335"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Classical modular forms (modular-forms). Role: contract. Items: `modular-forms.eisenstein-series`, `modular-forms.weight-one`. The exported rows state the mathematics; the entries are in the category file [modular-forms](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/modular-forms.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 337: T50337
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T50337 id = "T50337"
    order = 336
    prerequisites = ["T50336"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Brandt modules and supersingular modules (brandt-modules). Role: contract. Items: `brandt-modules.brandt-module`, `brandt-modules.brandt-matrices`. The exported rows state the mathematics; the entries are in the category file [brandt-modules](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/brandt-modules.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 338: T50338
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
- [ ] T50338 id = "T50338"
    order = 337
    prerequisites = ["T50337"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Quotients of the Bruhat–Tits tree (bruhat-tits-quotients). Role: contract. Items: `bruhat-tits-quotients.tree`, `bruhat-tits-quotients.quotient`, `bruhat-tits-quotients.harmonic-cocycles`, `bruhat-tits-quotients.p-adic-automorphic`. The exported rows state the mathematics; the entries are in the category file [bruhat-tits-quotients](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/bruhat-tits-quotients.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 339: T50339
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
- [ ] T50339 id = "T50339"
    order = 338
    prerequisites = ["T50338"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Hecke triangle groups and their forms (hecke-triangle-groups). Role: contract. Items: `hecke-triangle-groups.form-ring`, `hecke-triangle-groups.form-spaces`, `hecke-triangle-groups.series-and-operators`. The exported rows state the mathematics; the entries are in the category file [hecke-triangle-groups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/hecke-triangle-groups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 340: T50340
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T50340 id = "T50340"
    order = 339
    prerequisites = ["T50339"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Hypergeometric motives (hypergeometric-motives). Role: contract. Items: `hypergeometric-motives.data`, `hypergeometric-motives.traces-and-euler-factors`. The exported rows state the mathematics; the entries are in the category file [hypergeometric-motives](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/hypergeometric-motives.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.91: Modular symbols; Local components of newforms; Overconvergent modular forms and weight space; and 1 more category
Deliverable: the obligation pages and the wire scenarios of 15 obligations of `modular-symbols`, `local-components`, `overconvergent-modular-forms` and `sums-of-squares`
Inspect: open `api/obligations/modular-symbols.modular-symbols.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/modular-symbols.modular-symbols/example.json` holds the request and the answer of the example: for weight 2 and Γ_0(11) the dimension over Q is 3
Acceptance: just test-push

### Unit 341: T50341
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50341 id = "T50341"
    order = 340
    prerequisites = ["dzackgarza/lean-categories#281:T50471", "dzackgarza/lean-categories#281:T50472", "dzackgarza/lean-categories#281:T50474", "dzackgarza/lean-categories#281:T50475"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.91. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.91, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 342: T50342
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T50342 id = "T50342"
    order = 341
    prerequisites = ["T50341"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Modular symbols (modular-symbols). Role: contract. Items: `modular-symbols.modular-symbols`, `modular-symbols.manin-symbols`, `modular-symbols.hecke-action`, `modular-symbols.pairing-with-forms`, `modular-symbols.simple-factors`, `modular-symbols.overconvergent-symbols`, `modular-symbols.padic-l-functions`, `modular-symbols.distribution-modules`. The exported rows state the mathematics; the entries are in the category file [modular-symbols](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/modular-symbols.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 343: T50343
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
- [ ] T50343 id = "T50343"
    order = 342
    prerequisites = ["T50342"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Local components of newforms (local-components). Role: contract. Items: `local-components.smooth-characters`, `local-components.classification`, `local-components.type-space`. The exported rows state the mathematics; the entries are in the category file [local-components](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/local-components.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 344: T50344
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
- [ ] T50344 id = "T50344"
    order = 343
    prerequisites = ["T50343"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Overconvergent modular forms and weight space (overconvergent-modular-forms). Role: contract. Items: `overconvergent-modular-forms.weight-space`, `overconvergent-modular-forms.forms`, `overconvergent-modular-forms.u-operator`. The exported rows state the mathematics; the entries are in the category file [overconvergent-modular-forms](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/overconvergent-modular-forms.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 345: T50345
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T50345 id = "T50345"
    order = 344
    prerequisites = ["T50344"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Sums of squares (sums-of-squares). Role: contract. Items: `sums-of-squares.count`. The exported rows state the mathematics; the entries are in the category file [sums-of-squares](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/sums-of-squares.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.92: Dynamical systems on sets; Crystals for affine types without highest weight (3 of 3); Algebraic and arithmetic dynamical systems
Deliverable: the obligation pages and the wire scenarios of 19 obligations of `dynamical-systems`, `affine-crystals` and `arithmetic-dynamical-systems`
Inspect: open `api/obligations/dynamical-systems.periodic-points.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/dynamical-systems.periodic-points/example.json` holds the request and the answer of the example: on a finite set some iterate is idempotent
Acceptance: just test-push

### Unit 346: T50346
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50346 id = "T50346"
    order = 345
    prerequisites = ["dzackgarza/lean-categories#281:T50478", "dzackgarza/lean-categories#281:T50479", "dzackgarza/lean-categories#281:T50482"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.92. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.92, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 347: T50347
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T50347 id = "T50347"
    order = 346
    prerequisites = ["T50346"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Dynamical systems on sets (dynamical-systems). Role: contract. Items: `dynamical-systems.system`, `dynamical-systems.periodic-points`, `dynamical-systems.homomesy`, `dynamical-systems.topological`, `dynamical-systems.conjugacy`, `dynamical-systems.cellular-automata`, `dynamical-systems.julia-and-mandelbrot`, `dynamical-systems.kneading-sequence`. The exported rows state the mathematics; the entries are in the category file [dynamical-systems](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/dynamical-systems.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 348: T50348
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T50348 id = "T50348"
    order = 347
    prerequisites = ["T50347"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Crystals for affine types without highest weight (affine-crystals). Role: contract. Items: `affine-crystals.soliton-cellular-automata`. The exported rows state the mathematics; the entries are in the category file [affine-crystals](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/affine-crystals.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 349: T50349
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T50349 id = "T50349"
    order = 348
    prerequisites = ["T50348"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Algebraic and arithmetic dynamical systems (arithmetic-dynamical-systems), part 1 of 2. Role: contract. Items: `arithmetic-dynamical-systems.system`, `arithmetic-dynamical-systems.orbits-and-preimages`, `arithmetic-dynamical-systems.periodic-points`, `arithmetic-dynamical-systems.canonical-height`, `arithmetic-dynamical-systems.conjugation-and-moduli`, `arithmetic-dynamical-systems.critical-dynamics`, `arithmetic-dynamical-systems.finite-field-systems`, `arithmetic-dynamical-systems.semigroups`. The exported rows state the mathematics; the entries are in the category file [arithmetic-dynamical-systems](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/arithmetic-dynamical-systems.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 350: T50350
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T50350 id = "T50350"
    order = 349
    prerequisites = ["T50349"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Algebraic and arithmetic dynamical systems (arithmetic-dynamical-systems), part 2 of 2. Role: contract. Items: `arithmetic-dynamical-systems.berkovich`, `arithmetic-dynamical-systems.wehler-k3`. The exported rows state the mathematics; the entries are in the category file [arithmetic-dynamical-systems](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/arithmetic-dynamical-systems.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.93: Probability spaces and random variables; Finite automata (2 of 2); Encryption maps and commuting actions (2 of 3); and 2 more categories
Deliverable: the obligation pages and the wire scenarios of 16 obligations of `probability`, `automata`, `cryptographic-actions`, `graphs` and `linear-codes`
Inspect: open `api/obligations/probability.random-variable.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/probability.random-variable/example.json` holds the request and the answer of the example: the law of a constant is a point mass
Acceptance: just test-push

### Unit 351: T50351
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50351 id = "T50351"
    order = 350
    prerequisites = ["dzackgarza/lean-categories#281:T50486", "dzackgarza/lean-categories#281:T50487", "dzackgarza/lean-categories#281:T50488", "dzackgarza/lean-categories#281:T50489", "dzackgarza/lean-categories#281:T50490"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.93. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.93, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 352: T50352
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T50352 id = "T50352"
    order = 351
    prerequisites = ["T50351"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Probability spaces and random variables (probability), part 1 of 2. Role: contract. Items: `probability.random-variable`, `probability.moments`, `probability.entropy`, `probability.distributions`, `probability.distribution-functions`, `probability.sampling`, `probability.discrete-gaussians`, `probability.statistics`. The exported rows state the mathematics; the entries are in the category file [probability](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/probability.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 353: T50353
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
- [ ] T50353 id = "T50353"
    order = 352
    prerequisites = ["T50352"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Probability spaces and random variables (probability), part 2 of 2. Role: contract. Items: `probability.time-series`, `probability.markov-chains`, `probability.hidden-markov-models`, `probability.independent-product`. The exported rows state the mathematics; the entries are in the category file [probability](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/probability.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 354: T50354
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T50354 id = "T50354"
    order = 353
    prerequisites = ["T50353"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Finite automata (automata). Role: contract. Items: `automata.moments`. The exported rows state the mathematics; the entries are in the category file [automata](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/automata.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 355: T50355
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T50355 id = "T50355"
    order = 354
    prerequisites = ["T50354"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Encryption maps and commuting actions (cryptographic-actions). Role: contract. Items: `cryptographic-actions.noisy-linear-systems`. The exported rows state the mathematics; the entries are in the category file [cryptographic-actions](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/cryptographic-actions.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 356: T50356
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T50356 id = "T50356"
    order = 355
    prerequisites = ["T50355"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Graphs (graphs). Role: contract. Items: `graphs.random-graphs`. The exported rows state the mathematics; the entries are in the category file [graphs](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/graphs.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 357: T50357
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T50357 id = "T50357"
    order = 356
    prerequisites = ["T50356"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Linear codes with Hamming metric (linear-codes). Role: contract. Items: `linear-codes.channels`. The exported rows state the mathematics; the entries are in the category file [linear-codes](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/linear-codes.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.94: Special functions
Deliverable: the obligation pages and the wire scenarios of 15 obligations of `special-functions`
Inspect: open `api/obligations/special-functions.function.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/special-functions.function/example.json` holds the request and the answer of the example: √z on C∖(−∞,0] with √1 = 1 is a principal branch
Acceptance: just test-push

### Unit 358: T50358
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50358 id = "T50358"
    order = 357
    prerequisites = ["dzackgarza/lean-categories#281:T50495"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.94. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.94, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 359: T50359
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T50359 id = "T50359"
    order = 358
    prerequisites = ["T50358"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Special functions (special-functions), part 1 of 2. Role: contract. Items: `special-functions.function`, `special-functions.elementary`, `special-functions.gamma-function`, `special-functions.incomplete-gamma-and-psi`, `special-functions.error-and-exponential-integrals`, `special-functions.bessel`, `special-functions.orthogonal-polynomials`, `special-functions.zeta-family`. The exported rows state the mathematics; the entries are in the category file [special-functions](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/special-functions.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 360: T50360
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.75h
- [ ] T50360 id = "T50360"
    order = 359
    prerequisites = ["T50359"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Special functions (special-functions), part 2 of 2. Role: contract. Items: `special-functions.prime-counting-functions`, `special-functions.elliptic-integrals`, `special-functions.elliptic-functions`, `special-functions.lambert-w`, `special-functions.generalized-functions`, `special-functions.spherical-harmonics`, `special-functions.coupling-coefficients`. The exported rows state the mathematics; the entries are in the category file [special-functions](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/special-functions.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.95: Generalized hypergeometric functions; Integral transforms and Fourier analysis
Deliverable: the obligation pages and the wire scenarios of 16 obligations of `hypergeometric-functions` and `integral-transforms`
Inspect: open `api/obligations/hypergeometric-functions.series.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/hypergeometric-functions.series/example.json` holds the request and the answer of the example: 2F1(1,1;2;x) = −log(1−x)/x
Acceptance: just test-push

### Unit 361: T50361
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50361 id = "T50361"
    order = 360
    prerequisites = ["dzackgarza/lean-categories#281:T50498", "dzackgarza/lean-categories#281:T50501"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.95. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.95, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 362: T50362
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T50362 id = "T50362"
    order = 361
    prerequisites = ["T50361"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Generalized hypergeometric functions (hypergeometric-functions). Role: contract. Items: `hypergeometric-functions.series`, `hypergeometric-functions.parameters`, `hypergeometric-functions.equation`, `hypergeometric-functions.monodromy`, `hypergeometric-functions.algebraicity`, `hypergeometric-functions.reductions`, `hypergeometric-functions.evaluation`, `hypergeometric-functions.hadamard-product`. The exported rows state the mathematics; the entries are in the category file [hypergeometric-functions](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/hypergeometric-functions.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 363: T50363
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T50363 id = "T50363"
    order = 362
    prerequisites = ["T50362"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Integral transforms and Fourier analysis (integral-transforms). Role: contract. Items: `integral-transforms.pontryagin-dual`, `integral-transforms.fourier-transform`, `integral-transforms.discrete-fourier-transform`, `integral-transforms.convolution`, `integral-transforms.fourier-series`, `integral-transforms.laplace`, `integral-transforms.mellin`, `integral-transforms.wavelet-transform`. The exported rows state the mathematics; the entries are in the category file [integral-transforms](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/integral-transforms.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.96: Asymptotic expansions over growth scales; L-functions (2 of 2); Classical modular forms (3 of 3); and 1 more category
Deliverable: the obligation pages and the wire scenarios of 14 obligations of `asymptotic-expansions`, `l-functions`, `modular-forms` and `multivariate-generating-functions`
Inspect: open `api/obligations/asymptotic-expansions.growth-group.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/asymptotic-expansions.growth-group/example.json` holds the request and the answer of the example: log(n)^5 < n^{1/100} < 2^n
Acceptance: just test-push

### Unit 364: T50364
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50364 id = "T50364"
    order = 363
    prerequisites = ["dzackgarza/lean-categories#281:T50506", "dzackgarza/lean-categories#281:T50507"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.96. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.96, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 365: T50365
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T50365 id = "T50365"
    order = 364
    prerequisites = ["T50364"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Asymptotic expansions over growth scales (asymptotic-expansions), part 1 of 2. Role: contract. Items: `asymptotic-expansions.growth-group`, `asymptotic-expansions.growth-operations`, `asymptotic-expansions.comparison-relations`, `asymptotic-expansions.term`, `asymptotic-expansions.asymptotic-ring`, `asymptotic-expansions.functions-of-expansions`, `asymptotic-expansions.standard-expansions`, `asymptotic-expansions.singularity-analysis`. The exported rows state the mathematics; the entries are in the category file [asymptotic-expansions](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/asymptotic-expansions.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 366: T50366
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T50366 id = "T50366"
    order = 365
    prerequisites = ["T50365"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Asymptotic expansions over growth scales (asymptotic-expansions), part 2 of 2. Role: contract. Items: `asymptotic-expansions.implicit-functions`, `asymptotic-expansions.integral-asymptotics`. The exported rows state the mathematics; the entries are in the category file [asymptotic-expansions](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/asymptotic-expansions.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 367: T50367
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T50367 id = "T50367"
    order = 366
    prerequisites = ["T50366"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of L-functions (l-functions). Role: contract. Items: `l-functions.values`, `l-functions.zeros`. The exported rows state the mathematics; the entries are in the category file [l-functions](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/l-functions.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 368: T50368
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T50368 id = "T50368"
    order = 367
    prerequisites = ["T50367"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Classical modular forms (modular-forms). Role: contract. Items: `modular-forms.gross-zagier-l-series`. The exported rows state the mathematics; the entries are in the category file [modular-forms](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/modular-forms.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 369: T50369
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T50369 id = "T50369"
    order = 368
    prerequisites = ["T50368"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Coefficient asymptotics of rational functions in several variables (multivariate-generating-functions). Role: contract. Items: `multivariate-generating-functions.asymptotic-formula`. The exported rows state the mathematics; the entries are in the category file [multivariate-generating-functions](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/multivariate-generating-functions.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.97: Interpolation (1 of 2); Enclosures (2 of 2)
Deliverable: the obligation pages and the wire scenarios of 7 obligations of `quadrature-and-approximation` and `real-enclosures`
Inspect: open `api/obligations/quadrature-and-approximation.piecewise-function.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/quadrature-and-approximation.piecewise-function/example.json` holds the request and the answer of the example: |x| is −x on (−∞,0) and x on [0,∞)
Acceptance: just test-push

### Unit 370: T50370
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50370 id = "T50370"
    order = 369
    prerequisites = ["dzackgarza/lean-categories#281:T50510", "dzackgarza/lean-categories#281:T50511"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.97. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.97, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 371: T50371
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.5h
- [ ] T50371 id = "T50371"
    order = 370
    prerequisites = ["T50370"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Interpolation (quadrature-and-approximation). Role: contract. Items: `quadrature-and-approximation.piecewise-function`, `quadrature-and-approximation.interpolation`, `quadrature-and-approximation.splines`, `quadrature-and-approximation.quadrature-rule`, `quadrature-and-approximation.numerical-integration`, `quadrature-and-approximation.finite-differences`. The exported rows state the mathematics; the entries are in the category file [quadrature-and-approximation](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/quadrature-and-approximation.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 372: T50372
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T50372 id = "T50372"
    order = 371
    prerequisites = ["T50371"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Enclosures (real-enclosures). Role: contract. Items: `real-enclosures.special-values`. The exported rows state the mathematics; the entries are in the category file [real-enclosures](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/real-enclosures.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.98: Symbolic expressions
Deliverable: the obligation pages and the wire scenarios of 15 obligations of `symbolic-expressions`
Inspect: open `api/obligations/symbolic-expressions.terms.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/symbolic-expressions.terms/example.json` holds the request and the answer of the example: x+y and y+x are different trees
Acceptance: just test-push

### Unit 373: T50373
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50373 id = "T50373"
    order = 372
    prerequisites = ["dzackgarza/lean-categories#281:T50516"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.98. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.98, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 374: T50374
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T50374 id = "T50374"
    order = 373
    prerequisites = ["T50373"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Symbolic expressions (symbolic-expressions), part 1 of 2. Role: contract. Items: `symbolic-expressions.terms`, `symbolic-expressions.interpretation`, `symbolic-expressions.substitution`, `symbolic-expressions.assumptions`, `symbolic-expressions.polynomial-normal-form`, `symbolic-expressions.simplification`, `symbolic-expressions.zero-test`, `symbolic-expressions.relations`. The exported rows state the mathematics; the entries are in the category file [symbolic-expressions](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/symbolic-expressions.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 375: T50375
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.75h
- [ ] T50375 id = "T50375"
    order = 374
    prerequisites = ["T50374"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Symbolic expressions (symbolic-expressions), part 2 of 2. Role: contract. Items: `symbolic-expressions.solving`, `symbolic-expressions.symbolic-calculus`, `symbolic-expressions.antiderivative`, `symbolic-expressions.limits-and-series`, `symbolic-expressions.symbolic-summation`, `symbolic-expressions.algebraic-subrings`, `symbolic-expressions.units`. The exported rows state the mathematics; the entries are in the category file [symbolic-expressions](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/symbolic-expressions.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.99: Ordinary differential equations and flows
Deliverable: the obligation pages and the wire scenarios of 7 obligations of `differential-equations`
Inspect: open `api/obligations/differential-equations.initial-value-problem.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/differential-equations.initial-value-problem/example.json` holds the request and the answer of the example: y' = y², y(0) = 1 blows up at t = 1
Acceptance: just test-push

### Unit 376: T50376
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50376 id = "T50376"
    order = 375
    prerequisites = ["dzackgarza/lean-categories#281:T50519"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.99. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.99, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 377: T50377
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.75h
- [ ] T50377 id = "T50377"
    order = 376
    prerequisites = ["T50376"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Ordinary differential equations and flows (differential-equations). Role: contract. Items: `differential-equations.initial-value-problem`, `differential-equations.flow`, `differential-equations.linear-systems`, `differential-equations.closed-form-solution`, `differential-equations.numerical-flow`, `differential-equations.verified-flow`, `differential-equations.power-series-solutions`. The exported rows state the mathematics; the entries are in the category file [differential-equations](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/differential-equations.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.472: Algebraic curves (1 of 3)
Deliverable: the obligation pages and the wire scenarios of 13 obligations of `algebraic-curves`
Inspect: open `api/obligations/algebraic-curves.curve.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/algebraic-curves.curve/example.json` holds the request and the answer of the example: x³+y³+z³ = 0 in char ≠ 3
Acceptance: just test-push

### Unit 378: T50378
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50378 id = "T50378"
    order = 377
    prerequisites = ["dzackgarza/lean-categories#281:T50524"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.472. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.472, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 379: T50379
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T50379 id = "T50379"
    order = 378
    prerequisites = ["T50378"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Algebraic curves (algebraic-curves), part 1 of 2. Role: contract. Items: `algebraic-curves.curve`, `algebraic-curves.function-field`, `algebraic-curves.model-comparison`, `algebraic-curves.divisor-group`, `algebraic-curves.riemann-roch`, `algebraic-curves.genus`, `algebraic-curves.plane-curve`, `algebraic-curves.parametrize`. The exported rows state the mathematics; the entries are in the category file [algebraic-curves](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/algebraic-curves.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 380: T50380
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.25h
- [ ] T50380 id = "T50380"
    order = 379
    prerequisites = ["T50379"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Algebraic curves (algebraic-curves), part 2 of 2. Role: contract. Items: `algebraic-curves.canonical-map`, `algebraic-curves.quartic`, `algebraic-curves.hyperelliptic`, `algebraic-curves.count-points`, `algebraic-curves.automorphisms`. The exported rows state the mathematics; the entries are in the category file [algebraic-curves](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/algebraic-curves.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.473: Abelian varieties and complex tori (1 of 2); Algebraic curves (2 of 3)
Deliverable: the obligation pages and the wire scenarios of 14 obligations of `abelian-varieties` and `algebraic-curves`
Inspect: open `api/obligations/abelian-varieties.to-group-objects.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/abelian-varieties.to-group-objects/example.json` holds the request and the answer of the example: A(k̄)[n] ≅ (ℤ/n)^{2g} for char ∤ n
Acceptance: just test-push

### Unit 381: T50381
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50381 id = "T50381"
    order = 380
    prerequisites = ["dzackgarza/lean-categories#281:T50529"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.473. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.473, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 382: T50382
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T50382 id = "T50382"
    order = 381
    prerequisites = ["T50381"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Abelian varieties and complex tori (abelian-varieties), part 1 of 2. Role: contract. Items: `abelian-varieties.abelian-variety`, `abelian-varieties.to-group-objects`, `abelian-varieties.hom-group`, `abelian-varieties.isogeny`, `abelian-varieties.dual`, `abelian-varieties.polarization`, `abelian-varieties.siegel-moduli`, `abelian-varieties.torsion-and-tate`. The exported rows state the mathematics; the entries are in the category file [abelian-varieties](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/abelian-varieties.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 383: T50383
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
- [ ] T50383 id = "T50383"
    order = 382
    prerequisites = ["T50382"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Abelian varieties and complex tori (abelian-varieties), part 2 of 2. Role: contract. Items: `abelian-varieties.modular-abelian-variety`, `abelian-varieties.modular-homology`, `abelian-varieties.modular-l-series`. The exported rows state the mathematics; the entries are in the category file [abelian-varieties](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/abelian-varieties.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 384: T50384
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
- [ ] T50384 id = "T50384"
    order = 383
    prerequisites = ["T50383"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Algebraic curves (algebraic-curves). Role: contract. Items: `algebraic-curves.jacobian`, `algebraic-curves.jacobian-arithmetic`, `algebraic-curves.genus-two-endomorphisms`. The exported rows state the mathematics; the entries are in the category file [algebraic-curves](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/algebraic-curves.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.474: Stacks (1 of 2)
Deliverable: the obligation pages and the wire scenarios of 16 obligations of `algebraic-stacks`
Inspect: open `api/obligations/algebraic-stacks.descent-datum.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/algebraic-stacks.descent-datum/example.json` holds the request and the answer of the example: Line bundles by transition units
Acceptance: just test-push

### Unit 385: T50385
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50385 id = "T50385"
    order = 384
    prerequisites = ["dzackgarza/lean-categories#281:T50534"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.474. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.474, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 386: T50386
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T50386 id = "T50386"
    order = 385
    prerequisites = ["T50385"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Stacks (algebraic-stacks), part 1 of 2. Role: contract. Items: `algebraic-stacks.fibred-category`, `algebraic-stacks.descent-datum`, `algebraic-stacks.stack`, `algebraic-stacks.algebraic-space`, `algebraic-stacks.torsor`, `algebraic-stacks.square-zero-extension`, `algebraic-stacks.cotangent-complex`, `algebraic-stacks.stable-graph`. The exported rows state the mathematics; the entries are in the category file [algebraic-stacks](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/algebraic-stacks.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 387: T50387
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T50387 id = "T50387"
    order = 386
    prerequisites = ["T50386"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Stacks (algebraic-stacks), part 2 of 2. Role: contract. Items: `algebraic-stacks.two-fibre-product`, `algebraic-stacks.representable-morphism`, `algebraic-stacks.algebraic-stack`, `algebraic-stacks.atlas`, `algebraic-stacks.quotient-stack`, `algebraic-stacks.moduli-problem`, `algebraic-stacks.lifting-problem`, `algebraic-stacks.deformation-groupoid`. The exported rows state the mathematics; the entries are in the category file [algebraic-stacks](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/algebraic-stacks.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.475: Stacks (2 of 2); Berkovich analytic spaces over a nonarchimedean field (4 of 4); Elliptic curves (2 of 3); and 2 more categories
Deliverable: the obligation pages and the wire scenarios of 15 obligations of `algebraic-stacks`, `berkovich-spaces`, `elliptic-curves`, `brandt-modules` and `cryptographic-actions`
Inspect: open `api/obligations/algebraic-stacks.stable-curves.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/algebraic-stacks.stable-curves/example.json` holds the request and the answer of the example: M̄_{0,4} = ℙ¹ with 3 boundary points
Acceptance: just test-push

### Unit 388: T50388
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50388 id = "T50388"
    order = 387
    prerequisites = ["dzackgarza/lean-categories#281:T50536", "dzackgarza/lean-categories#281:T50540", "dzackgarza/lean-categories#281:T50541", "dzackgarza/lean-categories#281:T50542"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.475. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.475, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 389: T50389
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T50389 id = "T50389"
    order = 388
    prerequisites = ["T50388"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Stacks (algebraic-stacks). Role: contract. Items: `algebraic-stacks.stable-curves`, `algebraic-stacks.dual-graph`. The exported rows state the mathematics; the entries are in the category file [algebraic-stacks](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/algebraic-stacks.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 390: T50390
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T50390 id = "T50390"
    order = 389
    prerequisites = ["T50389"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Berkovich analytic spaces over a nonarchimedean field (berkovich-spaces). Role: contract. Items: `berkovich-spaces.reduction`. The exported rows state the mathematics; the entries are in the category file [berkovich-spaces](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/berkovich-spaces.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 391: T50391
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T50391 id = "T50391"
    order = 390
    prerequisites = ["T50390"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Elliptic curves (elliptic-curves), part 1 of 2. Role: contract. Items: `elliptic-curves.elliptic-curve`, `elliptic-curves.j-invariant`, `elliptic-curves.isogeny`, `elliptic-curves.endomorphisms`, `elliptic-curves.weil-pairing`, `elliptic-curves.mordell-weil`, `elliptic-curves.canonical-height`, `elliptic-curves.selmer`. The exported rows state the mathematics; the entries are in the category file [elliptic-curves](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/elliptic-curves.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 392: T50392
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T50392 id = "T50392"
    order = 391
    prerequisites = ["T50391"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Elliptic curves (elliptic-curves), part 2 of 2. Role: contract. Items: `elliptic-curves.modular-data`, `elliptic-curves.galois-representation`. The exported rows state the mathematics; the entries are in the category file [elliptic-curves](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/elliptic-curves.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 393: T50393
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T50393 id = "T50393"
    order = 392
    prerequisites = ["T50392"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Brandt modules and supersingular modules (brandt-modules). Role: contract. Items: `brandt-modules.supersingular`. The exported rows state the mathematics; the entries are in the category file [brandt-modules](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/brandt-modules.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 394: T50394
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T50394 id = "T50394"
    order = 393
    prerequisites = ["T50393"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Encryption maps and commuting actions (cryptographic-actions). Role: contract. Items: `cryptographic-actions.commuting-actions`. The exported rows state the mathematics; the entries are in the category file [cryptographic-actions](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/cryptographic-actions.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.476: Hodge structures
Deliverable: the obligation pages and the wire scenarios of 8 obligations of `hodge-structures`
Inspect: open `api/obligations/hodge-structures.mixed.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/hodge-structures.mixed/example.json` holds the request and the answer of the example: H¹ of a nodal cubic: weight 0
Acceptance: just test-push

### Unit 395: T50395
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50395 id = "T50395"
    order = 394
    prerequisites = ["dzackgarza/lean-categories#281:T50546"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.476. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.476, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 396: T50396
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T50396 id = "T50396"
    order = 395
    prerequisites = ["T50395"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Hodge structures (hodge-structures). Role: contract. Items: `hodge-structures.filtered-object`, `hodge-structures.pure`, `hodge-structures.mixed`, `hodge-structures.tensor`, `hodge-structures.polarization`, `hodge-structures.hodge-isometry`, `hodge-structures.hodge-classes`, `hodge-structures.mumford-tate`. The exported rows state the mathematics; the entries are in the category file [hodge-structures](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/hodge-structures.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.477: Smooth projective surfaces (1 of 2)
Deliverable: the obligation pages and the wire scenarios of 12 obligations of `algebraic-surfaces`
Inspect: open `api/obligations/algebraic-surfaces.surface.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/algebraic-surfaces.surface/example.json` holds the request and the answer of the example: K3: K² = 0, e = 24, τ = −16
Acceptance: just test-push

### Unit 397: T50397
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50397 id = "T50397"
    order = 396
    prerequisites = ["dzackgarza/lean-categories#281:T50550"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.477. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.477, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 398: T50398
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T50398 id = "T50398"
    order = 397
    prerequisites = ["T50397"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Smooth projective surfaces (algebraic-surfaces), part 1 of 2. Role: contract. Items: `algebraic-surfaces.surface`, `algebraic-surfaces.h2-lattice`, `algebraic-surfaces.neron-severi`, `algebraic-surfaces.hodge-decomposition`, `algebraic-surfaces.automorphism-isometry`, `algebraic-surfaces.blow-up`, `algebraic-surfaces.enriques-kodaira`, `algebraic-surfaces.elliptic-surface`. The exported rows state the mathematics; the entries are in the category file [algebraic-surfaces](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/algebraic-surfaces.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 399: T50399
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
- [ ] T50399 id = "T50399"
    order = 398
    prerequisites = ["T50398"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Smooth projective surfaces (algebraic-surfaces), part 2 of 2. Role: contract. Items: `algebraic-surfaces.mordell-weil-lattice`, `algebraic-surfaces.rational-double-points`, `algebraic-surfaces.looijenga-pair`, `algebraic-surfaces.corner-blow-up`. The exported rows state the mathematics; the entries are in the category file [algebraic-surfaces](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/algebraic-surfaces.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.478: Log pairs and stable pairs (1 of 2)
Deliverable: the obligation pages and the wire scenarios of 7 obligations of `log-pairs`
Inspect: open `api/obligations/log-pairs.singularity-class.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/log-pairs.singularity-class/example.json` holds the request and the answer of the example: Surfaces: klt = quotient singularities; (𝔸²,xy = 0) is dlt, not plt
Acceptance: just test-push

### Unit 400: T50400
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50400 id = "T50400"
    order = 399
    prerequisites = ["dzackgarza/lean-categories#281:T50553"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.478. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.478, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 401: T50401
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.75h
- [ ] T50401 id = "T50401"
    order = 400
    prerequisites = ["T50400"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Log pairs and stable pairs (log-pairs). Role: contract. Items: `log-pairs.pair`, `log-pairs.discrepancy`, `log-pairs.singularity-class`, `log-pairs.adjunction`, `log-pairs.stable-pair`, `log-pairs.stable-family`, `log-pairs.lc-threshold`. The exported rows state the mathematics; the entries are in the category file [log-pairs](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/log-pairs.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.479: Toric varieties (1 of 2); Graded algebras with the Kähler package (2 of 2)
Deliverable: the obligation pages and the wire scenarios of 14 obligations of `toric-varieties` and `kahler-package-algebras`
Inspect: open `api/obligations/toric-varieties.affine.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/toric-varieties.affine/example.json` holds the request and the answer of the example: cone{(1,0),(1,2)}: V(xz−y²) (dual cone monoid)
Acceptance: just test-push

### Unit 402: T50402
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50402 id = "T50402"
    order = 401
    prerequisites = ["dzackgarza/lean-categories#281:T50557", "dzackgarza/lean-categories#281:T50558"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.479. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.479, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 403: T50403
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T50403 id = "T50403"
    order = 402
    prerequisites = ["T50402"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Toric varieties (toric-varieties), part 1 of 2. Role: contract. Items: `toric-varieties.affine`, `toric-varieties.from-fan`, `toric-varieties.to-fans`, `toric-varieties.product-comparison`, `toric-varieties.orbits`, `toric-varieties.divisors`, `toric-varieties.cox-ring`, `toric-varieties.nef-cones`. The exported rows state the mathematics; the entries are in the category file [toric-varieties](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/toric-varieties.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 404: T50404
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.25h
- [ ] T50404 id = "T50404"
    order = 403
    prerequisites = ["T50403"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Toric varieties (toric-varieties), part 2 of 2. Role: contract. Items: `toric-varieties.chow-ring`, `toric-varieties.morphisms`, `toric-varieties.polytope-variety`, `toric-varieties.equivariant-bundles`, `toric-varieties.hypersurfaces`. The exported rows state the mathematics; the entries are in the category file [toric-varieties](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/toric-varieties.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 405: T50405
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T50405 id = "T50405"
    order = 404
    prerequisites = ["T50404"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Graded algebras with the Kähler package (kahler-package-algebras). Role: contract. Items: `kahler-package-algebras.instances`. The exported rows state the mathematics; the entries are in the category file [kahler-package-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/kahler-package-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.480: Vector bundles over spaces (1 of 2); Weierstrass equations (2 of 2)
Deliverable: the obligation pages and the wire scenarios of 8 obligations of `vector-bundles` and `weierstrass-curves`
Inspect: open `api/obligations/vector-bundles.bundle.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/vector-bundles.bundle/example.json` holds the request and the answer of the example: Möbius bundle on S¹: rank 1, nontrivial
Acceptance: just test-push

### Unit 406: T50406
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50406 id = "T50406"
    order = 405
    prerequisites = ["dzackgarza/lean-categories#281:T50561", "dzackgarza/lean-categories#281:T50562"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.480. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.480, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 407: T50407
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.5h
- [ ] T50407 id = "T50407"
    order = 406
    prerequisites = ["T50406"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Vector bundles over spaces (vector-bundles). Role: contract. Items: `vector-bundles.bundle`, `vector-bundles.cocycle`, `vector-bundles.to-base`, `vector-bundles.sections`, `vector-bundles.operations`, `vector-bundles.k-theory`. The exported rows state the mathematics; the entries are in the category file [vector-bundles](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/vector-bundles.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 408: T50408
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T50408 id = "T50408"
    order = 407
    prerequisites = ["T50407"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Weierstrass equations (weierstrass-curves). Role: contract. Items: `weierstrass-curves.to-elliptic-curves`, `weierstrass-curves.base-change-comparison`. The exported rows state the mathematics; the entries are in the category file [weierstrass-curves](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/weierstrass-curves.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.481: Abstract simplicial complexes (1 of 3)
Deliverable: the obligation pages and the wire scenarios of 16 obligations of `simplicial-complexes`
Inspect: open `api/obligations/simplicial-complexes.complex.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/simplicial-complexes.complex/example.json` holds the request and the answer of the example: 𝓕 = {12,23}: faces ∅,1,2,3,12,23
Acceptance: just test-push

### Unit 409: T50409
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50409 id = "T50409"
    order = 408
    prerequisites = ["dzackgarza/lean-categories#281:T50567"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.481. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.481, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 410: T50410
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T50410 id = "T50410"
    order = 409
    prerequisites = ["T50409"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Abstract simplicial complexes (simplicial-complexes), part 1 of 2. Role: contract. Items: `simplicial-complexes.complex`, `simplicial-complexes.to-vertices`, `simplicial-complexes.faces`, `simplicial-complexes.facets`, `simplicial-complexes.is-isomorphic`, `simplicial-complexes.dimension`, `simplicial-complexes.limits-colimits`, `simplicial-complexes.subcomplexes`. The exported rows state the mathematics; the entries are in the category file [simplicial-complexes](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/simplicial-complexes.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 411: T50411
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T50411 id = "T50411"
    order = 410
    prerequisites = ["T50410"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Abstract simplicial complexes (simplicial-complexes), part 2 of 2. Role: contract. Items: `simplicial-complexes.join`, `simplicial-complexes.one-skeleton`, `simplicial-complexes.realization`, `simplicial-complexes.ordered-product`, `simplicial-complexes.barycentric`, `simplicial-complexes.contiguity`, `simplicial-complexes.chains`, `simplicial-complexes.homology`. The exported rows state the mathematics; the entries are in the category file [simplicial-complexes](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/simplicial-complexes.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.482: Abstract simplicial complexes (2 of 3)
Deliverable: the obligation pages and the wire scenarios of 10 obligations of `simplicial-complexes`
Inspect: open `api/obligations/simplicial-complexes.cohomology-ring.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/simplicial-complexes.cohomology-ring/example.json` holds the request and the answer of the example: Torus: product of the two degree 1 generators spans H²
Acceptance: just test-push

### Unit 412: T50412
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50412 id = "T50412"
    order = 411
    prerequisites = ["dzackgarza/lean-categories#281:T50570"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.482. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.482, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 413: T50413
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T50413 id = "T50413"
    order = 412
    prerequisites = ["T50412"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Abstract simplicial complexes (simplicial-complexes), part 1 of 2. Role: contract. Items: `simplicial-complexes.cohomology-ring`, `simplicial-complexes.euler-characteristic`, `simplicial-complexes.is-connected`, `simplicial-complexes.alexander-dual`, `simplicial-complexes.combinatorial-decision`, `simplicial-complexes.discrete-morse`, `simplicial-complexes.stanley-reisner`, `simplicial-complexes.persistence`. The exported rows state the mathematics; the entries are in the category file [simplicial-complexes](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/simplicial-complexes.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 414: T50414
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T50414 id = "T50414"
    order = 413
    prerequisites = ["T50413"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Abstract simplicial complexes (simplicial-complexes), part 2 of 2. Role: contract. Items: `simplicial-complexes.surgery`, `simplicial-complexes.examples`. The exported rows state the mathematics; the entries are in the category file [simplicial-complexes](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/simplicial-complexes.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.483: Topological manifolds
Deliverable: the obligation pages and the wire scenarios of 13 obligations of `topological-manifolds`
Inspect: open `api/obligations/topological-manifolds.atlas.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/topological-manifolds.atlas/example.json` holds the request and the answer of the example: S^n: two stereographic charts, transition x ↦ x/|x|²
Acceptance: just test-push

### Unit 415: T50415
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50415 id = "T50415"
    order = 414
    prerequisites = ["dzackgarza/lean-categories#281:T50574"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.483. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.483, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 416: T50416
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T50416 id = "T50416"
    order = 415
    prerequisites = ["T50415"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Topological manifolds (topological-manifolds), part 1 of 2. Role: contract. Items: `topological-manifolds.atlas`, `topological-manifolds.forget`, `topological-manifolds.dimension`, `topological-manifolds.is-connected`, `topological-manifolds.functions`, `topological-manifolds.constructions`, `topological-manifolds.fundamental-group`, `topological-manifolds.coverings`. The exported rows state the mathematics; the entries are in the category file [topological-manifolds](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/topological-manifolds.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 417: T50417
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.25h
- [ ] T50417 id = "T50417"
    order = 416
    prerequisites = ["T50416"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Topological manifolds (topological-manifolds), part 2 of 2. Role: contract. Items: `topological-manifolds.orientation`, `topological-manifolds.intersection-form`, `topological-manifolds.surface-classification`, `topological-manifolds.submanifold`, `topological-manifolds.with-boundary`. The exported rows state the mathematics; the entries are in the category file [topological-manifolds](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/topological-manifolds.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.484: CW complexes (1 of 2); Abstract simplicial complexes (3 of 3)
Deliverable: the obligation pages and the wire scenarios of 12 obligations of `cw-complexes` and `simplicial-complexes`
Inspect: open `api/obligations/cw-complexes.forget.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/cw-complexes.forget/example.json` holds the request and the answer of the example: S¹ carries CW structures with n vertices and n edges for each n ≥ 1
Acceptance: just test-push

### Unit 418: T50418
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50418 id = "T50418"
    order = 417
    prerequisites = ["dzackgarza/lean-categories#281:T50578", "dzackgarza/lean-categories#281:T50579"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.484. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.484, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 419: T50419
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T50419 id = "T50419"
    order = 418
    prerequisites = ["T50418"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of CW complexes (cw-complexes), part 1 of 2. Role: contract. Items: `cw-complexes.complex`, `cw-complexes.forget`, `cw-complexes.cells`, `cw-complexes.dimension`, `cw-complexes.is-connected`, `cw-complexes.subcomplex-quotient`, `cw-complexes.product`, `cw-complexes.cellular-chains`. The exported rows state the mathematics; the entries are in the category file [cw-complexes](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/cw-complexes.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 420: T50420
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T50420 id = "T50420"
    order = 419
    prerequisites = ["T50419"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of CW complexes (cw-complexes), part 2 of 2. Role: contract. Items: `cw-complexes.regular`, `cw-complexes.cubical-complex`. The exported rows state the mathematics; the entries are in the category file [cw-complexes](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/cw-complexes.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 421: T50421
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T50421 id = "T50421"
    order = 420
    prerequisites = ["T50420"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Abstract simplicial complexes (simplicial-complexes). Role: contract. Items: `simplicial-complexes.fundamental-group`, `simplicial-complexes.moment-angle`. The exported rows state the mathematics; the entries are in the category file [simplicial-complexes](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/simplicial-complexes.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.485: Simplicial sets
Deliverable: the obligation pages and the wire scenarios of 15 obligations of `simplicial-sets`
Inspect: open `api/obligations/simplicial-sets.simplicial-set.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/simplicial-sets.simplicial-set/example.json` holds the request and the answer of the example: Δ^n has (n+1)-choose-(k+1) nondegenerate k-simplices
Acceptance: just test-push

### Unit 422: T50422
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50422 id = "T50422"
    order = 421
    prerequisites = ["dzackgarza/lean-categories#281:T50584"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.485. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.485, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 423: T50423
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T50423 id = "T50423"
    order = 422
    prerequisites = ["T50422"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Simplicial sets (simplicial-sets), part 1 of 2. Role: contract. Items: `simplicial-sets.simplicial-set`, `simplicial-sets.from-nondegenerate`, `simplicial-sets.homset`, `simplicial-sets.limits-colimits`, `simplicial-sets.mapping-space`, `simplicial-sets.skeleton`, `simplicial-sets.nerve`, `simplicial-sets.realization`. The exported rows state the mathematics; the entries are in the category file [simplicial-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/simplicial-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 424: T50424
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.75h
- [ ] T50424 id = "T50424"
    order = 423
    prerequisites = ["T50423"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Simplicial sets (simplicial-sets), part 2 of 2. Role: contract. Items: `simplicial-sets.kan`, `simplicial-sets.homotopy`, `simplicial-sets.chains`, `simplicial-sets.from-ordered-complex`, `simplicial-sets.eilenberg-zilber`, `simplicial-sets.constructions`, `simplicial-sets.examples`. The exported rows state the mathematics; the entries are in the category file [simplicial-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/simplicial-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.486: Pointed simplicial sets; CW complexes (2 of 2)
Deliverable: the obligation pages and the wire scenarios of 13 obligations of `pointed-simplicial-sets` and `cw-complexes`
Inspect: open `api/obligations/pointed-simplicial-sets.set-base-point.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/pointed-simplicial-sets.set-base-point/example.json` holds the request and the answer of the example: Δ¹ has 2 base points, not isomorphic as pointed objects
Acceptance: just test-push

### Unit 425: T50425
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50425 id = "T50425"
    order = 424
    prerequisites = ["dzackgarza/lean-categories#281:T50589", "dzackgarza/lean-categories#281:T50590"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.486. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.486, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 426: T50426
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T50426 id = "T50426"
    order = 425
    prerequisites = ["T50425"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Pointed simplicial sets (pointed-simplicial-sets), part 1 of 2. Role: contract. Items: `pointed-simplicial-sets.set-base-point`, `pointed-simplicial-sets.forget`, `pointed-simplicial-sets.limits-colimits`, `pointed-simplicial-sets.smash`, `pointed-simplicial-sets.fat-wedge`, `pointed-simplicial-sets.suspension-loop`, `pointed-simplicial-sets.homotopy-groups`, `pointed-simplicial-sets.is-simply-connected`. The exported rows state the mathematics; the entries are in the category file [pointed-simplicial-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/pointed-simplicial-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 427: T50427
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
- [ ] T50427 id = "T50427"
    order = 426
    prerequisites = ["T50426"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Pointed simplicial sets (pointed-simplicial-sets), part 2 of 2. Role: contract. Items: `pointed-simplicial-sets.hurewicz`, `pointed-simplicial-sets.connectivity`, `pointed-simplicial-sets.covers`, `pointed-simplicial-sets.twisted-chains`. The exported rows state the mathematics; the entries are in the category file [pointed-simplicial-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/pointed-simplicial-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 428: T50428
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T50428 id = "T50428"
    order = 427
    prerequisites = ["T50427"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of CW complexes (cw-complexes). Role: contract. Items: `cw-complexes.delta-complex`. The exported rows state the mathematics; the entries are in the category file [cw-complexes](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/cw-complexes.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.487: Differentiable (1 of 2)
Deliverable: the obligation pages and the wire scenarios of 17 obligations of `smooth-manifolds`
Inspect: open `api/obligations/smooth-manifolds.atlas.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/smooth-manifolds.atlas/example.json` holds the request and the answer of the example: ℝ with chart x³ is a different structure, diffeomorphic to the standard one
Acceptance: just test-push

### Unit 429: T50429
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50429 id = "T50429"
    order = 428
    prerequisites = ["dzackgarza/lean-categories#281:T50595"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.487. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.487, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 430: T50430
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T50430 id = "T50430"
    order = 429
    prerequisites = ["T50429"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Differentiable (smooth-manifolds), part 1 of 3. Role: contract. Items: `smooth-manifolds.atlas`, `smooth-manifolds.forget`, `smooth-manifolds.regularity`, `smooth-manifolds.tangent-bundle`, `smooth-manifolds.smooth-map`, `smooth-manifolds.function-algebra`, `smooth-manifolds.vector-fields`, `smooth-manifolds.flow`. The exported rows state the mathematics; the entries are in the category file [smooth-manifolds](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/smooth-manifolds.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 431: T50431
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T50431 id = "T50431"
    order = 430
    prerequisites = ["T50430"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Differentiable (smooth-manifolds), part 2 of 3. Role: contract. Items: `smooth-manifolds.frames`, `smooth-manifolds.tensor-fields`, `smooth-manifolds.lie-derivative`, `smooth-manifolds.differential-forms`, `smooth-manifolds.de-rham`, `smooth-manifolds.integration`, `smooth-manifolds.multivector-fields`, `smooth-manifolds.symplectic-form`. The exported rows state the mathematics; the entries are in the category file [smooth-manifolds](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/smooth-manifolds.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 432: T50432
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T50432 id = "T50432"
    order = 431
    prerequisites = ["T50431"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Differentiable (smooth-manifolds), part 3 of 3. Role: contract. Items: `smooth-manifolds.submanifolds`. The exported rows state the mathematics; the entries are in the category file [smooth-manifolds](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/smooth-manifolds.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.488: Lie groups; Differentiable (2 of 2); Point configurations (2 of 2)
Deliverable: the obligation pages and the wire scenarios of 15 obligations of `lie-groups`, `smooth-manifolds` and `point-configurations`
Inspect: open `api/obligations/lie-groups.lie-group.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/lie-groups.lie-group/example.json` holds the request and the answer of the example: GL_n(ℝ), O(p,q), T^n
Acceptance: just test-push

### Unit 433: T50433
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50433 id = "T50433"
    order = 432
    prerequisites = ["dzackgarza/lean-categories#281:T50600", "dzackgarza/lean-categories#281:T50601"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.488. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.488, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 434: T50434
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T50434 id = "T50434"
    order = 433
    prerequisites = ["T50433"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Lie groups (lie-groups), part 1 of 2. Role: contract. Items: `lie-groups.lie-group`, `lie-groups.forget`, `lie-groups.lie-algebra`, `lie-groups.invariant-fields`, `lie-groups.exponential`, `lie-groups.adjoint`, `lie-groups.smooth-action`, `lie-groups.haar-measure`. The exported rows state the mathematics; the entries are in the category file [lie-groups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/lie-groups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 435: T50435
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
- [ ] T50435 id = "T50435"
    order = 434
    prerequisites = ["T50434"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Lie groups (lie-groups), part 2 of 2. Role: contract. Items: `lie-groups.compact-classification`, `lie-groups.universal-cover`, `lie-groups.indefinite-orthogonal`. The exported rows state the mathematics; the entries are in the category file [lie-groups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/lie-groups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 436: T50436
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T50436 id = "T50436"
    order = 435
    prerequisites = ["T50435"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Differentiable (smooth-manifolds). Role: contract. Items: `smooth-manifolds.quotient`. The exported rows state the mathematics; the entries are in the category file [smooth-manifolds](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/smooth-manifolds.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 437: T50437
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
- [ ] T50437 id = "T50437"
    order = 436
    prerequisites = ["T50436"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Point configurations (point-configurations). Role: contract. Items: `point-configurations.triangulations`, `point-configurations.regular`, `point-configurations.secondary-fan`. The exported rows state the mathematics; the entries are in the category file [point-configurations](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/point-configurations.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.489: Open subsets of real vector spaces and smooth maps (2 of 2); Continuous optimization problems; Planar domains and conformal maps; and 2 more categories
Deliverable: the obligation pages and the wire scenarios of 14 obligations of `smooth-maps`, `optimization-problems`, `planar-domains`, `quadrature-and-approximation` and `toric-varieties`
Inspect: open `api/obligations/smooth-maps.extrema.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/smooth-maps.extrema/example.json` holds the request and the answer of the example: x²−2x has minimum −1 at 1
Acceptance: just test-push

### Unit 438: T50438
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50438 id = "T50438"
    order = 437
    prerequisites = ["dzackgarza/lean-categories#281:T50607", "dzackgarza/lean-categories#281:T50608", "dzackgarza/lean-categories#281:T50609"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.489. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.489, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 439: T50439
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.25h
- [ ] T50439 id = "T50439"
    order = 438
    prerequisites = ["T50438"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Open subsets of real vector spaces and smooth maps (smooth-maps). Role: contract. Items: `smooth-maps.products`, `smooth-maps.roots-and-absolute-value`, `smooth-maps.complex-coordinates`, `smooth-maps.extrema`, `smooth-maps.polynomial-maps`. The exported rows state the mathematics; the entries are in the category file [smooth-maps](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/smooth-maps.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 440: T50440
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
- [ ] T50440 id = "T50440"
    order = 439
    prerequisites = ["T50439"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Continuous optimization problems (optimization-problems). Role: contract. Items: `optimization-problems.minimum`, `optimization-problems.one-variable`, `optimization-problems.unconstrained`, `optimization-problems.constrained`. The exported rows state the mathematics; the entries are in the category file [optimization-problems](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/optimization-problems.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 441: T50441
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
- [ ] T50441 id = "T50441"
    order = 440
    prerequisites = ["T50440"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Planar domains and conformal maps (planar-domains). Role: contract. Items: `planar-domains.riemann-map`, `planar-domains.inverse-riemann-map`, `planar-domains.automorphisms`. The exported rows state the mathematics; the entries are in the category file [planar-domains](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/planar-domains.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 442: T50442
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T50442 id = "T50442"
    order = 441
    prerequisites = ["T50441"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Interpolation (quadrature-and-approximation). Role: contract. Items: `quadrature-and-approximation.curve-fitting`. The exported rows state the mathematics; the entries are in the category file [quadrature-and-approximation](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/quadrature-and-approximation.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 443: T50443
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T50443 id = "T50443"
    order = 442
    prerequisites = ["T50442"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Toric varieties (toric-varieties). Role: contract. Items: `toric-varieties.cohomology`. The exported rows state the mathematics; the entries are in the category file [toric-varieties](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/toric-varieties.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.490: Vector bundles over spaces (2 of 2)
Deliverable: the obligation pages and the wire scenarios of 7 obligations of `vector-bundles`
Inspect: open `api/obligations/vector-bundles.regularity.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/vector-bundles.regularity/example.json` holds the request and the answer of the example: Tangent bundle of a smooth manifold
Acceptance: just test-push

### Unit 444: T50444
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50444 id = "T50444"
    order = 443
    prerequisites = ["dzackgarza/lean-categories#281:T50611"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.490. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.490, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 445: T50445
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.75h
- [ ] T50445 id = "T50445"
    order = 444
    prerequisites = ["T50444"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Vector bundles over spaces (vector-bundles). Role: contract. Items: `vector-bundles.regularity`, `vector-bundles.frame-bundle`, `vector-bundles.metric`, `vector-bundles.connection`, `vector-bundles.characteristic-classes`, `vector-bundles.is-trivial`, `vector-bundles.flat-connection`. The exported rows state the mathematics; the entries are in the category file [vector-bundles](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/vector-bundles.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.491: Pseudo-Riemannian manifolds and submanifolds
Deliverable: the obligation pages and the wire scenarios of 17 obligations of `riemannian-manifolds`
Inspect: open `api/obligations/riemannian-manifolds.metric.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/riemannian-manifolds.metric/example.json` holds the request and the answer of the example: dr²+r²dφ² is the flat metric
Acceptance: just test-push

### Unit 446: T50446
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50446 id = "T50446"
    order = 445
    prerequisites = ["dzackgarza/lean-categories#281:T50617"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.491. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.491, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 447: T50447
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T50447 id = "T50447"
    order = 446
    prerequisites = ["T50446"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Pseudo-Riemannian manifolds and submanifolds (riemannian-manifolds), part 1 of 3. Role: contract. Items: `riemannian-manifolds.metric`, `riemannian-manifolds.to-smooth`, `riemannian-manifolds.to-metric-spaces`, `riemannian-manifolds.musical`, `riemannian-manifolds.affine-connection`, `riemannian-manifolds.levi-civita`, `riemannian-manifolds.geodesics`, `riemannian-manifolds.curvature`. The exported rows state the mathematics; the entries are in the category file [riemannian-manifolds](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/riemannian-manifolds.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 448: T50448
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T50448 id = "T50448"
    order = 447
    prerequisites = ["T50447"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Pseudo-Riemannian manifolds and submanifolds (riemannian-manifolds), part 2 of 3. Role: contract. Items: `riemannian-manifolds.volume-hodge`, `riemannian-manifolds.vector-calculus`, `riemannian-manifolds.euclidean-space`, `riemannian-manifolds.submanifold-geometry`, `riemannian-manifolds.foliation-slicing`, `riemannian-manifolds.degenerate-metric`, `riemannian-manifolds.parametrized-surface`, `riemannian-manifolds.surface-library`. The exported rows state the mathematics; the entries are in the category file [riemannian-manifolds](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/riemannian-manifolds.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 449: T50449
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T50449 id = "T50449"
    order = 448
    prerequisites = ["T50448"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Pseudo-Riemannian manifolds and submanifolds (riemannian-manifolds), part 3 of 3. Role: contract. Items: `riemannian-manifolds.gauss-bonnet`. The exported rows state the mathematics; the entries are in the category file [riemannian-manifolds](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/riemannian-manifolds.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.492: Complex and almost complex manifolds; Abelian varieties and complex tori (2 of 2); Algebraic curves (3 of 3); and 2 more categories
Deliverable: the obligation pages and the wire scenarios of 17 obligations of `complex-manifolds`, `algebraic-varieties`, `abelian-varieties`, `algebraic-curves` and `elliptic-curves`
Inspect: open `api/obligations/complex-manifolds.to-smooth.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/complex-manifolds.to-smooth/example.json` holds the request and the answer of the example: All elliptic curves over ℂ map to T²
Acceptance: just test-push

### Unit 450: T50450
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50450 id = "T50450"
    order = 449
    prerequisites = ["dzackgarza/lean-categories#281:T50621", "dzackgarza/lean-categories#281:T50624", "dzackgarza/lean-categories#281:T50625"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.492. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.492, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 451: T50451
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T50451 id = "T50451"
    order = 450
    prerequisites = ["T50450"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Complex and almost complex manifolds (complex-manifolds), part 1 of 2. Role: contract. Items: `complex-manifolds.atlas`, `complex-manifolds.to-smooth`, `complex-manifolds.almost-complex-structure`, `complex-manifolds.to-almost-complex`, `complex-manifolds.quotient`, `complex-manifolds.holomorphic-functions`, `complex-manifolds.analytification`, `complex-manifolds.dolbeault`. The exported rows state the mathematics; the entries are in the category file [complex-manifolds](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/complex-manifolds.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 452: T50452
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
- [ ] T50452 id = "T50452"
    order = 451
    prerequisites = ["T50451"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Complex and almost complex manifolds (complex-manifolds), part 2 of 2. Role: contract. Items: `complex-manifolds.kahler`, `complex-manifolds.kodaira-embedding`, `complex-manifolds.uniformization`. The exported rows state the mathematics; the entries are in the category file [complex-manifolds](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/complex-manifolds.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 453: T50453
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T50453 id = "T50453"
    order = 452
    prerequisites = ["T50452"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Varieties over a field (algebraic-varieties). Role: contract. Items: `algebraic-varieties.analytification`. The exported rows state the mathematics; the entries are in the category file [algebraic-varieties](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/algebraic-varieties.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 454: T50454
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T50454 id = "T50454"
    order = 453
    prerequisites = ["T50453"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Abelian varieties and complex tori (abelian-varieties). Role: contract. Items: `abelian-varieties.complex-torus`, `abelian-varieties.torus-comparison`. The exported rows state the mathematics; the entries are in the category file [abelian-varieties](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/abelian-varieties.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 455: T50455
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T50455 id = "T50455"
    order = 454
    prerequisites = ["T50454"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Algebraic curves (algebraic-curves). Role: contract. Items: `algebraic-curves.riemann-surface`, `algebraic-curves.zariski-van-kampen`. The exported rows state the mathematics; the entries are in the category file [algebraic-curves](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/algebraic-curves.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 456: T50456
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T50456 id = "T50456"
    order = 455
    prerequisites = ["T50455"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Elliptic curves (elliptic-curves). Role: contract. Items: `elliptic-curves.uniformization`. The exported rows state the mathematics; the entries are in the category file [elliptic-curves](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/elliptic-curves.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.493: Hyperbolic 3-manifolds and orbifolds; Hyperbolic spaces (2 of 2); Link diagrams (1 of 2)
Deliverable: the obligation pages and the wire scenarios of 15 obligations of `hyperbolic-manifolds`, `hyperbolic-spaces` and `link-diagrams`
Inspect: open `api/obligations/hyperbolic-manifolds.to-riemannian.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/hyperbolic-manifolds.to-riemannian/example.json` holds the request and the answer of the example: H²/Γ(2): sphere with 3 cusps
Acceptance: just test-push

### Unit 457: T50457
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50457 id = "T50457"
    order = 456
    prerequisites = ["dzackgarza/lean-categories#281:T50628", "dzackgarza/lean-categories#281:T50629", "dzackgarza/lean-categories#281:T50631"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.493. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.493, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 458: T50458
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T50458 id = "T50458"
    order = 457
    prerequisites = ["T50457"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Hyperbolic 3-manifolds and orbifolds (hyperbolic-manifolds). Role: contract. Items: `hyperbolic-manifolds.to-riemannian`, `hyperbolic-manifolds.ideal-triangulation`, `hyperbolic-manifolds.mostow-rigidity`, `hyperbolic-manifolds.volume`, `hyperbolic-manifolds.cusps`, `hyperbolic-manifolds.dehn-filling`, `hyperbolic-manifolds.arithmetic-invariants`, `hyperbolic-manifolds.isometry-and-spectrum`. The exported rows state the mathematics; the entries are in the category file [hyperbolic-manifolds](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/hyperbolic-manifolds.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 459: T50459
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T50459 id = "T50459"
    order = 458
    prerequisites = ["T50458"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Hyperbolic spaces (hyperbolic-spaces). Role: contract. Items: `hyperbolic-spaces.to-riemannian`. The exported rows state the mathematics; the entries are in the category file [hyperbolic-spaces](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/hyperbolic-spaces.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 460: T50460
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.5h
- [ ] T50460 id = "T50460"
    order = 459
    prerequisites = ["T50459"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Link diagrams (link-diagrams). Role: contract. Items: `link-diagrams.pd-code`, `link-diagrams.codes`, `link-diagrams.crossing-data`, `link-diagrams.seifert-matrix`, `link-diagrams.goeritz`, `link-diagrams.colorings`. The exported rows state the mathematics; the entries are in the category file [link-diagrams](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/link-diagrams.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.494: Knots and links in the 3-sphere (1 of 2); Link diagrams (2 of 2)
Deliverable: the obligation pages and the wire scenarios of 14 obligations of `knots-links` and `link-diagrams`
Inspect: open `api/obligations/knots-links.link.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/knots-links.link/example.json` holds the request and the answer of the example: x² = y³ in ℂ²: trefoil
Acceptance: just test-push

### Unit 461: T50461
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50461 id = "T50461"
    order = 460
    prerequisites = ["dzackgarza/lean-categories#281:T50634", "dzackgarza/lean-categories#281:T50635"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.494. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.494, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 462: T50462
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T50462 id = "T50462"
    order = 461
    prerequisites = ["T50461"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Knots and links in the 3-sphere (knots-links), part 1 of 2. Role: contract. Items: `knots-links.link`, `knots-links.complement`, `knots-links.linking-matrix`, `knots-links.surgery`, `knots-links.alexander-polynomial`, `knots-links.signatures`, `knots-links.genus`, `knots-links.knot-floer`. The exported rows state the mathematics; the entries are in the category file [knots-links](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/knots-links.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 463: T50463
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T50463 id = "T50463"
    order = 462
    prerequisites = ["T50462"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Knots and links in the 3-sphere (knots-links), part 2 of 2. Role: contract. Items: `knots-links.symmetry-and-chirality`, `knots-links.cyclic-branched-cover`. The exported rows state the mathematics; the entries are in the category file [knots-links](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/knots-links.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 464: T50464
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
- [ ] T50464 id = "T50464"
    order = 463
    prerequisites = ["T50463"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Link diagrams (link-diagrams). Role: contract. Items: `link-diagrams.to-links`, `link-diagrams.operations`, `link-diagrams.braid-closure`, `link-diagrams.table`. The exported rows state the mathematics; the entries are in the category file [link-diagrams](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/link-diagrams.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.495: Knots and links in the 3-sphere (2 of 2)
Deliverable: the obligation pages and the wire scenarios of 7 obligations of `knots-links`
Inspect: open `api/obligations/knots-links.jones-polynomial.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/knots-links.jones-polynomial/example.json` holds the request and the answer of the example: Right trefoil t+t³−t⁴
Acceptance: just test-push

### Unit 465: T50465
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50465 id = "T50465"
    order = 464
    prerequisites = ["dzackgarza/lean-categories#281:T50637"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.495. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.495, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 466: T50466
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.75h
- [ ] T50466 id = "T50466"
    order = 465
    prerequisites = ["T50465"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Knots and links in the 3-sphere (knots-links). Role: contract. Items: `knots-links.jones-polynomial`, `knots-links.homfly-kauffman`, `knots-links.khovanov-homology`, `knots-links.is-isotopic`, `knots-links.prime-decomposition`, `knots-links.minimal-numbers`, `knots-links.concordance`. The exported rows state the mathematics; the entries are in the category file [knots-links](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/knots-links.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.496: Period domains of type IV
Deliverable: the obligation pages and the wire scenarios of 14 obligations of `period-domains`
Inspect: open `api/obligations/period-domains.domain.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/period-domains.domain/example.json` holds the request and the answer of the example: n = 1, T = U⊥⟨2⟩: two half planes
Acceptance: just test-push

### Unit 467: T50467
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50467 id = "T50467"
    order = 466
    prerequisites = ["dzackgarza/lean-categories#281:T50642"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.496. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.496, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 468: T50468
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T50468 id = "T50468"
    order = 467
    prerequisites = ["T50467"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Period domains of type IV (period-domains), part 1 of 2. Role: contract. Items: `period-domains.domain`, `period-domains.group-action`, `period-domains.tube-model`, `period-domains.arithmetic-subgroup`, `period-domains.quotient-stack`, `period-domains.heegner-divisor`, `period-domains.cusps`, `period-domains.modular-forms`. The exported rows state the mathematics; the entries are in the category file [period-domains](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/period-domains.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 469: T50469
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.5h
- [ ] T50469 id = "T50469"
    order = 468
    prerequisites = ["T50468"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Period domains of type IV (period-domains), part 2 of 2. Role: contract. Items: `period-domains.baily-borel`, `period-domains.toroidal-datum`, `period-domains.semitoroidal`, `period-domains.local-system`, `period-domains.variation`, `period-domains.period-map`. The exported rows state the mathematics; the entries are in the category file [period-domains](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/period-domains.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v5.497: Smooth projective surfaces (2 of 2); Log pairs and stable pairs (2 of 2)
Deliverable: the obligation pages and the wire scenarios of 8 obligations of `algebraic-surfaces` and `log-pairs`
Inspect: open `api/obligations/algebraic-surfaces.k3.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/algebraic-surfaces.k3/example.json` holds the request and the answer of the example: Double plane branched on a smooth sextic: d = 1
Acceptance: just test-push

### Unit 470: T50470
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T50470 id = "T50470"
    order = 469
    prerequisites = ["dzackgarza/lean-categories#281:T50645"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v5.497. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 018 v5.497, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 471: T50471
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.75h
- [ ] T50471 id = "T50471"
    order = 470
    prerequisites = ["T50470"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Smooth projective surfaces (algebraic-surfaces). Role: contract. Items: `algebraic-surfaces.k3`, `algebraic-surfaces.k3-automorphisms`, `algebraic-surfaces.enriques`, `algebraic-surfaces.coble-surface`, `algebraic-surfaces.kulikov-degeneration`, `algebraic-surfaces.monodromy`, `algebraic-surfaces.integral-affine-dual-complex`. The exported rows state the mathematics; the entries are in the category file [algebraic-surfaces](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/algebraic-surfaces.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 472: T50472
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T50472 id = "T50472"
    order = 471
    prerequisites = ["T50471"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Log pairs and stable pairs (log-pairs). Role: contract. Items: `log-pairs.ksba-moduli`. The exported rows state the mathematics; the entries are in the category file [log-pairs](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/log-pairs.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

<!-- itree-task-document:v1:end -->
