# Tasks for Version 4: contract of forms, lattices and research computations [dzackgarza/lean-cas-dsl-leaf-contracts#22](https://github.com/dzackgarza/lean-cas-dsl-leaf-contracts/issues/22)
<!-- GENERATED FROM plan.json — DO NOT EDIT -->

- **Feature:** `008-version-4`
- **Workflow:** `owner-sdd`

<!-- itree-task-document:v1:start -->
## Milestone v4.2: Evaluate a pairing with its specified value module and compute both adjoint maps
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `031.left-adjoint-map` (For matrix G on R^n acting by b(x,y) = xᵀGy, λ(x) is the functional xᵀG) from the public protocol. These obligations support the calculation “Evaluate a pairing with its specified value module and compute both adjoint maps”.
Inspect: Compare `api/obligations/031.left-adjoint-map.md` with `tests/scenarios/laws/031.left-adjoint-map/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U01: T40001
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T40001 id = "T40001"
    order = 0
    prerequisites = ["dzackgarza/lean-categories#280:T40001", "dzackgarza/lean-categories#280:T40002", "dzackgarza/lean-categories#280:T40003", "dzackgarza/lean-categories#280:T40004"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v4.2. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 017 v4.2, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U02: T40002
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
Agent: standard
- [ ] T40002 id = "T40002"
    order = 1
    prerequisites = ["T40001"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to evaluate a pairing with its specified value module and compute both adjoint maps (`031.left-adjoint-map`). Role: contract. Items: `031.formed`, `031.hom`, `031.isomorphism`, `031.value-only`, `031.zero-form`, `031.free-form`, `031.pairing`, `031.left-adjoint-map`. The exported rows state the mathematics; the entries are in the category file [031-bil-wform](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/031-bil-wform.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U03: T40003
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T40003 id = "T40003"
    order = 2
    prerequisites = ["T40001", "T40002"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to evaluate a pairing with its specified value module and compute both adjoint maps (`031.transpose`). Role: contract. Items: `031.transpose`. The exported rows state the mathematics; the entries are in the category file [031-bil-wform](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/031-bil-wform.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v4.400: Recover the radical and test perfection of a pairing after base change
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `031.left-radical` (For [[0,1],[0,0]] on ℤ²: rad_L = ℤe2, rad_R = ℤe1) from the public protocol. These obligations support the calculation “Recover the radical and test perfection of a pairing after base change”.
Inspect: Compare `api/obligations/031.left-radical.md` with `tests/scenarios/laws/031.left-radical/example.json`. Check the request, answer and admitted region against the reference implementation. Check `031.perfect` ((ℤ,ℤ,xy) is perfect). Run every listed wire scenario.
Acceptance: just test-push

### Unit U105: T49014
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T49014 id = "T49014"
    order = 3
    prerequisites = ["dzackgarza/lean-categories#280:T49001", "dzackgarza/lean-categories#280:T40005", "dzackgarza/lean-categories#280:T40006"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v4.400. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 017 v4.400, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U92: T49001
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.75h
Agent: standard
- [ ] T49001 id = "T49001"
    order = 4
    prerequisites = ["T49014", "T40003"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover the radical and test perfection of a pairing after base change. Role: contract. Items: `031.left-radical`, `031.left-defect`, `031.nondegenerate`, `031.perfect`, `031.change-value`, `031.base-change`, `031.limit`. The exported rows state the mathematics; the entries are in the category file [031-bil-wform](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/031-bil-wform.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v4.3: Construct kernels and cokernels of bilinear maps with variable and fixed values
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `031.cokernel` (For (2·,4·): (ℤ,ℤ,xy) → (ℤ,ℤ,xy), N = 4ℤ+2ℤ = 2ℤ and the cokernel is (ℤ/2,ℤ/2,xy)) from the public protocol. These obligations support the calculation “Construct kernels and cokernels of bilinear maps with variable and fixed values”.
Inspect: Compare `api/obligations/031.cokernel.md` with `tests/scenarios/laws/031.cokernel/example.json`. Check the request, answer and admitted region against the reference implementation. Check `032.form` (On ℤ² with W = ℤ the forms are a free module of rank 4). Run every listed wire scenario.
Acceptance: just test-push

### Unit U04: T40004
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T40004 id = "T40004"
    order = 5
    prerequisites = ["dzackgarza/lean-categories#280:T40007", "dzackgarza/lean-categories#280:T40008", "dzackgarza/lean-categories#280:T40009", "dzackgarza/lean-categories#280:T40010", "dzackgarza/lean-categories#280:T40011"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v4.3. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 017 v4.3, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U05: T40005
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
Agent: standard
- [ ] T40005 id = "T40005"
    order = 6
    prerequisites = ["T40004", "T49001"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to construct kernels and cokernels of bilinear maps with variable and fixed values (`031.cokernel`). Role: contract. Items: `031.colimit`, `031.cokernel`, `031.tensor`. The exported rows state the mathematics; the entries are in the category file [031-bil-wform](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/031-bil-wform.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U06: T40006
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
Agent: standard
- [ ] T40006 id = "T40006"
    order = 7
    prerequisites = ["T40004"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to construct kernels and cokernels of bilinear maps with variable and fixed values (`032.form`). Role: contract. Items: `032.form`, `032.hom`, `032.restriction`. The exported rows state the mathematics; the entries are in the category file [032-bilin-module](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/032-bilin-module.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v4.401: Recover an orthogonal complement and test whether it splits off a perfect form
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `032.orthogonal-complement` (In (ℤ²,dot), (ℤ(1,1))^⊥ = ℤ(1,−1)) from the public protocol. These obligations support the calculation “Recover an orthogonal complement and test whether it splits off a perfect form”.
Inspect: Compare `api/obligations/032.orthogonal-complement.md` with `tests/scenarios/laws/032.orthogonal-complement/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U106: T49015
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T49015 id = "T49015"
    order = 8
    prerequisites = ["dzackgarza/lean-categories#280:T49002", "dzackgarza/lean-categories#280:T40012", "dzackgarza/lean-categories#280:T40013"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v4.401. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 017 v4.401, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U93: T49002
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.25h
Agent: standard
- [ ] T49002 id = "T49002"
    order = 9
    prerequisites = ["T49015", "T40006"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover an orthogonal complement and test whether it splits off a perfect form (`032.symmetric`). Role: contract. Items: `032.symmetric`, `032.alternating`, `032.reflexive`, `032.orthogonal-sum`, `032.rational-diagonal`. The exported rows state the mathematics; the entries are in the category file [032-bilin-module](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/032-bilin-module.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U07: T40007
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
Agent: standard
- [ ] T40007 id = "T40007"
    order = 10
    prerequisites = ["T49015", "T49002"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover an orthogonal complement and test whether it splits off a perfect form (`032.orthogonal-complement`). Role: contract. Items: `032.orthogonal-complement`, `032.change-value`. The exported rows state the mathematics; the entries are in the category file [032-bilin-module](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/032-bilin-module.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v4.4: Descend a pulled-back form to a quotient and compute its isotropic reduction
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `032.quotient-descent` (diag(1,0)/ℤe_2 ≅ ⟨1⟩) from the public protocol. These obligations support the calculation “Descend a pulled-back form to a quotient and compute its isotropic reduction”.
Inspect: Compare `api/obligations/032.quotient-descent.md` with `tests/scenarios/laws/032.quotient-descent/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U08: T40008
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T40008 id = "T40008"
    order = 11
    prerequisites = ["dzackgarza/lean-categories#280:T40014", "dzackgarza/lean-categories#280:T40015", "dzackgarza/lean-categories#280:T40016"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v4.4. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 017 v4.4, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U09: T40009
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.25h
Agent: standard
- [ ] T40009 id = "T40009"
    order = 12
    prerequisites = ["T40008", "T40007"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to descend a pulled-back form to a quotient and compute its isotropic reduction. Role: contract. Items: `032.base-change`, `032.pulled-back`, `032.quotient-descent`, `032.connected-limits`, `032.filtered-colimit`. The exported rows state the mathematics; the entries are in the category file [032-bilin-module](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/032-bilin-module.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v4.402: Compute isometries and adjoints using the dual and hyperbolic forms
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `032.isometry-group` (O(⟨1,1⟩ over ℤ) is dihedral of order 8) from the public protocol. These obligations support the calculation “Compute isometries and adjoints using the dual and hyperbolic forms”.
Inspect: Compare `api/obligations/032.isometry-group.md` with `tests/scenarios/laws/032.isometry-group/example.json`. Check the request, answer and admitted region against the reference implementation. Check `032.adjoint-endomorphism` (For the dot form φ* is the transpose), `032.dual-form` (The dual of [[2,1],[1,2]] over ℚ has matrix ⅓[[2,−1],[−1,2]]). Run every listed wire scenario.
Acceptance: just test-push

### Unit U107: T49016
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T49016 id = "T49016"
    order = 13
    prerequisites = ["dzackgarza/lean-categories#280:T49003", "dzackgarza/lean-categories#280:T40017", "dzackgarza/lean-categories#280:T40018"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v4.402. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 017 v4.402, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U94: T49003
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
Agent: standard
- [ ] T49003 id = "T49003"
    order = 14
    prerequisites = ["T49016", "T40009"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compute isometries and adjoints using the dual and hyperbolic forms (`032.isometry-group`). Role: contract. Items: `032.isometric`, `032.isometry-group`, `032.similitude`. The exported rows state the mathematics; the entries are in the category file [032-bilin-module](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/032-bilin-module.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U10: T40010
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.25h
Agent: standard
- [ ] T40010 id = "T40010"
    order = 15
    prerequisites = ["T49016", "T49003"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compute isometries and adjoints using the dual and hyperbolic forms (`032.adjoint-endomorphism`). Role: contract. Items: `032.adjoint-endomorphism`, `032.riesz-element`, `032.dual-form`, `032.hyperbolic`, `032.metabolic`. The exported rows state the mathematics; the entries are in the category file [032-bilin-module](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/032-bilin-module.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v4.403: Recover the determinant line of a form from an orthogonal family and its Gram data
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `032.exterior-power-form` (Λ²⟨a,b⟩ = ⟨ab⟩) from the public protocol. These obligations support the calculation “Recover the determinant line of a form from an orthogonal family and its Gram data”.
Inspect: Compare `api/obligations/032.exterior-power-form.md` with `tests/scenarios/laws/032.exterior-power-form/example.json`. Check the request, answer and admitted region against the reference implementation. Check `032.gram-point` (For (1,0),(1,1) in ℤ² with dot, G = [[1,1],[1,2]]). Run every listed wire scenario.
Acceptance: just test-push

### Unit U108: T49017
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T49017 id = "T49017"
    order = 16
    prerequisites = ["dzackgarza/lean-categories#280:T49004", "dzackgarza/lean-categories#280:T40019"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v4.403. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 017 v4.403, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U95: T49004
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
Agent: standard
- [ ] T49004 id = "T49004"
    order = 17
    prerequisites = ["T49017", "T40010"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover the determinant line of a form from an orthogonal family and its Gram data. Role: contract. Items: `032.exterior-power-form`, `032.gram-point`, `032.orthogonal-family`. The exported rows state the mathematics; the entries are in the category file [032-bilin-module](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/032-bilin-module.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v4.5: Lift a commuting square of bilinear maps and transport the lift under change of values
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `033.lift-mono` (For 2ℤ ≤ ℤ with form xy the lift is ⟨4⟩ on the generator 2) from the public protocol. These obligations support the calculation “Lift a commuting square of bilinear maps and transport the lift under change of values”.
Inspect: Compare `api/obligations/033.lift-mono.md` with `tests/scenarios/laws/033.lift-mono/example.json`. Check the request, answer and admitted region against the reference implementation. Check `033.lift-transport` (For ℤ → ℚ and 2ℤ ≤ ⟨1⟩ the lift becomes ⟨4⟩ ≅ ⟨1⟩ over ℚ). Run every listed wire scenario.
Acceptance: just test-push

### Unit U11: T40011
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T40011 id = "T40011"
    order = 18
    prerequisites = ["dzackgarza/lean-categories#280:T40020", "dzackgarza/lean-categories#280:T40021", "dzackgarza/lean-categories#280:T40022", "dzackgarza/lean-categories#280:T40023"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v4.5. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 017 v4.5, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U12: T40012
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
Agent: standard
- [ ] T40012 id = "T40012"
    order = 19
    prerequisites = ["T40011"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to lift a commuting square of bilinear maps and transport the lift under change of values. Role: contract. Items: `033.arrow`, `033.lift-mono`, `033.image-factorization`, `033.lift-transport`. The exported rows state the mathematics; the entries are in the category file [033-arrows-bilin-module](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/033-arrows-bilin-module.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v4.200: Recover the unitary group of a Hermitian form from its adjoint involution
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `sesquilinear-forms.hermitian` ([[1,i],[−i,2]] is hermitian over ℤ[i]) from the public protocol. These obligations support the calculation “Recover the unitary group of a Hermitian form from its adjoint involution”.
Inspect: Compare `api/obligations/sesquilinear-forms.hermitian.md` with `tests/scenarios/laws/sesquilinear-forms.hermitian/example.json`. Check the request, answer and admitted region against the reference implementation. Check `sesquilinear-forms.unitary-group` (U(ℤ[i],xȳ) = {±1,±i}), `sesquilinear-forms.adjoint-involution` (For the standard form on ℂ^n φ* = conjugate transpose). Run every listed wire scenario.
Acceptance: just test-push

### Unit U86: T48001
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: weaker
- [ ] T48001 id = "T48001"
    order = 20
    prerequisites = ["dzackgarza/lean-categories#280:T40024", "dzackgarza/lean-categories#280:T40025", "dzackgarza/lean-categories#280:T40026"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v4.200. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 017 v4.200, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U13: T40013
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.25h
Agent: standard
- [ ] T40013 id = "T40013"
    order = 21
    prerequisites = ["T48001"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover the unitary group of a Hermitian form from its adjoint involution. Role: contract. Items: `sesquilinear-forms.form`, `sesquilinear-forms.hermitian`, `sesquilinear-forms.trace-form`, `sesquilinear-forms.unitary-group`, `sesquilinear-forms.adjoint-involution`. The exported rows state the mathematics; the entries are in the category file [sesquilinear-forms](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/sesquilinear-forms.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v4.6: Construct a symplectic basis and recover the Pfaffian of an alternating form
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `symplectic-modules.symplectic-basis` ([[0,2],[−2,0]]⊥[[0,3],[−3,0]] has type (1,6)) from the public protocol. These obligations support the calculation “Construct a symplectic basis and recover the Pfaffian of an alternating form”.
Inspect: Compare `api/obligations/symplectic-modules.symplectic-basis.md` with `tests/scenarios/laws/symplectic-modules.symplectic-basis/example.json`. Check the request, answer and admitted region against the reference implementation. Check `symplectic-modules.pfaffian` (pf[[0,a],[−a,0]] = a). Run every listed wire scenario.
Acceptance: just test-push

### Unit U14: T40014
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T40014 id = "T40014"
    order = 22
    prerequisites = ["dzackgarza/lean-categories#280:T40027", "dzackgarza/lean-categories#280:T40028"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v4.6. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 017 v4.6, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U15: T40015
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
Agent: standard
- [ ] T40015 id = "T40015"
    order = 23
    prerequisites = ["T40014"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to construct a symplectic basis and recover the Pfaffian of an alternating form. Role: contract. Items: `symplectic-modules.form`, `symplectic-modules.symplectic-basis`, `symplectic-modules.sp-group`, `symplectic-modules.pfaffian`. The exported rows state the mathematics; the entries are in the category file [symplectic-modules](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/symplectic-modules.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v4.7: Polarize a quadratic map and determine when its refinement is unique
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `quadratic-modules.polar` (P(x²) = 2xy) from the public protocol. These obligations support the calculation “Polarize a quadratic map and determine when its refinement is unique”.
Inspect: Compare `api/obligations/quadratic-modules.polar.md` with `tests/scenarios/laws/quadratic-modules.polar/example.json`. Check the request, answer and admitted region against the reference implementation. Check `quadratic-modules.quadratic-refinement` (The hyperbolic plane over 𝔽_2 has 4 refinements: 3 of Arf invariant 0 and 1 of Arf invariant 1). Run every listed wire scenario.
Acceptance: just test-push

### Unit U16: T40016
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T40016 id = "T40016"
    order = 24
    prerequisites = ["dzackgarza/lean-categories#280:T40029", "dzackgarza/lean-categories#280:T40030", "dzackgarza/lean-categories#280:T40031", "dzackgarza/lean-categories#280:T40032"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v4.7. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 017 v4.7, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U17: T40017
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
Agent: standard
- [ ] T40017 id = "T40017"
    order = 25
    prerequisites = ["T40016"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to polarize a quadratic map and determine when its refinement is unique (`quadratic-modules.polar`). Role: contract. Items: `quadratic-modules.quadratic-map`, `quadratic-modules.forget`, `quadratic-modules.representing-module`, `quadratic-modules.polar`, `quadratic-modules.diagonal`, `quadratic-modules.polar-image`, `quadratic-modules.quadratic-refinement`, `quadratic-modules.orthogonal-sum`. The exported rows state the mathematics; the entries are in the category file [quadratic-modules](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/quadratic-modules.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U18: T40018
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
Agent: standard
- [ ] T40018 id = "T40018"
    order = 26
    prerequisites = ["T40016", "T40017"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to polarize a quadratic map and determine when its refinement is unique (`quadratic-modules.base-change`). Role: contract. Items: `quadratic-modules.base-change`, `quadratic-modules.change-value`. The exported rows state the mathematics; the entries are in the category file [quadratic-modules](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/quadratic-modules.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v4.404: Recover the radical, hyperbolic planes and Clifford algebra of a quadratic module
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `quadratic-modules.regular` (xy is regular over ℤ) from the public protocol. These obligations support the calculation “Recover the radical, hyperbolic planes and Clifford algebra of a quadratic module”.
Inspect: Compare `api/obligations/quadratic-modules.regular.md` with `tests/scenarios/laws/quadratic-modules.regular/example.json`. Check the request, answer and admitted region against the reference implementation. Check `quadratic-modules.hyperbolic` (H(R) = xy), `quadratic-modules.clifford-algebra` (Cl(0) = Λ(M); Cl(−x² over ℝ) = ℂ). Run every listed wire scenario.
Acceptance: just test-push

### Unit U109: T49018
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T49018 id = "T49018"
    order = 27
    prerequisites = ["dzackgarza/lean-categories#280:T49006", "dzackgarza/lean-categories#280:T40033", "dzackgarza/lean-categories#280:T40034"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v4.404. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 017 v4.404, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U96: T49005
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.5h
Agent: standard
- [ ] T49005 id = "T49005"
    order = 28
    prerequisites = ["T49018", "T40018"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover the radical, hyperbolic planes and Clifford algebra of a quadratic module (`quadratic-modules.regular`). Role: contract. Items: `quadratic-modules.tensor`, `quadratic-modules.radical`, `quadratic-modules.regular`, `quadratic-modules.isotropic`, `quadratic-modules.hyperbolic`, `quadratic-modules.isometry-group`. The exported rows state the mathematics; the entries are in the category file [quadratic-modules](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/quadratic-modules.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U19: T40019
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T40019 id = "T40019"
    order = 29
    prerequisites = ["T49018", "T49005"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover the radical, hyperbolic planes and Clifford algebra of a quadratic module (`quadratic-modules.clifford-algebra`). Role: contract. Items: `quadratic-modules.clifford-algebra`. The exported rows state the mathematics; the entries are in the category file [quadratic-modules](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/quadratic-modules.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v4.8: Compare quadratic spaces by diagonalization, local invariants and the Arf invariant
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `quadratic-spaces.diagonalize` ([[0,1],[1,0]] over ℚ ≅ ⟨2,−½⟩) from the public protocol. These obligations support the calculation “Compare quadratic spaces by diagonalization, local invariants and the Arf invariant”.
Inspect: Compare `api/obligations/quadratic-spaces.diagonalize.md` with `tests/scenarios/laws/quadratic-spaces.diagonalize/example.json`. Check the request, answer and admitted region against the reference implementation. Check `quadratic-spaces.hasse-invariant` (s_2(⟨−1,−1⟩) = −1), `quadratic-spaces.arf-invariant` (Arf(xy) = 0, Arf(x²+xy+y²) = 1 over 𝔽_2). Run every listed wire scenario.
Acceptance: just test-push

### Unit U20: T40020
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T40020 id = "T40020"
    order = 30
    prerequisites = ["dzackgarza/lean-categories#280:T40035", "dzackgarza/lean-categories#280:T40036", "dzackgarza/lean-categories#280:T40037", "dzackgarza/lean-categories#280:T40038", "dzackgarza/lean-categories#280:T40039", "dzackgarza/lean-categories#280:T40040"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v4.8. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 017 v4.8, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U21: T40021
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
Agent: standard
- [ ] T40021 id = "T40021"
    order = 31
    prerequisites = ["T40020"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compare quadratic spaces by diagonalization, local invariants and the Arf invariant (`quadratic-spaces.diagonalize`). Role: contract. Items: `quadratic-spaces.space`, `quadratic-spaces.to-quadratic`, `quadratic-spaces.diagonalize`, `quadratic-spaces.squareclass`, `quadratic-spaces.hilbert-symbol`, `quadratic-spaces.hilbert-realization`, `quadratic-spaces.hasse-invariant`, `quadratic-spaces.clifford-invariant`. The exported rows state the mathematics; the entries are in the category file [quadratic-spaces](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/quadratic-spaces.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U22: T40022
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
Agent: standard
- [ ] T40022 id = "T40022"
    order = 32
    prerequisites = ["T40020", "T40021"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compare quadratic spaces by diagonalization, local invariants and the Arf invariant (`quadratic-spaces.arf-invariant`). Role: contract. Items: `quadratic-spaces.signature`, `quadratic-spaces.arf-invariant`. The exported rows state the mathematics; the entries are in the category file [quadratic-spaces](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/quadratic-spaces.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U23: T40023
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T40023 id = "T40023"
    order = 33
    prerequisites = ["T40020", "T40019"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compare quadratic spaces by diagonalization, local invariants and the Arf invariant (`quadratic-modules.pfister`). Role: contract. Items: `quadratic-modules.pfister`. The exported rows state the mathematics; the entries are in the category file [quadratic-modules](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/quadratic-modules.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v4.9: Recover quadratic coefficients, the Hessian and discriminants after substitution
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `based-quadratic-modules.discriminants` (disc(x²+xy+y²) = −3; disc(x²) = 1) from the public protocol. These obligations support the calculation “Recover quadratic coefficients, the Hessian and discriminants after substitution”.
Inspect: Compare `api/obligations/based-quadratic-modules.discriminants.md` with `tests/scenarios/laws/based-quadratic-modules.discriminants/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U24: T40024
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T40024 id = "T40024"
    order = 34
    prerequisites = ["dzackgarza/lean-categories#280:T40041", "dzackgarza/lean-categories#280:T40042", "dzackgarza/lean-categories#280:T40043", "dzackgarza/lean-categories#280:T40044"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v4.9. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 017 v4.9, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U25: T40025
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
Agent: standard
- [ ] T40025 id = "T40025"
    order = 35
    prerequisites = ["T40024"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover quadratic coefficients, the Hessian and discriminants after substitution. Role: contract. Items: `based-quadratic-modules.coefficients`, `based-quadratic-modules.to-polynomials`, `based-quadratic-modules.evaluate`, `based-quadratic-modules.content`, `based-quadratic-modules.discriminants`, `based-quadratic-modules.adjoint`, `based-quadratic-modules.represent-coprime`, `based-quadratic-modules.ternary-xi`. The exported rows state the mathematics; the entries are in the category file [based-quadratic-modules](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/based-quadratic-modules.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v4.405: Transform symmetric and alternating Gram matrices by congruence and recover their invariants
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `matrices-r.pfaffian` (Pf [[0,3],[−3,0]] = 3) from the public protocol. These obligations support the calculation “Transform symmetric and alternating Gram matrices by congruence and recover their invariants”.
Inspect: Compare `api/obligations/matrices-r.pfaffian.md` with `tests/scenarios/laws/matrices-r.pfaffian/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U110: T49019
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T49019 id = "T49019"
    order = 36
    prerequisites = ["dzackgarza/lean-categories#280:T40045", "dzackgarza/lean-categories#280:T40046"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v4.405. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 017 v4.405, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U26: T40026
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
Agent: standard
- [ ] T40026 id = "T40026"
    order = 37
    prerequisites = ["T49019"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to transform symmetric and alternating Gram matrices by congruence and recover their invariants. Role: contract. Items: `matrices-r.symmetric-diagonalization`, `matrices-r.alternating-normal-form`, `matrices-r.pfaffian`, `matrices-r.lll`. The exported rows state the mathematics; the entries are in the category file [matrices-r](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/matrices-r.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v4.10: Determine whether a sum of squares exists and exhibit a representation
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `sums-of-squares.decision` (7 is not a sum of three squares) from the public protocol. These obligations support the calculation “Determine whether a sum of squares exists and exhibit a representation”.
Inspect: Compare `api/obligations/sums-of-squares.decision.md` with `tests/scenarios/laws/sums-of-squares.decision/example.json`. Check the request, answer and admitted region against the reference implementation. Check `sums-of-squares.solution` (106 = 5² + 9²). Run every listed wire scenario.
Acceptance: just test-push

### Unit U27: T40027
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T40027 id = "T40027"
    order = 38
    prerequisites = ["dzackgarza/lean-categories#280:T40047"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v4.10. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 017 v4.10, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U28: T40028
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
Agent: standard
- [ ] T40028 id = "T40028"
    order = 39
    prerequisites = ["T40027"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to determine whether a sum of squares exists and exhibit a representation. Role: contract. Items: `sums-of-squares.decision`, `sums-of-squares.solution`. The exported rows state the mathematics; the entries are in the category file [sums-of-squares](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/sums-of-squares.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v4.30: Find the saturation of a subobject with a form and test isotropy
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `050.saturation` (sat(ℤ(2,4)) = ℤ(1,2)) from the public protocol. These obligations support the calculation “Find the saturation of a subobject with a form and test isotropy”.
Inspect: Compare `api/obligations/050.saturation.md` with `tests/scenarios/laws/050.saturation/example.json`. Check the request, answer and admitted region against the reference implementation. Check `050.isotropic` (ℤe in U is totally isotropic). Run every listed wire scenario.
Acceptance: just test-push

### Unit U29: T40029
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T40029 id = "T40029"
    order = 40
    prerequisites = ["dzackgarza/lean-categories#280:T40048", "dzackgarza/lean-categories#280:T40049", "dzackgarza/lean-categories#280:T40050"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v4.30. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 017 v4.30, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U30: T40030
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.5h
Agent: standard
- [ ] T40030 id = "T40030"
    order = 41
    prerequisites = ["T40029"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to find the saturation of a subobject with a form and test isotropy. Role: contract. Items: `050.subobject`, `050.to-module-subobjects`, `050.inverse-image`, `050.change-lifts`, `050.saturation`, `050.isotropic`. The exported rows state the mathematics; the entries are in the category file [050-subobjects-bilin-module](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/050-subobjects-bilin-module.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v4.31: Compare the index and relative discriminant of two lattices in a rational space
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `rational-lattices.dual` ((2ℤ)^# = ½ℤ in ⟨1⟩) from the public protocol. These obligations support the calculation “Compare the index and relative discriminant of two lattices in a rational space”.
Inspect: Compare `api/obligations/rational-lattices.dual.md` with `tests/scenarios/laws/rational-lattices.dual/example.json`. Check the request, answer and admitted region against the reference implementation. Check `rational-lattices.relative-discriminant` (A1 with I = 2ℤ has A^I = 0), `rational-lattices.index` ([ℤ²:D2] = 2ℤ). Run every listed wire scenario.
Acceptance: just test-push

### Unit U32: T40032
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T40032 id = "T40032"
    order = 42
    prerequisites = ["dzackgarza/lean-categories#280:T40052", "dzackgarza/lean-categories#280:T40053", "dzackgarza/lean-categories#280:T40054", "dzackgarza/lean-categories#280:T40055", "dzackgarza/lean-categories#280:T40056"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v4.31. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 017 v4.31, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U33: T40033
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
Agent: standard
- [ ] T40033 id = "T40033"
    order = 43
    prerequisites = ["T40032"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compare the index and relative discriminant of two lattices in a rational space (`rational-lattices.dual`). Role: contract. Items: `rational-lattices.lattice`, `rational-lattices.ambient`, `rational-lattices.equal`, `rational-lattices.dual`, `rational-lattices.sum`, `rational-lattices.relative-discriminant`, `rational-lattices.scale`, `rational-lattices.i-modular`. The exported rows state the mathematics; the entries are in the category file [rational-lattices](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/rational-lattices.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U34: T40034
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.0h
Agent: standard
- [ ] T40034 id = "T40034"
    order = 44
    prerequisites = ["T40032", "T40033"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compare the index and relative discriminant of two lattices in a rational space (`rational-lattices.index`). Role: contract. Items: `rational-lattices.integral`, `rational-lattices.scale-space`, `rational-lattices.index`, `rational-lattices.determinant-class`. The exported rows state the mathematics; the entries are in the category file [rational-lattices](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/rational-lattices.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v4.407: Recover a maximal lattice from local modifications and neighbours
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `rational-lattices.neighbours` (The 2-neighbours of ℤ^8 with respect to (1^8) include E8) from the public protocol. These obligations support the calculation “Recover a maximal lattice from local modifications and neighbours”.
Inspect: Compare `api/obligations/rational-lattices.neighbours.md` with `tests/scenarios/laws/rational-lattices.neighbours/example.json`. Check the request, answer and admitted region against the reference implementation. Check `rational-lattices.maximal` (E8 is maximal for 𝔞 = ℤ). Run every listed wire scenario.
Acceptance: just test-push

### Unit U111: T49020
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T49020 id = "T49020"
    order = 45
    prerequisites = ["dzackgarza/lean-categories#280:T49008", "dzackgarza/lean-categories#280:T40057"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v4.407. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 017 v4.407, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U97: T49006
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.0h
Agent: standard
- [ ] T49006 id = "T49006"
    order = 46
    prerequisites = ["T49020", "T40034"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover a maximal lattice from local modifications and neighbours. Role: contract. Items: `rational-lattices.localize`, `rational-lattices.local-modification`, `rational-lattices.neighbours`, `rational-lattices.maximal`. The exported rows state the mathematics; the entries are in the category file [rational-lattices](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/rational-lattices.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v4.32: Recover the pairing of a finite quadratic module and its action in the Weil representation
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `finite-quadratic-modules.bilinear-of-quadratic` (q(1) = 2/3 on ℤ/3 ↦ b(1,1) = 2/3) from the public protocol. These obligations support the calculation “Recover the pairing of a finite quadratic module and its action in the Weil representation”.
Inspect: Compare `api/obligations/finite-quadratic-modules.bilinear-of-quadratic.md` with `tests/scenarios/laws/finite-quadratic-modules.bilinear-of-quadratic/example.json`. Check the request, answer and admitted region against the reference implementation. Check `finite-quadratic-modules.isotropic-submodules` (u(2) has isotropic H = 0, ⟨e⟩, ⟨f⟩), `finite-quadratic-modules.weil-representation` (For A = 0 it is trivial). Run every listed wire scenario.
Acceptance: just test-push

### Unit U35: T40035
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T40035 id = "T40035"
    order = 47
    prerequisites = ["dzackgarza/lean-categories#280:T40058", "dzackgarza/lean-categories#280:T40059", "dzackgarza/lean-categories#280:T40060", "dzackgarza/lean-categories#280:T40061"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v4.32. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 017 v4.32, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U36: T40036
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
Agent: standard
- [ ] T40036 id = "T40036"
    order = 48
    prerequisites = ["T40035"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover the pairing of a finite quadratic module and its action in the Weil representation (`finite-quadratic-modules.bilinear-of-quadratic`). Role: contract. Items: `finite-quadratic-modules.bilinear`, `finite-quadratic-modules.quadratic`, `finite-quadratic-modules.bilinear-of-quadratic`, `finite-quadratic-modules.primary`, `finite-quadratic-modules.length`, `finite-quadratic-modules.orthogonal-submodule`, `finite-quadratic-modules.isotropic-submodules`, `finite-quadratic-modules.orthogonal-group`. The exported rows state the mathematics; the entries are in the category file [finite-quadratic-modules](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/finite-quadratic-modules.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U37: T40037
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
Agent: standard
- [ ] T40037 id = "T40037"
    order = 49
    prerequisites = ["T40035", "T40036"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover the pairing of a finite quadratic module and its action in the Weil representation (`finite-quadratic-modules.weil-representation`). Role: contract. Items: `finite-quadratic-modules.sum-and-twist`, `finite-quadratic-modules.gauss-sum`, `finite-quadratic-modules.weil-representation`. The exported rows state the mathematics; the entries are in the category file [finite-quadratic-modules](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/finite-quadratic-modules.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v4.33: Recover a lattice’s rational form and its even sublattice
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `034.norm` (In A2 the norm of e_1+e_2 is 2) from the public protocol. These obligations support the calculation “Recover a lattice’s rational form and its even sublattice”.
Inspect: Compare `api/obligations/034.norm.md` with `tests/scenarios/laws/034.norm/example.json`. Check the request, answer and admitted region against the reference implementation. Check `034.even-sublattice` (The even sublattice of ⟨1⟩^{⊥n} is D_n). Run every listed wire scenario.
Acceptance: just test-push

### Unit U38: T40038
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T40038 id = "T40038"
    order = 50
    prerequisites = ["dzackgarza/lean-categories#280:T40062", "dzackgarza/lean-categories#280:T40063", "dzackgarza/lean-categories#280:T40064"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v4.33. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 017 v4.33, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U39: T40039
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.5h
Agent: standard
- [ ] T40039 id = "T40039"
    order = 51
    prerequisites = ["T40038"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover a lattice’s rational form and its even sublattice. Role: contract. Items: `034.lattice`, `034.to-rational-lattices`, `034.norm`, `034.even`, `034.to-even-quadratic`, `034.even-sublattice`. The exported rows state the mathematics; the entries are in the category file [034-integral-lattice](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/034-integral-lattice.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v4.408: Compute the discriminant form and determinant from the metric dual of an integral lattice
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `034.metric-dual` (A1^# = ½A1 and N = ½ at the generator) from the public protocol. These obligations support the calculation “Compute the discriminant form and determinant from the metric dual of an integral lattice”.
Inspect: Compare `api/obligations/034.metric-dual.md` with `tests/scenarios/laws/034.metric-dual/example.json`. Check the request, answer and admitted region against the reference implementation. Check `034.discriminant-quadratic-form` (A1: q_A(generator) = ½ mod 2; E7: 3/2 mod 2). Run every listed wire scenario.
Acceptance: just test-push

### Unit U112: T49021
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T49021 id = "T49021"
    order = 52
    prerequisites = ["dzackgarza/lean-categories#280:T40065", "dzackgarza/lean-categories#280:T40066"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v4.408. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 017 v4.408, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U98: T49007
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
Agent: standard
- [ ] T49007 id = "T49007"
    order = 53
    prerequisites = ["T49021", "T40039"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compute the discriminant form and determinant from the metric dual of an integral lattice (`034.metric-dual`). Role: contract. Items: `034.metric-dual`, `034.dual-comparison`. The exported rows state the mathematics; the entries are in the category file [034-integral-lattice](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/034-integral-lattice.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U40: T40040
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.25h
Agent: standard
- [ ] T40040 id = "T40040"
    order = 54
    prerequisites = ["T49021", "T49007"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compute the discriminant form and determinant from the metric dual of an integral lattice (`034.discriminant-quadratic-form`). Role: contract. Items: `034.discriminant-group`, `034.discriminant-bilinear-form`, `034.discriminant-quadratic-form`, `034.discriminant-form-arrows`, `034.unimodular`. The exported rows state the mathematics; the entries are in the category file [034-integral-lattice](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/034-integral-lattice.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v4.34: Check characteristic-vector congruences and level in an orthogonal sum
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `034.characteristic-vector` (For ⟨1⟩^{⊥8}, w = (1,…,1), N(w) = 8 ≡ 8) from the public protocol. These obligations support the calculation “Check characteristic-vector congruences and level in an orthogonal sum”.
Inspect: Compare `api/obligations/034.characteristic-vector.md` with `tests/scenarios/laws/034.characteristic-vector/example.json`. Check the request, answer and admitted region against the reference implementation. Check `034.level` (level A1 = 4, level A2 = 3, level E8 = 1). Run every listed wire scenario.
Acceptance: just test-push

### Unit U41: T40041
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T40041 id = "T40041"
    order = 55
    prerequisites = ["dzackgarza/lean-categories#280:T40067", "dzackgarza/lean-categories#280:T40068"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v4.34. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 017 v4.34, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U42: T40042
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.0h
Agent: standard
- [ ] T40042 id = "T40042"
    order = 56
    prerequisites = ["T40041", "T40040"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to check characteristic-vector congruences and level in an orthogonal sum. Role: contract. Items: `034.characteristic-vector`, `034.elementary`, `034.level`, `034.rank-one`. The exported rows state the mathematics; the entries are in the category file [034-integral-lattice](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/034-integral-lattice.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v4.409: Recover primitive glue and construct an even overlattice from isotropic data
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `034.primitive-glue` (E7 and A1 in E8: q_{E7} = 3/2 = −½ mod 2) from the public protocol. These obligations support the calculation “Recover primitive glue and construct an even overlattice from isotropic data”.
Inspect: Compare `api/obligations/034.primitive-glue.md` with `tests/scenarios/laws/034.primitive-glue/example.json`. Check the request, answer and admitted region against the reference implementation. Check `034.maximal-overlattice` (A maximal even overlattice of A1^{⊥8} is E8). Run every listed wire scenario.
Acceptance: just test-push

### Unit U113: T49022
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T49022 id = "T49022"
    order = 57
    prerequisites = ["dzackgarza/lean-categories#280:T49009", "dzackgarza/lean-categories#280:T40069", "dzackgarza/lean-categories#280:T40070"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v4.409. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 017 v4.409, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U99: T49008
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.0h
Agent: standard
- [ ] T49008 id = "T49008"
    order = 58
    prerequisites = ["T49022", "T40042"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover primitive glue and construct an even overlattice from isotropic data (`034.primitive-glue`). Role: contract. Items: `034.primitive`, `034.overlattice`, `034.primitive-glue`, `034.even-overlattice`. The exported rows state the mathematics; the entries are in the category file [034-integral-lattice](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/034-integral-lattice.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U43: T40043
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T40043 id = "T40043"
    order = 59
    prerequisites = ["T49022", "T49008"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover primitive glue and construct an even overlattice from isotropic data (`034.maximal-overlattice`). Role: contract. Items: `034.maximal-overlattice`. The exported rows state the mathematics; the entries are in the category file [034-integral-lattice](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/034-integral-lattice.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v4.410: Construct the root lattice, its dual and the reflection subgroup of its orthogonal group
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `034.reflection` (In A2, s_{e_1}(e_2) = e_1+e_2) from the public protocol. These obligations support the calculation “Construct the root lattice, its dual and the reflection subgroup of its orthogonal group”.
Inspect: Compare `api/obligations/034.reflection.md` with `tests/scenarios/laws/034.reflection/example.json`. Check the request, answer and admitted region against the reference implementation. Check `034.orthogonal-group` (|O(E8)| = 696729600, O(U) ≅ (ℤ/2)²). Run every listed wire scenario.
Acceptance: just test-push

### Unit U114: T49023
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T49023 id = "T49023"
    order = 60
    prerequisites = ["dzackgarza/lean-categories#280:T49010", "dzackgarza/lean-categories#280:T40071"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v4.410. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 017 v4.410, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U100: T49009
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.5h
Agent: standard
- [ ] T49009 id = "T49009"
    order = 61
    prerequisites = ["T49023", "T40043"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to construct the root lattice, its dual and the reflection subgroup of its orthogonal group. Role: contract. Items: `034.divisibility`, `034.reflection`, `034.roots`, `034.orthogonal-group`, `034.root-lattice`, `034.even-unimodular`. The exported rows state the mathematics; the entries are in the category file [034-integral-lattice](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/034-integral-lattice.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v4.35: Compare a lattice isometry with its action on the discriminant and test extension
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `034.extend-isometry` ((−1 on A1, 1 on E7) extends to E8) from the public protocol. These obligations support the calculation “Compare a lattice isometry with its action on the discriminant and test extension”.
Inspect: Compare `api/obligations/034.extend-isometry.md` with `tests/scenarios/laws/034.extend-isometry/example.json`. Check the request, answer and admitted region against the reference implementation. Check `rational-lattices.real-space-lattice` (covol(A2) = √3). Run every listed wire scenario.
Acceptance: just test-push

### Unit U44: T40044
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T40044 id = "T40044"
    order = 62
    prerequisites = ["dzackgarza/lean-categories#280:T40072", "dzackgarza/lean-categories#280:T40073", "dzackgarza/lean-categories#280:T40074"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v4.35. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 017 v4.35, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U45: T40045
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
Agent: standard
- [ ] T40045 id = "T40045"
    order = 63
    prerequisites = ["T40044", "T49009"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compare a lattice isometry with its action on the discriminant and test extension (`034.extend-isometry`). Role: contract. Items: `034.extend-isometry`, `034.eichler-transvection`. The exported rows state the mathematics; the entries are in the category file [034-integral-lattice](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/034-integral-lattice.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U46: T40046
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T40046 id = "T40046"
    order = 64
    prerequisites = ["T40044", "T49006"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compare a lattice isometry with its action on the discriminant and test extension (`rational-lattices.real-space-lattice`). Role: contract. Items: `rational-lattices.real-space-lattice`. The exported rows state the mathematics; the entries are in the category file [rational-lattices](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/rational-lattices.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v4.202: Test representation of a value and construct a Witt decomposition using local invariants
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `quadratic-spaces.hasse-minkowski` (⟨1,1⟩ ≅ ⟨5,5⟩ over ℚ) from the public protocol. These obligations support the calculation “Test representation of a value and construct a Witt decomposition using local invariants”.
Inspect: Compare `api/obligations/quadratic-spaces.hasse-minkowski.md` with `tests/scenarios/laws/quadratic-spaces.hasse-minkowski/example.json`. Check the request, answer and admitted region against the reference implementation. Check `quadratic-spaces.witt-decomposition` (⟨1,−1,2⟩ ≅ H ⊥ ⟨2⟩). Run every listed wire scenario.
Acceptance: just test-push

### Unit U88: T48003
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: weaker
- [ ] T48003 id = "T48003"
    order = 65
    prerequisites = ["dzackgarza/lean-categories#280:T40075", "dzackgarza/lean-categories#280:T40076", "dzackgarza/lean-categories#280:T40077"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v4.202. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 017 v4.202, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U47: T40047
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
Agent: standard
- [ ] T40047 id = "T40047"
    order = 66
    prerequisites = ["T48003", "T40022"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to test representation of a value and construct a Witt decomposition using local invariants (`quadratic-spaces.hasse-minkowski`). Role: contract. Items: `quadratic-spaces.reflections`, `quadratic-spaces.witt-cancellation`, `quadratic-spaces.local-classification`, `quadratic-spaces.hasse-minkowski`, `quadratic-spaces.isotropic`, `quadratic-spaces.witt-decomposition`, `quadratic-spaces.witt-ring`, `quadratic-spaces.parametrize-quadric`. The exported rows state the mathematics; the entries are in the category file [quadratic-spaces](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/quadratic-spaces.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U48: T40048
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
Agent: standard
- [ ] T40048 id = "T40048"
    order = 67
    prerequisites = ["T48003", "T40047"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to test representation of a value and construct a Witt decomposition using local invariants (`quadratic-spaces.from-invariants`). Role: contract. Items: `quadratic-spaces.from-invariants`, `quadratic-spaces.spinor-norm`, `quadratic-spaces.finite-field-count`, `quadratic-spaces.quaternion`. The exported rows state the mathematics; the entries are in the category file [quadratic-spaces](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/quadratic-spaces.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v4.36: Recover local Jordan components and compare representation densities of lattices
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `local-lattices.jordan` (A2 over ℤ_3 ≅ ⟨2⟩⊥⟨6⟩) from the public protocol. These obligations support the calculation “Recover local Jordan components and compare representation densities of lattices”.
Inspect: Compare `api/obligations/local-lattices.jordan.md` with `tests/scenarios/laws/local-lattices.jordan/example.json`. Check the request, answer and admitted region against the reference implementation. Check `local-lattices.isometric` (A2 ≅ ⟨2,6⟩ over ℤ_3), `local-lattices.density` (For x²+y², m = 1, p = 3: α_3 = 4/3). Run every listed wire scenario.
Acceptance: just test-push

### Unit U49: T40049
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T40049 id = "T40049"
    order = 68
    prerequisites = ["dzackgarza/lean-categories#280:T40078", "dzackgarza/lean-categories#280:T40079", "dzackgarza/lean-categories#280:T40080", "dzackgarza/lean-categories#280:T40081"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v4.36. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 017 v4.36, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U50: T40050
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
Agent: standard
- [ ] T40050 id = "T40050"
    order = 69
    prerequisites = ["T40049"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover local Jordan components and compare representation densities of lattices (`local-lattices.jordan`). Role: contract. Items: `local-lattices.places`, `local-lattices.finite-adeles`, `local-lattices.ring-adeles`, `local-lattices.unimodular-odd`, `local-lattices.jordan`, `local-lattices.dyadic-normal-form`, `local-lattices.isometric`, `local-lattices.represents`. The exported rows state the mathematics; the entries are in the category file [local-lattices](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/local-lattices.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U51: T40051
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
Agent: standard
- [ ] T40051 id = "T40051"
    order = 70
    prerequisites = ["T40049", "T40050"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover local Jordan components and compare representation densities of lattices (`local-lattices.density`). Role: contract. Items: `local-lattices.congruence-count`, `local-lattices.density`, `local-lattices.mass-factor`, `local-lattices.spinor-norm-group`. The exported rows state the mathematics; the entries are in the category file [local-lattices](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/local-lattices.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v4.411: Compare discriminant forms with local normal forms and recover their Witt classes
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `finite-quadratic-modules.milgram` (E8: 1 = e^{2πi}) from the public protocol. These obligations support the calculation “Compare discriminant forms with local normal forms and recover their Witt classes”.
Inspect: Compare `api/obligations/finite-quadratic-modules.milgram.md` with `tests/scenarios/laws/finite-quadratic-modules.milgram/example.json`. Check the request, answer and admitted region against the reference implementation. Check `finite-quadratic-modules.witt-class` (W(ℤ) = ℤ by the signature). Run every listed wire scenario.
Acceptance: just test-push

### Unit U115: T49024
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T49024 id = "T49024"
    order = 71
    prerequisites = ["dzackgarza/lean-categories#280:T40082", "dzackgarza/lean-categories#280:T40083"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v4.411. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 017 v4.411, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U52: T40052
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.25h
Agent: standard
- [ ] T40052 id = "T40052"
    order = 72
    prerequisites = ["T49024", "T40037"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compare discriminant forms with local normal forms and recover their Witt classes. Role: contract. Items: `finite-quadratic-modules.normal-form`, `finite-quadratic-modules.isometric`, `finite-quadratic-modules.milgram`, `finite-quadratic-modules.parity-delta`, `finite-quadratic-modules.witt-class`. The exported rows state the mathematics; the entries are in the category file [finite-quadratic-modules](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/finite-quadratic-modules.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v4.37: Recover genus symbols and mass from local data and the discriminant form
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `lattice-genera.exists` (1^{+8}_{II}, (8,0) exists) from the public protocol. These obligations support the calculation “Recover genus symbols and mass from local data and the discriminant form”.
Inspect: Compare `api/obligations/lattice-genera.exists.md` with `tests/scenarios/laws/lattice-genera.exists/example.json`. Check the request, answer and admitted region against the reference implementation. Check `lattice-genera.discriminant-form` (gen(E7) ↦ q = 3/2 on ℤ/2), `lattice-genera.mass` (mass(II_{8,0}) = 1/696729600). Run every listed wire scenario.
Acceptance: just test-push

### Unit U53: T40053
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T40053 id = "T40053"
    order = 73
    prerequisites = ["dzackgarza/lean-categories#280:T40084", "dzackgarza/lean-categories#280:T40085", "dzackgarza/lean-categories#280:T40086"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v4.37. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 017 v4.37, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U54: T40054
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
Agent: standard
- [ ] T40054 id = "T40054"
    order = 74
    prerequisites = ["T40053"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover genus symbols and mass from local data and the discriminant form (`lattice-genera.exists`). Role: contract. Items: `lattice-genera.same-genus`, `lattice-genera.symbols`, `lattice-genera.exists`, `lattice-genera.nikulin-exists`, `lattice-genera.nikulin-genus`, `lattice-genera.discriminant-form`, `lattice-genera.adelic-description`, `lattice-genera.mass`. The exported rows state the mathematics; the entries are in the category file [lattice-genera](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/lattice-genera.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U55: T40055
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T40055 id = "T40055"
    order = 75
    prerequisites = ["T40053", "T40054"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover genus symbols and mass from local data and the discriminant form (`lattice-genera.spinor-genus`). Role: contract. Items: `lattice-genera.spinor-genus`. The exported rows state the mathematics; the entries are in the category file [lattice-genera](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/lattice-genera.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v4.412: Construct a genus representative and test uniqueness and primitive embeddings
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `lattice-genera.nikulin-unique` (U⊥E8(−2) is unique in its genus) from the public protocol. These obligations support the calculation “Construct a genus representative and test uniqueness and primitive embeddings”.
Inspect: Compare `api/obligations/lattice-genera.nikulin-unique.md` with `tests/scenarios/laws/lattice-genera.nikulin-unique/example.json`. Check the request, answer and admitted region against the reference implementation. Check `lattice-genera.representative` (For II_{8,0} the output is ≅ E8), `lattice-genera.embeds-in-genus` (⟨7⟩ embeds in gen(⟨1⟩^{⊥4})). Run every listed wire scenario.
Acceptance: just test-push

### Unit U116: T49025
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T49025 id = "T49025"
    order = 76
    prerequisites = ["dzackgarza/lean-categories#280:T49011", "dzackgarza/lean-categories#280:T40087", "dzackgarza/lean-categories#280:T40088"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v4.412. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 017 v4.412, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U101: T49010
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.25h
Agent: standard
- [ ] T49010 id = "T49010"
    order = 77
    prerequisites = ["T49025", "T40055"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to construct a genus representative and test uniqueness and primitive embeddings (`lattice-genera.nikulin-unique`). Role: contract. Items: `lattice-genera.strong-approximation`, `lattice-genera.nikulin-unique`, `lattice-genera.sum-of-genera`, `lattice-genera.representative`, `lattice-genera.embeds-in-genus`. The exported rows state the mathematics; the entries are in the category file [lattice-genera](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/lattice-genera.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U56: T40056
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T40056 id = "T40056"
    order = 78
    prerequisites = ["T49025", "T40052"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to construct a genus representative and test uniqueness and primitive embeddings (`finite-quadratic-modules.realize`). Role: contract. Items: `finite-quadratic-modules.realize`. The exported rows state the mathematics; the entries are in the category file [finite-quadratic-modules](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/finite-quadratic-modules.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v4.38: Recover a Gram matrix, dual basis and elementary divisors under change of basis
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `based-lattices.to-gram-matrix` (Hom([[4]],[[1]]) = {2,−2}) from the public protocol. These obligations support the calculation “Recover a Gram matrix, dual basis and elementary divisors under change of basis”.
Inspect: Compare `api/obligations/based-lattices.to-gram-matrix.md` with `tests/scenarios/laws/based-lattices.to-gram-matrix/example.json`. Check the request, answer and admitted region against the reference implementation. Check `based-lattices.change-basis` (P = [[1,1],[0,1]] sends diag(1,1) to [[1,1],[1,2]]). Run every listed wire scenario.
Acceptance: just test-push

### Unit U57: T40057
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T40057 id = "T40057"
    order = 79
    prerequisites = ["dzackgarza/lean-categories#280:T40089", "dzackgarza/lean-categories#280:T40090", "dzackgarza/lean-categories#280:T40091", "dzackgarza/lean-categories#280:T034"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v4.38. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 017 v4.38, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U58: T40058
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.0h
Agent: standard
- [ ] T40058 id = "T40058"
    order = 80
    prerequisites = ["T40057"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover a Gram matrix, dual basis and elementary divisors under change of basis. Role: contract. Items: `based-lattices.gram`, `based-lattices.forget-basis`, `based-lattices.to-gram-matrix`, `based-lattices.change-basis`. The exported rows state the mathematics; the entries are in the category file [based-lattices](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/based-lattices.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v4.413: Reduce a lattice basis and use it to find a nearby lattice point
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `based-lattices.is-lll-reduced` ([[2,1],[1,2]] is ¾-reduced) from the public protocol. These obligations support the calculation “Reduce a lattice basis and use it to find a nearby lattice point”.
Inspect: Compare `api/obligations/based-lattices.is-lll-reduced.md` with `tests/scenarios/laws/based-lattices.is-lll-reduced/example.json`. Check the request, answer and admitted region against the reference implementation. Check `based-lattices.lll` (Input [[1,3],[3,10]] gives diag(1,1)), `based-lattices.nearest-plane` (In ℤ², t = (0.4,0.6) ↦ (0,1)). Run every listed wire scenario.
Acceptance: just test-push

### Unit U117: T49026
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T49026 id = "T49026"
    order = 81
    prerequisites = ["dzackgarza/lean-categories#280:T49012", "dzackgarza/lean-categories#280:T40092", "dzackgarza/lean-categories#280:T40093"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v4.413. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 017 v4.413, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U102: T49011
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.0h
Agent: standard
- [ ] T49011 id = "T49011"
    order = 82
    prerequisites = ["T49026", "T40058"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to reduce a lattice basis and use it to find a nearby lattice point (`based-lattices.is-lll-reduced`). Role: contract. Items: `based-lattices.gram-schmidt`, `based-lattices.is-lll-reduced`, `based-lattices.lll`, `based-lattices.indefinite-lll`. The exported rows state the mathematics; the entries are in the category file [based-lattices](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/based-lattices.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U59: T40059
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
Agent: standard
- [ ] T40059 id = "T40059"
    order = 83
    prerequisites = ["T49026", "T49011"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to reduce a lattice basis and use it to find a nearby lattice point (`based-lattices.nearest-plane`). Role: contract. Items: `based-lattices.size-reduced`, `based-lattices.nearest-plane`. The exported rows state the mathematics; the entries are in the category file [based-lattices](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/based-lattices.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v4.43: Classify hyperbolic isometries and recover geodesics and translation lengths
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `hyperbolic-spaces.geodesic` (Through i and 1+i: circle centre ½, radius √5/2) from the public protocol. These obligations support the calculation “Classify hyperbolic isometries and recover geodesics and translation lengths”.
Inspect: Compare `api/obligations/hyperbolic-spaces.geodesic.md` with `tests/scenarios/laws/hyperbolic-spaces.geodesic/example.json`. Check the request, answer and admitted region against the reference implementation. Check `hyperbolic-spaces.classification` (S elliptic, T parabolic, [[2,1],[1,1]] hyperbolic), `hyperbolic-spaces.translation-length` (diag(2,½): ℓ = 2 log 2, axis from 0 to ∞). Run every listed wire scenario.
Acceptance: just test-push

### Unit U76: T40076
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T40076 id = "T40076"
    order = 84
    prerequisites = ["dzackgarza/lean-categories#280:T40116", "dzackgarza/lean-categories#280:T40117", "dzackgarza/lean-categories#280:T40118", "dzackgarza/lean-categories#280:T40119"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v4.43. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 017 v4.43, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U77: T40077
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
Agent: standard
- [ ] T40077 id = "T40077"
    order = 85
    prerequisites = ["T40076"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to classify hyperbolic isometries and recover geodesics and translation lengths (`hyperbolic-spaces.geodesic`). Role: contract. Items: `hyperbolic-spaces.hyperboloid`, `hyperbolic-spaces.models`, `hyperbolic-spaces.distance`, `hyperbolic-spaces.boundary`, `hyperbolic-spaces.geodesic`, `hyperbolic-spaces.geodesic-pairs`, `hyperbolic-spaces.isometry-group`, `hyperbolic-spaces.classification`. The exported rows state the mathematics; the entries are in the category file [hyperbolic-spaces](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/hyperbolic-spaces.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U78: T40078
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.0h
Agent: standard
- [ ] T40078 id = "T40078"
    order = 86
    prerequisites = ["T40076", "T40077"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to classify hyperbolic isometries and recover geodesics and translation lengths (`hyperbolic-spaces.translation-length`). Role: contract. Items: `hyperbolic-spaces.translation-length`, `hyperbolic-spaces.isometry-from-data`, `hyperbolic-spaces.reflection`, `hyperbolic-spaces.horospheres`. The exported rows state the mathematics; the entries are in the category file [hyperbolic-spaces](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/hyperbolic-spaces.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v4.201: Recover the faces of a hyperbolic polyhedron from cone inequalities and extreme rays
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `convex-polyhedra.from-inequalities` (x ≥ 0, y ≥ 0, x+y ≤ 1: triangle) from the public protocol. These obligations support the calculation “Recover the faces of a hyperbolic polyhedron from cone inequalities and extreme rays”.
Inspect: Compare `api/obligations/convex-polyhedra.from-inequalities.md` with `tests/scenarios/laws/convex-polyhedra.from-inequalities/example.json`. Check the request, answer and admitted region against the reference implementation. Check `hyperbolic-spaces.polyhedra` (Ideal triangle: area π; regular ideal tetrahedron: volume 1.0149 to four decimals), `rational-cones.face-lattice` (Quadrant: 4 faces), `rational-cones.extreme-rays` (x,y ≥ 0, x+y ≥ 0: rays e_1,e_2). Run every listed wire scenario.
Acceptance: just test-push

### Unit U87: T48002
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: weaker
- [ ] T48002 id = "T48002"
    order = 87
    prerequisites = ["dzackgarza/lean-categories#280:T40051", "dzackgarza/lean-categories#280:T49014", "dzackgarza/lean-categories#280:T40120"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v4.201. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 017 v4.201, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U31: T40031
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T40031 id = "T40031"
    order = 88
    prerequisites = ["T48002"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover the faces of a hyperbolic polyhedron from cone inequalities and extreme rays (`convex-polyhedra.from-inequalities`). Role: contract. Items: `convex-polyhedra.from-inequalities`. The exported rows state the mathematics; the entries are in the category file [convex-polyhedra](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/convex-polyhedra.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U104: T49013
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
Agent: standard
- [ ] T49013 id = "T49013"
    order = 89
    prerequisites = ["T48002", "T40078"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover the faces of a hyperbolic polyhedron from cone inequalities and extreme rays (`hyperbolic-spaces.polyhedra`). Role: contract. Items: `hyperbolic-spaces.polyhedra`, `hyperbolic-spaces.discrete-group`. The exported rows state the mathematics; the entries are in the category file [hyperbolic-spaces](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/hyperbolic-spaces.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U79: T40079
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
Agent: standard
- [ ] T40079 id = "T40079"
    order = 90
    prerequisites = ["T48002"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover the faces of a hyperbolic polyhedron from cone inequalities and extreme rays (`rational-cones.face-lattice`). Role: contract. Items: `rational-cones.face-lattice`, `rational-cones.extreme-rays`. The exported rows state the mathematics; the entries are in the category file [rational-cones](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/rational-cones.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v4.39: Recover the minimum and covering radius of a definite lattice from short vectors
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `definite-lattices.short-vectors` (E8: 240 vectors of norm 2, 2160 of norm 4) from the public protocol. These obligations support the calculation “Recover the minimum and covering radius of a definite lattice from short vectors”.
Inspect: Compare `api/obligations/definite-lattices.short-vectors.md` with `tests/scenarios/laws/definite-lattices.short-vectors/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U60: T40060
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T40060 id = "T40060"
    order = 91
    prerequisites = ["dzackgarza/lean-categories#280:T40094", "dzackgarza/lean-categories#280:T40095", "dzackgarza/lean-categories#280:T40096"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v4.39. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 017 v4.39, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U61: T40061
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.25h
Agent: standard
- [ ] T40061 id = "T40061"
    order = 92
    prerequisites = ["T40060"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover the minimum and covering radius of a definite lattice from short vectors. Role: contract. Items: `definite-lattices.to-rational`, `definite-lattices.to-euclidean`, `definite-lattices.short-vectors`, `definite-lattices.close-vectors`, `definite-lattices.voronoi-cell`. The exported rows state the mathematics; the entries are in the category file [definite-lattices](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/definite-lattices.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v4.414: Distinguish definite lattices by theta series, root systems and explicit isometries
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `definite-lattices.theta-series` (θ_{E8} = 1+240q+2160q²+6720q³+…) from the public protocol. These obligations support the calculation “Distinguish definite lattices by theta series, root systems and explicit isometries”.
Inspect: Compare `api/obligations/definite-lattices.theta-series.md` with `tests/scenarios/laws/definite-lattices.theta-series/example.json`. Check the request, answer and admitted region against the reference implementation. Check `definite-lattices.isometry` (A3 ≅ D3). Run every listed wire scenario.
Acceptance: just test-push

### Unit U118: T49027
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T49027 id = "T49027"
    order = 93
    prerequisites = ["dzackgarza/lean-categories#280:T49013", "dzackgarza/lean-categories#280:T40097", "dzackgarza/lean-categories#280:T40098"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v4.414. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 017 v4.414, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U103: T49012
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
Agent: standard
- [ ] T49012 id = "T49012"
    order = 94
    prerequisites = ["T49027", "T40061"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to distinguish definite lattices by theta series, root systems and explicit isometries (`definite-lattices.theta-series`). Role: contract. Items: `definite-lattices.theta-series`, `definite-lattices.theta-modular`, `definite-lattices.theta-harmonic`. The exported rows state the mathematics; the entries are in the category file [definite-lattices](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/definite-lattices.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U62: T40062
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.5h
Agent: standard
- [ ] T40062 id = "T40062"
    order = 95
    prerequisites = ["T49027", "T49012"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to distinguish definite lattices by theta series, root systems and explicit isometries (`definite-lattices.isometry`). Role: contract. Items: `definite-lattices.theta-degree-g`, `definite-lattices.automorphism-group`, `definite-lattices.isometry`, `definite-lattices.perfect-form`, `definite-lattices.sublattices`, `definite-lattices.niemeier`. The exported rows state the mathematics; the entries are in the category file [definite-lattices](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/definite-lattices.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v4.40: Test existence of primitive embeddings and isometries of integral lattices
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `034.primitive-embedding-exists` (Every even lattice of signature (1,ρ−1) with ρ ≤ 10 embeds primitively in Λ_K3) from the public protocol. These obligations support the calculation “Test existence of primitive embeddings and isometries of integral lattices”.
Inspect: Compare `api/obligations/034.primitive-embedding-exists.md` with `tests/scenarios/laws/034.primitive-embedding-exists/example.json`. Check the request, answer and admitted region against the reference implementation. Check `034.isometric` (U⊥E8² ≅ U⊥D16⁺), `034.represents` (⟨1,1,1⟩ represents 3). Run every listed wire scenario.
Acceptance: just test-push

### Unit U63: T40063
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T40063 id = "T40063"
    order = 96
    prerequisites = ["dzackgarza/lean-categories#280:T40099", "dzackgarza/lean-categories#280:T40100"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v4.40. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 017 v4.40, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U64: T40064
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.5h
Agent: standard
- [ ] T40064 id = "T40064"
    order = 97
    prerequisites = ["T40063", "T40045"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to test existence of primitive embeddings and isometries of integral lattices. Role: contract. Items: `034.orthogonal-decomposition`, `034.primitive-embedding-exists`, `034.o-plus`, `034.isometric`, `034.represents`, `034.homogeneous-space`. The exported rows state the mathematics; the entries are in the category file [034-integral-lattice](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/034-integral-lattice.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v4.415: Find a short basis and verify congruence of the resulting Gram matrices
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `based-lattices.short-basis` (For E8 a basis of norm-2 vectors exists) from the public protocol. These obligations support the calculation “Find a short basis and verify congruence of the resulting Gram matrices”.
Inspect: Compare `api/obligations/based-lattices.short-basis.md` with `tests/scenarios/laws/based-lattices.short-basis/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U119: T49028
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T49028 id = "T49028"
    order = 98
    prerequisites = ["dzackgarza/lean-categories#280:T40101", "dzackgarza/lean-categories#280:T40102"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v4.415. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 017 v4.415, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U65: T40065
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
Agent: standard
- [ ] T40065 id = "T40065"
    order = 99
    prerequisites = ["T49028", "T40059"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to find a short basis and verify congruence of the resulting Gram matrices. Role: contract. Items: `based-lattices.hkz`, `based-lattices.minkowski`, `based-lattices.short-basis`. The exported rows state the mathematics; the entries are in the category file [based-lattices](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/based-lattices.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v4.203: Enumerate a genus by neighbours and identify its definite root lattices
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `lattice-genera.representatives` (The genus of ⟨1⟩^{⊥9} gives ⟨1⟩^{⊥9}, E8⊥⟨1⟩) from the public protocol. These obligations support the calculation “Enumerate a genus by neighbours and identify its definite root lattices”.
Inspect: Compare `api/obligations/lattice-genera.representatives.md` with `tests/scenarios/laws/lattice-genera.representatives/example.json`. Check the request, answer and admitted region against the reference implementation. Check `lattice-genera.neighbour-graph` (For E8, p = 2, the single entry is 135), `definite-lattices.ade-classification` (A3 = D3 is counted once). Run every listed wire scenario.
Acceptance: just test-push

### Unit U89: T48004
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: weaker
- [ ] T48004 id = "T48004"
    order = 100
    prerequisites = ["dzackgarza/lean-categories#280:T40103", "dzackgarza/lean-categories#280:T40104"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v4.203. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 017 v4.203, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U66: T40066
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
Agent: standard
- [ ] T40066 id = "T40066"
    order = 101
    prerequisites = ["T48004", "T49010"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to enumerate a genus by neighbours and identify its definite root lattices (`lattice-genera.representatives`). Role: contract. Items: `lattice-genera.finite-classes`, `lattice-genera.representatives`, `lattice-genera.neighbour-graph`, `lattice-genera.siegel-weil`. The exported rows state the mathematics; the entries are in the category file [lattice-genera](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/lattice-genera.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U67: T40067
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T40067 id = "T40067"
    order = 102
    prerequisites = ["T48004", "T40062"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to enumerate a genus by neighbours and identify its definite root lattices (`definite-lattices.ade-classification`). Role: contract. Items: `definite-lattices.ade-classification`. The exported rows state the mathematics; the entries are in the category file [definite-lattices](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/definite-lattices.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v4.204: Reduce a ternary quadratic form and recover a complementary subform
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `based-quadratic-modules.equivalent` (x²+xy+y² ~ x²−xy+y²) from the public protocol. These obligations support the calculation “Reduce a ternary quadratic form and recover a complementary subform”.
Inspect: Compare `api/obligations/based-quadratic-modules.equivalent.md` with `tests/scenarios/laws/based-quadratic-modules.equivalent/example.json`. Check the request, answer and admitted region against the reference implementation. Check `based-quadratic-modules.reduce-ternary` (x²+y²+z² is reduced). Run every listed wire scenario.
Acceptance: just test-push

### Unit U90: T48005
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: weaker
- [ ] T48005 id = "T48005"
    order = 103
    prerequisites = ["dzackgarza/lean-categories#280:T40105"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v4.204. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 017 v4.204, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U68: T40068
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
Agent: standard
- [ ] T40068 id = "T40068"
    order = 104
    prerequisites = ["T48005", "T40025"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to reduce a ternary quadratic form and recover a complementary subform. Role: contract. Items: `based-quadratic-modules.equivalent`, `based-quadratic-modules.reduce-ternary`. The exported rows state the mathematics; the entries are in the category file [based-quadratic-modules](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/based-quadratic-modules.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v4.41: Relate reduction and composition of binary quadratic forms to ideals and Pell equations
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `binary-quadratic-forms.reduce` ((3,7,5) (D = −11) reduces to (1,1,3)) from the public protocol. These obligations support the calculation “Relate reduction and composition of binary quadratic forms to ideals and Pell equations”.
Inspect: Compare `api/obligations/binary-quadratic-forms.reduce.md` with `tests/scenarios/laws/binary-quadratic-forms.reduce/example.json`. Check the request, answer and admitted region against the reference implementation. Check `binary-quadratic-forms.composition` (C(−23) ≅ ℤ/3, generated by (2,1,3)), `continued-fractions.pell` (for d = 2 the least solution of x²−2y² = 1 is (3,2)). Run every listed wire scenario.
Acceptance: just test-push

### Unit U69: T40069
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T40069 id = "T40069"
    order = 105
    prerequisites = ["dzackgarza/lean-categories#280:T40106", "dzackgarza/lean-categories#280:T40107", "dzackgarza/lean-categories#280:T40108", "dzackgarza/lean-categories#280:T40109", "dzackgarza/lean-categories#280:T40110", "dzackgarza/lean-categories#280:T40111"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v4.41. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 017 v4.41, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U70: T40070
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
Agent: standard
- [ ] T40070 id = "T40070"
    order = 106
    prerequisites = ["T40069"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to relate reduction and composition of binary quadratic forms to ideals and Pell equations (`binary-quadratic-forms.reduce`). Role: contract. Items: `binary-quadratic-forms.form`, `binary-quadratic-forms.to-quadratic`, `binary-quadratic-forms.fundamental-discriminant`, `binary-quadratic-forms.reduced`, `binary-quadratic-forms.reduce`, `binary-quadratic-forms.automorphs`, `binary-quadratic-forms.to-ideals`, `binary-quadratic-forms.composition`. The exported rows state the mathematics; the entries are in the category file [binary-quadratic-forms](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/binary-quadratic-forms.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U71: T40071
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
Agent: standard
- [ ] T40071 id = "T40071"
    order = 107
    prerequisites = ["T40069", "T40070"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to relate reduction and composition of binary quadratic forms to ideals and Pell equations (`binary-quadratic-forms.genera`). Role: contract. Items: `binary-quadratic-forms.genera`, `binary-quadratic-forms.solve`, `binary-quadratic-forms.cm-point`. The exported rows state the mathematics; the entries are in the category file [binary-quadratic-forms](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/binary-quadratic-forms.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U72: T40072
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T40072 id = "T40072"
    order = 108
    prerequisites = ["T40069"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to relate reduction and composition of binary quadratic forms to ideals and Pell equations (`continued-fractions.pell`). Role: contract. Items: `continued-fractions.pell`. The exported rows state the mathematics; the entries are in the category file [continued-fractions](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/continued-fractions.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U73: T40073
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T40073 id = "T40073"
    order = 109
    prerequisites = ["T40069"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to relate reduction and composition of binary quadratic forms to ideals and Pell equations (`effective-reals.integer-relation`). Role: contract. Items: `effective-reals.integer-relation`. The exported rows state the mathematics; the entries are in the category file [effective-reals](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/effective-reals.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v4.42: Recover invariant lattices and discriminant actions of finite order isometries
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `equivariant-lattices.invariant` ((U,swap): L^G = ⟨2⟩, L_G = ⟨−2⟩, index 2) from the public protocol. These obligations support the calculation “Recover invariant lattices and discriminant actions of finite order isometries”.
Inspect: Compare `api/obligations/equivariant-lattices.invariant.md` with `tests/scenarios/laws/equivariant-lattices.invariant/example.json`. Check the request, answer and admitted region against the reference implementation. Check `equivariant-lattices.classify-finite-order` (E8 has one class of f without fixed vectors of order 5: char. poly Φ_5²). Run every listed wire scenario.
Acceptance: just test-push

### Unit U74: T40074
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T40074 id = "T40074"
    order = 110
    prerequisites = ["dzackgarza/lean-categories#280:T40112", "dzackgarza/lean-categories#280:T40113", "dzackgarza/lean-categories#280:T40114", "dzackgarza/lean-categories#280:T40115"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v4.42. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 017 v4.42, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U75: T40075
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
Agent: standard
- [ ] T40075 id = "T40075"
    order = 111
    prerequisites = ["T40074"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover invariant lattices and discriminant actions of finite order isometries. Role: contract. Items: `equivariant-lattices.action`, `equivariant-lattices.invariant`, `equivariant-lattices.centralizer`, `equivariant-lattices.involutions`, `equivariant-lattices.isotypic`, `equivariant-lattices.invariant-forms`, `equivariant-lattices.hermitian-transfer`, `equivariant-lattices.classify-finite-order`. The exported rows state the mathematics; the entries are in the category file [equivariant-lattices](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/equivariant-lattices.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v4.44: Construct a Weyl chamber of a Lorentzian lattice and recover its Coxeter diagram and cusps
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `lorentzian-lattices.chamber` (For U⊥A1(−1), D/ℝ_{>0} is the (2,3,∞) triangle) from the public protocol. These obligations support the calculation “Construct a Weyl chamber of a Lorentzian lattice and recover its Coxeter diagram and cusps”.
Inspect: Compare `api/obligations/lorentzian-lattices.chamber.md` with `tests/scenarios/laws/lorentzian-lattices.chamber/example.json`. Check the request, answer and admitted region against the reference implementation. Check `lorentzian-lattices.vinberg` (U⊥E8(−1), S = {−2}: 10 roots, diagram E10 = T_{2,3,7}), `lorentzian-lattices.cusps` (II_{1,25}: 24 orbits). Run every listed wire scenario.
Acceptance: just test-push

### Unit U80: T40080
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T40080 id = "T40080"
    order = 112
    prerequisites = ["dzackgarza/lean-categories#280:T40121", "dzackgarza/lean-categories#280:T40122", "dzackgarza/lean-categories#280:T40123", "dzackgarza/lean-categories#280:T40124", "dzackgarza/lean-categories#280:T40125"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v4.44. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 017 v4.44, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U81: T40081
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
Agent: standard
- [ ] T40081 id = "T40081"
    order = 113
    prerequisites = ["T40080"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to construct a Weyl chamber of a Lorentzian lattice and recover its Coxeter diagram and cusps (`lorentzian-lattices.chamber`). Role: contract. Items: `lorentzian-lattices.light-cone`, `lorentzian-lattices.hyperbolic-space`, `lorentzian-lattices.walls`, `lorentzian-lattices.weyl-group`, `lorentzian-lattices.chamber`, `lorentzian-lattices.coxeter-diagram`, `lorentzian-lattices.finite-volume`, `lorentzian-lattices.vinberg`. The exported rows state the mathematics; the entries are in the category file [lorentzian-lattices](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/lorentzian-lattices.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U82: T40082
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.25h
Agent: standard
- [ ] T40082 id = "T40082"
    order = 114
    prerequisites = ["T40080", "T40081"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to construct a Weyl chamber of a Lorentzian lattice and recover its Coxeter diagram and cusps (`lorentzian-lattices.cusps`). Role: contract. Items: `lorentzian-lattices.reflective`, `lorentzian-lattices.cusps`, `lorentzian-lattices.weyl-vector`, `lorentzian-lattices.folding`, `lorentzian-lattices.gram-example`. The exported rows state the mathematics; the entries are in the category file [lorentzian-lattices](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/lorentzian-lattices.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v4.205: Determine the Hermitian genus of a lattice from its sesquilinear form
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `sesquilinear-forms.hermitian-lattice` (ℤ[i]·½ with xȳ has dual 2ℤ[i]) from the public protocol. These obligations support the calculation “Determine the Hermitian genus of a lattice from its sesquilinear form”.
Inspect: Compare `api/obligations/sesquilinear-forms.hermitian-lattice.md` with `tests/scenarios/laws/sesquilinear-forms.hermitian-lattice/example.json`. Check the request, answer and admitted region against the reference implementation. Check `sesquilinear-forms.hermitian-genus` (The genus of ⟨1⟩ over ℤ[i] has one class). Run every listed wire scenario.
Acceptance: just test-push

### Unit U91: T48006
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: weaker
- [ ] T48006 id = "T48006"
    order = 115
    prerequisites = ["dzackgarza/lean-categories#280:T40126"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v4.205. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 017 v4.205, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U83: T40083
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
Agent: standard
- [ ] T40083 id = "T40083"
    order = 116
    prerequisites = ["T48006", "T40013"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to determine the Hermitian genus of a lattice from its sesquilinear form. Role: contract. Items: `sesquilinear-forms.hermitian-lattice`, `sesquilinear-forms.hermitian-genus`. The exported rows state the mathematics; the entries are in the category file [sesquilinear-forms](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/sesquilinear-forms.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v4.45: Find a Lagrangian and compute the symplectic reduction
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `symplectic-modules.lagrangian` (In ℤ², every primitive line is Lagrangian) from the public protocol. These obligations support the calculation “Find a Lagrangian and compute the symplectic reduction”.
Inspect: Compare `api/obligations/symplectic-modules.lagrangian.md` with `tests/scenarios/laws/symplectic-modules.lagrangian/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U84: T40084
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T40084 id = "T40084"
    order = 117
    prerequisites = ["dzackgarza/lean-categories#280:T49005", "dzackgarza/lean-categories#280:T40127"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v4.45. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 017 v4.45, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U85: T40085
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T40085 id = "T40085"
    order = 118
    prerequisites = ["T40084", "T40015"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to find a Lagrangian and compute the symplectic reduction. Role: contract. Items: `symplectic-modules.lagrangian`. The exported rows state the mathematics; the entries are in the category file [symplectic-modules](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/symplectic-modules.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

<!-- itree-task-document:v1:end -->
