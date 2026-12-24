# Tasks for [Version 2: contract of the ordinary categories: sets, orders, groups, rings, modules](https://github.com/dzackgarza/lean-cas-dsl-leaf-contracts/issues/20)

The tasks below are the authority for the work of this feature. The first list was produced by `scripts/plan_versions.py` of cas-dsl from the category catalogue and from the records in [records/](records/). Boxes and evidence are changed by the workflow only; ids are never reused. The [roadmap](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/roadmap.md) lists the milestones of all versions, and [plan/milestones.tsv](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/plan/milestones.tsv) has one row for each milestone with its title, its features and its task counts. The repository is pushed after the last task of each `## Milestone` section, when `just test-push` has passed, and at no other point.

<!-- itree-task-document:v1:start -->
## Milestone v2.16: Requests and replies travel by a maintained message transport
Deliverable: the Lean caller and the Python programs exchange requests and replies as JSON-RPC 2.0 messages through published libraries, and [docs/transport.md](https://github.com/dzackgarza/lean-cas-dsl-leaf-contracts/blob/main/docs/transport.md) states the comparison and the choice.
Inspect: open `docs/transport.md`; run `.lake/build/bin/cas-peer run tests/scenarios/transport/non-ascii.json -- .venv/bin/python tests/leaves/immediate.py`, which prints the string `ℤ😀` that went through both libraries unchanged.
Acceptance: just test-ci

### Unit 1: T610
Paths: CasContract/Port.lean, python/cas_port.py, python/cas_session.py, python/cas_transport.py, python/pylsp_jsonrpc/**, peer/Driver.lean, peer/protocol_peer.py, pyproject.toml, uv.lock, tests/contract/**, tests/leaves/**, tests/scenarios/**, docs/transport.md
Budget: 4h
- [ ] T610 id = "T610"
    order = 0
    prerequisites = ["dzackgarza/lean-cas-dsl-leaf-contracts#1:T020"]
    requirements = ["FR-004"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Replace the frame functions by JSON-RPC messages in both bindings. Role: contract. Agent: frontier. Proves: neither binding contains its own reading of bytes, length prefix or text encoding. Full text: [records/V2-M00.md](records/V2-M00.md), section T610."
    acceptance = "- `grep -rnE 'readExact|_read_exact|getLine|int\\(line\\)' CasContract python/cas_*.py peer` prints nothing.\n- `grep -rln 'cas-computation/3' CasContract python peer tests` prints only `tests/scenarios/negotiation-incompatible-major.json`.\n- `uv run --frozen --no-sync pytest -q tests/contract` exits 0 with no skipped test.\n- `just test-commit` exits 0."

### Unit 2: T611
Paths: tests/contract/test_transport.py, tests/scenarios/transport/**, tests/leaves/**
Budget: 3h
- [ ] T611 id = "T611"
    order = 1
    prerequisites = ["T610"]
    requirements = ["FR-004"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Test the transport on real processes. Role: contract. Agent: weaker. Proves: the transport carries every text and reports each defect with its kind. Full text: [records/V2-M00.md](records/V2-M00.md), section T611."
    acceptance = "- `uv run --frozen --no-sync pytest -q tests/contract/test_transport.py` exits 0 with at least 12 passed tests and no skipped test.\n- `ls tests/scenarios/transport | wc -l` prints at least `4`.\n- `just test-commit` exits 0."

### Unit 3: T612
Paths: api/**, README.md, AGENTS.md, peer/README.md, specs/001-released-contract-v2/spec.md, docs/releases/protocol-4.md, tests/contract/test_document_examples.py
Budget: 3h
- [ ] T612 id = "T612"
    order = 2
    prerequisites = ["T611"]
    requirements = ["FR-002", "FR-004"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the protocol cas-computation/4. Role: contract. Agent: weaker. Proves: the published documents describe the transport that the libraries implement. Full text: [records/V2-M00.md](records/V2-M00.md), section T612."
    acceptance = "- `just export-api && git diff --exit-code api/` exits 0 on the committed tree.\n- `grep -rln 'cas-computation/3' api README.md AGENTS.md peer` prints nothing.\n- `just test-ci` exits 0."

## Milestone v2.30: Sets (1 of 6)
Deliverable: the obligation pages and the wire scenarios of 14 obligations and 2 new value forms of `001-sets`
Inspect: open `api/obligations/001.naturals.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/001.naturals/example.json` holds the request and the answer of the example: with X=ℕ, x=1, g(k)=2k, u(10)=1024
Acceptance: just test-push

### Unit 4: T20001
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T20001 id = "T20001"
    order = 3
    prerequisites = ["dzackgarza/lean-categories#278:T20005"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.30. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.30, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 5: T20002
Paths: api/**, CasContract/**, tests/scenarios/laws/**, tests/scenarios/forms/**
Budget: 2h
- [ ] T20002 id = "T20002"
    order = 4
    prerequisites = ["T20001"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Sets (001-sets), part 1 of 2. Role: contract. Items: `001.naturals`, `001.number-sets` (form: a rational number as a pair of a numerator and a denominator that is not zero, reduced or not; an exact real or complex number as a registered number or function applied to values of this kind, such as √ at 2; a malformed number has the denominator 0), `001.equal-elements`, `001.is-surjective`, `001.initial`, `001.equalizer`, `001.pullback`, `001.is-injective`. The exported rows state the mathematics; the entries are in the category file [001-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/001-sets.md). The value that stands in the bracket after an item needs a form of its own. Define it in `CasContract/Value.lean` with its encoder, decoder and round-trip check, describe it in `api/wire-examples.md` with one example, and write `tests/scenarios/forms/<item id>/accepted.json` and `malformed.json`; the second one breaks the condition that the bracket states. A map or a family is sent as a registered map or by its values on a finite index set, never as text of a program. Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `cas-peer run` accepts each `accepted.json` and prints `malformed` for each `malformed.json` below `tests/scenarios/forms/` of these items; `just test-commit` exits 0."

### Unit 6: T20003
Paths: api/**, CasContract/**, tests/scenarios/laws/**, tests/scenarios/forms/**
Budget: 1.5h
- [ ] T20003 id = "T20003"
    order = 5
    prerequisites = ["T20002"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Sets (001-sets), part 2 of 2. Role: contract. Items: `001.inverse`, `001.section`, `001.limit` (form: a point of a product with an index set I, finite or not, as I with a registered family i ↦ x_i, x_i in X_i, and a projection as the product with an index; a malformed point has a family with another index set), `001.hom-set`, `001.image`, `001.factor-through-mono`. The exported rows state the mathematics; the entries are in the category file [001-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/001-sets.md). The value that stands in the bracket after an item needs a form of its own. Define it in `CasContract/Value.lean` with its encoder, decoder and round-trip check, describe it in `api/wire-examples.md` with one example, and write `tests/scenarios/forms/<item id>/accepted.json` and `malformed.json`; the second one breaks the condition that the bracket states. A map or a family is sent as a registered map or by its values on a finite index set, never as text of a program. Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `cas-peer run` accepts each `accepted.json` and prints `malformed` for each `malformed.json` below `tests/scenarios/forms/` of these items; `just test-commit` exits 0."

## Milestone v2.31: Sets (2 of 6); Quotients of sets (1 of 3)
Deliverable: the obligation pages and the wire scenarios of 15 obligations and 1 new value form of `001-sets` and `073-quotients-sets`
Inspect: open `api/obligations/001.subobject-classifier.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/001.subobject-classifier/example.json` holds the request and the answer of the example: χ of the even integers sends 3 to false
Acceptance: just test-push

### Unit 7: T20004
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T20004 id = "T20004"
    order = 6
    prerequisites = ["dzackgarza/lean-categories#278:T20011", "dzackgarza/lean-categories#278:T20012"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.31. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.31, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 8: T20005
Paths: api/**, CasContract/**, tests/scenarios/laws/**, tests/scenarios/forms/**
Budget: 2h
- [ ] T20005 id = "T20005"
    order = 7
    prerequisites = ["T20004"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Sets (001-sets), part 1 of 2. Role: contract. Items: `001.subobject-classifier`, `001.powerset`, `001.powerset-preimage`, `001.image-preimage-adjunction`, `001.subset-by-predicate` (derived; form: a subset of a set X, finite or not, as X with a registered predicate on X, or as the image of a registered map into X; a malformed subset has a predicate on another set), `001.quotient`, `001.quotient-map`, `001.singleton`. The exported rows state the mathematics; the entries are in the category file [001-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/001-sets.md). The value that stands in the bracket after an item needs a form of its own. Define it in `CasContract/Value.lean` with its encoder, decoder and round-trip check, describe it in `api/wire-examples.md` with one example, and write `tests/scenarios/forms/<item id>/accepted.json` and `malformed.json`; the second one breaks the condition that the bracket states. A map or a family is sent as a registered map or by its values on a finite index set, never as text of a program. An item marked derived is composed by the kernel. It gets its value form and no page below `api/obligations/`. Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `cas-peer run` accepts each `accepted.json` and prints `malformed` for each `malformed.json` below `tests/scenarios/forms/` of these items; `just test-commit` exits 0."

### Unit 9: T20006
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.75h
- [ ] T20006 id = "T20006"
    order = 8
    prerequisites = ["T20005"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Sets (001-sets), part 2 of 2. Role: contract. Items: `001.finite-subsets`, `001.multisets`, `001.lists`, `001.evaluate-at-points`, `001.generated-subset`, `001.approximate-real`, `001.mono-epi-factorisation`. The exported rows state the mathematics; the entries are in the category file [001-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/001-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 10: T20007
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T20007 id = "T20007"
    order = 9
    prerequisites = ["T20006"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Quotients of sets (073-quotients-sets). Role: contract. Items: `073.generated-equivalence`. The exported rows state the mathematics; the entries are in the category file [073-quotients-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/073-quotients-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.32: Sets (3 of 6); Arrows of sets (1 of 3); Categories (1 of 5)
Deliverable: the obligation pages and the wire scenarios of 8 obligations of `001-sets`, `041-arrows-sets` and `categories`
Inspect: open `api/obligations/001.coequalizer.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/001.coequalizer/example.json` holds the request and the answer of the example: for f,g:{a}→[3] with f(a)=0, g(a)=2 the quotient has 2 elements
Acceptance: just test-push

### Unit 11: T20008
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T20008 id = "T20008"
    order = 10
    prerequisites = ["dzackgarza/lean-categories#278:T20013", "dzackgarza/lean-categories#278:T20016", "dzackgarza/lean-categories#278:T20017"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.32. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.32, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 12: T20009
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T20009 id = "T20009"
    order = 11
    prerequisites = ["T20008"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Sets (001-sets). Role: contract. Items: `001.coequalizer`, `001.colimit`. The exported rows state the mathematics; the entries are in the category file [001-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/001-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 13: T20010
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
- [ ] T20010 id = "T20010"
    order = 12
    prerequisites = ["T20009"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Arrows of sets (041-arrows-sets). Role: contract. Items: `041.arrow`, `041.square`, `041.arrow-map`, `041.element-family`. The exported rows state the mathematics; the entries are in the category file [041-arrows-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/041-arrows-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 14: T20011
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T20011 id = "T20011"
    order = 13
    prerequisites = ["T20010"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Categories (categories). Role: contract. Items: `categories.category`, `categories.functor`. The exported rows state the mathematics; the entries are in the category file [categories](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/categories.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.34: Cardinals (1 of 3); Core of sets (1 of 4)
Deliverable: the obligation pages and the wire scenarios of 12 obligations of `003-cardinals` and `002-core-sets`
Inspect: open `api/obligations/003.power.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/003.power/example.json` holds the request and the answer of the example: 2^3=8 and (2^ℵ₀)^ℵ₀=2^ℵ₀
Acceptance: just test-push

### Unit 15: T20012
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T20012 id = "T20012"
    order = 14
    prerequisites = ["dzackgarza/lean-categories#278:T20022"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.34. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.34, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 16: T20013
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T20013 id = "T20013"
    order = 15
    prerequisites = ["T20012"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Cardinals (003-cardinals). Role: contract. Items: `003.cardinal`, `003.sum`, `003.product`, `003.power`, `003.to-natural`, `003.beth`, `003.equality`, `003.aleph`. The exported rows state the mathematics; the entries are in the category file [003-cardinals](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/003-cardinals.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 17: T20014
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
- [ ] T20014 id = "T20014"
    order = 16
    prerequisites = ["T20013"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Core of sets (002-core-sets). Role: contract. Items: `002.iso`, `002.compose`, `002.cardinality`, `002.iso-set`. The exported rows state the mathematics; the entries are in the category file [002-core-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/002-core-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.35: Finite sets (1 of 4); Sets (4 of 6); Preordered sets (1 of 3); and 1 more category
Deliverable: the obligation pages and the wire scenarios of 7 obligations of `005-finite-sets`, `preorders` and `008-partial-orders`
Inspect: open `api/obligations/005.is-finite.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/005.is-finite/example.json` holds the request and the answer of the example: {n∈ℤ : n²≤10} is finite with 7 elements
Acceptance: just test-push

### Unit 18: T20015
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T20015 id = "T20015"
    order = 17
    prerequisites = ["dzackgarza/lean-categories#278:T20025", "dzackgarza/lean-categories#278:T20026", "dzackgarza/lean-categories#278:T20028"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.35. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.35, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 19: T20016
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.25h
- [ ] T20016 id = "T20016"
    order = 18
    prerequisites = ["T20015"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Finite sets (005-finite-sets). Role: contract. Items: `005.is-finite`, `005.from-enumerated`, `005.finite-limits`, `005.finite-colimits`, `005.function-sets`. The exported rows state the mathematics; the entries are in the category file [005-finite-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/005-finite-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 20: T20017
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T20017 id = "T20017"
    order = 19
    prerequisites = ["T20016"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Preordered sets (preorders). Role: contract. Items: `preorders.preorder`. The exported rows state the mathematics; the entries are in the category file [preorders](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/preorders.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 21: T20018
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T20018 id = "T20018"
    order = 20
    prerequisites = ["T20017"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Partially ordered sets (008-partial-orders). Role: contract. Items: `008.poset`. The exported rows state the mathematics; the entries are in the category file [008-partial-orders](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/008-partial-orders.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.36: Subobjects of sets (1 of 4)
Deliverable: the obligation pages and the wire scenarios of 15 obligations of `006-subobjects-sets`
Inspect: open `api/obligations/006.from-mono.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/006.from-mono/example.json` holds the request and the answer of the example: {0,2}→[3] is a subobject with extent of 2 points
Acceptance: just test-push

### Unit 22: T20019
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T20019 id = "T20019"
    order = 21
    prerequisites = ["dzackgarza/lean-categories#278:T20033"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.36. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.36, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 23: T20020
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T20020 id = "T20020"
    order = 22
    prerequisites = ["T20019"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Subobjects of sets (006-subobjects-sets), part 1 of 2. Role: contract. Items: `006.from-mono`, `006.morphism`, `006.domain`, `006.inclusion-map`, `006.inclusion-to-arrows`, `006.empty`, `006.from-predicate`, `006.mono-over`. The exported rows state the mathematics; the entries are in the category file [006-subobjects-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/006-subobjects-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 24: T20021
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.75h
- [ ] T20021 id = "T20021"
    order = 23
    prerequisites = ["T20020"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Subobjects of sets (006-subobjects-sets), part 2 of 2. Role: contract. Items: `006.contains`, `006.equal-subobjects`, `006.inclusion`, `006.selected-inclusions`, `006.meet`, `006.join`, `006.complement`. The exported rows state the mathematics; the entries are in the category file [006-subobjects-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/006-subobjects-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.37: Subobjects of sets (2 of 4); Core of subobjects of sets (1 of 3); Subsets with a point predicate
Deliverable: the obligation pages and the wire scenarios of 7 obligations of `006-subobjects-sets`, `042-core-subobjects-sets` and `043-subsets-point-predicates`
Inspect: open `api/obligations/006.preimage.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/006.preimage/example.json` holds the request and the answer of the example: f(n)=n² on ℤ: f^{-1}{1,4}={−2,−1,1,2}
Acceptance: just test-push

### Unit 25: T20022
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T20022 id = "T20022"
    order = 24
    prerequisites = ["dzackgarza/lean-categories#278:T20035", "dzackgarza/lean-categories#278:T20039"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.37. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.37, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 26: T20023
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T20023 id = "T20023"
    order = 25
    prerequisites = ["T20022"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Subobjects of sets (006-subobjects-sets). Role: contract. Items: `006.preimage`, `006.direct-image`. The exported rows state the mathematics; the entries are in the category file [006-subobjects-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/006-subobjects-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 27: T20024
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T20024 id = "T20024"
    order = 26
    prerequisites = ["T20023"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Core of subobjects of sets (042-core-subobjects-sets). Role: contract. Items: `042.iso`. The exported rows state the mathematics; the entries are in the category file [042-core-subobjects-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/042-core-subobjects-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 28: T20025
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
- [ ] T20025 id = "T20025"
    order = 27
    prerequisites = ["T20024"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Subsets with a point predicate (043-subsets-point-predicates). Role: contract. Items: `043.object`, `043.transport`, `043.boolean-operations`, `043.point-lift`. The exported rows state the mathematics; the entries are in the category file [043-subsets-point-predicates](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/043-subsets-point-predicates.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.38: Subsets with a predicate on subsets; Core of subobjects of sets (2 of 3); Arrows of sets (2 of 3); and 1 more category
Deliverable: the obligation pages and the wire scenarios of 7 obligations of `044-subsets-subset-predicates`, `042-core-subobjects-sets`, `009-linear-orders` and `041-arrows-sets`
Inspect: open `api/obligations/044.object.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/044.object/example.json` holds the request and the answer of the example: (∅⊂[2], |A|=1) has Φ true at 2 subsets
Acceptance: just test-push

### Unit 29: T20026
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T20026 id = "T20026"
    order = 28
    prerequisites = ["dzackgarza/lean-categories#278:T20043", "dzackgarza/lean-categories#278:T20044", "dzackgarza/lean-categories#278:T20045"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.38. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.38, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 30: T20027
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
- [ ] T20027 id = "T20027"
    order = 29
    prerequisites = ["T20026"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Subsets with a predicate on subsets (044-subsets-subset-predicates). Role: contract. Items: `044.object`, `044.transport`, `044.boolean-operations`. The exported rows state the mathematics; the entries are in the category file [044-subsets-subset-predicates](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/044-subsets-subset-predicates.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 31: T20028
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T20028 id = "T20028"
    order = 30
    prerequisites = ["T20027"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Core of subobjects of sets (042-core-subobjects-sets). Role: contract. Items: `042.contains`, `042.set-eq`. The exported rows state the mathematics; the entries are in the category file [042-core-subobjects-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/042-core-subobjects-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 32: T20029
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T20029 id = "T20029"
    order = 31
    prerequisites = ["T20028"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Linearly ordered sets (009-linear-orders). Role: contract. Items: `009.linear-order`. The exported rows state the mathematics; the entries are in the category file [009-linear-orders](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/009-linear-orders.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 33: T20030
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T20030 id = "T20030"
    order = 32
    prerequisites = ["T20029"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Arrows of sets (041-arrows-sets). Role: contract. Items: `041.isomorphism`. The exported rows state the mathematics; the entries are in the category file [041-arrows-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/041-arrows-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.39: Slice of sets over B (1 of 2); Categories (2 of 5)
Deliverable: the obligation pages and the wire scenarios of 11 obligations of `060-slice-sets` and `categories`
Inspect: open `api/obligations/060.object.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/060.object/example.json` holds the request and the answer of the example: n↦n mod 3 makes ℤ an object over ℤ/3
Acceptance: just test-push

### Unit 34: T20031
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T20031 id = "T20031"
    order = 33
    prerequisites = ["dzackgarza/lean-categories#278:T20048", "dzackgarza/lean-categories#278:T20050"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.39. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.39, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 35: T20032
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.25h
- [ ] T20032 id = "T20032"
    order = 34
    prerequisites = ["T20031"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Slice of sets over B (060-slice-sets). Role: contract. Items: `060.object`, `060.morphism`, `060.base-change`, `060.to-families`, `060.dependent-product`. The exported rows state the mathematics; the entries are in the category file [060-slice-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/060-slice-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 36: T20033
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.5h
- [ ] T20033 id = "T20033"
    order = 35
    prerequisites = ["T20032"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Categories (categories). Role: contract. Items: `categories.natural-transformation`, `categories.opposite`, `categories.product`, `categories.hom-functor`, `categories.functor-category`, `categories.adjunction`. The exported rows state the mathematics; the entries are in the category file [categories](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/categories.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.40: Coslice of sets under B; Pointed sets (1 of 2); Core of pointed sets (1 of 2)
Deliverable: the obligation pages and the wire scenarios of 6 obligations of `061-coslice-sets`, `062-pointed-sets` and `063-core-pointed-sets`
Inspect: open `api/obligations/061.morphism.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/061.morphism/example.json` holds the request and the answer of the example: n↦5n preserves 0 but not 1, so it is a map under {0} only
Acceptance: just test-push

### Unit 37: T20034
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T20034 id = "T20034"
    order = 36
    prerequisites = ["dzackgarza/lean-categories#278:T20053", "dzackgarza/lean-categories#278:T20056", "dzackgarza/lean-categories#278:T20058"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.40. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.40, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 38: T20035
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
- [ ] T20035 id = "T20035"
    order = 37
    prerequisites = ["T20034"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Coslice of sets under B (061-coslice-sets). Role: contract. Items: `061.object`, `061.morphism`, `061.cobase-change`. The exported rows state the mathematics; the entries are in the category file [061-coslice-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/061-coslice-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 39: T20036
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T20036 id = "T20036"
    order = 38
    prerequisites = ["T20035"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Pointed sets (062-pointed-sets). Role: contract. Items: `062.pointed-set`, `062.zero-object`. The exported rows state the mathematics; the entries are in the category file [062-pointed-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/062-pointed-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 40: T20037
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T20037 id = "T20037"
    order = 39
    prerequisites = ["T20036"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Core of pointed sets (063-core-pointed-sets). Role: contract. Items: `063.iso`. The exported rows state the mathematics; the entries are in the category file [063-core-pointed-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/063-core-pointed-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.41: Endofunctors of sets (1 of 4)
Deliverable: the obligation pages and the wire scenarios of 11 obligations of `064-endofunctors-sets`
Inspect: open `api/obligations/064.evaluate.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/064.evaluate/example.json` holds the request and the answer of the example: ev_{[2]}(List) contains (0,1,1)
Acceptance: just test-push

### Unit 41: T20038
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T20038 id = "T20038"
    order = 40
    prerequisites = ["dzackgarza/lean-categories#278:T20062"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.41. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.41, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 42: T20039
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T20039 id = "T20039"
    order = 41
    prerequisites = ["T20038"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Endofunctors of sets (064-endofunctors-sets), part 1 of 2. Role: contract. Items: `064.functor`, `064.transformation`, `064.evaluate`, `064.compose`, `064.vertical-composite`, `064.horizontal-composite`, `064.product-exponential-adjunction`, `064.powerset-functors`. The exported rows state the mathematics; the entries are in the category file [064-endofunctors-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/064-endofunctors-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 43: T20040
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
- [ ] T20040 id = "T20040"
    order = 42
    prerequisites = ["T20039"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Endofunctors of sets (064-endofunctors-sets), part 2 of 2. Role: contract. Items: `064.monad`, `064.list-functor`, `064.list-reversal`. The exported rows state the mathematics; the entries are in the category file [064-endofunctors-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/064-endofunctors-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.42: Cardinalities (1 of 2); Cardinals (2 of 3)
Deliverable: the obligation pages and the wire scenarios of 1 obligation of `004-cardinalities`
Inspect: open `api/obligations/004.order.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/004.order/example.json` holds the request and the answer
Acceptance: just test-push

### Unit 44: T20041
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T20041 id = "T20041"
    order = 43
    prerequisites = ["dzackgarza/lean-categories#278:T20066"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.42. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.42, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 45: T20042
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T20042 id = "T20042"
    order = 44
    prerequisites = ["T20041"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Cardinalities (004-cardinalities). Role: contract. Items: `004.order`. The exported rows state the mathematics; the entries are in the category file [004-cardinalities](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/004-cardinalities.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.43: Enumerated sets (1 of 3); Countable sets (1 of 3)
Deliverable: the obligation pages and the wire scenarios of 11 obligations of `046-enumerated-sets` and `045-countable-sets`
Inspect: open `api/obligations/046.to-list.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/046.to-list/example.json` holds the request and the answer of the example: list([2]×[2])=((0,0),(0,1),(1,0),(1,1))
Acceptance: just test-push

### Unit 46: T20043
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T20043 id = "T20043"
    order = 45
    prerequisites = ["dzackgarza/lean-categories#278:T20071", "dzackgarza/lean-categories#278:T20073"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.43. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.43, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 47: T20044
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T20044 id = "T20044"
    order = 46
    prerequisites = ["T20043"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Enumerated sets (046-enumerated-sets), part 1 of 2. Role: contract. Items: `046.to-list`, `046.from-encoding`, `046.realized-positions`, `046.subset-traversal`, `046.box-traversal`, `046.coproduct-traversal`, `046.word-traversal`, `046.finite-subsets-traversal`. The exported rows state the mathematics; the entries are in the category file [046-enumerated-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/046-enumerated-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 48: T20045
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T20045 id = "T20045"
    order = 47
    prerequisites = ["T20044"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Enumerated sets (046-enumerated-sets), part 2 of 2. Role: contract. Items: `046.induced-order`. The exported rows state the mathematics; the entries are in the category file [046-enumerated-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/046-enumerated-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 49: T20046
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T20046 id = "T20046"
    order = 48
    prerequisites = ["T20045"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Countable sets (045-countable-sets). Role: contract. Items: `045.finite-limits`, `045.countable-colimits`. The exported rows state the mathematics; the entries are in the category file [045-countable-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/045-countable-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.44: Enumerated sets with monotone maps (1 of 3); Enumerated sets with enumeration-preserving maps (1 of 2); Listed sets; and 2 more categories
Deliverable: the obligation pages and the wire scenarios of 9 obligations of `067-enumerated-monotone-sets` and `listed-sets`
Inspect: open `api/obligations/067.monotone-map.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/067.monotone-map/example.json` holds the request and the answer of the example: n↦⌊n/2⌋ on ℕ is monotone
Acceptance: just test-push

### Unit 50: T20047
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T20047 id = "T20047"
    order = 49
    prerequisites = ["dzackgarza/lean-categories#278:T20074", "dzackgarza/lean-categories#278:T20078", "dzackgarza/lean-categories#278:T20079", "dzackgarza/lean-categories#278:T20083"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.44. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.44, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 51: T20048
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T20048 id = "T20048"
    order = 50
    prerequisites = ["T20047"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Enumerated sets with monotone maps (067-enumerated-monotone-sets). Role: contract. Items: `067.monotone-map`, `067.count-monotone-maps`. The exported rows state the mathematics; the entries are in the category file [067-enumerated-monotone-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/067-enumerated-monotone-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 52: T20049
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.75h
- [ ] T20049 id = "T20049"
    order = 51
    prerequisites = ["T20048"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Listed sets (listed-sets). Role: contract. Items: `listed-sets.listing`, `listed-sets.from-enumeration`, `listed-sets.deduplicate`, `listed-sets.semi-decide-member`, `listed-sets.image`, `listed-sets.countable-coproduct`, `listed-sets.pullback`. The exported rows state the mathematics; the entries are in the category file [listed-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/listed-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.45: Core of sets (2 of 4); Finite sets (2 of 4)
Deliverable: the obligation pages and the wire scenarios of 1 obligation of `002-core-sets`
Inspect: open `api/obligations/002.reversal.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/002.reversal/example.json` holds the request and the answer of the example: rev_4(0)=3, and it is an even permutation with 2 transpositions
Acceptance: just test-push

### Unit 53: T20050
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T20050 id = "T20050"
    order = 52
    prerequisites = ["dzackgarza/lean-categories#278:T20084", "dzackgarza/lean-categories#278:T20085"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.45. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.45, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 54: T20051
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T20051 id = "T20051"
    order = 53
    prerequisites = ["T20050"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Core of sets (002-core-sets). Role: contract. Items: `002.reversal`. The exported rows state the mathematics; the entries are in the category file [002-core-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/002-core-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.46: Quotients of sets (2 of 3); Sets with relations (1 of 3)
Deliverable: the obligation pages and the wire scenarios of 12 obligations of `073-quotients-sets` and `relations-sets`
Inspect: open `api/obligations/073.from-relation.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/073.from-relation/example.json` holds the request and the answer of the example: a~b iff a−b even on ℤ: two classes
Acceptance: just test-push

### Unit 55: T20052
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T20052 id = "T20052"
    order = 54
    prerequisites = ["dzackgarza/lean-categories#278:T20089", "dzackgarza/lean-categories#278:T20091"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.46. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.46, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 56: T20053
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.75h
- [ ] T20053 id = "T20053"
    order = 55
    prerequisites = ["T20052"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Quotients of sets (073-quotients-sets). Role: contract. Items: `073.from-surjection`, `073.from-relation`, `073.inclusion-to-arrows`, `073.descend`, `073.kernel-pair`, `073.class`, `073.equivalent`. The exported rows state the mathematics; the entries are in the category file [073-quotients-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/073-quotients-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 57: T20054
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.25h
- [ ] T20054 id = "T20054"
    order = 56
    prerequisites = ["T20053"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Sets with relations (relations-sets). Role: contract. Items: `relations-sets.relation`, `relations-sets.compose`, `relations-sets.converse`, `relations-sets.graph`, `relations-sets.properties`. The exported rows state the mathematics; the entries are in the category file [relations-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/relations-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.47: Sets with partial maps (1 of 2); Sets with relations (2 of 3); Diagrams of sets (1 of 2); and 1 more category
Deliverable: the obligation pages and the wire scenarios of 10 obligations of `partial-maps-sets`, `categories` and `diagrams-sets`
Inspect: open `api/obligations/partial-maps-sets.map.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/partial-maps-sets.map/example.json` holds the request and the answer of the example: x↦1/x on ℚ with domain ℚ∖{0}
Acceptance: just test-push

### Unit 58: T20055
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T20055 id = "T20055"
    order = 57
    prerequisites = ["dzackgarza/lean-categories#278:T20095", "dzackgarza/lean-categories#278:T20098"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.47. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.47, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 59: T20056
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.25h
- [ ] T20056 id = "T20056"
    order = 58
    prerequisites = ["T20055"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Sets with partial maps (partial-maps-sets). Role: contract. Items: `partial-maps-sets.map`, `partial-maps-sets.compose`, `partial-maps-sets.domain-of-definition`, `partial-maps-sets.to-pointed`, `partial-maps-sets.from-pointed`. The exported rows state the mathematics; the entries are in the category file [partial-maps-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/partial-maps-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 60: T20057
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T20057 id = "T20057"
    order = 59
    prerequisites = ["T20056"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Categories (categories). Role: contract. Items: `categories.underlying-quiver`. The exported rows state the mathematics; the entries are in the category file [categories](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/categories.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 61: T20058
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
- [ ] T20058 id = "T20058"
    order = 60
    prerequisites = ["T20057"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Diagrams of sets (diagrams-sets). Role: contract. Items: `diagrams-sets.diagram`, `diagrams-sets.pointwise-limits-and-colimits`, `diagrams-sets.limit-functor`, `diagrams-sets.colimit-functor`. The exported rows state the mathematics; the entries are in the category file [diagrams-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/diagrams-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.50: Preordered sets (2 of 3)
Deliverable: the obligation pages and the wire scenarios of 12 obligations of `preorders`
Inspect: open `api/obligations/preorders.generated-preorder.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/preorders.generated-preorder/example.json` holds the request and the answer of the example: generated by 1R2, 2R3 on {1,2,3}: 1 ≤ 3
Acceptance: just test-push

### Unit 62: T20059
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T20059 id = "T20059"
    order = 61
    prerequisites = ["dzackgarza/lean-categories#278:T20104"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.50. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.50, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 63: T20060
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T20060 id = "T20060"
    order = 62
    prerequisites = ["T20059"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Preordered sets (preorders), part 1 of 2. Role: contract. Items: `preorders.generated-preorder`, `preorders.monotone-map`, `preorders.forget-to-sets`, `preorders.discrete`, `preorders.limit`, `preorders.colimit`, `preorders.hom-preorder`, `preorders.dual`. The exported rows state the mathematics; the entries are in the category file [preorders](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/preorders.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 64: T20061
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
- [ ] T20061 id = "T20061"
    order = 63
    prerequisites = ["T20060"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Preordered sets (preorders), part 2 of 2. Role: contract. Items: `preorders.antisymmetrization`, `preorders.galois-connection`, `preorders.isomorphism`, `preorders.is-total`. The exported rows state the mathematics; the entries are in the category file [preorders](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/preorders.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.51: Partially ordered sets (2 of 5)
Deliverable: the obligation pages and the wire scenarios of 15 obligations of `008-partial-orders`
Inspect: open `api/obligations/008.discrete.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/008.discrete/example.json` holds the request and the answer of the example: Hom(Δ{0,1}, {0<1}) has 4 elements
Acceptance: just test-push

### Unit 65: T20062
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T20062 id = "T20062"
    order = 64
    prerequisites = ["dzackgarza/lean-categories#278:T20109"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.51. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.51, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 66: T20063
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T20063 id = "T20063"
    order = 65
    prerequisites = ["T20062"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Partially ordered sets (008-partial-orders), part 1 of 2. Role: contract. Items: `008.discrete`, `008.le`, `008.lt`, `008.strict-order-equivalence`, `008.limit`, `008.coproduct`, `008.subposet`, `008.embedding`. The exported rows state the mathematics; the entries are in the category file [008-partial-orders](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/008-partial-orders.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 67: T20064
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.75h
- [ ] T20064 id = "T20064"
    order = 66
    prerequisites = ["T20063"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Partially ordered sets (008-partial-orders), part 2 of 2. Role: contract. Items: `008.is-induced-subposet`, `008.isomorphism`, `008.transport`, `008.lower-sets`, `008.principal-ideal`, `008.generated-lower-set`, `008.interval`. The exported rows state the mathematics; the entries are in the category file [008-partial-orders](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/008-partial-orders.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.52: Partially ordered sets (3 of 5); Linearly ordered sets (2 of 6)
Deliverable: the obligation pages and the wire scenarios of 15 obligations of `008-partial-orders` and `009-linear-orders`
Inspect: open `api/obligations/008.covers.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/008.covers/example.json` holds the request and the answer of the example: 2 ⋖ 6 under divisibility
Acceptance: just test-push

### Unit 68: T20065
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T20065 id = "T20065"
    order = 67
    prerequisites = ["dzackgarza/lean-categories#278:T20112", "dzackgarza/lean-categories#278:T20115"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.52. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.52, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 69: T20066
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T20066 id = "T20066"
    order = 68
    prerequisites = ["T20065"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Partially ordered sets (008-partial-orders), part 1 of 2. Role: contract. Items: `008.covers`, `008.maximal-elements`, `008.greatest-element`, `008.upper-bounds`, `008.supremum`, `008.is-chain`, `008.is-antichain`, `008.lexicographic-sum`. The exported rows state the mathematics; the entries are in the category file [008-partial-orders](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/008-partial-orders.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 70: T20067
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
- [ ] T20067 id = "T20067"
    order = 69
    prerequisites = ["T20066"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Partially ordered sets (008-partial-orders), part 2 of 2. Role: contract. Items: `008.is-well-founded`, `008.is-semilattice-or-lattice`, `008.divisibility-order`. The exported rows state the mathematics; the entries are in the category file [008-partial-orders](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/008-partial-orders.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 71: T20068
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
- [ ] T20068 id = "T20068"
    order = 70
    prerequisites = ["T20067"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Linearly ordered sets (009-linear-orders). Role: contract. Items: `009.finite-chain`, `009.finite-classification`, `009.number-orders`, `009.limit`. The exported rows state the mathematics; the entries are in the category file [009-linear-orders](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/009-linear-orders.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.53: Well-ordered sets (1 of 2); Finite posets (1 of 4); Well-ordered sets and isomorphisms (1 of 3); and 3 more categories
Deliverable: the obligation pages and the wire scenarios of 8 obligations of `065-well-ordered-sets`, `008-partial-orders`, `finite-posets`, `linear-extensions` and `066-core-well-ordered-sets`
Inspect: open `api/obligations/065.initial-segment.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/065.initial-segment/example.json` holds the request and the answer of the example: the proper lower sets of ω are the [n]
Acceptance: just test-push

### Unit 72: T20069
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T20069 id = "T20069"
    order = 71
    prerequisites = ["dzackgarza/lean-categories#278:T20120", "dzackgarza/lean-categories#278:T20121", "dzackgarza/lean-categories#278:T20122", "dzackgarza/lean-categories#278:T20123"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.53. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.53, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 73: T20070
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
- [ ] T20070 id = "T20070"
    order = 72
    prerequisites = ["T20069"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Well-ordered sets (065-well-ordered-sets). Role: contract. Items: `065.least-element`, `065.initial-segment`, `065.finite-and-omega-isomorphisms`. The exported rows state the mathematics; the entries are in the category file [065-well-ordered-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/065-well-ordered-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 74: T20071
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T20071 id = "T20071"
    order = 73
    prerequisites = ["T20070"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Partially ordered sets (008-partial-orders). Role: contract. Items: `008.lexicographic-power`. The exported rows state the mathematics; the entries are in the category file [008-partial-orders](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/008-partial-orders.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 75: T20072
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T20072 id = "T20072"
    order = 74
    prerequisites = ["T20071"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Finite posets (finite-posets). Role: contract. Items: `finite-posets.is-finite`, `finite-posets.hasse-diagram`. The exported rows state the mathematics; the entries are in the category file [finite-posets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/finite-posets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 76: T20073
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T20073 id = "T20073"
    order = 75
    prerequisites = ["T20072"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Posets with a chosen linear extension (linear-extensions). Role: contract. Items: `linear-extensions.linear-extension`. The exported rows state the mathematics; the entries are in the category file [linear-extensions](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/linear-extensions.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 77: T20074
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T20074 id = "T20074"
    order = 76
    prerequisites = ["T20073"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Well-ordered sets and isomorphisms (066-core-well-ordered-sets). Role: contract. Items: `066.core-isomorphism`. The exported rows state the mathematics; the entries are in the category file [066-core-well-ordered-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/066-core-well-ordered-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.54: Ordinals (1 of 2); Well-ordered sets and isomorphisms (2 of 3); Magmas (1 of 5); and 1 more category
Deliverable: the obligation pages and the wire scenarios of 16 obligations of `068-ordinals`, `066-core-well-ordered-sets`, `010-magmas` and `011-semigroups`
Inspect: open `api/obligations/068.ordinal.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/068.ordinal/example.json` holds the request and the answer of the example: 3 is the type of {0,1,2}
Acceptance: just test-push

### Unit 78: T20075
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T20075 id = "T20075"
    order = 77
    prerequisites = ["dzackgarza/lean-categories#278:T20128", "dzackgarza/lean-categories#278:T20130"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.54. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.54, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 79: T20076
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T20076 id = "T20076"
    order = 78
    prerequisites = ["T20075"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Ordinals (068-ordinals), part 1 of 2. Role: contract. Items: `068.ordinal`, `068.le`, `068.supremum`, `068.cardinality`, `068.addition`, `068.multiplication`, `068.exponentiation`, `068.subtraction-and-division`. The exported rows state the mathematics; the entries are in the category file [068-ordinals](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/068-ordinals.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 80: T20077
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
- [ ] T20077 id = "T20077"
    order = 79
    prerequisites = ["T20076"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Ordinals (068-ordinals), part 2 of 2. Role: contract. Items: `068.cantor-normal-form`, `068.natural-sum`, `068.natural-product`. The exported rows state the mathematics; the entries are in the category file [068-ordinals](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/068-ordinals.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 81: T20078
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T20078 id = "T20078"
    order = 80
    prerequisites = ["T20077"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Well-ordered sets and isomorphisms (066-core-well-ordered-sets). Role: contract. Items: `066.order-type`. The exported rows state the mathematics; the entries are in the category file [066-core-well-ordered-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/066-core-well-ordered-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 82: T20079
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
- [ ] T20079 id = "T20079"
    order = 81
    prerequisites = ["T20078"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Magmas (010-magmas). Role: contract. Items: `010.magma`, `010.op`, `010.is-associative`. The exported rows state the mathematics; the entries are in the category file [010-magmas](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/010-magmas.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 83: T20080
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T20080 id = "T20080"
    order = 82
    prerequisites = ["T20079"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Semigroups (011-semigroups). Role: contract. Items: `011.semigroup`. The exported rows state the mathematics; the entries are in the category file [011-semigroups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/011-semigroups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.55: Enumerated sets with monotone maps (2 of 3); Bounded posets (1 of 2); Bounded lattices (1 of 2); and 5 more categories
Deliverable: the obligation pages and the wire scenarios of 11 obligations of `bounded-posets`, `complete-lattices`, `join-semilattices`, `order-lattices`, `bounded-lattices`, `distributive-lattices` and 1 more
Inspect: open `api/obligations/bounded-posets.bounded-poset.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/bounded-posets.bounded-poset/example.json` holds the request and the answer of the example: divisors of 12 with 0̂ = 1, 1̂ = 12
Acceptance: just test-push

### Unit 84: T20081
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T20081 id = "T20081"
    order = 83
    prerequisites = ["dzackgarza/lean-categories#278:T20131", "dzackgarza/lean-categories#278:T20134", "dzackgarza/lean-categories#278:T20139"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.55. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.55, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 85: T20082
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
- [ ] T20082 id = "T20082"
    order = 84
    prerequisites = ["T20081"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Bounded posets (bounded-posets). Role: contract. Items: `bounded-posets.bounded-poset`, `bounded-posets.with-bounds`, `bounded-posets.is-complemented-pair`. The exported rows state the mathematics; the entries are in the category file [bounded-posets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/bounded-posets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 86: T20083
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T20083 id = "T20083"
    order = 85
    prerequisites = ["T20082"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Complete lattices (complete-lattices). Role: contract. Items: `complete-lattices.is-complete`. The exported rows state the mathematics; the entries are in the category file [complete-lattices](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/complete-lattices.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 87: T20084
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T20084 id = "T20084"
    order = 86
    prerequisites = ["T20083"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Join-semilattices (join-semilattices). Role: contract. Items: `join-semilattices.semilattice`. The exported rows state the mathematics; the entries are in the category file [join-semilattices](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/join-semilattices.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 88: T20085
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T20085 id = "T20085"
    order = 87
    prerequisites = ["T20084"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Lattices (order-lattices). Role: contract. Items: `order-lattices.lattice`. The exported rows state the mathematics; the entries are in the category file [order-lattices](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/order-lattices.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 89: T20086
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
- [ ] T20086 id = "T20086"
    order = 88
    prerequisites = ["T20085"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Bounded lattices (bounded-lattices). Role: contract. Items: `bounded-lattices.bounded-lattice`, `bounded-lattices.complement`, `bounded-lattices.is-complemented`. The exported rows state the mathematics; the entries are in the category file [bounded-lattices](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/bounded-lattices.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 90: T20087
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T20087 id = "T20087"
    order = 89
    prerequisites = ["T20086"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Distributive lattices (distributive-lattices). Role: contract. Items: `distributive-lattices.is-distributive`. The exported rows state the mathematics; the entries are in the category file [distributive-lattices](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/distributive-lattices.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 91: T20088
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T20088 id = "T20088"
    order = 90
    prerequisites = ["T20087"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Heyting algebras (heyting-algebras). Role: contract. Items: `heyting-algebras.implication`. The exported rows state the mathematics; the entries are in the category file [heyting-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/heyting-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.56: Boolean algebras (1 of 5); Subobjects of sets (3 of 4); Unital magmas (1 of 3); and 3 more categories
Deliverable: the obligation pages and the wire scenarios of 8 obligations of `007-boolean-algebras`, `006-subobjects-sets`, `unital-magmas`, `012-monoids`, `002-core-sets` and `ordered-monoids`
Inspect: open `api/obligations/007.complement.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/007.complement/example.json` holds the request and the answer of the example: ¬ is not the identity on 𝒫({1})
Acceptance: just test-push

### Unit 92: T20089
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T20089 id = "T20089"
    order = 91
    prerequisites = ["dzackgarza/lean-categories#278:T20141", "dzackgarza/lean-categories#278:T20142", "dzackgarza/lean-categories#278:T20145", "dzackgarza/lean-categories#278:T20146"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.56. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.56, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 93: T20090
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
- [ ] T20090 id = "T20090"
    order = 92
    prerequisites = ["T20089"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Boolean algebras (007-boolean-algebras). Role: contract. Items: `007.boolean-algebra`, `007.power-set`, `007.complement`. The exported rows state the mathematics; the entries are in the category file [007-boolean-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/007-boolean-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 94: T20091
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T20091 id = "T20091"
    order = 93
    prerequisites = ["T20090"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Subobjects of sets (006-subobjects-sets). Role: contract. Items: `006.to-boolean-algebras`. The exported rows state the mathematics; the entries are in the category file [006-subobjects-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/006-subobjects-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 95: T20092
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T20092 id = "T20092"
    order = 94
    prerequisites = ["T20091"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Unital magmas (unital-magmas). Role: contract. Items: `unital-magmas.unital-magma`. The exported rows state the mathematics; the entries are in the category file [unital-magmas](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/unital-magmas.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 96: T20093
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T20093 id = "T20093"
    order = 95
    prerequisites = ["T20092"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Monoids (012-monoids). Role: contract. Items: `012.monoid`. The exported rows state the mathematics; the entries are in the category file [012-monoids](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/012-monoids.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 97: T20094
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T20094 id = "T20094"
    order = 96
    prerequisites = ["T20093"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Core of sets (002-core-sets). Role: contract. Items: `002.endomorphism-monoid`. The exported rows state the mathematics; the entries are in the category file [002-core-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/002-core-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 98: T20095
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T20095 id = "T20095"
    order = 97
    prerequisites = ["T20094"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Partially ordered monoids (ordered-monoids). Role: contract. Items: `ordered-monoids.is-compatible`. The exported rows state the mathematics; the entries are in the category file [ordered-monoids](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/ordered-monoids.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.57: Magmas (2 of 5)
Deliverable: the obligation pages and the wire scenarios of 14 obligations of `010-magmas`
Inspect: open `api/obligations/010.forget-to-sets.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/010.forget-to-sets/example.json` holds the request and the answer of the example: a bijective homomorphism has a homomorphic inverse
Acceptance: just test-push

### Unit 99: T20096
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T20096 id = "T20096"
    order = 98
    prerequisites = ["dzackgarza/lean-categories#278:T20151"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.57. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.57, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 100: T20097
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T20097 id = "T20097"
    order = 99
    prerequisites = ["T20096"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Magmas (010-magmas), part 1 of 2. Role: contract. Items: `010.forget-to-sets`, `010.hom`, `010.hom-set`, `010.is-homomorphism`, `010.is-isomorphic`, `010.submagma`, `010.congruence`, `010.generated-congruence`. The exported rows state the mathematics; the entries are in the category file [010-magmas](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/010-magmas.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 101: T20098
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.5h
- [ ] T20098 id = "T20098"
    order = 100
    prerequisites = ["T20097"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Magmas (010-magmas), part 2 of 2. Role: contract. Items: `010.quotient`, `010.kernel-congruence`, `010.coequalizer`, `010.free-magma`, `010.free-adjunction`, `010.generated-submagma`. The exported rows state the mathematics; the entries are in the category file [010-magmas](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/010-magmas.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.58: Magmas (3 of 5); Unital magmas (2 of 3)
Deliverable: the obligation pages and the wire scenarios of 8 obligations of `010-magmas` and `unital-magmas`
Inspect: open `api/obligations/010.finitely-generated.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/010.finitely-generated/example.json` holds the request and the answer of the example: (ℤ_{>0},+) is generated by 1
Acceptance: just test-push

### Unit 102: T20099
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T20099 id = "T20099"
    order = 101
    prerequisites = ["dzackgarza/lean-categories#278:T20153", "dzackgarza/lean-categories#278:T20155"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.58. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.58, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 103: T20100
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.75h
- [ ] T20100 id = "T20100"
    order = 102
    prerequisites = ["T20099"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Magmas (010-magmas). Role: contract. Items: `010.finitely-generated`, `010.opposite`, `010.is-commutative`, `010.has-unit`, `010.idempotents`, `010.center`, `010.centralizer`. The exported rows state the mathematics; the entries are in the category file [010-magmas](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/010-magmas.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 104: T20101
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T20101 id = "T20101"
    order = 103
    prerequisites = ["T20100"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Unital magmas (unital-magmas). Role: contract. Items: `unital-magmas.one`. The exported rows state the mathematics; the entries are in the category file [unital-magmas](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/unital-magmas.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.59: Semigroups (2 of 4)
Deliverable: the obligation pages and the wire scenarios of 7 obligations of `011-semigroups`
Inspect: open `api/obligations/011.forget-to-magmas.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/011.forget-to-magmas/example.json` holds the request and the answer of the example: a magma isomorphism from a semigroup to M makes M a semigroup
Acceptance: just test-push

### Unit 105: T20102
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T20102 id = "T20102"
    order = 104
    prerequisites = ["dzackgarza/lean-categories#278:T20158"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.59. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.59, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 106: T20103
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.75h
- [ ] T20103 id = "T20103"
    order = 105
    prerequisites = ["T20102"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Semigroups (011-semigroups). Role: contract. Items: `011.forget-to-magmas`, `011.free-semigroup`, `011.free-adjunction`, `011.coproduct`, `011.ideal`, `011.green-preorders`, `011.natural-idempotent-order`. The exported rows state the mathematics; the entries are in the category file [011-semigroups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/011-semigroups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.60: Monoids (2 of 5)
Deliverable: the obligation pages and the wire scenarios of 11 obligations and 1 new value form of `012-monoids`
Inspect: open `api/obligations/012.free-monoid.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/012.free-monoid/example.json` holds the request and the answer of the example: S={0,1}: 4 words of length 2
Acceptance: just test-push

### Unit 107: T20104
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T20104 id = "T20104"
    order = 106
    prerequisites = ["dzackgarza/lean-categories#278:T20164"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.60. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.60, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 108: T20105
Paths: api/**, CasContract/**, tests/scenarios/laws/**, tests/scenarios/forms/**
Budget: 2h
- [ ] T20105 id = "T20105"
    order = 107
    prerequisites = ["T20104"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Monoids (012-monoids), part 1 of 2. Role: contract. Items: `012.free-monoid`, `012.free-adjunction`, `012.power` (derived; form: the operation (x, n) ↦ xⁿ of a monoid M as a map M × ℕ → M that can stand in the place of any map, with the pair as its argument; a malformed argument has a negative n), `012.word-letters`, `012.reversal`, `012.is-unit`, `012.submonoid`, `012.order`. The exported rows state the mathematics; the entries are in the category file [012-monoids](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/012-monoids.md). The value that stands in the bracket after an item needs a form of its own. Define it in `CasContract/Value.lean` with its encoder, decoder and round-trip check, describe it in `api/wire-examples.md` with one example, and write `tests/scenarios/forms/<item id>/accepted.json` and `malformed.json`; the second one breaks the condition that the bracket states. A map or a family is sent as a registered map or by its values on a finite index set, never as text of a program. An item marked derived is composed by the kernel. It gets its value form and no page below `api/obligations/`. Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `cas-peer run` accepts each `accepted.json` and prints `malformed` for each `malformed.json` below `tests/scenarios/forms/` of these items; `just test-commit` exits 0."

### Unit 109: T20106
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
- [ ] T20106 id = "T20106"
    order = 108
    prerequisites = ["T20105"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Monoids (012-monoids), part 2 of 2. Role: contract. Items: `012.discrete-log`, `012.coproduct`, `012.endomorphism-monoid`, `012.action`. The exported rows state the mathematics; the entries are in the category file [012-monoids](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/012-monoids.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.61: Additive magmas (1 of 2); Additive semigroups (1 of 2); Additive monoids (1 of 2)
Deliverable: the obligation pages and the wire scenarios of 4 obligations of `014-additive-magmas`, `015-additive-semigroups` and `016-additive-monoids`
Inspect: open `api/obligations/014.additive-magma.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/014.additive-magma/example.json` holds the request and the answer of the example: (ℤ,+) and (ℤ,−)
Acceptance: just test-push

### Unit 110: T20107
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T20107 id = "T20107"
    order = 109
    prerequisites = ["dzackgarza/lean-categories#278:T20168", "dzackgarza/lean-categories#278:T20170"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.61. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.61, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 111: T20108
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T20108 id = "T20108"
    order = 110
    prerequisites = ["T20107"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Additive magmas (014-additive-magmas). Role: contract. Items: `014.additive-magma`. The exported rows state the mathematics; the entries are in the category file [014-additive-magmas](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/014-additive-magmas.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 112: T20109
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T20109 id = "T20109"
    order = 111
    prerequisites = ["T20108"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Additive semigroups (015-additive-semigroups). Role: contract. Items: `015.additive-semigroup`. The exported rows state the mathematics; the entries are in the category file [015-additive-semigroups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/015-additive-semigroups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 113: T20110
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T20110 id = "T20110"
    order = 112
    prerequisites = ["T20109"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Additive monoids (016-additive-monoids). Role: contract. Items: `016.additive-monoid`, `016.multiplicative`. The exported rows state the mathematics; the entries are in the category file [016-additive-monoids](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/016-additive-monoids.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.62: Commutative monoids (1 of 5); Additive commutative monoids (1 of 2); Linearly ordered sets (4 of 6)
Deliverable: the obligation pages and the wire scenarios of 10 obligations and 1 new value form of `021-commutative-monoids`, `018-additive-commutative-monoids` and `009-linear-orders`
Inspect: open `api/obligations/021.abelianization.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/021.abelianization/example.json` holds the request and the answer of the example: the abelianization of S₃ is ℤ/2
Acceptance: just test-push

### Unit 114: T20111
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T20111 id = "T20111"
    order = 113
    prerequisites = ["dzackgarza/lean-categories#278:T20174", "dzackgarza/lean-categories#278:T20176", "dzackgarza/lean-categories#278:T20177"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.62. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.62, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 115: T20112
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.75h
- [ ] T20112 id = "T20112"
    order = 114
    prerequisites = ["T20111"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Commutative monoids (021-commutative-monoids). Role: contract. Items: `021.commutative-monoid`, `021.abelianization`, `021.free-commutative-monoid`, `021.biproduct`, `021.hom-monoid`, `021.divisibility`, `021.irreducible-and-prime`. The exported rows state the mathematics; the entries are in the category file [021-commutative-monoids](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/021-commutative-monoids.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 116: T20113
Paths: api/**, CasContract/**, tests/scenarios/laws/**, tests/scenarios/forms/**
Budget: 0.5h
- [ ] T20113 id = "T20113"
    order = 115
    prerequisites = ["T20112"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Additive commutative monoids (018-additive-commutative-monoids). Role: contract. Items: `018.additive-commutative-monoid`, `018.finite-sum` (derived; form: a finite sum as a finite index set I and a map I → A, written by its values or as a registered map; a malformed sum has a map with another source). The exported rows state the mathematics; the entries are in the category file [018-additive-commutative-monoids](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/018-additive-commutative-monoids.md). The value that stands in the bracket after an item needs a form of its own. Define it in `CasContract/Value.lean` with its encoder, decoder and round-trip check, describe it in `api/wire-examples.md` with one example, and write `tests/scenarios/forms/<item id>/accepted.json` and `malformed.json`; the second one breaks the condition that the bracket states. A map or a family is sent as a registered map or by its values on a finite index set, never as text of a program. An item marked derived is composed by the kernel. It gets its value form and no page below `api/obligations/`. Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `cas-peer run` accepts each `accepted.json` and prints `malformed` for each `malformed.json` below `tests/scenarios/forms/` of these items; `just test-commit` exits 0."

### Unit 117: T20114
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T20114 id = "T20114"
    order = 116
    prerequisites = ["T20113"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Linearly ordered sets (009-linear-orders). Role: contract. Items: `009.monomial-order`, `009.named-monomial-orders`. The exported rows state the mathematics; the entries are in the category file [009-linear-orders](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/009-linear-orders.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.63: Monoids with chosen generators and relations (1 of 3)
Deliverable: the obligation pages and the wire scenarios of 8 obligations of `presented-monoids`
Inspect: open `api/obligations/presented-monoids.presentation.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/presented-monoids.presentation/example.json` holds the request and the answer of the example: ⟨a|a³=a⟩ has 3 elements
Acceptance: just test-push

### Unit 118: T20115
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T20115 id = "T20115"
    order = 117
    prerequisites = ["dzackgarza/lean-categories#278:T20180"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.63. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.63, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 119: T20116
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T20116 id = "T20116"
    order = 118
    prerequisites = ["T20115"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Monoids with chosen generators and relations (presented-monoids). Role: contract. Items: `presented-monoids.presentation`, `presented-monoids.generators`, `presented-monoids.lift`, `presented-monoids.word-problem`, `presented-monoids.rewriting-system`, `presented-monoids.is-confluent`, `presented-monoids.knuth-bendix`, `presented-monoids.normal-form`. The exported rows state the mathematics; the entries are in the category file [presented-monoids](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/presented-monoids.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.64: Groups (1 of 6)
Deliverable: the obligation pages and the wire scenarios of 14 obligations and 1 new value form of `013-groups`
Inspect: open `api/obligations/013.group.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/013.group/example.json` holds the request and the answer of the example: the units {1,3,5,7} mod 8 form a group
Acceptance: just test-push

### Unit 120: T20117
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T20117 id = "T20117"
    order = 119
    prerequisites = ["dzackgarza/lean-categories#278:T20186"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.64. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.64, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 121: T20118
Paths: api/**, CasContract/**, tests/scenarios/laws/**, tests/scenarios/forms/**
Budget: 2h
- [ ] T20118 id = "T20118"
    order = 120
    prerequisites = ["T20117"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Groups (013-groups), part 1 of 2. Role: contract. Items: `013.group`, `013.homomorphism` (form: a homomorphism with its source and target, and a composite g ∘ f with the group in the middle; in a malformed composite the target of f is not the source of g), `013.inverse`, `013.trivial-group`, `013.conjugation`, `013.kernel`, `013.free-group`, `013.free-adjunction`. The exported rows state the mathematics; the entries are in the category file [013-groups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/013-groups.md). The value that stands in the bracket after an item needs a form of its own. Define it in `CasContract/Value.lean` with its encoder, decoder and round-trip check, describe it in `api/wire-examples.md` with one example, and write `tests/scenarios/forms/<item id>/accepted.json` and `malformed.json`; the second one breaks the condition that the bracket states. A map or a family is sent as a registered map or by its values on a finite index set, never as text of a program. Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `cas-peer run` accepts each `accepted.json` and prints `malformed` for each `malformed.json` below `tests/scenarios/forms/` of these items; `just test-commit` exits 0."

### Unit 122: T20119
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.5h
- [ ] T20119 id = "T20119"
    order = 121
    prerequisites = ["T20118"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Groups (013-groups), part 2 of 2. Role: contract. Items: `013.free-group-element-methods`, `013.commutator`, `013.exponent`, `013.torsion`, `013.is-cyclic`, `013.hom-set`. The exported rows state the mathematics; the entries are in the category file [013-groups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/013-groups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.65: Groups (2 of 6); Monoids (3 of 5)
Deliverable: the obligation pages and the wire scenarios of 2 obligations of `013-groups` and `012-monoids`
Inspect: open `api/obligations/012.units.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/012.units/example.json` holds the request and the answer of the example: (ℤ/8,·)^×≅ℤ/2×ℤ/2
Acceptance: just test-push

### Unit 123: T20120
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T20120 id = "T20120"
    order = 122
    prerequisites = ["dzackgarza/lean-categories#278:T20187", "dzackgarza/lean-categories#278:T20188"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.65. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.65, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 124: T20121
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T20121 id = "T20121"
    order = 123
    prerequisites = ["T20120"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Groups (013-groups). Role: contract. Items: `013.isomorphism`. The exported rows state the mathematics; the entries are in the category file [013-groups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/013-groups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 125: T20122
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T20122 id = "T20122"
    order = 124
    prerequisites = ["T20121"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Monoids (012-monoids). Role: contract. Items: `012.units`. The exported rows state the mathematics; the entries are in the category file [012-monoids](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/012-monoids.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.66: Subgroups (1 of 5)
Deliverable: the obligation pages and the wire scenarios of 14 obligations of `040-subobjects-groups`
Inspect: open `api/obligations/040.subgroup.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/040.subgroup/example.json` holds the request and the answer of the example: A_n={σ: sign σ=1} is one in S_n
Acceptance: just test-push

### Unit 126: T20123
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T20123 id = "T20123"
    order = 125
    prerequisites = ["dzackgarza/lean-categories#278:T20193"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.66. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.66, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 127: T20124
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T20124 id = "T20124"
    order = 126
    prerequisites = ["T20123"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Subgroups (040-subobjects-groups), part 1 of 2. Role: contract. Items: `040.subgroup`, `040.domain`, `040.membership`, `040.image-preimage`, `040.lattice`, `040.comparison`, `040.cosets`, `040.transversal`. The exported rows state the mathematics; the entries are in the category file [040-subobjects-groups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/040-subobjects-groups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 128: T20125
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.5h
- [ ] T20125 id = "T20125"
    order = 127
    prerequisites = ["T20124"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Subgroups (040-subobjects-groups), part 2 of 2. Role: contract. Items: `040.normal-subgroup`, `040.normal-closure`, `040.quotient-functor`, `040.derived-subgroup`, `040.derived-series`, `040.lower-central-series`. The exported rows state the mathematics; the entries are in the category file [040-subobjects-groups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/040-subobjects-groups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.67: Sets with group action (1 of 3); Groups (3 of 6)
Deliverable: the obligation pages and the wire scenarios of 15 obligations of `074-group-actions-sets` and `013-groups`
Inspect: open `api/obligations/074.g-set.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/074.g-set/example.json` holds the request and the answer of the example: conjugation makes U(G) a G-set
Acceptance: just test-push

### Unit 129: T20126
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T20126 id = "T20126"
    order = 128
    prerequisites = ["dzackgarza/lean-categories#278:T20199"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.67. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.67, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 130: T20127
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T20127 id = "T20127"
    order = 129
    prerequisites = ["T20126"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Sets with group action (074-group-actions-sets), part 1 of 2. Role: contract. Items: `074.g-set`, `074.regular-action`, `074.orbits`, `074.restriction`, `074.stabilizer`, `074.orbit-stabilizer`, `074.transporter`, `074.canonical-representative`. The exported rows state the mathematics; the entries are in the category file [074-group-actions-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/074-group-actions-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 131: T20128
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T20128 id = "T20128"
    order = 130
    prerequisites = ["T20127"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Sets with group action (074-group-actions-sets), part 2 of 2. Role: contract. Items: `074.transitivity`. The exported rows state the mathematics; the entries are in the category file [074-group-actions-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/074-group-actions-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 132: T20129
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.5h
- [ ] T20129 id = "T20129"
    order = 131
    prerequisites = ["T20128"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Groups (013-groups). Role: contract. Items: `013.standard-groups`, `013.abelianization`, `013.conjugacy-classes`, `013.is-conjugate`, `013.is-simple`, `013.is-solvable`. The exported rows state the mathematics; the entries are in the category file [013-groups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/013-groups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.68: Torsors (1 of 2); Groups and isomorphisms (1 of 2); Subgroups (2 of 5); and 1 more category
Deliverable: the obligation pages and the wire scenarios of 11 obligations of `086-torsors`, `024-core-groups`, `040-subobjects-groups` and `074-group-actions-sets`
Inspect: open `api/obligations/086.torsor.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/086.torsor/example.json` holds the request and the answer of the example: {x∈ℤ: x≡1 mod 2} is a 2ℤ-torsor
Acceptance: just test-push

### Unit 133: T20130
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T20130 id = "T20130"
    order = 132
    prerequisites = ["dzackgarza/lean-categories#278:T20205", "dzackgarza/lean-categories#278:T20206", "dzackgarza/lean-categories#278:T20207"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.68. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.68, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 134: T20131
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
- [ ] T20131 id = "T20131"
    order = 133
    prerequisites = ["T20130"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Torsors (086-torsors). Role: contract. Items: `086.torsor`, `086.morphisms`, `086.iso-bitorsor`. The exported rows state the mathematics; the entries are in the category file [086-torsors](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/086-torsors.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 135: T20132
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
- [ ] T20132 id = "T20132"
    order = 134
    prerequisites = ["T20131"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Groups and isomorphisms (024-core-groups). Role: contract. Items: `024.isomorphism`, `024.automorphism-group`, `024.endomorphism-monoid`, `024.inner-automorphisms`. The exported rows state the mathematics; the entries are in the category file [024-core-groups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/024-core-groups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 136: T20133
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T20133 id = "T20133"
    order = 135
    prerequisites = ["T20132"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Subgroups (040-subobjects-groups). Role: contract. Items: `040.conjugate-subgroups`, `040.characteristic-subgroups`. The exported rows state the mathematics; the entries are in the category file [040-subobjects-groups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/040-subobjects-groups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 137: T20134
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T20134 id = "T20134"
    order = 136
    prerequisites = ["T20133"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Sets with group action (074-group-actions-sets). Role: contract. Items: `074.cosets-as-g-sets`, `074.fixed-points`. The exported rows state the mathematics; the entries are in the category file [074-group-actions-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/074-group-actions-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.69: Homomorphisms of groups as objects; Subgroups (3 of 5); Additive groups
Deliverable: the obligation pages and the wire scenarios of 7 obligations of `039-arrows-groups` and `017-additive-groups`
Inspect: open `api/obligations/039.arrow.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/039.arrow/example.json` holds the request and the answer of the example: (id,q): (G→G)→(G→G/N) is a square
Acceptance: just test-push

### Unit 138: T20135
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T20135 id = "T20135"
    order = 137
    prerequisites = ["dzackgarza/lean-categories#278:T20211", "dzackgarza/lean-categories#278:T20213"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.69. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.69, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 139: T20136
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
- [ ] T20136 id = "T20136"
    order = 138
    prerequisites = ["T20135"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Homomorphisms of groups as objects (039-arrows-groups). Role: contract. Items: `039.arrow`, `039.kernel`, `039.fibre`, `039.image`. The exported rows state the mathematics; the entries are in the category file [039-arrows-groups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/039-arrows-groups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 140: T20137
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
- [ ] T20137 id = "T20137"
    order = 139
    prerequisites = ["T20136"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Additive groups (017-additive-groups). Role: contract. Items: `017.additive-group`, `017.multiplicative`, `017.residue-groups`. The exported rows state the mathematics; the entries are in the category file [017-additive-groups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/017-additive-groups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.70: Abelian groups (1 of 4); Core of sets (4 of 4); Commutative monoids (2 of 5); and 1 more category
Deliverable: the obligation pages and the wire scenarios of 7 obligations of `088-abelian-groups`, `002-core-sets` and `021-commutative-monoids`
Inspect: open `api/obligations/002.automorphism-group.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/002.automorphism-group/example.json` holds the request and the answer of the example: Aut(∅) and Aut([1]) are trivial, |Aut([4])|=24
Acceptance: just test-push

### Unit 141: T20138
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T20138 id = "T20138"
    order = 140
    prerequisites = ["dzackgarza/lean-categories#278:T20216", "dzackgarza/lean-categories#278:T20218", "dzackgarza/lean-categories#278:T20219"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.70. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.70, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 142: T20139
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T20139 id = "T20139"
    order = 141
    prerequisites = ["T20138"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Abelian groups (088-abelian-groups). Role: contract. Items: `088.abelian-group`, `088.torsion-subgroup`. The exported rows state the mathematics; the entries are in the category file [088-abelian-groups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/088-abelian-groups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 143: T20140
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T20140 id = "T20140"
    order = 142
    prerequisites = ["T20139"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Core of sets (002-core-sets). Role: contract. Items: `002.automorphism-group`, `002.displacement`. The exported rows state the mathematics; the entries are in the category file [002-core-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/002-core-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 144: T20141
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
- [ ] T20141 id = "T20141"
    order = 143
    prerequisites = ["T20140"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Commutative monoids (021-commutative-monoids). Role: contract. Items: `021.reduced-quotient`, `021.gcd-lcm`, `021.factorization`. The exported rows state the mathematics; the entries are in the category file [021-commutative-monoids](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/021-commutative-monoids.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.72: Magmas with two operations (1 of 2); Rings without required unit (1 of 2)
Deliverable: the obligation pages and the wire scenarios of 15 obligations of `069-magmas-with-two-operations` and `nonunital-rings`
Inspect: open `api/obligations/069.hom.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/069.hom/example.json` holds the request and the answer of the example: On ℤ with (+,·) the identity is a morphism
Acceptance: just test-push

### Unit 145: T20142
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T20142 id = "T20142"
    order = 144
    prerequisites = ["dzackgarza/lean-categories#278:T20226"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.72. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.72, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 146: T20143
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T20143 id = "T20143"
    order = 145
    prerequisites = ["T20142"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Magmas with two operations (069-magmas-with-two-operations). Role: contract. Items: `069.hom`, `069.additive-magma`, `069.multiplicative-magma`, `069.law-subcategories`, `069.is-distributive`, `069.opposite`, `069.generated-subobject`, `069.quotient`. The exported rows state the mathematics; the entries are in the category file [069-magmas-with-two-operations](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/069-magmas-with-two-operations.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 147: T20144
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.75h
- [ ] T20144 id = "T20144"
    order = 146
    prerequisites = ["T20143"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Rings without required unit (nonunital-rings). Role: contract. Items: `nonunital-rings.hom`, `nonunital-rings.additive-group`, `nonunital-rings.multiplicative-semigroup`, `nonunital-rings.to-two-operations`, `nonunital-rings.has-unit`, `nonunital-rings.ideal`, `nonunital-rings.quotient`. The exported rows state the mathematics; the entries are in the category file [nonunital-rings](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/nonunital-rings.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.73: Semirings (1 of 3)
Deliverable: the obligation pages and the wire scenarios of 9 obligations of `019-semirings`
Inspect: open `api/obligations/019.hom.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/019.hom/example.json` holds the request and the answer of the example: Reduction ℕ→ℤ/3 is a morphism with 5↦2
Acceptance: just test-push

### Unit 148: T20145
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T20145 id = "T20145"
    order = 147
    prerequisites = ["dzackgarza/lean-categories#278:T20230"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.73. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.73, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 149: T20146
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T20146 id = "T20146"
    order = 148
    prerequisites = ["T20145"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Semirings (019-semirings), part 1 of 2. Role: contract. Items: `019.hom`, `019.additive-monoid`, `019.multiplicative-monoid`, `019.to-two-operations`, `019.naturals`, `019.subsemiring-generated`, `019.monoid-semiring`, `019.matrix-semiring`. The exported rows state the mathematics; the entries are in the category file [019-semirings](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/019-semirings.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 150: T20147
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T20147 id = "T20147"
    order = 149
    prerequisites = ["T20146"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Semirings (019-semirings), part 2 of 2. Role: contract. Items: `019.tropical`. The exported rows state the mathematics; the entries are in the category file [019-semirings](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/019-semirings.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.74: Rings (1 of 5)
Deliverable: the obligation pages and the wire scenarios of 12 obligations and 1 new value form of `020-rings`
Inspect: open `api/obligations/020.hom.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/020.hom/example.json` holds the request and the answer of the example: ℤ→ℤ/6, n↦n mod 6 is a morphism and sends 7 to 1
Acceptance: just test-push

### Unit 151: T20148
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T20148 id = "T20148"
    order = 150
    prerequisites = ["dzackgarza/lean-categories#278:T20236"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.74. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.74, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 152: T20149
Paths: api/**, CasContract/**, tests/scenarios/laws/**, tests/scenarios/forms/**
Budget: 2h
- [ ] T20149 id = "T20149"
    order = 151
    prerequisites = ["T20148"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Rings (020-rings), part 1 of 2. Role: contract. Items: `020.hom`, `020.operations` (derived; form: the operations + and · of a ring R as maps R × R → R and − as a map R → R, which can stand in the place of any map; a malformed one names an operation that a ring does not have), `020.centralizer`, `020.is-commutative`, `020.regular-elements`, `020.nilpotent-elements`, `020.idempotents`, `020.two-sided-ideal`. The exported rows state the mathematics; the entries are in the category file [020-rings](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/020-rings.md). The value that stands in the bracket after an item needs a form of its own. Define it in `CasContract/Value.lean` with its encoder, decoder and round-trip check, describe it in `api/wire-examples.md` with one example, and write `tests/scenarios/forms/<item id>/accepted.json` and `malformed.json`; the second one breaks the condition that the bracket states. A map or a family is sent as a registered map or by its values on a finite index set, never as text of a program. An item marked derived is composed by the kernel. It gets its value form and no page below `api/obligations/`. Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `cas-peer run` accepts each `accepted.json` and prints `malformed` for each `malformed.json` below `tests/scenarios/forms/` of these items; `just test-commit` exits 0."

### Unit 153: T20150
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.25h
- [ ] T20150 id = "T20150"
    order = 152
    prerequisites = ["T20149"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Rings (020-rings), part 2 of 2. Role: contract. Items: `020.two-sided-ideal-arithmetic`, `020.quotient`, `020.product-decomposition`, `020.injective-surjective`, `020.inverse-morphism`. The exported rows state the mathematics; the entries are in the category file [020-rings](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/020-rings.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.75: Rings (2 of 5); Commutative rings (1 of 4); Division rings (1 of 2); and 1 more category
Deliverable: the obligation pages and the wire scenarios of 8 obligations of `020-rings`, `019-semirings`, `022-commutative-rings` and `070-division-rings`
Inspect: open `api/obligations/020.subring-generated.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/020.subring-generated/example.json` holds the request and the answer of the example: In ℚ the subring generated by 1/2 contains 3/8
Acceptance: just test-push

### Unit 154: T20151
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T20151 id = "T20151"
    order = 153
    prerequisites = ["dzackgarza/lean-categories#278:T20240", "dzackgarza/lean-categories#278:T20242", "dzackgarza/lean-categories#278:T20244"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.75. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.75, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 155: T20152
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
- [ ] T20152 id = "T20152"
    order = 154
    prerequisites = ["T20151"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Rings (020-rings). Role: contract. Items: `020.subring-generated`, `020.is-domain`, `020.derivation`. The exported rows state the mathematics; the entries are in the category file [020-rings](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/020-rings.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 156: T20153
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T20153 id = "T20153"
    order = 155
    prerequisites = ["T20152"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Semirings (019-semirings). Role: contract. Items: `019.ring-completion`. The exported rows state the mathematics; the entries are in the category file [019-semirings](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/019-semirings.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 157: T20154
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T20154 id = "T20154"
    order = 156
    prerequisites = ["T20153"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Commutative rings (022-commutative-rings). Role: contract. Items: `022.to-rings`. The exported rows state the mathematics; the entries are in the category file [022-commutative-rings](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/022-commutative-rings.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 158: T20155
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
- [ ] T20155 id = "T20155"
    order = 157
    prerequisites = ["T20154"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Division rings (070-division-rings). Role: contract. Items: `070.is-division-ring`, `070.hom`, `070.left-and-right-quotients`. The exported rows state the mathematics; the entries are in the category file [070-division-rings](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/070-division-rings.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.76: Fields (1 of 6); The integers and their residue rings (1 of 4); Polynomial rings with chosen variables (1 of 5)
Deliverable: the obligation pages and the wire scenarios of 6 obligations of `023-fields` and `integer-ring`
Inspect: open `api/obligations/023.is-field.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/023.is-field/example.json` holds the request and the answer of the example: ℤ/5 is a field, ℤ/6 is not
Acceptance: just test-push

### Unit 159: T20156
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T20156 id = "T20156"
    order = 158
    prerequisites = ["dzackgarza/lean-categories#278:T20246", "dzackgarza/lean-categories#278:T20247", "dzackgarza/lean-categories#278:T20248"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.76. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.76, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 160: T20157
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
- [ ] T20157 id = "T20157"
    order = 159
    prerequisites = ["T20156"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Fields (023-fields). Role: contract. Items: `023.is-field`, `023.prime-fields`, `023.units-and-inverse`, `023.square-classes`. The exported rows state the mathematics; the entries are in the category file [023-fields](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/023-fields.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 161: T20158
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T20158 id = "T20158"
    order = 160
    prerequisites = ["T20157"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of The integers and their residue rings (integer-ring). Role: contract. Items: `integer-ring.integers`, `integer-ring.random-integers`. The exported rows state the mathematics; the entries are in the category file [integer-ring](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/integer-ring.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.77: Ideals of polynomial rings with a chosen monomial order and Gröbner basis (1 of 5); Eventually periodic sets of integers (1 of 2)
Deliverable: the obligation pages and the wire scenarios of 9 obligations of `groebner-ideals` and `congruence-sets`
Inspect: open `api/obligations/groebner-ideals.matrix-and-block-orders.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/groebner-ideals.matrix-and-block-orders/example.json` holds the request and the answer of the example: Rows (1,1),(0,−1) give degrevlex in two variables
Acceptance: just test-push

### Unit 162: T20159
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T20159 id = "T20159"
    order = 161
    prerequisites = ["dzackgarza/lean-categories#278:T20250", "dzackgarza/lean-categories#278:T20253"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.77. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.77, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 163: T20160
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
- [ ] T20160 id = "T20160"
    order = 162
    prerequisites = ["T20159"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Ideals of polynomial rings with a chosen monomial order and Gröbner basis (groebner-ideals). Role: contract. Items: `groebner-ideals.matrix-and-block-orders`, `groebner-ideals.leading-term`, `groebner-ideals.normal-form`. The exported rows state the mathematics; the entries are in the category file [groebner-ideals](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/groebner-ideals.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 164: T20161
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.5h
- [ ] T20161 id = "T20161"
    order = 163
    prerequisites = ["T20160"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Eventually periodic sets of integers (congruence-sets). Role: contract. Items: `congruence-sets.progression`, `congruence-sets.normal-form`, `congruence-sets.boolean-operations`, `congruence-sets.enumerate`, `congruence-sets.affine-image`, `congruence-sets.affine-preimage`. The exported rows state the mathematics; the entries are in the category file [congruence-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/congruence-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.78: Left modules over a ring (1 of 9)
Deliverable: the obligation pages and the wire scenarios of 15 obligations of `025-modules-r`
Inspect: open `api/obligations/025.from-action.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/025.from-action/example.json` holds the request and the answer of the example: Z^2 with Z[i] -> End(Z^2) sending i to (a,b)|->(-b,a) is a Z[i]-module and i(i(a,b)) = -(a,b)
Acceptance: just test-push

### Unit 165: T20162
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T20162 id = "T20162"
    order = 164
    prerequisites = ["dzackgarza/lean-categories#278:T20259"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.78. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.78, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 166: T20163
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T20163 id = "T20163"
    order = 165
    prerequisites = ["T20162"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Left modules over a ring (025-modules-r), part 1 of 2. Role: contract. Items: `025.from-action`, `025.from-scalar-operation`, `025.right-modules`, `025.regular`, `025.zero-module`, `025.integer-modules`, `025.scalar-action`, `025.element-equality`. The exported rows state the mathematics; the entries are in the category file [025-modules-r](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/025-modules-r.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 167: T20164
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.75h
- [ ] T20164 id = "T20164"
    order = 166
    prerequisites = ["T20163"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Left modules over a ring (025-modules-r), part 2 of 2. Role: contract. Items: `025.represented-by-regular`, `025.linear-map`, `025.identity`, `025.homothety`, `025.compose`, `025.hom-group`, `025.hom-module`. The exported rows state the mathematics; the entries are in the category file [025-modules-r](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/025-modules-r.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.79: Left modules over a ring (2 of 9)
Deliverable: the obligation pages and the wire scenarios of 10 obligations of `025-modules-r`
Inspect: open `api/obligations/025.endomorphism-ring.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/025.endomorphism-ring/example.json` holds the request and the answer of the example: End_Z(Z/n)=Z/n and End_Z(Q)=Q
Acceptance: just test-push

### Unit 168: T20165
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T20165 id = "T20165"
    order = 167
    prerequisites = ["dzackgarza/lean-categories#278:T20265"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.79. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.79, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 169: T20166
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T20166 id = "T20166"
    order = 168
    prerequisites = ["T20165"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Left modules over a ring (025-modules-r), part 1 of 2. Role: contract. Items: `025.endomorphism-ring`, `025.product`, `025.equalizer`, `025.quotient`, `025.snake-lemma`, `025.solve-or-refute`, `025.choose-solution`, `025.free`. The exported rows state the mathematics; the entries are in the category file [025-modules-r](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/025-modules-r.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 170: T20167
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T20167 id = "T20167"
    order = 169
    prerequisites = ["T20166"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Left modules over a ring (025-modules-r), part 2 of 2. Role: contract. Items: `025.free-forgetful-adjunction`, `025.canonical-presentation`. The exported rows state the mathematics; the entries are in the category file [025-modules-r](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/025-modules-r.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.80: Left modules over a ring (3 of 9); Submodules and monomorphisms (1 of 4)
Deliverable: the obligation pages and the wire scenarios of 8 obligations and 1 new value form of `025-modules-r` and `028-subobjects-modules-r`
Inspect: open `api/obligations/025.direct-sum.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/025.direct-sum/example.json` holds the request and the answer of the example: sum_N Z is countable
Acceptance: just test-push

### Unit 171: T20168
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T20168 id = "T20168"
    order = 170
    prerequisites = ["dzackgarza/lean-categories#278:T20270", "dzackgarza/lean-categories#278:T20271"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.80. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.80, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 172: T20169
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.75h
- [ ] T20169 id = "T20169"
    order = 171
    prerequisites = ["T20168"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Left modules over a ring (025-modules-r). Role: contract. Items: `025.direct-sum`, `025.split-sequence`, `025.free-to-functions`, `025.balanced-map`, `025.restriction-of-scalars`, `025.torsion`, `025.is-projective`. The exported rows state the mathematics; the entries are in the category file [025-modules-r](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/025-modules-r.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 173: T20170
Paths: api/**, CasContract/**, tests/scenarios/laws/**, tests/scenarios/forms/**
Budget: 0.5h
- [ ] T20170 id = "T20170"
    order = 172
    prerequisites = ["T20169"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Submodules and monomorphisms (028-subobjects-modules-r). Role: contract. Items: `028.submodule`, `028.span` (derived; form: the submodule that a family generates, as the module M with an index set X, finite or not, and a map X → M; it is never replaced by a list; a malformed span has a map into another module). The exported rows state the mathematics; the entries are in the category file [028-subobjects-modules-r](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/028-subobjects-modules-r.md). The value that stands in the bracket after an item needs a form of its own. Define it in `CasContract/Value.lean` with its encoder, decoder and round-trip check, describe it in `api/wire-examples.md` with one example, and write `tests/scenarios/forms/<item id>/accepted.json` and `malformed.json`; the second one breaks the condition that the bracket states. A map or a family is sent as a registered map or by its values on a finite index set, never as text of a program. An item marked derived is composed by the kernel. It gets its value form and no page below `api/obligations/`. Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `cas-peer run` accepts each `accepted.json` and prints `malformed` for each `malformed.json` below `tests/scenarios/forms/` of these items; `just test-commit` exits 0."

## Milestone v2.81: Left modules over a ring (4 of 9)
Deliverable: the obligation pages and the wire scenarios of 7 obligations of `025-modules-r`
Inspect: open `api/obligations/025.from-generators-relations.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/025.from-generators-relations/example.json` holds the request and the answer of the example: <a,b | 2a, 3b> over Z has an element of order 6 and is cyclic
Acceptance: just test-push

### Unit 174: T20171
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T20171 id = "T20171"
    order = 173
    prerequisites = ["dzackgarza/lean-categories#278:T20275"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.81. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.81, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 175: T20172
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.75h
- [ ] T20172 id = "T20172"
    order = 174
    prerequisites = ["T20171"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Left modules over a ring (025-modules-r). Role: contract. Items: `025.from-generators-relations`, `025.map-from-generators`, `025.map-equality`, `025.tensor`, `025.tensor-hom-adjunction`, `025.tensor-monoidal`, `025.double-dual`. The exported rows state the mathematics; the entries are in the category file [025-modules-r](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/025-modules-r.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.82: Ideals of a ring R (1 of 5); Commutative rings (2 of 4)
Deliverable: the obligation pages and the wire scenarios of 11 obligations of `047-ideals-r` and `022-commutative-rings`
Inspect: open `api/obligations/047.ideal.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/047.ideal/example.json` holds the request and the answer of the example: The ideals of ℤ/12 form the divisor lattice of 12 with 6 elements
Acceptance: just test-push

### Unit 176: T20173
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T20173 id = "T20173"
    order = 175
    prerequisites = ["dzackgarza/lean-categories#278:T20278", "dzackgarza/lean-categories#278:T20281"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.82. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.82, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 177: T20174
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.5h
- [ ] T20174 id = "T20174"
    order = 176
    prerequisites = ["T20173"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Ideals of a ring R (047-ideals-r). Role: contract. Items: `047.ideal`, `047.membership`, `047.sum`, `047.extension-contraction`, `047.annihilator`, `047.is-finitely-generated`. The exported rows state the mathematics; the entries are in the category file [047-ideals-r](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/047-ideals-r.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 178: T20175
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.25h
- [ ] T20175 id = "T20175"
    order = 177
    prerequisites = ["T20174"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Commutative rings (022-commutative-rings). Role: contract. Items: `022.divides`, `022.square-root`, `022.roots-of-unity`, `022.localization`, `022.integral-element`. The exported rows state the mathematics; the entries are in the category file [022-commutative-rings](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/022-commutative-rings.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.83: Left modules over a ring (5 of 9); Modules over varying rings (1 of 3); Linear maps as objects (1 of 3); and 1 more category
Deliverable: the obligation pages and the wire scenarios of 5 obligations of `047-ideals-r`, `026-modules-total` and `027-arrows-modules-r`
Inspect: open `api/obligations/047.is-principal.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/047.is-principal/example.json` holds the request and the answer of the example: (4,6)⊂ℤ is principal
Acceptance: just test-push

### Unit 179: T20176
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T20176 id = "T20176"
    order = 178
    prerequisites = ["dzackgarza/lean-categories#278:T20282", "dzackgarza/lean-categories#278:T20283", "dzackgarza/lean-categories#278:T20287", "dzackgarza/lean-categories#278:T20290"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.83. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.83, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 180: T20177
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T20177 id = "T20177"
    order = 179
    prerequisites = ["T20176"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Ideals of a ring R (047-ideals-r). Role: contract. Items: `047.is-principal`. The exported rows state the mathematics; the entries are in the category file [047-ideals-r](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/047-ideals-r.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 181: T20178
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T20178 id = "T20178"
    order = 180
    prerequisites = ["T20177"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Modules over varying rings (026-modules-total). Role: contract. Items: `026.semilinear-map`. The exported rows state the mathematics; the entries are in the category file [026-modules-total](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/026-modules-total.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 182: T20179
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
- [ ] T20179 id = "T20179"
    order = 181
    prerequisites = ["T20178"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Linear maps as objects (027-arrows-modules-r). Role: contract. Items: `027.square`, `027.domain`, `027.codomain`. The exported rows state the mathematics; the entries are in the category file [027-arrows-modules-r](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/027-arrows-modules-r.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.84: Modules with a chosen generating family (1 of 2); Modules with a chosen finite generating family (1 of 3); Fields (2 of 6); and 1 more category
Deliverable: the obligation pages and the wire scenarios of 9 obligations of `051-free-cover-indexed`, `020-rings` and `023-fields`
Inspect: open `api/obligations/051.from-generators.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/051.from-generators/example.json` holds the request and the answer of the example: over ℤ the family (2,3) in ℤ is an object with S = {1,2}, although ℤ has rank 1
Acceptance: just test-push

### Unit 183: T20180
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T20180 id = "T20180"
    order = 182
    prerequisites = ["dzackgarza/lean-categories#278:T20294", "dzackgarza/lean-categories#278:T20296", "dzackgarza/lean-categories#278:T20297", "dzackgarza/lean-categories#278:T20298"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.84. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.84, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 184: T20181
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.5h
- [ ] T20181 id = "T20181"
    order = 183
    prerequisites = ["T20180"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Modules with a chosen generating family (051-free-cover-indexed). Role: contract. Items: `051.from-generators`, `051.generators`, `051.forget-to-modules`, `051.fibre-is-poset`, `051.compatible-lifts`, `051.schanuel`. The exported rows state the mathematics; the entries are in the category file [051-free-cover-indexed](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/051-free-cover-indexed.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 185: T20182
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T20182 id = "T20182"
    order = 184
    prerequisites = ["T20181"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Rings (020-rings). Role: contract. Items: `020.endomorphism-ring`. The exported rows state the mathematics; the entries are in the category file [020-rings](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/020-rings.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 186: T20183
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T20183 id = "T20183"
    order = 185
    prerequisites = ["T20182"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Fields (023-fields). Role: contract. Items: `023.integers-in-fractions`, `023.finite-presentation`. The exported rows state the mathematics; the entries are in the category file [023-fields](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/023-fields.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.85: Abelian groups (2 of 4); Ideals with a chosen generating family (1 of 3); Ideals of polynomial rings with a chosen monomial order and Gröbner basis (2 of 5)
Deliverable: the obligation pages and the wire scenarios of 6 obligations of `088-abelian-groups`, `generated-ideals` and `groebner-ideals`
Inspect: open `api/obligations/088.to-modules.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/088.to-modules/example.json` holds the request and the answer of the example: tensor, Hom, exactness of 025 apply
Acceptance: just test-push

### Unit 187: T20184
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T20184 id = "T20184"
    order = 186
    prerequisites = ["dzackgarza/lean-categories#278:T20299", "dzackgarza/lean-categories#278:T20301", "dzackgarza/lean-categories#278:T20302"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.85. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.85, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 188: T20185
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T20185 id = "T20185"
    order = 187
    prerequisites = ["T20184"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Abelian groups (088-abelian-groups). Role: contract. Items: `088.to-modules`. The exported rows state the mathematics; the entries are in the category file [088-abelian-groups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/088-abelian-groups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 189: T20186
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
- [ ] T20186 id = "T20186"
    order = 188
    prerequisites = ["T20185"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Ideals with a chosen generating family (generated-ideals). Role: contract. Items: `generated-ideals.from-family`, `generated-ideals.forget-generators`, `generated-ideals.principal-generator`. The exported rows state the mathematics; the entries are in the category file [generated-ideals](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/generated-ideals.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 190: T20187
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T20187 id = "T20187"
    order = 189
    prerequisites = ["T20186"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Ideals of polynomial rings with a chosen monomial order and Gröbner basis (groebner-ideals). Role: contract. Items: `groebner-ideals.initial-ideal`, `groebner-ideals.groebner-basis`. The exported rows state the mathematics; the entries are in the category file [groebner-ideals](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/groebner-ideals.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.86: Modules with a chosen basis (1 of 2); Modules with a chosen finite ordered basis (1 of 2)
Deliverable: the obligation pages and the wire scenarios of 3 obligations of `053-based-module-indexed` and `054-based-module`
Inspect: open `api/obligations/053.to-free-cover.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/053.to-free-cover/example.json` holds the request and the answer of the example: the basis (1) of ℤ is a cover with relations 0
Acceptance: just test-push

### Unit 191: T20188
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T20188 id = "T20188"
    order = 190
    prerequisites = ["dzackgarza/lean-categories#278:T20309"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.86. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.86, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 192: T20189
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T20189 id = "T20189"
    order = 191
    prerequisites = ["T20188"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Modules with a chosen basis (053-based-module-indexed). Role: contract. Items: `053.to-free-cover`, `053.extend-to-basis`. The exported rows state the mathematics; the entries are in the category file [053-based-module-indexed](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/053-based-module-indexed.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 193: T20190
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T20190 id = "T20190"
    order = 192
    prerequisites = ["T20189"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Modules with a chosen finite ordered basis (054-based-module). Role: contract. Items: `054.basis-torsor`. The exported rows state the mathematics; the entries are in the category file [054-based-module](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/054-based-module.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.87: Based modules with all linear maps (1 of 2); Matrices over a ring R (1 of 6)
Deliverable: the obligation pages and the wire scenarios of 8 obligations and 1 new value form of `055-coord-indexed` and `matrices-r`
Inspect: open `api/obligations/055.triangular-map.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/055.triangular-map/example.json` holds the request and the answer of the example: x^n ↦ (x+1)^n is an automorphism of ℤ[x]
Acceptance: just test-push

### Unit 194: T20191
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T20191 id = "T20191"
    order = 193
    prerequisites = ["dzackgarza/lean-categories#278:T20312", "dzackgarza/lean-categories#278:T20316"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.87. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.87, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 195: T20192
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T20192 id = "T20192"
    order = 194
    prerequisites = ["T20191"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Based modules with all linear maps (055-coord-indexed). Role: contract. Items: `055.triangular-map`, `055.echelon-family`. The exported rows state the mathematics; the entries are in the category file [055-coord-indexed](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/055-coord-indexed.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 196: T20193
Paths: api/**, CasContract/**, tests/scenarios/laws/**, tests/scenarios/forms/**
Budget: 1.5h
- [ ] T20193 id = "T20193"
    order = 195
    prerequisites = ["T20192"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Matrices over a ring R (matrices-r). Role: contract. Items: `matrices-r.matrix` (form: a matrix as finite index sets I and J, a ring R and the entries (i, j) ↦ a_ij, with I or J empty allowed; a malformed matrix has a row of another length), `matrices-r.composition`, `matrices-r.to-modules`, `matrices-r.biproduct`, `matrices-r.transpose`, `matrices-r.determinant`. The exported rows state the mathematics; the entries are in the category file [matrices-r](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/matrices-r.md). The value that stands in the bracket after an item needs a form of its own. Define it in `CasContract/Value.lean` with its encoder, decoder and round-trip check, describe it in `api/wire-examples.md` with one example, and write `tests/scenarios/forms/<item id>/accepted.json` and `malformed.json`; the second one breaks the condition that the bracket states. A map or a family is sent as a registered map or by its values on a finite index set, never as text of a program. Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `cas-peer run` accepts each `accepted.json` and prints `malformed` for each `malformed.json` below `tests/scenarios/forms/` of these items; `just test-commit` exits 0."

## Milestone v2.88: Matrices over a ring R (2 of 6); Free modules (1 of 3); Modules with a chosen basis (2 of 2); and 1 more category
Deliverable: the obligation pages and the wire scenarios of 7 obligations of `matrices-r` and `057-free-modules`
Inspect: open `api/obligations/matrices-r.row-echelon.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/matrices-r.row-echelon/example.json` holds the request and the answer of the example: [[1,2],[3,4]] over ℚ has E = 1_2, P = A⁻¹
Acceptance: just test-push

### Unit 197: T20194
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T20194 id = "T20194"
    order = 196
    prerequisites = ["dzackgarza/lean-categories#278:T20319", "dzackgarza/lean-categories#278:T20324"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.88. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.88, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 198: T20195
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
- [ ] T20195 id = "T20195"
    order = 197
    prerequisites = ["T20194"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Matrices over a ring R (matrices-r). Role: contract. Items: `matrices-r.row-echelon`, `matrices-r.hermite-form`, `matrices-r.smith-form`. The exported rows state the mathematics; the entries are in the category file [matrices-r](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/matrices-r.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 199: T20196
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
- [ ] T20196 id = "T20196"
    order = 198
    prerequisites = ["T20195"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Free modules (057-free-modules). Role: contract. Items: `057.free`, `057.submodules-over-pid`, `057.projective-torsion-free`, `057.choose-basis`. The exported rows state the mathematics; the entries are in the category file [057-free-modules](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/057-free-modules.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.89: Finitely generated modules (1 of 3); Cyclic modules (1 of 2); Modules with a chosen finite generating family (2 of 3); and 1 more category
Deliverable: the obligation pages and the wire scenarios of 8 obligations of `058-finitely-generated-modules`, `085-cyclic-modules` and `052-free-cover`
Inspect: open `api/obligations/058.choose-cover.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/058.choose-cover/example.json` holds the request and the answer of the example: ℤ/6 with the choice 1̄, or with the choice (2̄,3̄)
Acceptance: just test-push

### Unit 200: T20197
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T20197 id = "T20197"
    order = 199
    prerequisites = ["dzackgarza/lean-categories#278:T20331", "dzackgarza/lean-categories#278:T20332"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.89. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.89, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 201: T20198
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.25h
- [ ] T20198 id = "T20198"
    order = 200
    prerequisites = ["T20197"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Finitely generated modules (058-finitely-generated-modules). Role: contract. Items: `058.choose-cover`, `058.noetherian`, `058.minimal-number-of-generators`, `058.structure-theorem`, `058.divisors-conversion`. The exported rows state the mathematics; the entries are in the category file [058-finitely-generated-modules](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/058-finitely-generated-modules.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 202: T20199
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T20199 id = "T20199"
    order = 201
    prerequisites = ["T20198"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Cyclic modules (085-cyclic-modules). Role: contract. Items: `085.cyclic`, `085.chinese-remainder`. The exported rows state the mathematics; the entries are in the category file [085-cyclic-modules](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/085-cyclic-modules.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 203: T20200
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T20200 id = "T20200"
    order = 202
    prerequisites = ["T20199"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Modules with a chosen finite generating family (052-free-cover). Role: contract. Items: `052.minimal-cover`. The exported rows state the mathematics; the entries are in the category file [052-free-cover](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/052-free-cover.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.90: Finite free modules (1 of 2); Modules with a chosen finite ordered basis and all linear maps (1 of 2); Matrices over a ring R (3 of 6); and 2 more categories
Deliverable: the obligation pages and the wire scenarios of 1 obligation of `059-finite-rank-modules`
Inspect: open `api/obligations/059.finite-free.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/059.finite-free/example.json` holds the request and the answer of the example: Hom_ℤ(ℤ²,ℤ) is finite free
Acceptance: just test-push

### Unit 204: T20201
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T20201 id = "T20201"
    order = 203
    prerequisites = ["dzackgarza/lean-categories#278:T20343"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.90. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.90, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 205: T20202
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T20202 id = "T20202"
    order = 204
    prerequisites = ["T20201"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Finite free modules (059-finite-rank-modules). Role: contract. Items: `059.finite-free`. The exported rows state the mathematics; the entries are in the category file [059-finite-rank-modules](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/059-finite-rank-modules.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.91: Finitely generated abelian groups (1 of 2); Abelian groups with chosen cyclic decomposition (1 of 3); Fields (3 of 6); and 2 more categories
Deliverable: the obligation pages and the wire scenarios of 15 obligations of `fg-abelian-groups`, `decomposed-abelian-groups`, `023-fields` and `groebner-ideals`
Inspect: open `api/obligations/fg-abelian-groups.structure.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/fg-abelian-groups.structure/example.json` holds the request and the answer of the example: ℤ²/⟨(2,0),(0,3)⟩≅ℤ/6
Acceptance: just test-push

### Unit 206: T20203
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T20203 id = "T20203"
    order = 205
    prerequisites = ["dzackgarza/lean-categories#278:T20345", "dzackgarza/lean-categories#278:T20348", "dzackgarza/lean-categories#278:T20350", "dzackgarza/lean-categories#278:T20351", "dzackgarza/lean-categories#278:T20352"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.91. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.91, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 207: T20204
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
- [ ] T20204 id = "T20204"
    order = 206
    prerequisites = ["T20203"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Finitely generated abelian groups (fg-abelian-groups). Role: contract. Items: `fg-abelian-groups.structure`, `fg-abelian-groups.invariants`, `fg-abelian-groups.isomorphism-decision`. The exported rows state the mathematics; the entries are in the category file [fg-abelian-groups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/fg-abelian-groups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 208: T20205
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.5h
- [ ] T20205 id = "T20205"
    order = 207
    prerequisites = ["T20204"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Abelian groups with chosen cyclic decomposition (decomposed-abelian-groups). Role: contract. Items: `decomposed-abelian-groups.decomposition`, `decomposed-abelian-groups.exponent-vector`, `decomposed-abelian-groups.values-map`, `decomposed-abelian-groups.matrix-of-homomorphism`, `decomposed-abelian-groups.canonical-decompositions`, `decomposed-abelian-groups.subgroup-as-lattice`. The exported rows state the mathematics; the entries are in the category file [decomposed-abelian-groups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/decomposed-abelian-groups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 209: T20206
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.25h
- [ ] T20206 id = "T20206"
    order = 208
    prerequisites = ["T20205"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Fields (023-fields). Role: contract. Items: `023.extension-degree`, `023.algebraic-element`, `023.embeddings`, `023.real-and-complex-fields`, `023.square-root-branches`. The exported rows state the mathematics; the entries are in the category file [023-fields](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/023-fields.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 210: T20207
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T20207 id = "T20207"
    order = 209
    prerequisites = ["T20206"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Ideals of polynomial rings with a chosen monomial order and Gröbner basis (groebner-ideals). Role: contract. Items: `groebner-ideals.standard-monomials`. The exported rows state the mathematics; the entries are in the category file [groebner-ideals](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/groebner-ideals.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.92: Polynomial rings with chosen variables (2 of 5)
Deliverable: the obligation pages and the wire scenarios of 4 obligations and 1 new value form of `polynomial-rings`
Inspect: open `api/obligations/polynomial-rings.coefficients.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/polynomial-rings.coefficients/example.json` holds the request and the answer of the example: 3x²y−5: over ℤ support {(2,1),(0,0)}, 2 terms, constant coefficient −5
Acceptance: just test-push

### Unit 211: T20208
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T20208 id = "T20208"
    order = 210
    prerequisites = ["dzackgarza/lean-categories#278:T20353"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.92. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.92, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 212: T20209
Paths: api/**, CasContract/**, tests/scenarios/laws/**, tests/scenarios/forms/**
Budget: 1h
- [ ] T20209 id = "T20209"
    order = 211
    prerequisites = ["T20208"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Polynomial rings with chosen variables (polynomial-rings). Role: contract. Items: `polynomial-rings.coefficients`, `polynomial-rings.degree` (form: a degree as `none` for the zero polynomial and as `some` of a natural number, or of an integer for a weighted degree; a malformed degree is a number without `some`), `polynomial-rings.leading-coefficient`, `polynomial-rings.division-by-monic`. The exported rows state the mathematics; the entries are in the category file [polynomial-rings](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/polynomial-rings.md). The value that stands in the bracket after an item needs a form of its own. Define it in `CasContract/Value.lean` with its encoder, decoder and round-trip check, describe it in `api/wire-examples.md` with one example, and write `tests/scenarios/forms/<item id>/accepted.json` and `malformed.json`; the second one breaks the condition that the bracket states. A map or a family is sent as a registered map or by its values on a finite index set, never as text of a program. Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `cas-peer run` accepts each `accepted.json` and prints `malformed` for each `malformed.json` below `tests/scenarios/forms/` of these items; `just test-commit` exits 0."

## Milestone v2.93: Modules up to isomorphism and their invariants (1 of 3)
Deliverable: the obligation pages and the wire scenarios of 7 obligations of `030-core-modules-r`
Inspect: open `api/obligations/030.isomorphism.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/030.isomorphism/example.json` holds the request and the answer of the example: Z/6->Z/2+Z/3, 1|->(1,1)
Acceptance: just test-push

### Unit 213: T20210
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T20210 id = "T20210"
    order = 212
    prerequisites = ["dzackgarza/lean-categories#278:T20357"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.93. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.93, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 214: T20211
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.75h
- [ ] T20211 id = "T20211"
    order = 213
    prerequisites = ["T20210"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Modules up to isomorphism and their invariants (030-core-modules-r). Role: contract. Items: `030.isomorphism`, `030.isomorphism-decision`, `030.choose-isomorphism`, `030.action-by-functors`, `030.rank`, `030.number-of-generators`, `030.fitting-ideal`. The exported rows state the mathematics; the entries are in the category file [030-core-modules-r](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/030-core-modules-r.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.94: Submodules and monomorphisms (2 of 4)
Deliverable: the obligation pages and the wire scenarios of 4 obligations of `028-subobjects-modules-r`
Inspect: open `api/obligations/028.bottom-top.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/028.bottom-top/example.json` holds the request and the answer of the example: Sub(M) has one element iff M=0
Acceptance: just test-push

### Unit 215: T20212
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T20212 id = "T20212"
    order = 214
    prerequisites = ["dzackgarza/lean-categories#278:T20362"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.94. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.94, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 216: T20213
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
- [ ] T20213 id = "T20213"
    order = 215
    prerequisites = ["T20212"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Submodules and monomorphisms (028-subobjects-modules-r). Role: contract. Items: `028.membership`, `028.order`, `028.bottom-top`, `028.lattice`. The exported rows state the mathematics; the entries are in the category file [028-subobjects-modules-r](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/028-subobjects-modules-r.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.95: Ideals of a ring R (4 of 5); Submodules and monomorphisms (3 of 4); Quotient modules and epimorphisms (1 of 3)
Deliverable: the obligation pages and the wire scenarios of 6 obligations of `047-ideals-r`, `028-subobjects-modules-r` and `048-quotients-modules-r`
Inspect: open `api/obligations/047.product.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/047.product/example.json` holds the request and the answer of the example: (2,x)(3,x)=(6,x) in ℤ[x]
Acceptance: just test-push

### Unit 217: T20214
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T20214 id = "T20214"
    order = 216
    prerequisites = ["dzackgarza/lean-categories#278:T20364", "dzackgarza/lean-categories#278:T20365", "dzackgarza/lean-categories#278:T20369"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.95. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.95, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 218: T20215
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
- [ ] T20215 id = "T20215"
    order = 217
    prerequisites = ["T20214"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Ideals of a ring R (047-ideals-r). Role: contract. Items: `047.product`, `047.radical`, `047.is-prime`, `047.is-maximal`. The exported rows state the mathematics; the entries are in the category file [047-ideals-r](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/047-ideals-r.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 219: T20216
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T20216 id = "T20216"
    order = 218
    prerequisites = ["T20215"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Submodules and monomorphisms (028-subobjects-modules-r). Role: contract. Items: `028.product-with-ideal`. The exported rows state the mathematics; the entries are in the category file [028-subobjects-modules-r](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/028-subobjects-modules-r.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 220: T20217
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T20217 id = "T20217"
    order = 219
    prerequisites = ["T20216"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Quotient modules and epimorphisms (048-quotients-modules-r). Role: contract. Items: `048.quotient`. The exported rows state the mathematics; the entries are in the category file [048-quotients-modules-r](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/048-quotients-modules-r.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.96: Submodules up to isomorphism of pairs (1 of 2); Left modules over a ring (6 of 9); Finitely presented modules (1 of 2); and 2 more categories
Deliverable: the obligation pages and the wire scenarios of 7 obligations of `029-core-subobjects-modules-r`, `025-modules-r` and `finitely-presented-modules-r`
Inspect: open `api/obligations/029.isomorphism.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/029.isomorphism/example.json` holds the request and the answer of the example: The swap carries Z x 0 to 0 x Z in Z^2
Acceptance: just test-push

### Unit 221: T20218
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T20218 id = "T20218"
    order = 220
    prerequisites = ["dzackgarza/lean-categories#278:T20372", "dzackgarza/lean-categories#278:T20375", "dzackgarza/lean-categories#278:T20379"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.96. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.96, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 222: T20219
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T20219 id = "T20219"
    order = 221
    prerequisites = ["T20218"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Submodules up to isomorphism of pairs (029-core-subobjects-modules-r). Role: contract. Items: `029.isomorphism`. The exported rows state the mathematics; the entries are in the category file [029-core-subobjects-modules-r](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/029-core-subobjects-modules-r.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 223: T20220
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
- [ ] T20220 id = "T20220"
    order = 222
    prerequisites = ["T20219"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Left modules over a ring (025-modules-r). Role: contract. Items: `025.simple`, `025.composition-series`, `025.length`, `025.coherent`. The exported rows state the mathematics; the entries are in the category file [025-modules-r](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/025-modules-r.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 224: T20221
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T20221 id = "T20221"
    order = 223
    prerequisites = ["T20220"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Finitely presented modules (finitely-presented-modules-r). Role: contract. Items: `finitely-presented-modules-r.with-presentation`, `finitely-presented-modules-r.inclusion`. The exported rows state the mathematics; the entries are in the category file [finitely-presented-modules-r](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/finitely-presented-modules-r.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.97: Modules with a chosen element (1 of 2); Vector spaces over a division ring (1 of 2)
Deliverable: the obligation pages and the wire scenarios of 1 obligation of `vector-spaces-k`
Inspect: open `api/obligations/vector-spaces-k.basis-exists.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/vector-spaces-k.basis-exists/example.json` holds the request and the answer of the example: (1,1),(1,2) in Q^2
Acceptance: just test-push

### Unit 225: T20222
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T20222 id = "T20222"
    order = 224
    prerequisites = ["dzackgarza/lean-categories#278:T20382", "dzackgarza/lean-categories#278:T20384"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.97. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.97, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 226: T20223
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T20223 id = "T20223"
    order = 225
    prerequisites = ["T20222"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Vector spaces over a division ring (vector-spaces-k). Role: contract. Items: `vector-spaces-k.basis-exists`. The exported rows state the mathematics; the entries are in the category file [vector-spaces-k](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/vector-spaces-k.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.98: Modules with a chosen finite presentation (1 of 2); Finitely generated modules (2 of 3); Commutative rings (3 of 4)
Deliverable: the obligation pages and the wire scenarios of 5 obligations of `presentations-r` and `022-commutative-rings`
Inspect: open `api/obligations/presentations-r.presentation.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/presentations-r.presentation/example.json` holds the request and the answer of the example: d = [6] presents ℤ/6
Acceptance: just test-push

### Unit 227: T20224
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T20224 id = "T20224"
    order = 226
    prerequisites = ["dzackgarza/lean-categories#278:T20390", "dzackgarza/lean-categories#278:T20391"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.98. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.98, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 228: T20225
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
- [ ] T20225 id = "T20225"
    order = 227
    prerequisites = ["T20224"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Modules with a chosen finite presentation (presentations-r). Role: contract. Items: `presentations-r.presentation`, `presentations-r.to-modules`, `presentations-r.tietze-moves`. The exported rows state the mathematics; the entries are in the category file [presentations-r](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/presentations-r.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 229: T20226
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T20226 id = "T20226"
    order = 228
    prerequisites = ["T20225"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Commutative rings (022-commutative-rings). Role: contract. Items: `022.prime-element`, `022.frobenius`. The exported rows state the mathematics; the entries are in the category file [022-commutative-rings](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/022-commutative-rings.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.99: Linear maps as objects (2 of 3); Modules over varying rings (1 of 2); Modules over varying rings (2 of 3); and 2 more categories
Deliverable: the obligation pages and the wire scenarios of 2 obligations of `071-modules-over-rings-ext` and `026-modules-total`
Inspect: open `api/obligations/071.morphism.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/071.morphism/example.json` holds the request and the answer of the example: (Z->Z/3, Z/3 tensor Z/6=Z/3->Z/3)
Acceptance: just test-push

### Unit 230: T20227
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T20227 id = "T20227"
    order = 229
    prerequisites = ["dzackgarza/lean-categories#278:T20393", "dzackgarza/lean-categories#278:T20394", "dzackgarza/lean-categories#278:T20397", "dzackgarza/lean-categories#278:T20398"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.99. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.99, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 231: T20228
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T20228 id = "T20228"
    order = 230
    prerequisites = ["T20227"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Modules over varying rings (071-modules-over-rings-ext). Role: contract. Items: `071.morphism`. The exported rows state the mathematics; the entries are in the category file [071-modules-over-rings-ext](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/071-modules-over-rings-ext.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 232: T20229
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T20229 id = "T20229"
    order = 231
    prerequisites = ["T20228"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Modules over varying rings (026-modules-total). Role: contract. Items: `026.isomorphism`. The exported rows state the mathematics; the entries are in the category file [026-modules-total](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/026-modules-total.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.100: Modules with an endomorphism (1 of 2)
Deliverable: the obligation pages and the wire scenarios of 2 obligations of `endomorphism-modules`
Inspect: open `api/obligations/endomorphism-modules.from-endomorphism.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/endomorphism-modules.from-endomorphism/example.json` holds the request and the answer of the example: (ℤ², (x,y) ↦ (y,x))
Acceptance: just test-push

### Unit 233: T20230
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T20230 id = "T20230"
    order = 232
    prerequisites = ["dzackgarza/lean-categories#278:T20402"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.100. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.100, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 234: T20231
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T20231 id = "T20231"
    order = 233
    prerequisites = ["T20230"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Modules with an endomorphism (endomorphism-modules). Role: contract. Items: `endomorphism-modules.from-endomorphism`, `endomorphism-modules.characteristic-presentation`. The exported rows state the mathematics; the entries are in the category file [endomorphism-modules](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/endomorphism-modules.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.101: Ideals with a chosen generating family (2 of 3)
Deliverable: the obligation pages and the wire scenarios of 4 obligations of `generated-ideals`
Inspect: open `api/obligations/generated-ideals.free-cover-map.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/generated-ideals.free-cover-map/example.json` holds the request and the answer of the example: For (2,3) over ℤ, q(x,y)=2x+3y and q(−1,1)=1
Acceptance: just test-push

### Unit 235: T20232
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T20232 id = "T20232"
    order = 234
    prerequisites = ["dzackgarza/lean-categories#278:T20404"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.101. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.101, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 236: T20233
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
- [ ] T20233 id = "T20233"
    order = 235
    prerequisites = ["T20232"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Ideals with a chosen generating family (generated-ideals). Role: contract. Items: `generated-ideals.free-cover-map`, `generated-ideals.syzygies`, `generated-ideals.cover-ideal-comparison`, `generated-ideals.sum-product-generators`. The exported rows state the mathematics; the entries are in the category file [generated-ideals](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/generated-ideals.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.102: Integral domains (1 of 2); GCD domains (1 of 2); Matrices over a ring R (4 of 6); and 5 more categories
Deliverable: the obligation pages and the wire scenarios of 12 obligations of `groebner-ideals`, `integral-domains`, `gcd-domains`, `bezout-domains`, `normalized-gcd-domains`, `principal-ideal-domains` and 1 more
Inspect: open `api/obligations/groebner-ideals.buchberger-criterion.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/groebner-ideals.buchberger-criterion/example.json` holds the request and the answer of the example: S(x²−y,xy−1)=x−y² for {x²−y,xy−1}, which is nonzero, so this is not a basis
Acceptance: just test-push

### Unit 237: T20234
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T20234 id = "T20234"
    order = 236
    prerequisites = ["dzackgarza/lean-categories#278:T20405", "dzackgarza/lean-categories#278:T20407", "dzackgarza/lean-categories#278:T20409", "dzackgarza/lean-categories#278:T20410", "dzackgarza/lean-categories#278:T20411", "dzackgarza/lean-categories#278:T20412", "dzackgarza/lean-categories#278:T20414"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.102. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.102, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 238: T20235
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T20235 id = "T20235"
    order = 237
    prerequisites = ["T20234"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Ideals of polynomial rings with a chosen monomial order and Gröbner basis (groebner-ideals). Role: contract. Items: `groebner-ideals.buchberger-criterion`. The exported rows state the mathematics; the entries are in the category file [groebner-ideals](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/groebner-ideals.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 239: T20236
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
- [ ] T20236 id = "T20236"
    order = 238
    prerequisites = ["T20235"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Integral domains (integral-domains). Role: contract. Items: `integral-domains.is-integral-domain`, `integral-domains.associates-and-divisibility-order`, `integral-domains.irreducible-element`. The exported rows state the mathematics; the entries are in the category file [integral-domains](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/integral-domains.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 240: T20237
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
- [ ] T20237 id = "T20237"
    order = 239
    prerequisites = ["T20236"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of GCD domains (gcd-domains). Role: contract. Items: `gcd-domains.gcd`, `gcd-domains.content`, `gcd-domains.gcd-of-polynomials`. The exported rows state the mathematics; the entries are in the category file [gcd-domains](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/gcd-domains.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 241: T20238
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T20238 id = "T20238"
    order = 240
    prerequisites = ["T20237"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Bézout domains (bezout-domains). Role: contract. Items: `bezout-domains.is-bezout`, `bezout-domains.bezout-identity`. The exported rows state the mathematics; the entries are in the category file [bezout-domains](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/bezout-domains.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 242: T20239
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T20239 id = "T20239"
    order = 241
    prerequisites = ["T20238"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of GCD domains with a chosen unit-normal form (normalized-gcd-domains). Role: contract. Items: `normalized-gcd-domains.normal-form`. The exported rows state the mathematics; the entries are in the category file [normalized-gcd-domains](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/normalized-gcd-domains.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 243: T20240
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T20240 id = "T20240"
    order = 242
    prerequisites = ["T20239"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Principal ideal domains (principal-ideal-domains). Role: contract. Items: `principal-ideal-domains.is-pid`. The exported rows state the mathematics; the entries are in the category file [principal-ideal-domains](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/principal-ideal-domains.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 244: T20241
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T20241 id = "T20241"
    order = 243
    prerequisites = ["T20240"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Euclidean domains (euclidean-domains). Role: contract. Items: `euclidean-domains.is-euclidean`. The exported rows state the mathematics; the entries are in the category file [euclidean-domains](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/euclidean-domains.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.103: Euclidean domains with chosen function and division (1 of 2); Unique factorisation domains (1 of 2); Fields (4 of 6)
Deliverable: the obligation pages and the wire scenarios of 10 obligations of `euclidean-domains-with-function`, `unique-factorization-domains` and `023-fields`
Inspect: open `api/obligations/euclidean-domains-with-function.division.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/euclidean-domains-with-function.division/example.json` holds the request and the answer of the example: x³ by x²+1: q=x, r=−x; −7 by 2: floor (−4,1), truncated (−3,−1)
Acceptance: just test-push

### Unit 245: T20242
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T20242 id = "T20242"
    order = 244
    prerequisites = ["dzackgarza/lean-categories#278:T20415", "dzackgarza/lean-categories#278:T20418"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.103. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.103, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 246: T20243
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T20243 id = "T20243"
    order = 245
    prerequisites = ["T20242"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Euclidean domains with chosen function and division (euclidean-domains-with-function). Role: contract. Items: `euclidean-domains-with-function.function`, `euclidean-domains-with-function.division`. The exported rows state the mathematics; the entries are in the category file [euclidean-domains-with-function](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/euclidean-domains-with-function.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 247: T20244
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
- [ ] T20244 id = "T20244"
    order = 246
    prerequisites = ["T20243"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Unique factorisation domains (unique-factorization-domains). Role: contract. Items: `unique-factorization-domains.is-ufd`, `unique-factorization-domains.factorisation`, `unique-factorization-domains.polynomial-factorisation`. The exported rows state the mathematics; the entries are in the category file [unique-factorization-domains](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/unique-factorization-domains.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 248: T20245
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.25h
- [ ] T20245 id = "T20245"
    order = 247
    prerequisites = ["T20244"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Fields (023-fields). Role: contract. Items: `023.splitting-field`, `023.algebraic-closure`, `023.separable-and-perfect`, `023.normal-and-galois`, `023.inclusion-factor-field`. The exported rows state the mathematics; the entries are in the category file [023-fields](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/023-fields.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.104: The integers and their residue rings (2 of 4); Finite fields (1 of 2)
Deliverable: the obligation pages and the wire scenarios of 19 obligations of `integer-ring` and `finite-fields`
Inspect: open `api/obligations/integer-ring.to-euclidean.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/integer-ring.to-euclidean/example.json` holds the request and the answer of the example: gcd(−4,6)=2, −7=4·(−2)+1
Acceptance: just test-push

### Unit 249: T20246
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T20246 id = "T20246"
    order = 248
    prerequisites = ["dzackgarza/lean-categories#278:T20421", "dzackgarza/lean-categories#278:T20424"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.104. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.104, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 250: T20247
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T20247 id = "T20247"
    order = 249
    prerequisites = ["T20246"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of The integers and their residue rings (integer-ring), part 1 of 2. Role: contract. Items: `integer-ring.to-euclidean`, `integer-ring.is-prime`, `integer-ring.primes`, `integer-ring.prime-search`, `integer-ring.integer-roots`, `integer-ring.prime-power-test`, `integer-ring.integer-logarithm`, `integer-ring.digits`. The exported rows state the mathematics; the entries are in the category file [integer-ring](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/integer-ring.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 251: T20248
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
- [ ] T20248 id = "T20248"
    order = 250
    prerequisites = ["T20247"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of The integers and their residue rings (integer-ring), part 2 of 2. Role: contract. Items: `integer-ring.factorisation-methods`, `integer-ring.residue-sets`, `integer-ring.square-guards`. The exported rows state the mathematics; the entries are in the category file [integer-ring](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/integer-ring.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 252: T20249
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
- [ ] T20249 id = "T20249"
    order = 251
    prerequisites = ["T20248"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Finite fields (finite-fields). Role: contract. Items: `finite-fields.existence-and-uniqueness`, `finite-fields.presentation`, `finite-fields.to-finite-sets`, `finite-fields.embeddings-and-lattice`, `finite-fields.multiplicative-generator`, `finite-fields.conway-polynomials`, `finite-fields.discrete-logarithm`, `finite-fields.squares-and-powers`. The exported rows state the mathematics; the entries are in the category file [finite-fields](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/finite-fields.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.105: The integers and their residue rings (3 of 4); Polynomial rings with chosen variables (3 of 5)
Deliverable: the obligation pages and the wire scenarios of 3 obligations of `integer-ring` and `polynomial-rings`
Inspect: open `api/obligations/integer-ring.legendre-symbol.md`; it states the operation in plain mathematics, its laws and its regions; `tests/scenarios/laws/integer-ring.legendre-symbol/example.json` holds the request and the answer of the example: (2/7)=1 (3²=2), (3/7)=−1
Acceptance: just test-push

### Unit 253: T20250
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
- [ ] T20250 id = "T20250"
    order = 252
    prerequisites = ["dzackgarza/lean-categories#278:T20425", "dzackgarza/lean-categories#278:T20426"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.105. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.105, run `just export-api`, and commit the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; `just test-commit` exits 0."

### Unit 254: T20251
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
- [ ] T20251 id = "T20251"
    order = 253
    prerequisites = ["T20250"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of The integers and their residue rings (integer-ring). Role: contract. Items: `integer-ring.legendre-symbol`, `integer-ring.kronecker-symbol`. The exported rows state the mathematics; the entries are in the category file [integer-ring](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/integer-ring.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit 255: T20252
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
- [ ] T20252 id = "T20252"
    order = 254
    prerequisites = ["T20251"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the obligations of Polynomial rings with chosen variables (polynomial-rings). Role: contract. Items: `polynomial-rings.roots-with-multiplicity`. The exported rows state the mathematics; the entries are in the category file [polynomial-rings](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/polynomial-rings.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just export-api && git diff --exit-code api/` exits 0 on the committed tree; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

<!-- itree-task-document:v1:end -->
