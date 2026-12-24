# Tasks for [Version 4: contract of forms, lattices and research computations](https://github.com/dzackgarza/lean-cas-dsl-leaf-contracts/issues/22)

The tasks below are the authority for the work of this feature. The first list was produced by `scripts/plan_versions.py` of cas-dsl from the category catalogue. Boxes and evidence are changed by the workflow only; ids are never reused. The [roadmap](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/roadmap.md) lists the milestones of all versions, and [plan/milestones.tsv](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/plan/milestones.tsv) has one row for each milestone with its title, its features and its task counts. The repository is pushed after the last task of each `## Milestone` section, when `just test-push` has passed, and at no other point.

<!-- itree-task-document:v1:start -->
## Milestone v4.3: Bilinear forms with variable value module (1 of 2)
Deliverable: the obligation pages and the wire scenarios of 16 obligations of `031-bil-wform`
Inspect: open `api/obligations/031.formed.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/031.formed/example.json` holds the request and the answer of the example: formed(ℤ, ℤ, xy) has b(2,3) = 6
Acceptance: just test-push

### Unit 1: T40001
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T40001 id = "T40001"
    order = 0
    prerequisites = ["dzackgarza/lean-categories#280:T40006"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v4.3. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 017 v4.3, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 2: T40002
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T40002 id = "T40002"
    order = 1
    prerequisites = ["T40001"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Bilinear forms with variable value module (031-bil-wform), part 1 of 2. Role: contract. Items: `031.formed`, `031.hom`, `031.isomorphism`, `031.value-only`, `031.zero-form`, `031.free-form`, `031.pairing`, `031.left-adjoint-map`. The exported rows state the mathematics; the entries are in the category file [031-bil-wform](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/031-bil-wform.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 3: T40003
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T40003 id = "T40003"
    order = 2
    prerequisites = ["T40002"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Bilinear forms with variable value module (031-bil-wform), part 2 of 2. Role: contract. Items: `031.transpose`, `031.left-radical`, `031.left-defect`, `031.nondegenerate`, `031.perfect`, `031.change-value`, `031.base-change`, `031.limit`. The exported rows state the mathematics; the entries are in the category file [031-bil-wform](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/031-bil-wform.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v4.4: Bilinear forms with variable value module (2 of 2); Bilinear forms with fixed value module (1 of 2)
Deliverable: the obligation pages and the wire scenarios of 13 obligations of `031-bil-wform` and `032-bilin-module`
Inspect: open `api/obligations/031.colimit.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/031.colimit/example.json` holds the request and the answer of the example: The coproduct of (M,W,b), (M',W',b') has value W ⊕ W' ⊕ (M⊗M') ⊕ (M'⊗M)
Acceptance: just test-push

### Unit 4: T40004
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T40004 id = "T40004"
    order = 3
    prerequisites = ["dzackgarza/lean-categories#280:T40008", "dzackgarza/lean-categories#280:T40013"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v4.4. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 017 v4.4, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 5: T40005
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
- [ ] T40005 id = "T40005"
    order = 4
    prerequisites = ["T40004"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Bilinear forms with variable value module (031-bil-wform). Role: contract. Items: `031.colimit`, `031.cokernel`, `031.tensor`. The exported rows state the mathematics; the entries are in the category file [031-bil-wform](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/031-bil-wform.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 6: T40006
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T40006 id = "T40006"
    order = 5
    prerequisites = ["T40005"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Bilinear forms with fixed value module (032-bilin-module), part 1 of 2. Role: contract. Items: `032.form`, `032.hom`, `032.restriction`, `032.symmetric`, `032.alternating`, `032.reflexive`, `032.orthogonal-sum`, `032.rational-diagonal`. The exported rows state the mathematics; the entries are in the category file [032-bilin-module](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/032-bilin-module.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 7: T40007
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T40007 id = "T40007"
    order = 6
    prerequisites = ["T40006"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Bilinear forms with fixed value module (032-bilin-module), part 2 of 2. Role: contract. Items: `032.orthogonal-complement`, `032.change-value`. The exported rows state the mathematics; the entries are in the category file [032-bilin-module](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/032-bilin-module.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v4.5: Bilinear forms with fixed value module (2 of 2)
Deliverable: the obligation pages and the wire scenarios of 16 obligations of `032-bilin-module`
Inspect: open `api/obligations/032.base-change.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/032.base-change/example.json` holds the request and the answer of the example: ⟨2⟩ over ℤ becomes ⟨2⟩ over ℚ, isometric there to ⟨8⟩
Acceptance: just test-push

### Unit 8: T40008
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T40008 id = "T40008"
    order = 7
    prerequisites = ["dzackgarza/lean-categories#280:T40019"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v4.5. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 017 v4.5, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 9: T40009
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T40009 id = "T40009"
    order = 8
    prerequisites = ["T40008"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Bilinear forms with fixed value module (032-bilin-module), part 1 of 2. Role: contract. Items: `032.base-change`, `032.pulled-back`, `032.quotient-descent`, `032.connected-limits`, `032.filtered-colimit`, `032.isometric`, `032.isometry-group`, `032.similitude`. The exported rows state the mathematics; the entries are in the category file [032-bilin-module](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/032-bilin-module.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 10: T40010
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T40010 id = "T40010"
    order = 9
    prerequisites = ["T40009"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Bilinear forms with fixed value module (032-bilin-module), part 2 of 2. Role: contract. Items: `032.adjoint-endomorphism`, `032.riesz-element`, `032.dual-form`, `032.hyperbolic`, `032.metabolic`, `032.exterior-power-form`, `032.gram-point`, `032.orthogonal-family`. The exported rows state the mathematics; the entries are in the category file [032-bilin-module](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/032-bilin-module.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v4.6: Arrows of fixed-value bilinear forms; Sesquilinear and hermitian forms over rings with involution (1 of 2)
Deliverable: the obligation pages and the wire scenarios of 9 obligations of `033-arrows-bilin-module` and `sesquilinear-forms`
Inspect: open `api/obligations/033.arrow.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/033.arrow/example.json` holds the request and the answer of the example: Every f has the morphism (id_B,f): id_B → f
Acceptance: just test-push

### Unit 11: T40011
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T40011 id = "T40011"
    order = 10
    prerequisites = ["dzackgarza/lean-categories#280:T40023", "dzackgarza/lean-categories#280:T40026"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v4.6. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 017 v4.6, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 12: T40012
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
- [ ] T40012 id = "T40012"
    order = 11
    prerequisites = ["T40011"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Arrows of fixed-value bilinear forms (033-arrows-bilin-module). Role: contract. Items: `033.arrow`, `033.lift-mono`, `033.image-factorization`, `033.lift-transport`. The exported rows state the mathematics; the entries are in the category file [033-arrows-bilin-module](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/033-arrows-bilin-module.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 13: T40013
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.25h
- [ ] T40013 id = "T40013"
    order = 12
    prerequisites = ["T40012"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Sesquilinear and hermitian forms over rings with involution (sesquilinear-forms). Role: contract. Items: `sesquilinear-forms.form`, `sesquilinear-forms.hermitian`, `sesquilinear-forms.trace-form`, `sesquilinear-forms.unitary-group`, `sesquilinear-forms.adjoint-involution`. The exported rows state the mathematics; the entries are in the category file [sesquilinear-forms](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/sesquilinear-forms.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v4.7: Modules with alternating forms (1 of 2)
Deliverable: the obligation pages and the wire scenarios of 4 obligations of `symplectic-modules`
Inspect: open `api/obligations/symplectic-modules.symplectic-basis.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/symplectic-modules.symplectic-basis/example.json` holds the request and the answer of the example: [[0,2],[−2,0]]⊥[[0,3],[−3,0]] has type (1,6)
Acceptance: just test-push

### Unit 14: T40014
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T40014 id = "T40014"
    order = 13
    prerequisites = ["dzackgarza/lean-categories#280:T40028"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v4.7. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 017 v4.7, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 15: T40015
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
- [ ] T40015 id = "T40015"
    order = 14
    prerequisites = ["T40014"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Modules with alternating forms (symplectic-modules). Role: contract. Items: `symplectic-modules.form`, `symplectic-modules.symplectic-basis`, `symplectic-modules.sp-group`, `symplectic-modules.pfaffian`. The exported rows state the mathematics; the entries are in the category file [symplectic-modules](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/symplectic-modules.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v4.8: Quadratic modules with values in a module (1 of 2)
Deliverable: the obligation pages and the wire scenarios of 17 obligations of `quadratic-modules`
Inspect: open `api/obligations/quadratic-modules.quadratic-map.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/quadratic-modules.quadratic-map/example.json` holds the request and the answer of the example: q(x,y) = xy on ℤ² has b_q(e_1,e_2) = 1
Acceptance: just test-push

### Unit 16: T40016
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T40016 id = "T40016"
    order = 15
    prerequisites = ["dzackgarza/lean-categories#280:T40034"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v4.8. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 017 v4.8, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 17: T40017
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T40017 id = "T40017"
    order = 16
    prerequisites = ["T40016"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Quadratic modules with values in a module (quadratic-modules), part 1 of 3. Role: contract. Items: `quadratic-modules.quadratic-map`, `quadratic-modules.forget`, `quadratic-modules.representing-module`, `quadratic-modules.polar`, `quadratic-modules.diagonal`, `quadratic-modules.polar-image`, `quadratic-modules.quadratic-refinement`, `quadratic-modules.orthogonal-sum`. The exported rows state the mathematics; the entries are in the category file [quadratic-modules](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/quadratic-modules.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 18: T40018
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T40018 id = "T40018"
    order = 17
    prerequisites = ["T40017"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Quadratic modules with values in a module (quadratic-modules), part 2 of 3. Role: contract. Items: `quadratic-modules.base-change`, `quadratic-modules.change-value`, `quadratic-modules.tensor`, `quadratic-modules.radical`, `quadratic-modules.regular`, `quadratic-modules.isotropic`, `quadratic-modules.hyperbolic`, `quadratic-modules.isometry-group`. The exported rows state the mathematics; the entries are in the category file [quadratic-modules](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/quadratic-modules.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 19: T40019
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T40019 id = "T40019"
    order = 18
    prerequisites = ["T40018"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Quadratic modules with values in a module (quadratic-modules), part 3 of 3. Role: contract. Items: `quadratic-modules.clifford-algebra`. The exported rows state the mathematics; the entries are in the category file [quadratic-modules](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/quadratic-modules.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v4.9: Nondegenerate quadratic spaces over fields (1 of 2); Quadratic modules with values in a module (2 of 2)
Deliverable: the obligation pages and the wire scenarios of 11 obligations of `quadratic-spaces` and `quadratic-modules`
Inspect: open `api/obligations/quadratic-spaces.space.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/quadratic-spaces.space/example.json` holds the request and the answer of the example: (ℚ²,diag(1,−1)) is a space
Acceptance: just test-push

### Unit 20: T40020
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T40020 id = "T40020"
    order = 19
    prerequisites = ["dzackgarza/lean-categories#280:T40039", "dzackgarza/lean-categories#280:T40040"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v4.9. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 017 v4.9, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 21: T40021
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T40021 id = "T40021"
    order = 20
    prerequisites = ["T40020"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Nondegenerate quadratic spaces over fields (quadratic-spaces), part 1 of 2. Role: contract. Items: `quadratic-spaces.space`, `quadratic-spaces.to-quadratic`, `quadratic-spaces.diagonalize`, `quadratic-spaces.squareclass`, `quadratic-spaces.hilbert-symbol`, `quadratic-spaces.hilbert-realization`, `quadratic-spaces.hasse-invariant`, `quadratic-spaces.clifford-invariant`. The exported rows state the mathematics; the entries are in the category file [quadratic-spaces](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/quadratic-spaces.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 22: T40022
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T40022 id = "T40022"
    order = 21
    prerequisites = ["T40021"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Nondegenerate quadratic spaces over fields (quadratic-spaces), part 2 of 2. Role: contract. Items: `quadratic-spaces.signature`, `quadratic-spaces.arf-invariant`. The exported rows state the mathematics; the entries are in the category file [quadratic-spaces](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/quadratic-spaces.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 23: T40023
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T40023 id = "T40023"
    order = 22
    prerequisites = ["T40022"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Quadratic modules with values in a module (quadratic-modules). Role: contract. Items: `quadratic-modules.pfister`. The exported rows state the mathematics; the entries are in the category file [quadratic-modules](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/quadratic-modules.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v4.10: Quadratic forms in chosen variables (1 of 2); Matrices over a ring R (6 of 6)
Deliverable: the obligation pages and the wire scenarios of 12 obligations of `based-quadratic-modules` and `matrices-r`
Inspect: open `api/obligations/based-quadratic-modules.coefficients.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/based-quadratic-modules.coefficients/example.json` holds the request and the answer of the example: (1,1,1) in 2 variables is x²+xy+y²
Acceptance: just test-push

### Unit 24: T40024
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T40024 id = "T40024"
    order = 23
    prerequisites = ["dzackgarza/lean-categories#280:T40044", "dzackgarza/lean-categories#280:T40046"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v4.10. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 017 v4.10, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 25: T40025
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T40025 id = "T40025"
    order = 24
    prerequisites = ["T40024"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Quadratic forms in chosen variables (based-quadratic-modules). Role: contract. Items: `based-quadratic-modules.coefficients`, `based-quadratic-modules.to-polynomials`, `based-quadratic-modules.evaluate`, `based-quadratic-modules.content`, `based-quadratic-modules.discriminants`, `based-quadratic-modules.adjoint`, `based-quadratic-modules.represent-coprime`, `based-quadratic-modules.ternary-xi`. The exported rows state the mathematics; the entries are in the category file [based-quadratic-modules](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/based-quadratic-modules.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 26: T40026
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
- [ ] T40026 id = "T40026"
    order = 25
    prerequisites = ["T40025"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Matrices over a ring R (matrices-r). Role: contract. Items: `matrices-r.symmetric-diagonalization`, `matrices-r.alternating-normal-form`, `matrices-r.pfaffian`, `matrices-r.lll`. The exported rows state the mathematics; the entries are in the category file [matrices-r](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/matrices-r.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v4.11: Sums of squares (1 of 2)
Deliverable: the obligation pages and the wire scenarios of 2 obligations of `sums-of-squares`
Inspect: open `api/obligations/sums-of-squares.decision.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/sums-of-squares.decision/example.json` holds the request and the answer of the example: 7 is not a sum of three squares
Acceptance: just test-push

### Unit 27: T40027
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T40027 id = "T40027"
    order = 26
    prerequisites = ["dzackgarza/lean-categories#280:T40047"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v4.11. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 017 v4.11, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 28: T40028
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T40028 id = "T40028"
    order = 27
    prerequisites = ["T40027"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Sums of squares (sums-of-squares). Role: contract. Items: `sums-of-squares.decision`, `sums-of-squares.solution`. The exported rows state the mathematics; the entries are in the category file [sums-of-squares](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/sums-of-squares.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v4.31: Subobjects of fixed-value bilinear forms; Convex polyhedra over ordered fields (1 of 2)
Deliverable: the obligation pages and the wire scenarios of 7 obligations of `050-subobjects-bilin-module` and `convex-polyhedra`
Inspect: open `api/obligations/050.subobject.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/050.subobject/example.json` holds the request and the answer of the example: ⟨4⟩ → ⟨1⟩, x ↦ 2x is a subobject
Acceptance: just test-push

### Unit 29: T40029
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T40029 id = "T40029"
    order = 28
    prerequisites = ["dzackgarza/lean-categories#280:T40050", "dzackgarza/lean-categories#280:T40051"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v4.31. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 017 v4.31, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 30: T40030
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.5h
- [ ] T40030 id = "T40030"
    order = 29
    prerequisites = ["T40029"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Subobjects of fixed-value bilinear forms (050-subobjects-bilin-module). Role: contract. Items: `050.subobject`, `050.to-module-subobjects`, `050.inverse-image`, `050.change-lifts`, `050.saturation`, `050.isotropic`. The exported rows state the mathematics; the entries are in the category file [050-subobjects-bilin-module](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/050-subobjects-bilin-module.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 31: T40031
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T40031 id = "T40031"
    order = 30
    prerequisites = ["T40030"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Convex polyhedra over ordered fields (convex-polyhedra). Role: contract. Items: `convex-polyhedra.from-inequalities`. The exported rows state the mathematics; the entries are in the category file [convex-polyhedra](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/convex-polyhedra.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v4.32: Lattices in a quadratic space (1 of 2)
Deliverable: the obligation pages and the wire scenarios of 16 obligations of `rational-lattices`
Inspect: open `api/obligations/rational-lattices.ambient.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/rational-lattices.ambient/example.json` holds the request and the answer of the example: L and 2L have the same ambient
Acceptance: just test-push

### Unit 32: T40032
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T40032 id = "T40032"
    order = 31
    prerequisites = ["dzackgarza/lean-categories#280:T40057"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v4.32. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 017 v4.32, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 33: T40033
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T40033 id = "T40033"
    order = 32
    prerequisites = ["T40032"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Lattices in a quadratic space (rational-lattices), part 1 of 2. Role: contract. Items: `rational-lattices.lattice`, `rational-lattices.ambient`, `rational-lattices.equal`, `rational-lattices.dual`, `rational-lattices.sum`, `rational-lattices.relative-discriminant`, `rational-lattices.scale`, `rational-lattices.i-modular`. The exported rows state the mathematics; the entries are in the category file [rational-lattices](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/rational-lattices.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 34: T40034
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T40034 id = "T40034"
    order = 33
    prerequisites = ["T40033"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Lattices in a quadratic space (rational-lattices), part 2 of 2. Role: contract. Items: `rational-lattices.integral`, `rational-lattices.scale-space`, `rational-lattices.index`, `rational-lattices.determinant-class`, `rational-lattices.localize`, `rational-lattices.local-modification`, `rational-lattices.neighbours`, `rational-lattices.maximal`. The exported rows state the mathematics; the entries are in the category file [rational-lattices](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/rational-lattices.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v4.33: Torsion bilinear and quadratic modules (1 of 3)
Deliverable: the obligation pages and the wire scenarios of 11 obligations of `finite-quadratic-modules`
Inspect: open `api/obligations/finite-quadratic-modules.quadratic.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/finite-quadratic-modules.quadratic/example.json` holds the request and the answer of the example: (ℤ/2, x²/2 mod 2) has b(1,1) = ½
Acceptance: just test-push

### Unit 35: T40035
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T40035 id = "T40035"
    order = 34
    prerequisites = ["dzackgarza/lean-categories#280:T40061"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v4.33. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 017 v4.33, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 36: T40036
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T40036 id = "T40036"
    order = 35
    prerequisites = ["T40035"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Torsion bilinear and quadratic modules (finite-quadratic-modules), part 1 of 2. Role: contract. Items: `finite-quadratic-modules.bilinear`, `finite-quadratic-modules.quadratic`, `finite-quadratic-modules.bilinear-of-quadratic`, `finite-quadratic-modules.primary`, `finite-quadratic-modules.length`, `finite-quadratic-modules.orthogonal-submodule`, `finite-quadratic-modules.isotropic-submodules`, `finite-quadratic-modules.orthogonal-group`. The exported rows state the mathematics; the entries are in the category file [finite-quadratic-modules](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/finite-quadratic-modules.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 37: T40037
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
- [ ] T40037 id = "T40037"
    order = 36
    prerequisites = ["T40036"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Torsion bilinear and quadratic modules (finite-quadratic-modules), part 2 of 2. Role: contract. Items: `finite-quadratic-modules.sum-and-twist`, `finite-quadratic-modules.gauss-sum`, `finite-quadratic-modules.weil-representation`. The exported rows state the mathematics; the entries are in the category file [finite-quadratic-modules](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/finite-quadratic-modules.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v4.34: Integral lattices over a domain (1 of 4)
Deliverable: the obligation pages and the wire scenarios of 13 obligations of `034-integral-lattice`
Inspect: open `api/obligations/034.lattice.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/034.lattice/example.json` holds the request and the answer of the example: (ℤ, 2xy) is a lattice
Acceptance: just test-push

### Unit 38: T40038
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T40038 id = "T40038"
    order = 37
    prerequisites = ["dzackgarza/lean-categories#280:T40066"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v4.34. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 017 v4.34, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 39: T40039
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T40039 id = "T40039"
    order = 38
    prerequisites = ["T40038"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Integral lattices over a domain (034-integral-lattice), part 1 of 2. Role: contract. Items: `034.lattice`, `034.to-rational-lattices`, `034.norm`, `034.even`, `034.to-even-quadratic`, `034.even-sublattice`, `034.metric-dual`, `034.dual-comparison`. The exported rows state the mathematics; the entries are in the category file [034-integral-lattice](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/034-integral-lattice.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 40: T40040
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.25h
- [ ] T40040 id = "T40040"
    order = 39
    prerequisites = ["T40039"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Integral lattices over a domain (034-integral-lattice), part 2 of 2. Role: contract. Items: `034.discriminant-group`, `034.discriminant-bilinear-form`, `034.discriminant-quadratic-form`, `034.discriminant-form-arrows`, `034.unimodular`. The exported rows state the mathematics; the entries are in the category file [034-integral-lattice](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/034-integral-lattice.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v4.35: Integral lattices over a domain (2 of 4)
Deliverable: the obligation pages and the wire scenarios of 15 obligations of `034-integral-lattice`
Inspect: open `api/obligations/034.characteristic-vector.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/034.characteristic-vector/example.json` holds the request and the answer of the example: For ⟨1⟩^{⊥8}, w = (1,…,1), N(w) = 8 ≡ 8
Acceptance: just test-push

### Unit 41: T40041
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T40041 id = "T40041"
    order = 40
    prerequisites = ["dzackgarza/lean-categories#280:T40071"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v4.35. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 017 v4.35, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 42: T40042
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T40042 id = "T40042"
    order = 41
    prerequisites = ["T40041"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Integral lattices over a domain (034-integral-lattice), part 1 of 2. Role: contract. Items: `034.characteristic-vector`, `034.elementary`, `034.level`, `034.rank-one`, `034.primitive`, `034.overlattice`, `034.primitive-glue`, `034.even-overlattice`. The exported rows state the mathematics; the entries are in the category file [034-integral-lattice](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/034-integral-lattice.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 43: T40043
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.75h
- [ ] T40043 id = "T40043"
    order = 42
    prerequisites = ["T40042"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Integral lattices over a domain (034-integral-lattice), part 2 of 2. Role: contract. Items: `034.maximal-overlattice`, `034.divisibility`, `034.reflection`, `034.roots`, `034.orthogonal-group`, `034.root-lattice`, `034.even-unimodular`. The exported rows state the mathematics; the entries are in the category file [034-integral-lattice](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/034-integral-lattice.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v4.36: Integral lattices over a domain (3 of 4); Lattices in a quadratic space (2 of 2); Nondegenerate quadratic spaces over fields (2 of 2)
Deliverable: the obligation pages and the wire scenarios of 15 obligations of `034-integral-lattice`, `rational-lattices` and `quadratic-spaces`
Inspect: open `api/obligations/034.extend-isometry.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/034.extend-isometry/example.json` holds the request and the answer of the example: (−1 on A1, 1 on E7) extends to E8
Acceptance: just test-push

### Unit 44: T40044
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T40044 id = "T40044"
    order = 43
    prerequisites = ["dzackgarza/lean-categories#280:T40073", "dzackgarza/lean-categories#280:T40074", "dzackgarza/lean-categories#280:T40077"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v4.36. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 017 v4.36, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 45: T40045
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T40045 id = "T40045"
    order = 44
    prerequisites = ["T40044"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Integral lattices over a domain (034-integral-lattice). Role: contract. Items: `034.extend-isometry`, `034.eichler-transvection`. The exported rows state the mathematics; the entries are in the category file [034-integral-lattice](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/034-integral-lattice.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 46: T40046
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T40046 id = "T40046"
    order = 45
    prerequisites = ["T40045"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Lattices in a quadratic space (rational-lattices). Role: contract. Items: `rational-lattices.real-space-lattice`. The exported rows state the mathematics; the entries are in the category file [rational-lattices](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/rational-lattices.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 47: T40047
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T40047 id = "T40047"
    order = 46
    prerequisites = ["T40046"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Nondegenerate quadratic spaces over fields (quadratic-spaces), part 1 of 2. Role: contract. Items: `quadratic-spaces.reflections`, `quadratic-spaces.witt-cancellation`, `quadratic-spaces.local-classification`, `quadratic-spaces.hasse-minkowski`, `quadratic-spaces.isotropic`, `quadratic-spaces.witt-decomposition`, `quadratic-spaces.witt-ring`, `quadratic-spaces.parametrize-quadric`. The exported rows state the mathematics; the entries are in the category file [quadratic-spaces](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/quadratic-spaces.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 48: T40048
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
- [ ] T40048 id = "T40048"
    order = 47
    prerequisites = ["T40047"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Nondegenerate quadratic spaces over fields (quadratic-spaces), part 2 of 2. Role: contract. Items: `quadratic-spaces.from-invariants`, `quadratic-spaces.spinor-norm`, `quadratic-spaces.finite-field-count`, `quadratic-spaces.quaternion`. The exported rows state the mathematics; the entries are in the category file [quadratic-spaces](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/quadratic-spaces.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v4.37: Lattices over complete discrete valuation rings and their adelic products; Torsion bilinear and quadratic modules (2 of 3)
Deliverable: the obligation pages and the wire scenarios of 17 obligations of `local-lattices` and `finite-quadratic-modules`
Inspect: open `api/obligations/local-lattices.finite-adeles.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/local-lattices.finite-adeles/example.json` holds the request and the answer of the example: 1/6 ∈ 𝔸_{ℚ,f}, and 1/6 ∉ ℤ̂
Acceptance: just test-push

### Unit 49: T40049
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T40049 id = "T40049"
    order = 48
    prerequisites = ["dzackgarza/lean-categories#280:T40081", "dzackgarza/lean-categories#280:T40083"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v4.37. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 017 v4.37, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 50: T40050
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T40050 id = "T40050"
    order = 49
    prerequisites = ["T40049"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Lattices over complete discrete valuation rings and their adelic products (local-lattices), part 1 of 2. Role: contract. Items: `local-lattices.places`, `local-lattices.finite-adeles`, `local-lattices.ring-adeles`, `local-lattices.unimodular-odd`, `local-lattices.jordan`, `local-lattices.dyadic-normal-form`, `local-lattices.isometric`, `local-lattices.represents`. The exported rows state the mathematics; the entries are in the category file [local-lattices](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/local-lattices.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 51: T40051
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
- [ ] T40051 id = "T40051"
    order = 50
    prerequisites = ["T40050"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Lattices over complete discrete valuation rings and their adelic products (local-lattices), part 2 of 2. Role: contract. Items: `local-lattices.congruence-count`, `local-lattices.density`, `local-lattices.mass-factor`, `local-lattices.spinor-norm-group`. The exported rows state the mathematics; the entries are in the category file [local-lattices](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/local-lattices.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 52: T40052
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.25h
- [ ] T40052 id = "T40052"
    order = 51
    prerequisites = ["T40051"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Torsion bilinear and quadratic modules (finite-quadratic-modules). Role: contract. Items: `finite-quadratic-modules.normal-form`, `finite-quadratic-modules.isometric`, `finite-quadratic-modules.milgram`, `finite-quadratic-modules.parity-delta`, `finite-quadratic-modules.witt-class`. The exported rows state the mathematics; the entries are in the category file [finite-quadratic-modules](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/finite-quadratic-modules.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v4.38: Genera and spinor genera of lattices (1 of 2); Torsion bilinear and quadratic modules (3 of 3)
Deliverable: the obligation pages and the wire scenarios of 15 obligations of `lattice-genera` and `finite-quadratic-modules`
Inspect: open `api/obligations/lattice-genera.same-genus.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/lattice-genera.same-genus/example.json` holds the request and the answer of the example: E8² and D16⁺ are in one genus
Acceptance: just test-push

### Unit 53: T40053
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T40053 id = "T40053"
    order = 52
    prerequisites = ["dzackgarza/lean-categories#280:T40087", "dzackgarza/lean-categories#280:T40088"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v4.38. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 017 v4.38, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 54: T40054
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T40054 id = "T40054"
    order = 53
    prerequisites = ["T40053"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Genera and spinor genera of lattices (lattice-genera), part 1 of 2. Role: contract. Items: `lattice-genera.same-genus`, `lattice-genera.symbols`, `lattice-genera.exists`, `lattice-genera.nikulin-exists`, `lattice-genera.nikulin-genus`, `lattice-genera.discriminant-form`, `lattice-genera.adelic-description`, `lattice-genera.mass`. The exported rows state the mathematics; the entries are in the category file [lattice-genera](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/lattice-genera.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 55: T40055
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.5h
- [ ] T40055 id = "T40055"
    order = 54
    prerequisites = ["T40054"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Genera and spinor genera of lattices (lattice-genera), part 2 of 2. Role: contract. Items: `lattice-genera.spinor-genus`, `lattice-genera.strong-approximation`, `lattice-genera.nikulin-unique`, `lattice-genera.sum-of-genera`, `lattice-genera.representative`, `lattice-genera.embeds-in-genus`. The exported rows state the mathematics; the entries are in the category file [lattice-genera](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/lattice-genera.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 56: T40056
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T40056 id = "T40056"
    order = 55
    prerequisites = ["T40055"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Torsion bilinear and quadratic modules (finite-quadratic-modules). Role: contract. Items: `finite-quadratic-modules.realize`. The exported rows state the mathematics; the entries are in the category file [finite-quadratic-modules](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/finite-quadratic-modules.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v4.39: Integral lattices with a chosen ordered basis (1 of 2)
Deliverable: the obligation pages and the wire scenarios of 10 obligations of `based-lattices`
Inspect: open `api/obligations/based-lattices.gram.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/based-lattices.gram/example.json` holds the request and the answer of the example: [[2,1],[1,2]] gives A2
Acceptance: just test-push

### Unit 57: T40057
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T40057 id = "T40057"
    order = 56
    prerequisites = ["dzackgarza/lean-categories#280:T40093"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v4.39. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 017 v4.39, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 58: T40058
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T40058 id = "T40058"
    order = 57
    prerequisites = ["T40057"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Integral lattices with a chosen ordered basis (based-lattices), part 1 of 2. Role: contract. Items: `based-lattices.gram`, `based-lattices.forget-basis`, `based-lattices.to-gram-matrix`, `based-lattices.change-basis`, `based-lattices.gram-schmidt`, `based-lattices.is-lll-reduced`, `based-lattices.lll`, `based-lattices.indefinite-lll`. The exported rows state the mathematics; the entries are in the category file [based-lattices](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/based-lattices.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 59: T40059
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T40059 id = "T40059"
    order = 58
    prerequisites = ["T40058"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Integral lattices with a chosen ordered basis (based-lattices), part 2 of 2. Role: contract. Items: `based-lattices.size-reduced`, `based-lattices.nearest-plane`. The exported rows state the mathematics; the entries are in the category file [based-lattices](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/based-lattices.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v4.40: Positive definite lattices (1 of 2)
Deliverable: the obligation pages and the wire scenarios of 14 obligations of `definite-lattices`
Inspect: open `api/obligations/definite-lattices.to-euclidean.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/definite-lattices.to-euclidean/example.json` holds the request and the answer of the example: A2 ↦ the hexagonal lattice with minimal length √2
Acceptance: just test-push

### Unit 60: T40060
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T40060 id = "T40060"
    order = 59
    prerequisites = ["dzackgarza/lean-categories#280:T40098"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v4.40. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 017 v4.40, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 61: T40061
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T40061 id = "T40061"
    order = 60
    prerequisites = ["T40060"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Positive definite lattices (definite-lattices), part 1 of 2. Role: contract. Items: `definite-lattices.to-rational`, `definite-lattices.to-euclidean`, `definite-lattices.short-vectors`, `definite-lattices.close-vectors`, `definite-lattices.voronoi-cell`, `definite-lattices.theta-series`, `definite-lattices.theta-modular`, `definite-lattices.theta-harmonic`. The exported rows state the mathematics; the entries are in the category file [definite-lattices](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/definite-lattices.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 62: T40062
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.5h
- [ ] T40062 id = "T40062"
    order = 61
    prerequisites = ["T40061"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Positive definite lattices (definite-lattices), part 2 of 2. Role: contract. Items: `definite-lattices.theta-degree-g`, `definite-lattices.automorphism-group`, `definite-lattices.isometry`, `definite-lattices.perfect-form`, `definite-lattices.sublattices`, `definite-lattices.niemeier`. The exported rows state the mathematics; the entries are in the category file [definite-lattices](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/definite-lattices.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v4.41: Integral lattices over a domain (4 of 4); Integral lattices with a chosen ordered basis (2 of 2); Genera and spinor genera of lattices (2 of 2); and 2 more categories
Deliverable: the obligation pages and the wire scenarios of 16 obligations of `034-integral-lattice`, `based-lattices`, `lattice-genera`, `definite-lattices` and `based-quadratic-modules`
Inspect: open `api/obligations/034.orthogonal-decomposition.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/034.orthogonal-decomposition/example.json` holds the request and the answer of the example: A1⊥A1⊥A2 has 3 components
Acceptance: just test-push

### Unit 63: T40063
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T40063 id = "T40063"
    order = 62
    prerequisites = ["dzackgarza/lean-categories#280:T40102", "dzackgarza/lean-categories#280:T40103", "dzackgarza/lean-categories#280:T40104", "dzackgarza/lean-categories#280:T40105"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v4.41. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 017 v4.41, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 64: T40064
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.5h
- [ ] T40064 id = "T40064"
    order = 63
    prerequisites = ["T40063"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Integral lattices over a domain (034-integral-lattice). Role: contract. Items: `034.orthogonal-decomposition`, `034.primitive-embedding-exists`, `034.o-plus`, `034.isometric`, `034.represents`, `034.homogeneous-space`. The exported rows state the mathematics; the entries are in the category file [034-integral-lattice](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/034-integral-lattice.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 65: T40065
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
- [ ] T40065 id = "T40065"
    order = 64
    prerequisites = ["T40064"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Integral lattices with a chosen ordered basis (based-lattices). Role: contract. Items: `based-lattices.hkz`, `based-lattices.minkowski`, `based-lattices.short-basis`. The exported rows state the mathematics; the entries are in the category file [based-lattices](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/based-lattices.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 66: T40066
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
- [ ] T40066 id = "T40066"
    order = 65
    prerequisites = ["T40065"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Genera and spinor genera of lattices (lattice-genera). Role: contract. Items: `lattice-genera.finite-classes`, `lattice-genera.representatives`, `lattice-genera.neighbour-graph`, `lattice-genera.siegel-weil`. The exported rows state the mathematics; the entries are in the category file [lattice-genera](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/lattice-genera.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 67: T40067
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T40067 id = "T40067"
    order = 66
    prerequisites = ["T40066"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Positive definite lattices (definite-lattices). Role: contract. Items: `definite-lattices.ade-classification`. The exported rows state the mathematics; the entries are in the category file [definite-lattices](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/definite-lattices.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 68: T40068
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T40068 id = "T40068"
    order = 67
    prerequisites = ["T40067"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Quadratic forms in chosen variables (based-quadratic-modules). Role: contract. Items: `based-quadratic-modules.equivalent`, `based-quadratic-modules.reduce-ternary`. The exported rows state the mathematics; the entries are in the category file [based-quadratic-modules](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/based-quadratic-modules.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v4.42: Integral binary quadratic forms; Continued fractions (2 of 2); Real and complex numbers given by approximation procedures (2 of 2)
Deliverable: the obligation pages and the wire scenarios of 13 obligations of `binary-quadratic-forms`, `continued-fractions` and `effective-reals`
Inspect: open `api/obligations/binary-quadratic-forms.fundamental-discriminant.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/binary-quadratic-forms.fundamental-discriminant/example.json` holds the request and the answer of the example: −4, 5, 8, −23 are fundamental
Acceptance: just test-push

### Unit 69: T40069
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T40069 id = "T40069"
    order = 68
    prerequisites = ["dzackgarza/lean-categories#280:T40109", "dzackgarza/lean-categories#280:T40110", "dzackgarza/lean-categories#280:T40111"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v4.42. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 017 v4.42, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 70: T40070
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T40070 id = "T40070"
    order = 69
    prerequisites = ["T40069"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Integral binary quadratic forms (binary-quadratic-forms), part 1 of 2. Role: contract. Items: `binary-quadratic-forms.form`, `binary-quadratic-forms.to-quadratic`, `binary-quadratic-forms.fundamental-discriminant`, `binary-quadratic-forms.reduced`, `binary-quadratic-forms.reduce`, `binary-quadratic-forms.automorphs`, `binary-quadratic-forms.to-ideals`, `binary-quadratic-forms.composition`. The exported rows state the mathematics; the entries are in the category file [binary-quadratic-forms](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/binary-quadratic-forms.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 71: T40071
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
- [ ] T40071 id = "T40071"
    order = 70
    prerequisites = ["T40070"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Integral binary quadratic forms (binary-quadratic-forms), part 2 of 2. Role: contract. Items: `binary-quadratic-forms.genera`, `binary-quadratic-forms.solve`, `binary-quadratic-forms.cm-point`. The exported rows state the mathematics; the entries are in the category file [binary-quadratic-forms](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/binary-quadratic-forms.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 72: T40072
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T40072 id = "T40072"
    order = 71
    prerequisites = ["T40071"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Continued fractions (continued-fractions). Role: contract. Items: `continued-fractions.pell`. The exported rows state the mathematics; the entries are in the category file [continued-fractions](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/continued-fractions.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 73: T40073
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T40073 id = "T40073"
    order = 72
    prerequisites = ["T40072"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Real and complex numbers given by approximation procedures (effective-reals). Role: contract. Items: `effective-reals.integer-relation`. The exported rows state the mathematics; the entries are in the category file [effective-reals](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/effective-reals.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v4.43: Lattices with a group action
Deliverable: the obligation pages and the wire scenarios of 8 obligations of `equivariant-lattices`
Inspect: open `api/obligations/equivariant-lattices.action.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/equivariant-lattices.action/example.json` holds the request and the answer of the example: (U, swap) with G = C_2
Acceptance: just test-push

### Unit 74: T40074
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T40074 id = "T40074"
    order = 73
    prerequisites = ["dzackgarza/lean-categories#280:T40115"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v4.43. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 017 v4.43, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 75: T40075
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T40075 id = "T40075"
    order = 74
    prerequisites = ["T40074"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Lattices with a group action (equivariant-lattices). Role: contract. Items: `equivariant-lattices.action`, `equivariant-lattices.invariant`, `equivariant-lattices.centralizer`, `equivariant-lattices.involutions`, `equivariant-lattices.isotypic`, `equivariant-lattices.invariant-forms`, `equivariant-lattices.hermitian-transfer`, `equivariant-lattices.classify-finite-order`. The exported rows state the mathematics; the entries are in the category file [equivariant-lattices](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/equivariant-lattices.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v4.44: Hyperbolic spaces (1 of 2); Rational polyhedral cones in lattices (2 of 3)
Deliverable: the obligation pages and the wire scenarios of 16 obligations of `hyperbolic-spaces` and `rational-cones`
Inspect: open `api/obligations/hyperbolic-spaces.hyperboloid.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/hyperbolic-spaces.hyperboloid/example.json` holds the request and the answer of the example: n = 1: x = (sinh s,cosh s), d = |s−s'|
Acceptance: just test-push

### Unit 76: T40076
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T40076 id = "T40076"
    order = 75
    prerequisites = ["dzackgarza/lean-categories#280:T40119", "dzackgarza/lean-categories#280:T40120"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v4.44. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 017 v4.44, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 77: T40077
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T40077 id = "T40077"
    order = 76
    prerequisites = ["T40076"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Hyperbolic spaces (hyperbolic-spaces), part 1 of 2. Role: contract. Items: `hyperbolic-spaces.hyperboloid`, `hyperbolic-spaces.models`, `hyperbolic-spaces.distance`, `hyperbolic-spaces.boundary`, `hyperbolic-spaces.geodesic`, `hyperbolic-spaces.geodesic-pairs`, `hyperbolic-spaces.isometry-group`, `hyperbolic-spaces.classification`. The exported rows state the mathematics; the entries are in the category file [hyperbolic-spaces](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/hyperbolic-spaces.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 78: T40078
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.5h
- [ ] T40078 id = "T40078"
    order = 77
    prerequisites = ["T40077"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Hyperbolic spaces (hyperbolic-spaces), part 2 of 2. Role: contract. Items: `hyperbolic-spaces.translation-length`, `hyperbolic-spaces.isometry-from-data`, `hyperbolic-spaces.reflection`, `hyperbolic-spaces.horospheres`, `hyperbolic-spaces.polyhedra`, `hyperbolic-spaces.discrete-group`. The exported rows state the mathematics; the entries are in the category file [hyperbolic-spaces](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/hyperbolic-spaces.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 79: T40079
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T40079 id = "T40079"
    order = 78
    prerequisites = ["T40078"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Rational polyhedral cones in lattices (rational-cones). Role: contract. Items: `rational-cones.face-lattice`, `rational-cones.extreme-rays`. The exported rows state the mathematics; the entries are in the category file [rational-cones](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/rational-cones.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v4.45: Lattices of signature and reflective geometry (1 of 2); Sesquilinear and hermitian forms over rings with involution (2 of 2)
Deliverable: the obligation pages and the wire scenarios of 15 obligations of `lorentzian-lattices` and `sesquilinear-forms`
Inspect: open `api/obligations/lorentzian-lattices.light-cone.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/lorentzian-lattices.light-cone/example.json` holds the request and the answer of the example: In U: x y > 0 has components x,y>0 and x,y<0
Acceptance: just test-push

### Unit 80: T40080
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T40080 id = "T40080"
    order = 79
    prerequisites = ["dzackgarza/lean-categories#280:T40125", "dzackgarza/lean-categories#280:T40126"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v4.45. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 017 v4.45, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 81: T40081
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T40081 id = "T40081"
    order = 80
    prerequisites = ["T40080"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Lattices of signature and reflective geometry (lorentzian-lattices), part 1 of 2. Role: contract. Items: `lorentzian-lattices.light-cone`, `lorentzian-lattices.hyperbolic-space`, `lorentzian-lattices.walls`, `lorentzian-lattices.weyl-group`, `lorentzian-lattices.chamber`, `lorentzian-lattices.coxeter-diagram`, `lorentzian-lattices.finite-volume`, `lorentzian-lattices.vinberg`. The exported rows state the mathematics; the entries are in the category file [lorentzian-lattices](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/lorentzian-lattices.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 82: T40082
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.25h
- [ ] T40082 id = "T40082"
    order = 81
    prerequisites = ["T40081"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Lattices of signature and reflective geometry (lorentzian-lattices), part 2 of 2. Role: contract. Items: `lorentzian-lattices.reflective`, `lorentzian-lattices.cusps`, `lorentzian-lattices.weyl-vector`, `lorentzian-lattices.folding`, `lorentzian-lattices.gram-example`. The exported rows state the mathematics; the entries are in the category file [lorentzian-lattices](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/lorentzian-lattices.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 83: T40083
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T40083 id = "T40083"
    order = 82
    prerequisites = ["T40082"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Sesquilinear and hermitian forms over rings with involution (sesquilinear-forms). Role: contract. Items: `sesquilinear-forms.hermitian-lattice`, `sesquilinear-forms.hermitian-genus`. The exported rows state the mathematics; the entries are in the category file [sesquilinear-forms](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/sesquilinear-forms.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v4.46: Modules with alternating forms (2 of 2)
Deliverable: the obligation pages and the wire scenarios of 1 obligation of `symplectic-modules`
Inspect: open `api/obligations/symplectic-modules.lagrangian.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/symplectic-modules.lagrangian/example.json` holds the request and the answer of the example: In ℤ², every primitive line is Lagrangian
Acceptance: just test-push

### Unit 84: T40084
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T40084 id = "T40084"
    order = 83
    prerequisites = ["dzackgarza/lean-categories#280:T40127"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v4.46. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 017 v4.46, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 85: T40085
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T40085 id = "T40085"
    order = 84
    prerequisites = ["T40084"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Modules with alternating forms (symplectic-modules). Role: contract. Items: `symplectic-modules.lagrangian`. The exported rows state the mathematics; the entries are in the category file [symplectic-modules](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/symplectic-modules.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

<!-- itree-task-document:v1:end -->
