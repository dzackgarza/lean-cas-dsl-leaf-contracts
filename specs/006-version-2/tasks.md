# Tasks for Version 2: contract of the ordinary categories: sets, orders, groups, rings, modules [dzackgarza/lean-cas-dsl-leaf-contracts#20](https://github.com/dzackgarza/lean-cas-dsl-leaf-contracts/issues/20)
<!-- GENERATED FROM plan.json — DO NOT EDIT -->

- **Feature:** `006-version-2`
- **Workflow:** `owner-sdd`

<!-- itree-task-document:v1:start -->
## Milestone v2.16: Requests and replies travel by a maintained message transport
Deliverable: the Lean caller and the Python programs exchange requests and replies as JSON-RPC 2.0 messages through published libraries, and [docs/transport.md](https://github.com/dzackgarza/lean-cas-dsl-leaf-contracts/blob/main/docs/transport.md) states the comparison and the choice.
Inspect: open `docs/transport.md`; run `.lake/build/bin/cas-peer run tests/scenarios/transport/non-ascii.json -- .venv/bin/python tests/leaves/immediate.py`, which prints the string `ℤ😀` that went through both libraries unchanged.
Acceptance: just test-ci

### Unit U01: T610
Paths: CasContract/Port.lean, python/cas_port.py, python/cas_session.py, python/cas_transport.py, python/pylsp_jsonrpc/**, peer/Driver.lean, peer/protocol_peer.py, pyproject.toml, uv.lock, tests/contract/**, tests/leaves/**, tests/scenarios/**, docs/transport.md
Budget: 4h
Agent: frontier
- [ ] T610 id = "T610"
    order = 0
    prerequisites = ["dzackgarza/lean-cas-dsl-leaf-contracts#1:T020"]
    requirements = ["FR-004"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Replace the frame functions by JSON-RPC messages in both bindings. Role: contract. Agent: frontier. Proves: neither binding contains its own reading of bytes, length prefix or text encoding. Full text: [records/V2-M00.md](records/V2-M00.md), section T610."
    acceptance = "- `grep -rnE 'readExact|_read_exact|getLine|int\\(line\\)' CasContract python/cas_*.py peer` prints nothing.\n- `grep -rln 'cas-computation/3' CasContract python peer tests` prints only `tests/scenarios/negotiation-incompatible-major.json`.\n- `uv run --frozen --no-sync pytest -q tests/contract` exits 0 with no skipped test.\n- `just test-commit` exits 0."

### Unit U02: T611
Paths: tests/contract/test_transport.py, tests/scenarios/transport/**, tests/leaves/**
Budget: 3h
Agent: weaker
- [ ] T611 id = "T611"
    order = 1
    prerequisites = ["T610"]
    requirements = ["FR-004"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Test the transport on real processes. Role: contract. Agent: weaker. Proves: the transport carries every text and reports each defect with its kind. Full text: [records/V2-M00.md](records/V2-M00.md), section T611."
    acceptance = "- `uv run --frozen --no-sync pytest -q tests/contract/test_transport.py` exits 0 with at least 12 passed tests and no skipped test.\n- `ls tests/scenarios/transport | wc -l` prints at least `4`.\n- `just test-commit` exits 0."

### Unit U03: T612
Paths: api/**, README.md, AGENTS.md, peer/README.md, specs/001-released-contract-v2/spec.md, docs/releases/protocol-4.md, tests/contract/test_document_examples.py
Budget: 3h
Agent: weaker
- [ ] T612 id = "T612"
    order = 2
    prerequisites = ["T611"]
    requirements = ["FR-002", "FR-004"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the protocol cas-computation/4. Role: contract. Agent: weaker. Proves: the published documents describe the transport that the libraries implement. Full text: [records/V2-M00.md](records/V2-M00.md), section T612."
    acceptance = "- `just check-export` exits 0.\n- `grep -rln 'cas-computation/3' api README.md AGENTS.md peer` prints nothing.\n- `just test-ci` exits 0."

## Milestone v2.30: Iterate an endomorphism from a specified value in a number set
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `001.naturals` (with X=ℕ, x=1, g(k)=2k, u(10)=1024) from the public protocol. These obligations support the calculation “Iterate an endomorphism from a specified value in a number set”.
Inspect: Compare `api/obligations/001.naturals.md` with `tests/scenarios/laws/001.naturals/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U04: T20001
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T20001 id = "T20001"
    order = 3
    prerequisites = ["dzackgarza/lean-categories#278:T20001", "dzackgarza/lean-categories#278:T20002"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.30. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.30, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U05: T20002
Paths: api/**, CasContract/**, tests/scenarios/laws/**, tests/scenarios/forms/**
Budget: 0.5h
Agent: standard
- [ ] T20002 id = "T20002"
    order = 4
    prerequisites = ["T20001"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to iterate an endomorphism from a specified value in a number set. Role: contract. Items: `001.naturals`, `001.number-sets` (form: a rational number as a pair of a numerator and a denominator that is not zero, reduced or not; an exact real or complex number as a registered number or function applied to values of this kind, such as √ at 2; a malformed number has the denominator 0). The exported rows state the mathematics; the entries are in the category file [001-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/001-sets.md). The value that stands in the bracket after an item needs a form of its own. Define it in `CasContract/Value.lean` with its encoder, decoder and round-trip check, describe it in `api/wire-examples.md` with one example, and write `tests/scenarios/forms/<item id>/accepted.json` and `malformed.json`; the second one breaks the condition that the bracket states. A map or a family is sent as a registered map or by its values on a finite index set, never as text of a program. Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `cas-peer run` accepts each `accepted.json` and prints `malformed` for each `malformed.json` below `tests/scenarios/forms/` of these items; `just test-commit` exits 0."

## Milestone v2.400: Compute the limit of a diagram of sets from equalizers and pullbacks
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `001.limit` (the limit of …→ℤ/8→ℤ/4→ℤ/2 (reductions) is infinite and maps onto each ℤ/2^k) from the public protocol. These obligations support the calculation “Compute the limit of a diagram of sets from equalizers and pullbacks”.
Inspect: Compare `api/obligations/001.limit.md` with `tests/scenarios/laws/001.limit/example.json`. Check the request, answer and admitted region against the reference implementation. Check `001.pullback` (the pullback of mod 2:[4]→[2] and id is [4] with p=id). Run every listed wire scenario.
Acceptance: just test-push

### Unit U324: T29036
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T29036 id = "T29036"
    order = 5
    prerequisites = ["dzackgarza/lean-categories#278:T29001", "dzackgarza/lean-categories#278:T20003", "dzackgarza/lean-categories#278:T20004"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.400. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.400, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U289: T29001
Paths: api/**, CasContract/**, tests/scenarios/laws/**, tests/scenarios/forms/**
Budget: 1.0h
Agent: standard
- [ ] T29001 id = "T29001"
    order = 6
    prerequisites = ["T29036", "T20002"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compute the limit of a diagram of sets from equalizers and pullbacks (`001.pullback`). Role: contract. Items: `001.equal-elements`, `001.initial`, `001.equalizer`, `001.pullback`. The exported rows state the mathematics; the entries are in the category file [001-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/001-sets.md). A map or a family is sent as a registered map or by its values on a finite index set, never as text of a program. Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `cas-peer run` accepts each `accepted.json` and prints `malformed` for each `malformed.json` below `tests/scenarios/forms/` of these items; `just test-commit` exits 0."

### Unit U06: T20003
Paths: api/**, CasContract/**, tests/scenarios/laws/**, tests/scenarios/forms/**
Budget: 0.25h
Agent: standard
- [ ] T20003 id = "T20003"
    order = 7
    prerequisites = ["T29036", "T29001"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compute the limit of a diagram of sets from equalizers and pullbacks (`001.limit`). Role: contract. Items: `001.limit` (form: a point of a product with an index set I, finite or not, as I with a registered family i ↦ x_i, x_i in X_i, and a projection as the product with an index; a malformed point has a family with another index set). The exported rows state the mathematics; the entries are in the category file [001-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/001-sets.md). The value that stands in the bracket after an item needs a form of its own. Define it in `CasContract/Value.lean` with its encoder, decoder and round-trip check, describe it in `api/wire-examples.md` with one example, and write `tests/scenarios/forms/<item id>/accepted.json` and `malformed.json`; the second one breaks the condition that the bracket states. A map or a family is sent as a registered map or by its values on a finite index set, never as text of a program. Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `cas-peer run` accepts each `accepted.json` and prints `malformed` for each `malformed.json` below `tests/scenarios/forms/` of these items; `just test-commit` exits 0."

## Milestone v2.401: Determine whether a map has an inverse or only a section
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `001.inverse` (the inverse of n↦n+1 on ℤ sends 0 to −1) from the public protocol. These obligations support the calculation “Determine whether a map has an inverse or only a section”.
Inspect: Compare `api/obligations/001.inverse.md` with `tests/scenarios/laws/001.inverse/example.json`. Check the request, answer and admitted region against the reference implementation. Check `001.section` (q:ℤ→ℤ/2 has exactly the sections choosing one even and one odd integer). Run every listed wire scenario.
Acceptance: just test-push

### Unit U325: T29037
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T29037 id = "T29037"
    order = 8
    prerequisites = ["dzackgarza/lean-categories#278:T29002", "dzackgarza/lean-categories#278:T29003", "dzackgarza/lean-categories#278:T29004"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.401. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.401, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U290: T29002
Paths: api/**, CasContract/**, tests/scenarios/laws/**, tests/scenarios/forms/**
Budget: 0.5h
Agent: standard
- [ ] T29002 id = "T29002"
    order = 9
    prerequisites = ["T29037", "T20003"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to determine whether a map has an inverse or only a section (`001.is-surjective`). Role: contract. Items: `001.is-surjective`, `001.is-injective`. The exported rows state the mathematics; the entries are in the category file [001-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/001-sets.md). A map or a family is sent as a registered map or by its values on a finite index set, never as text of a program. Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `cas-peer run` accepts each `accepted.json` and prints `malformed` for each `malformed.json` below `tests/scenarios/forms/` of these items; `just test-commit` exits 0."

### Unit U291: T29003
Paths: api/**, CasContract/**, tests/scenarios/laws/**, tests/scenarios/forms/**
Budget: 0.5h
Agent: standard
- [ ] T29003 id = "T29003"
    order = 10
    prerequisites = ["T29037", "T29002"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to determine whether a map has an inverse or only a section (`001.inverse`). Role: contract. Items: `001.inverse`, `001.section`. The exported rows state the mathematics; the entries are in the category file [001-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/001-sets.md). A map or a family is sent as a registered map or by its values on a finite index set, never as text of a program. Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `cas-peer run` accepts each `accepted.json` and prints `malformed` for each `malformed.json` below `tests/scenarios/forms/` of these items; `just test-commit` exits 0."

## Milestone v2.402: Evaluate a family of maps on tuples and compare the curried function
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `001.evaluate-at-points` (the point 5:1→ℤ composed with n↦n+1 is the point 6) from the public protocol. These obligations support the calculation “Evaluate a family of maps on tuples and compare the curried function”.
Inspect: Compare `api/obligations/001.evaluate-at-points.md` with `tests/scenarios/laws/001.evaluate-at-points/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U326: T29038
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T29038 id = "T29038"
    order = 11
    prerequisites = ["dzackgarza/lean-categories#278:T20005", "dzackgarza/lean-categories#278:T20009"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.402. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.402, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U292: T29004
Paths: api/**, CasContract/**, tests/scenarios/laws/**, tests/scenarios/forms/**
Budget: 0.25h
Agent: standard
- [ ] T29004 id = "T29004"
    order = 12
    prerequisites = ["T29038", "T29003"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to evaluate a family of maps on tuples and compare the curried function (`001.hom-set`). Role: contract. Items: `001.hom-set`. The exported rows state the mathematics; the entries are in the category file [001-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/001-sets.md). A map or a family is sent as a registered map or by its values on a finite index set, never as text of a program. Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `cas-peer run` accepts each `accepted.json` and prints `malformed` for each `malformed.json` below `tests/scenarios/forms/` of these items; `just test-commit` exits 0."

### Unit U09: T20006
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T20006 id = "T20006"
    order = 13
    prerequisites = ["T29038", "T29004"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to evaluate a family of maps on tuples and compare the curried function (`001.evaluate-at-points`). Role: contract. Items: `001.evaluate-at-points`. The exported rows state the mathematics; the entries are in the category file [001-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/001-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.403: Factor a function through its image and compare all mono factorizations
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `001.factor-through-mono` (n↦4n:ℤ→ℤ factors through n↦2n by n↦2n) from the public protocol. These obligations support the calculation “Factor a function through its image and compare all mono factorizations”.
Inspect: Compare `api/obligations/001.factor-through-mono.md` with `tests/scenarios/laws/001.factor-through-mono/example.json`. Check the request, answer and admitted region against the reference implementation. Check `001.mono-epi-factorisation` (in the square with e:[2]→1, m=id_1 the diagonal is id_1). Run every listed wire scenario.
Acceptance: just test-push

### Unit U327: T29039
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T29039 id = "T29039"
    order = 14
    prerequisites = ["dzackgarza/lean-categories#278:T29005", "dzackgarza/lean-categories#278:T20011"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.403. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.403, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U293: T29005
Paths: api/**, CasContract/**, tests/scenarios/laws/**, tests/scenarios/forms/**
Budget: 0.5h
Agent: standard
- [ ] T29005 id = "T29005"
    order = 15
    prerequisites = ["T29039", "T20006"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to factor a function through its image and compare all mono factorizations (`001.factor-through-mono`). Role: contract. Items: `001.image`, `001.factor-through-mono`. The exported rows state the mathematics; the entries are in the category file [001-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/001-sets.md). A map or a family is sent as a registered map or by its values on a finite index set, never as text of a program. Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `cas-peer run` accepts each `accepted.json` and prints `malformed` for each `malformed.json` below `tests/scenarios/forms/` of these items; `just test-commit` exits 0."

### Unit U295: T29007
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T29007 id = "T29007"
    order = 16
    prerequisites = ["T29039", "T29005"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to factor a function through its image and compare all mono factorizations (`001.mono-epi-factorisation`). Role: contract. Items: `001.mono-epi-factorisation`. The exported rows state the mathematics; the entries are in the category file [001-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/001-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.31: Classify subsets by predicates and compute the image adjunction
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `001.image-preimage-adjunction` (for f=n↦n² on ℤ, f_*({1}) is the set of non-squares; it does not contain 1, since −1∉{1}) from the public protocol. These obligations support the calculation “Classify subsets by predicates and compute the image adjunction”.
Inspect: Compare `api/obligations/001.image-preimage-adjunction.md` with `tests/scenarios/laws/001.image-preimage-adjunction/example.json`. Check the request, answer and admitted region against the reference implementation. Check `001.subset-by-predicate` ({n∈ℤ:n²≤9}={−3,…,3}). Run every listed wire scenario.
Acceptance: just test-push

### Unit U07: T20004
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T20004 id = "T20004"
    order = 17
    prerequisites = ["dzackgarza/lean-categories#278:T20006", "dzackgarza/lean-categories#278:T20007", "dzackgarza/lean-categories#278:T20008", "dzackgarza/lean-categories#278:T20010"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.31. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.31, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U08: T20005
Paths: api/**, CasContract/**, tests/scenarios/laws/**, tests/scenarios/forms/**
Budget: 1.5h
Agent: standard
- [ ] T20005 id = "T20005"
    order = 18
    prerequisites = ["T20004", "T29007"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to classify subsets by predicates and compute the image adjunction (`001.image-preimage-adjunction`). Role: contract. Items: `001.subobject-classifier`, `001.powerset`, `001.powerset-preimage`, `001.image-preimage-adjunction`, `001.subset-by-predicate` (derived; form: a subset of a set X, finite or not, as X with a registered predicate on X, or as the image of a registered map into X; a malformed subset has a predicate on another set), `001.singleton`. The exported rows state the mathematics; the entries are in the category file [001-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/001-sets.md). A map or a family is sent as a registered map or by its values on a finite index set, never as text of a program. An item marked derived is composed by the kernel. It gets its value form and no page below `api/obligations/`. Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `cas-peer run` accepts each `accepted.json` and prints `malformed` for each `malformed.json` below `tests/scenarios/forms/` of these items; `just test-commit` exits 0."

### Unit U296: T29008
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T29008 id = "T29008"
    order = 19
    prerequisites = ["T20004", "T20005"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to classify subsets by predicates and compute the image adjunction (`001.generated-subset`). Role: contract. Items: `001.generated-subset`. The exported rows state the mathematics; the entries are in the category file [001-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/001-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.404: Compute the quotient by a generated equivalence and compare it with the image
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `073.generated-equivalence` (R={(0,1),(2,1)} on [4]: classes {0,1,2},{3}) from the public protocol. These obligations support the calculation “Compute the quotient by a generated equivalence and compare it with the image”.
Inspect: Compare `api/obligations/073.generated-equivalence.md` with `tests/scenarios/laws/073.generated-equivalence/example.json`. Check the request, answer and admitted region against the reference implementation. Check `001.quotient` (ℤ/(a~b iff 3|a−b) has 3 elements). Run every listed wire scenario.
Acceptance: just test-push

### Unit U328: T29040
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T29040 id = "T29040"
    order = 20
    prerequisites = ["dzackgarza/lean-categories#278:T29006", "dzackgarza/lean-categories#278:T29007", "dzackgarza/lean-categories#278:T20012"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.404. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.404, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U294: T29006
Paths: api/**, CasContract/**, tests/scenarios/laws/**, tests/scenarios/forms/**
Budget: 0.5h
Agent: standard
- [ ] T29006 id = "T29006"
    order = 21
    prerequisites = ["T29040", "T29008"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compute the quotient by a generated equivalence and compare it with the image (`001.quotient`). Role: contract. Items: `001.quotient`, `001.quotient-map`. The exported rows state the mathematics; the entries are in the category file [001-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/001-sets.md). A map or a family is sent as a registered map or by its values on a finite index set, never as text of a program. An item marked derived is composed by the kernel. It gets its value form and no page below `api/obligations/`. Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `cas-peer run` accepts each `accepted.json` and prints `malformed` for each `malformed.json` below `tests/scenarios/forms/` of these items; `just test-commit` exits 0."

### Unit U10: T20007
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T20007 id = "T20007"
    order = 22
    prerequisites = ["T29040"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compute the quotient by a generated equivalence and compare it with the image (`073.generated-equivalence`). Role: contract. Items: `073.generated-equivalence`. The exported rows state the mathematics; the entries are in the category file [073-quotients-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/073-quotients-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.406: Produce and check a rational approximation in the required error fibre
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `001.approximate-real` ((7/5, 1/50) lies in A_{√2, 1/10}) from the public protocol. These obligations support the calculation “Produce and check a rational approximation in the required error fibre”.
Inspect: Compare `api/obligations/001.approximate-real.md` with `tests/scenarios/laws/001.approximate-real/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U329: T29041
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T29041 id = "T29041"
    order = 23
    prerequisites = ["dzackgarza/lean-categories#278:T29009", "dzackgarza/lean-categories#278:T29011"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.406. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.406, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U297: T29009
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T29009 id = "T29009"
    order = 24
    prerequisites = ["T29041", "T29006"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to produce and check a rational approximation in the required error fibre. Role: contract. Items: `001.approximate-real`. The exported rows state the mathematics; the entries are in the category file [001-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/001-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.32: Form colimits of sets by gluing along a common domain
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `001.colimit` (the colimit of the constant diagram 1 on a discrete category with 3 objects has 3 elements) from the public protocol. These obligations support the calculation “Form colimits of sets by gluing along a common domain”.
Inspect: Compare `api/obligations/001.colimit.md` with `tests/scenarios/laws/001.colimit/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U11: T20008
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T20008 id = "T20008"
    order = 25
    prerequisites = ["dzackgarza/lean-categories#278:T20013"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.32. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.32, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U12: T20009
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
Agent: standard
- [ ] T20009 id = "T20009"
    order = 26
    prerequisites = ["T20008", "T29009"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to form colimits of sets by gluing along a common domain. Role: contract. Items: `001.coequalizer`, `001.colimit`. The exported rows state the mathematics; the entries are in the category file [001-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/001-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.200: Send a commuting square of functions to the induced map of images
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `041.arrow-map` (at id_X the component is id_X) from the public protocol. These obligations support the calculation “Send a commuting square of functions to the induced map of images”.
Inspect: Compare `api/obligations/041.arrow-map.md` with `tests/scenarios/laws/041.arrow-map/example.json`. Check the request, answer and admitted region against the reference implementation. Check `categories.category` (the category with objects 0,1 and one non-identity morphism 0→1 has 3 morphisms). Run every listed wire scenario.
Acceptance: just test-push

### Unit U256: T28001
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: weaker
- [ ] T28001 id = "T28001"
    order = 27
    prerequisites = ["dzackgarza/lean-categories#278:T20014", "dzackgarza/lean-categories#278:T20015", "dzackgarza/lean-categories#278:T20016", "dzackgarza/lean-categories#278:T20017"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.200. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.200, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U13: T20010
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
Agent: standard
- [ ] T20010 id = "T20010"
    order = 28
    prerequisites = ["T28001"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to send a commuting square of functions to the induced map of images (`041.arrow-map`). Role: contract. Items: `041.arrow`, `041.square`, `041.arrow-map`, `041.element-family`. The exported rows state the mathematics; the entries are in the category file [041-arrows-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/041-arrows-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U14: T20011
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
Agent: standard
- [ ] T20011 id = "T20011"
    order = 29
    prerequisites = ["T28001"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to send a commuting square of functions to the induced map of images (`categories.category`). Role: contract. Items: `categories.category`, `categories.functor`. The exported rows state the mathematics; the entries are in the category file [categories](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/categories.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.34: Compare powers of cardinals and locate them in the aleph and beth sequences
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `003.beth` (|ℝ×ℝ|=ℶ_1) from the public protocol. These obligations support the calculation “Compare powers of cardinals and locate them in the aleph and beth sequences”.
Inspect: Compare `api/obligations/003.beth.md` with `tests/scenarios/laws/003.beth/example.json`. Check the request, answer and admitted region against the reference implementation. Check `003.aleph` (ℵ_1≤2^ℵ₀). Run every listed wire scenario.
Acceptance: just test-push

### Unit U15: T20012
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T20012 id = "T20012"
    order = 30
    prerequisites = ["dzackgarza/lean-categories#278:T20018", "dzackgarza/lean-categories#278:T20019", "dzackgarza/lean-categories#278:T20020"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.34. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.34, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U16: T20013
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
Agent: standard
- [ ] T20013 id = "T20013"
    order = 31
    prerequisites = ["T20012"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compare powers of cardinals and locate them in the aleph and beth sequences. Role: contract. Items: `003.cardinal`, `003.sum`, `003.product`, `003.power`, `003.to-natural`, `003.beth`, `003.equality`, `003.aleph`. The exported rows state the mathematics; the entries are in the category file [003-cardinals](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/003-cardinals.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.201: Transport two-element subsets through bijections and count the possible transports
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `002.iso-set` (|Iso([3],[3])|=6, Iso([2],[3])=∅) from the public protocol. These obligations support the calculation “Transport two-element subsets through bijections and count the possible transports”.
Inspect: Compare `api/obligations/002.iso-set.md` with `tests/scenarios/laws/002.iso-set/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U257: T28002
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: weaker
- [ ] T28002 id = "T28002"
    order = 32
    prerequisites = ["dzackgarza/lean-categories#278:T20021", "dzackgarza/lean-categories#278:T20022"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.201. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.201, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U17: T20014
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
Agent: standard
- [ ] T20014 id = "T20014"
    order = 33
    prerequisites = ["T28002"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to transport two-element subsets through bijections and count the possible transports. Role: contract. Items: `002.iso`, `002.compose`, `002.cardinality`, `002.iso-set`. The exported rows state the mathematics; the entries are in the category file [002-core-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/002-core-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.405: Compare finite words with the multisets and subsets of their letters
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `001.multisets` (for {2,2,3}, count of 2 is 2, support {2,3}, size 3; under n↦n mod 1 it maps to {0,0,0}) from the public protocol. These obligations support the calculation “Compare finite words with the multisets and subsets of their letters”.
Inspect: Compare `api/obligations/001.multisets.md` with `tests/scenarios/laws/001.multisets/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U330: T29042
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T29042 id = "T29042"
    order = 34
    prerequisites = ["dzackgarza/lean-categories#278:T29008", "dzackgarza/lean-categories#278:T29010", "dzackgarza/lean-categories#278:T20026"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.405. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.405, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U298: T29010
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
Agent: standard
- [ ] T29010 id = "T29010"
    order = 35
    prerequisites = ["T29042", "T20009"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compare finite words with the multisets and subsets of their letters. Role: contract. Items: `001.finite-subsets`, `001.multisets`, `001.lists`. The exported rows state the mathematics; the entries are in the category file [001-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/001-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.35: Count a finite set by the fibres of a map and check the pigeonhole bound
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `005.is-finite` ({n∈ℤ : n²≤10} is finite with 7 elements) from the public protocol. These obligations support the calculation “Count a finite set by the fibres of a map and check the pigeonhole bound”.
Inspect: Compare `api/obligations/005.is-finite.md` with `tests/scenarios/laws/005.is-finite/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U18: T20015
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T20015 id = "T20015"
    order = 36
    prerequisites = ["dzackgarza/lean-categories#278:T20023", "dzackgarza/lean-categories#278:T20024", "dzackgarza/lean-categories#278:T20025"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.35. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.35, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U19: T20016
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.25h
Agent: standard
- [ ] T20016 id = "T20016"
    order = 37
    prerequisites = ["T20015"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to count a finite set by the fibres of a map and check the pigeonhole bound. Role: contract. Items: `005.is-finite`, `005.from-enumerated`, `005.finite-limits`, `005.finite-colimits`, `005.function-sets`. The exported rows state the mathematics; the entries are in the category file [005-finite-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/005-finite-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.202: Distinguish preorders, partial orders and linear orders on the same set
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `preorders.preorder` (on ℤ, a ≤ b :⇔ |a| ≤ |b| is a preorder with −1 ≤ 1 ≤ −1) from the public protocol. These obligations support the calculation “Distinguish preorders, partial orders and linear orders on the same set”.
Inspect: Compare `api/obligations/preorders.preorder.md` with `tests/scenarios/laws/preorders.preorder/example.json`. Check the request, answer and admitted region against the reference implementation. Check `008.poset` (divisibility on {1,2,3,6} is a poset), `009.linear-order` ({1,2,4} by divisibility). Run every listed wire scenario.
Acceptance: just test-push

### Unit U258: T28003
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: weaker
- [ ] T28003 id = "T28003"
    order = 38
    prerequisites = ["dzackgarza/lean-categories#278:T20027", "dzackgarza/lean-categories#278:T20028", "dzackgarza/lean-categories#278:T20044"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.202. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.202, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U20: T20017
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T20017 id = "T20017"
    order = 39
    prerequisites = ["T28003"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to distinguish preorders, partial orders and linear orders on the same set (`preorders.preorder`). Role: contract. Items: `preorders.preorder`. The exported rows state the mathematics; the entries are in the category file [preorders](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/preorders.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U21: T20018
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T20018 id = "T20018"
    order = 40
    prerequisites = ["T28003"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to distinguish preorders, partial orders and linear orders on the same set (`008.poset`). Role: contract. Items: `008.poset`. The exported rows state the mathematics; the entries are in the category file [008-partial-orders](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/008-partial-orders.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U32: T20029
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T20029 id = "T20029"
    order = 41
    prerequisites = ["T28003"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to distinguish preorders, partial orders and linear orders on the same set (`009.linear-order`). Role: contract. Items: `009.linear-order`. The exported rows state the mathematics; the entries are in the category file [009-linear-orders](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/009-linear-orders.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.36: Recognize when two injections represent the same subset
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `006.equal-subobjects` ({n : 6 divides n}=2ℤ∩3ℤ) from the public protocol. These obligations support the calculation “Recognize when two injections represent the same subset”.
Inspect: Compare `api/obligations/006.equal-subobjects.md` with `tests/scenarios/laws/006.equal-subobjects/example.json`. Check the request, answer and admitted region against the reference implementation. Check `006.inclusion-to-arrows` (the reflection of [2]→[2] constant 0 is {0}⊂[2]). Run every listed wire scenario.
Acceptance: just test-push

### Unit U22: T20019
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T20019 id = "T20019"
    order = 42
    prerequisites = ["dzackgarza/lean-categories#278:T20029", "dzackgarza/lean-categories#278:T20030", "dzackgarza/lean-categories#278:T20031", "dzackgarza/lean-categories#278:T20032"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.36. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.36, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U23: T20020
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
Agent: standard
- [ ] T20020 id = "T20020"
    order = 43
    prerequisites = ["T20019"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recognize when two injections represent the same subset (`006.inclusion-to-arrows`). Role: contract. Items: `006.from-mono`, `006.morphism`, `006.domain`, `006.inclusion-map`, `006.inclusion-to-arrows`, `006.empty`, `006.from-predicate`, `006.mono-over`. The exported rows state the mathematics; the entries are in the category file [006-subobjects-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/006-subobjects-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U24: T20021
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.0h
Agent: standard
- [ ] T20021 id = "T20021"
    order = 44
    prerequisites = ["T20019", "T20020"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recognize when two injections represent the same subset (`006.equal-subobjects`). Role: contract. Items: `006.contains`, `006.equal-subobjects`, `006.inclusion`, `006.selected-inclusions`. The exported rows state the mathematics; the entries are in the category file [006-subobjects-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/006-subobjects-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.407: Compute Boolean operations and the two adjoints of inverse image
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `006.meet` (4ℤ∩6ℤ=12ℤ) from the public protocol. These obligations support the calculation “Compute Boolean operations and the two adjoints of inverse image”.
Inspect: Compare `api/obligations/006.meet.md` with `tests/scenarios/laws/006.meet/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U331: T29043
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T29043 id = "T29043"
    order = 45
    prerequisites = ["dzackgarza/lean-categories#278:T20033", "dzackgarza/lean-categories#278:T20034", "dzackgarza/lean-categories#278:T20035"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.407. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.407, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U299: T29011
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
Agent: standard
- [ ] T29011 id = "T29011"
    order = 46
    prerequisites = ["T29043", "T20021"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compute Boolean operations and the two adjoints of inverse image (`006.meet`). Role: contract. Items: `006.meet`, `006.join`, `006.complement`. The exported rows state the mathematics; the entries are in the category file [006-subobjects-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/006-subobjects-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U26: T20023
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
Agent: standard
- [ ] T20023 id = "T20023"
    order = 47
    prerequisites = ["T29043", "T29011"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compute Boolean operations and the two adjoints of inverse image (`006.preimage`). Role: contract. Items: `006.preimage`, `006.direct-image`. The exported rows state the mathematics; the entries are in the category file [006-subobjects-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/006-subobjects-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.37: Transport a point predicate along a bijection and recover its extent
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `043.transport` (b(n)=n+1 sends "n even" to "n odd") from the public protocol. These obligations support the calculation “Transport a point predicate along a bijection and recover its extent”.
Inspect: Compare `api/obligations/043.transport.md` with `tests/scenarios/laws/043.transport/example.json`. Check the request, answer and admitted region against the reference implementation. Check `042.iso` (x↦−x is an isomorphism (ℕ⊂ℤ)≅(−ℕ⊂ℤ)). Run every listed wire scenario.
Acceptance: just test-push

### Unit U25: T20022
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T20022 id = "T20022"
    order = 48
    prerequisites = ["dzackgarza/lean-categories#278:T20036", "dzackgarza/lean-categories#278:T20037", "dzackgarza/lean-categories#278:T20038", "dzackgarza/lean-categories#278:T20039"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.37. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.37, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U27: T20024
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T20024 id = "T20024"
    order = 49
    prerequisites = ["T20022"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to transport a point predicate along a bijection and recover its extent (`042.iso`). Role: contract. Items: `042.iso`. The exported rows state the mathematics; the entries are in the category file [042-core-subobjects-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/042-core-subobjects-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U28: T20025
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
Agent: standard
- [ ] T20025 id = "T20025"
    order = 50
    prerequisites = ["T20022"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to transport a point predicate along a bijection and recover its extent (`043.transport`). Role: contract. Items: `043.object`, `043.transport`, `043.boolean-operations`, `043.point-lift`. The exported rows state the mathematics; the entries are in the category file [043-subsets-point-predicates](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/043-subsets-point-predicates.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.38: Decide equality and containment by quantifying over subsets
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `044.object` ((∅⊂[2], |A|=1) has Φ true at 2 subsets) from the public protocol. These obligations support the calculation “Decide equality and containment by quantifying over subsets”.
Inspect: Compare `api/obligations/044.object.md` with `tests/scenarios/laws/044.object/example.json`. Check the request, answer and admitted region against the reference implementation. Check `042.contains` (contains(2ℤ⊂ℤ) evaluated at 4 is true). Run every listed wire scenario.
Acceptance: just test-push

### Unit U29: T20026
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T20026 id = "T20026"
    order = 51
    prerequisites = ["dzackgarza/lean-categories#278:T20040", "dzackgarza/lean-categories#278:T20041", "dzackgarza/lean-categories#278:T20042", "dzackgarza/lean-categories#278:T20043"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.38. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.38, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U30: T20027
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
Agent: standard
- [ ] T20027 id = "T20027"
    order = 52
    prerequisites = ["T20026"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to decide equality and containment by quantifying over subsets (`044.object`). Role: contract. Items: `044.object`, `044.transport`, `044.boolean-operations`. The exported rows state the mathematics; the entries are in the category file [044-subsets-subset-predicates](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/044-subsets-subset-predicates.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U31: T20028
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
Agent: standard
- [ ] T20028 id = "T20028"
    order = 53
    prerequisites = ["T20026", "T20024"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to decide equality and containment by quantifying over subsets (`042.contains`). Role: contract. Items: `042.contains`, `042.set-eq`. The exported rows state the mathematics; the entries are in the category file [042-core-subobjects-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/042-core-subobjects-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.204: Compare maps of sets by transporting their graphs
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `041.isomorphism` (maps [3]→[2] with fibre sizes (2,1) and (1,2) are isomorphic) from the public protocol. These obligations support the calculation “Compare maps of sets by transporting their graphs”.
Inspect: Compare `api/obligations/041.isomorphism.md` with `tests/scenarios/laws/041.isomorphism/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U260: T28005
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: weaker
- [ ] T28005 id = "T28005"
    order = 54
    prerequisites = ["dzackgarza/lean-categories#278:T20045"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.204. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.204, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U33: T20030
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T20030 id = "T20030"
    order = 55
    prerequisites = ["T28005", "T20010"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compare maps of sets by transporting their graphs. Role: contract. Items: `041.isomorphism`. The exported rows state the mathematics; the entries are in the category file [041-arrows-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/041-arrows-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.39: Recover a family from its fibres and compute dependent products over its base
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `060.dependent-product` (h:[2]→[1]: (X_0,X_1)↦X_0×X_1) from the public protocol. These obligations support the calculation “Recover a family from its fibres and compute dependent products over its base”.
Inspect: Compare `api/obligations/060.dependent-product.md` with `tests/scenarios/laws/060.dependent-product/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U34: T20031
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T20031 id = "T20031"
    order = 56
    prerequisites = ["dzackgarza/lean-categories#278:T20046", "dzackgarza/lean-categories#278:T20047", "dzackgarza/lean-categories#278:T20048"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.39. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.39, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U35: T20032
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.25h
Agent: standard
- [ ] T20032 id = "T20032"
    order = 57
    prerequisites = ["T20031"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover a family from its fibres and compute dependent products over its base. Role: contract. Items: `060.object`, `060.morphism`, `060.base-change`, `060.to-families`, `060.dependent-product`. The exported rows state the mathematics; the entries are in the category file [060-slice-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/060-slice-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.205: Exhibit an adjunction by its natural bijections of hom-sets
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `categories.adjunction` (062.add-point ⊣ 062.forget) from the public protocol. These obligations support the calculation “Exhibit an adjunction by its natural bijections of hom-sets”.
Inspect: Compare `api/obligations/categories.adjunction.md` with `tests/scenarios/laws/categories.adjunction/example.json`. Check the request, answer and admitted region against the reference implementation. Check `categories.hom-functor` (Sets([2],[3]) has 9 elements). Run every listed wire scenario.
Acceptance: just test-push

### Unit U261: T28006
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: weaker
- [ ] T28006 id = "T28006"
    order = 58
    prerequisites = ["dzackgarza/lean-categories#278:T20049", "dzackgarza/lean-categories#278:T20050"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.205. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.205, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U36: T20033
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.5h
Agent: standard
- [ ] T20033 id = "T20033"
    order = 59
    prerequisites = ["T28006", "T20011"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to exhibit an adjunction by its natural bijections of hom-sets. Role: contract. Items: `categories.natural-transformation`, `categories.opposite`, `categories.product`, `categories.hom-functor`, `categories.functor-category`, `categories.adjunction`. The exported rows state the mathematics; the entries are in the category file [categories](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/categories.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.40: Compare cobase change under a set with base change in the opposite category
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `061.cobase-change` (along A→1 with A≠∅ the image of A is collapsed to one point: X/i(A); for A=∅ a point is added) from the public protocol. These obligations support the calculation “Compare cobase change under a set with base change in the opposite category”.
Inspect: Compare `api/obligations/061.cobase-change.md` with `tests/scenarios/laws/061.cobase-change/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U37: T20034
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T20034 id = "T20034"
    order = 60
    prerequisites = ["dzackgarza/lean-categories#278:T20051", "dzackgarza/lean-categories#278:T20052", "dzackgarza/lean-categories#278:T20053"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.40. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.40, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U38: T20035
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
Agent: standard
- [ ] T20035 id = "T20035"
    order = 61
    prerequisites = ["T20034"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compare cobase change under a set with base change in the opposite category. Role: contract. Items: `061.object`, `061.morphism`, `061.cobase-change`. The exported rows state the mathematics; the entries are in the category file [061-coslice-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/061-coslice-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.206: Compute a smash product and a cokernel with the specified basepoints
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `062.pointed-set` (n↦2n is a map (ℤ,0)→(ℤ,0)) from the public protocol. These obligations support the calculation “Compute a smash product and a cokernel with the specified basepoints”.
Inspect: Compare `api/obligations/062.pointed-set.md` with `tests/scenarios/laws/062.pointed-set/example.json`. Check the request, answer and admitted region against the reference implementation. Check `063.iso` (n↦n+1 is an isomorphism (ℤ,0)→(ℤ,1)). Run every listed wire scenario.
Acceptance: just test-push

### Unit U262: T28007
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: weaker
- [ ] T28007 id = "T28007"
    order = 62
    prerequisites = ["dzackgarza/lean-categories#278:T20054", "dzackgarza/lean-categories#278:T20055", "dzackgarza/lean-categories#278:T20056", "dzackgarza/lean-categories#278:T20057", "dzackgarza/lean-categories#278:T20058"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.206. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.206, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U39: T20036
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
Agent: standard
- [ ] T20036 id = "T20036"
    order = 63
    prerequisites = ["T28007"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compute a smash product and a cokernel with the specified basepoints (`062.pointed-set`). Role: contract. Items: `062.pointed-set`, `062.zero-object`. The exported rows state the mathematics; the entries are in the category file [062-pointed-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/062-pointed-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U40: T20037
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T20037 id = "T20037"
    order = 64
    prerequisites = ["T28007"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compute a smash product and a cokernel with the specified basepoints (`063.iso`). Role: contract. Items: `063.iso`. The exported rows state the mathematics; the entries are in the category file [063-core-pointed-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/063-core-pointed-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.41: Check the product and exponential adjunction by composing natural transformations
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `064.product-exponential-adjunction` (ε(h,a) for h=(n↦n²), a=3 is 9) from the public protocol. These obligations support the calculation “Check the product and exponential adjunction by composing natural transformations”.
Inspect: Compare `api/obligations/064.product-exponential-adjunction.md` with `tests/scenarios/laws/064.product-exponential-adjunction/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U41: T20038
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T20038 id = "T20038"
    order = 65
    prerequisites = ["dzackgarza/lean-categories#278:T20059", "dzackgarza/lean-categories#278:T20060", "dzackgarza/lean-categories#278:T20061"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.41. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.41, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U42: T20039
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
Agent: standard
- [ ] T20039 id = "T20039"
    order = 66
    prerequisites = ["T20038"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to check the product and exponential adjunction by composing natural transformations. Role: contract. Items: `064.functor`, `064.transformation`, `064.evaluate`, `064.compose`, `064.vertical-composite`, `064.horizontal-composite`, `064.product-exponential-adjunction`, `064.powerset-functors`. The exported rows state the mathematics; the entries are in the category file [064-endofunctors-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/064-endofunctors-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.42: Compare power sets by cardinality and distinguish strict inequalities from mutual injections
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `004.order` (2≤ℵ₀≤2^ℵ₀) from the public protocol. These obligations support the calculation “Compare power sets by cardinality and distinguish strict inequalities from mutual injections”.
Inspect: Compare `api/obligations/004.order.md` with `tests/scenarios/laws/004.order/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U44: T20041
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T20041 id = "T20041"
    order = 67
    prerequisites = ["dzackgarza/lean-categories#278:T29012", "dzackgarza/lean-categories#278:T20063", "dzackgarza/lean-categories#278:T20064", "dzackgarza/lean-categories#278:T20065", "dzackgarza/lean-categories#278:T20066"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.42. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.42, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U45: T20042
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T20042 id = "T20042"
    order = 68
    prerequisites = ["T20041"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compare power sets by cardinality and distinguish strict inequalities from mutual injections. Role: contract. Items: `004.order`. The exported rows state the mathematics; the entries are in the category file [004-cardinalities](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/004-cardinalities.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.43: Transport a chosen enumeration, reverse it and compute the induced order
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `046.induced-order` (in ℤ with 0,−1,1,… one has −1 <_e 1 <_e −2) from the public protocol. These obligations support the calculation “Transport a chosen enumeration, reverse it and compute the induced order”.
Inspect: Compare `api/obligations/046.induced-order.md` with `tests/scenarios/laws/046.induced-order/example.json`. Check the request, answer and admitted region against the reference implementation. Check `002.reversal` (rev_4(0)=3, and it is an even permutation with 2 transpositions). Run every listed wire scenario.
Acceptance: just test-push

### Unit U53: T20050
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T20050 id = "T20050"
    order = 69
    prerequisites = ["dzackgarza/lean-categories#278:T20067", "dzackgarza/lean-categories#278:T20068", "dzackgarza/lean-categories#278:T20069", "dzackgarza/lean-categories#278:T20071", "dzackgarza/lean-categories#278:T20084"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.43. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.43, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U47: T20044
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
Agent: standard
- [ ] T20044 id = "T20044"
    order = 70
    prerequisites = ["T20050"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to transport a chosen enumeration, reverse it and compute the induced order (`046.to-list`). Role: contract. Items: `046.to-list`, `046.from-encoding`, `046.realized-positions`. The exported rows state the mathematics; the entries are in the category file [046-enumerated-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/046-enumerated-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U48: T20045
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T20045 id = "T20045"
    order = 71
    prerequisites = ["T20050", "T20044"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to transport a chosen enumeration, reverse it and compute the induced order (`046.induced-order`). Role: contract. Items: `046.induced-order`. The exported rows state the mathematics; the entries are in the category file [046-enumerated-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/046-enumerated-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U54: T20051
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T20051 id = "T20051"
    order = 72
    prerequisites = ["T20050", "T20014"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to transport a chosen enumeration, reverse it and compute the induced order (`002.reversal`). Role: contract. Items: `002.reversal`. The exported rows state the mathematics; the entries are in the category file [002-core-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/002-core-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.409: Traverse finite and countable products, words and their images without omissions
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `046.box-traversal` (ℕ²: 0..4 ↦ (0,0),(0,1),(1,0),(1,1),(0,2)) from the public protocol. These obligations support the calculation “Traverse finite and countable products, words and their images without omissions”.
Inspect: Compare `api/obligations/046.box-traversal.md` with `tests/scenarios/laws/046.box-traversal/example.json`. Check the request, answer and admitted region against the reference implementation. Check `046.word-traversal` (ℕ*: (),(0),(1),(0,0),(2),(0,1),(1,0),(0,0,0)). Run every listed wire scenario.
Acceptance: just test-push

### Unit U46: T20043
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T20043 id = "T20043"
    order = 73
    prerequisites = ["dzackgarza/lean-categories#278:T29013", "dzackgarza/lean-categories#278:T20070", "dzackgarza/lean-categories#278:T29014"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.409. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.409, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U300: T29012
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.25h
Agent: standard
- [ ] T29012 id = "T29012"
    order = 74
    prerequisites = ["T20043", "T20045"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to traverse finite and countable products, words and their images without omissions. Role: contract. Items: `046.subset-traversal`, `046.box-traversal`, `046.coproduct-traversal`, `046.word-traversal`, `046.finite-subsets-traversal`. The exported rows state the mathematics; the entries are in the category file [046-enumerated-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/046-enumerated-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.44: Identify which maps preserve an enumeration and count the monotone maps
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `067.count-monotone-maps` (|Hom([2],[3])|=6) from the public protocol. These obligations support the calculation “Identify which maps preserve an enumeration and count the monotone maps”.
Inspect: Compare `api/obligations/067.count-monotone-maps.md` with `tests/scenarios/laws/067.count-monotone-maps/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U50: T20047
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T20047 id = "T20047"
    order = 75
    prerequisites = ["dzackgarza/lean-categories#278:T20075", "dzackgarza/lean-categories#278:T20076", "dzackgarza/lean-categories#278:T20077", "dzackgarza/lean-categories#278:T20078", "dzackgarza/lean-categories#278:T20079"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.44. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.44, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U51: T20048
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
Agent: standard
- [ ] T20048 id = "T20048"
    order = 76
    prerequisites = ["T20047"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to identify which maps preserve an enumeration and count the monotone maps. Role: contract. Items: `067.monotone-map`, `067.count-monotone-maps`. The exported rows state the mathematics; the entries are in the category file [067-enumerated-monotone-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/067-enumerated-monotone-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.410: Recover countability and explicit enumerations of limits and countable colimits
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `045.finite-limits` (the equalizer of two maps ℤ→ℤ is countable) from the public protocol. These obligations support the calculation “Recover countability and explicit enumerations of limits and countable colimits”.
Inspect: Compare `api/obligations/045.finite-limits.md` with `tests/scenarios/laws/045.finite-limits/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U332: T29044
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T29044 id = "T29044"
    order = 77
    prerequisites = ["dzackgarza/lean-categories#278:T20072", "dzackgarza/lean-categories#278:T20073", "dzackgarza/lean-categories#278:T20074", "dzackgarza/lean-categories#278:T20085"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.410. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.410, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U49: T20046
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
Agent: standard
- [ ] T20046 id = "T20046"
    order = 78
    prerequisites = ["T29044"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover countability and explicit enumerations of limits and countable colimits. Role: contract. Items: `045.finite-limits`, `045.countable-colimits`. The exported rows state the mathematics; the entries are in the category file [045-countable-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/045-countable-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.207: Enumerate a generated subset and semidecide membership from a listing
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `listed-sets.semi-decide-member` (for A={squares}, both A and its complement in ℕ are listed, and 10∉A is found) from the public protocol. These obligations support the calculation “Enumerate a generated subset and semidecide membership from a listing”.
Inspect: Compare `api/obligations/listed-sets.semi-decide-member.md` with `tests/scenarios/laws/listed-sets.semi-decide-member/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U263: T28008
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: weaker
- [ ] T28008 id = "T28008"
    order = 79
    prerequisites = ["dzackgarza/lean-categories#278:T20080", "dzackgarza/lean-categories#278:T20081", "dzackgarza/lean-categories#278:T20082", "dzackgarza/lean-categories#278:T20083"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.207. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.207, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U52: T20049
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.75h
Agent: standard
- [ ] T20049 id = "T20049"
    order = 80
    prerequisites = ["T28008"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to enumerate a generated subset and semidecide membership from a listing. Role: contract. Items: `listed-sets.listing`, `listed-sets.from-enumeration`, `listed-sets.deduplicate`, `listed-sets.semi-decide-member`, `listed-sets.image`, `listed-sets.countable-coproduct`, `listed-sets.pullback`. The exported rows state the mathematics; the entries are in the category file [listed-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/listed-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.46: Recover the quotient and equivalence classes of a surjection
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `073.from-surjection` (ℤ→ℤ/5) from the public protocol. These obligations support the calculation “Recover the quotient and equivalence classes of a surjection”.
Inspect: Compare `api/obligations/073.from-surjection.md` with `tests/scenarios/laws/073.from-surjection/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U55: T20052
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T20052 id = "T20052"
    order = 81
    prerequisites = ["dzackgarza/lean-categories#278:T20086", "dzackgarza/lean-categories#278:T20087", "dzackgarza/lean-categories#278:T20088", "dzackgarza/lean-categories#278:T20089"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.46. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.46, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U56: T20053
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.75h
Agent: standard
- [ ] T20053 id = "T20053"
    order = 82
    prerequisites = ["T20052", "T20007"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover the quotient and equivalence classes of a surjection. Role: contract. Items: `073.from-surjection`, `073.from-relation`, `073.inclusion-to-arrows`, `073.descend`, `073.kernel-pair`, `073.class`, `073.equivalent`. The exported rows state the mathematics; the entries are in the category file [073-quotients-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/073-quotients-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.411: Compose relations and test the properties of the composite
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `relations-sets.compose` ("parent of"∘"parent of"="grandparent of") from the public protocol. These obligations support the calculation “Compose relations and test the properties of the composite”.
Inspect: Compare `api/obligations/relations-sets.compose.md` with `tests/scenarios/laws/relations-sets.compose/example.json`. Check the request, answer and admitted region against the reference implementation. Check `relations-sets.properties` (| on ℕ is a partial order). Run every listed wire scenario.
Acceptance: just test-push

### Unit U333: T29045
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T29045 id = "T29045"
    order = 83
    prerequisites = ["dzackgarza/lean-categories#278:T20090", "dzackgarza/lean-categories#278:T20091"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.411. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.411, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U57: T20054
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.25h
Agent: standard
- [ ] T20054 id = "T20054"
    order = 84
    prerequisites = ["T29045"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compose relations and test the properties of the composite. Role: contract. Items: `relations-sets.relation`, `relations-sets.compose`, `relations-sets.converse`, `relations-sets.graph`, `relations-sets.properties`. The exported rows state the mathematics; the entries are in the category file [relations-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/relations-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.47: Recover the domain of a partial map from its graph and its pointed extension
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `partial-maps-sets.domain-of-definition` (dom(√ on ℤ with values in ℤ)={squares}) from the public protocol. These obligations support the calculation “Recover the domain of a partial map from its graph and its pointed extension”.
Inspect: Compare `api/obligations/partial-maps-sets.domain-of-definition.md` with `tests/scenarios/laws/partial-maps-sets.domain-of-definition/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U58: T20055
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T20055 id = "T20055"
    order = 85
    prerequisites = ["dzackgarza/lean-categories#278:T20092", "dzackgarza/lean-categories#278:T20093", "dzackgarza/lean-categories#278:T20094", "dzackgarza/lean-categories#278:T20095"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.47. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.47, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U59: T20056
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.25h
Agent: standard
- [ ] T20056 id = "T20056"
    order = 86
    prerequisites = ["T20055"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover the domain of a partial map from its graph and its pointed extension. Role: contract. Items: `partial-maps-sets.map`, `partial-maps-sets.compose`, `partial-maps-sets.domain-of-definition`, `partial-maps-sets.to-pointed`, `partial-maps-sets.from-pointed`. The exported rows state the mathematics; the entries are in the category file [partial-maps-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/partial-maps-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.208: Compute a pointwise colimit and its induced maps for set diagrams
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `diagrams-sets.colimit-functor` (for J=Bℤ/2 it gives the set of orbits) from the public protocol. These obligations support the calculation “Compute a pointwise colimit and its induced maps for set diagrams”.
Inspect: Compare `api/obligations/diagrams-sets.colimit-functor.md` with `tests/scenarios/laws/diagrams-sets.colimit-functor/example.json`. Check the request, answer and admitted region against the reference implementation. Check `diagrams-sets.pointwise-limits-and-colimits` (the pullback of two transformations has value the pullback at j), `categories.underlying-quiver` (Paths of one vertex with one loop is Bℕ). Run every listed wire scenario.
Acceptance: just test-push

### Unit U264: T28009
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: weaker
- [ ] T28009 id = "T28009"
    order = 87
    prerequisites = ["dzackgarza/lean-categories#278:T20096", "dzackgarza/lean-categories#278:T20097", "dzackgarza/lean-categories#278:T20098"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.208. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.208, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U60: T20057
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T20057 id = "T20057"
    order = 88
    prerequisites = ["T28009", "T20033"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compute a pointwise colimit and its induced maps for set diagrams (`categories.underlying-quiver`). Role: contract. Items: `categories.underlying-quiver`. The exported rows state the mathematics; the entries are in the category file [categories](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/categories.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U61: T20058
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
Agent: standard
- [ ] T20058 id = "T20058"
    order = 89
    prerequisites = ["T28009"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compute a pointwise colimit and its induced maps for set diagrams (`diagrams-sets.colimit-functor`). Role: contract. Items: `diagrams-sets.diagram`, `diagrams-sets.pointwise-limits-and-colimits`, `diagrams-sets.limit-functor`, `diagrams-sets.colimit-functor`. The exported rows state the mathematics; the entries are in the category file [diagrams-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/diagrams-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.408: Apply list reversal as a natural transformation of the list functor
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `064.list-functor` (μ(((0),(1,1)))=(0,1,1)) from the public protocol. These obligations support the calculation “Apply list reversal as a natural transformation of the list functor”.
Inspect: Compare `api/obligations/064.list-functor.md` with `tests/scenarios/laws/064.list-functor/example.json`. Check the request, answer and admitted region against the reference implementation. Check `064.list-reversal` (rev(0,1,1)=(1,1,0)). Run every listed wire scenario.
Acceptance: just test-push

### Unit U334: T29046
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T29046 id = "T29046"
    order = 90
    prerequisites = ["dzackgarza/lean-categories#278:T20062"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.408. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.408, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U43: T20040
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
Agent: standard
- [ ] T20040 id = "T20040"
    order = 91
    prerequisites = ["T29046", "T20039"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to apply list reversal as a natural transformation of the list functor. Role: contract. Items: `064.monad`, `064.list-functor`, `064.list-reversal`. The exported rows state the mathematics; the entries are in the category file [064-endofunctors-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/064-endofunctors-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.50: Generate a preorder, pass to its poset and recognize a Galois connection
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `preorders.generated-preorder` (generated by 1R2, 2R3 on {1,2,3}: 1 ≤ 3) from the public protocol. These obligations support the calculation “Generate a preorder, pass to its poset and recognize a Galois connection”.
Inspect: Compare `api/obligations/preorders.generated-preorder.md` with `tests/scenarios/laws/preorders.generated-preorder/example.json`. Check the request, answer and admitted region against the reference implementation. Check `preorders.antisymmetrization` (for divisibility on ℤ, the classes are {±n}, so P/~ ≅ (ℕ,∣)), `preorders.galois-connection` (ℤ ⊂ ℝ with floor: n ≤ ⌊x⌋ ⇔ n ≤ x). Run every listed wire scenario.
Acceptance: just test-push

### Unit U62: T20059
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T20059 id = "T20059"
    order = 92
    prerequisites = ["dzackgarza/lean-categories#278:T20101", "dzackgarza/lean-categories#278:T20102", "dzackgarza/lean-categories#278:T20103", "dzackgarza/lean-categories#278:T20104"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.50. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.50, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U63: T20060
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
Agent: standard
- [ ] T20060 id = "T20060"
    order = 93
    prerequisites = ["T20059", "T20017"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to generate a preorder, pass to its poset and recognize a Galois connection (`preorders.generated-preorder`). Role: contract. Items: `preorders.generated-preorder`, `preorders.monotone-map`, `preorders.forget-to-sets`, `preorders.discrete`, `preorders.limit`, `preorders.colimit`, `preorders.hom-preorder`, `preorders.dual`. The exported rows state the mathematics; the entries are in the category file [preorders](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/preorders.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U64: T20061
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
Agent: standard
- [ ] T20061 id = "T20061"
    order = 94
    prerequisites = ["T20059", "T20060"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to generate a preorder, pass to its poset and recognize a Galois connection (`preorders.antisymmetrization`). Role: contract. Items: `preorders.antisymmetrization`, `preorders.galois-connection`, `preorders.isomorphism`, `preorders.is-total`. The exported rows state the mathematics; the entries are in the category file [preorders](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/preorders.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.51: Construct and compare monotone maps on limits and colimits of posets
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `008.strict-order-equivalence` (the strict relation {(1,2)} on {1,2} corresponds to the 2-chain) from the public protocol. These obligations support the calculation “Construct and compare monotone maps on limits and colimits of posets”.
Inspect: Compare `api/obligations/008.strict-order-equivalence.md` with `tests/scenarios/laws/008.strict-order-equivalence/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U65: T20062
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T20062 id = "T20062"
    order = 95
    prerequisites = ["dzackgarza/lean-categories#278:T20105", "dzackgarza/lean-categories#278:T20106", "dzackgarza/lean-categories#278:T20107"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.51. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.51, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U66: T20063
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.5h
Agent: standard
- [ ] T20063 id = "T20063"
    order = 96
    prerequisites = ["T20062", "T20018"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to construct and compare monotone maps on limits and colimits of posets. Role: contract. Items: `008.discrete`, `008.le`, `008.lt`, `008.strict-order-equivalence`, `008.limit`, `008.coproduct`. The exported rows state the mathematics; the entries are in the category file [008-partial-orders](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/008-partial-orders.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.412: Recover the order induced on a subset and compute its ideals and intervals
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `008.is-induced-subposet` (the chain {1,6} in divisors of 6 is induced) from the public protocol. These obligations support the calculation “Recover the order induced on a subset and compute its ideals and intervals”.
Inspect: Compare `api/obligations/008.is-induced-subposet.md` with `tests/scenarios/laws/008.is-induced-subposet/example.json`. Check the request, answer and admitted region against the reference implementation. Check `008.generated-lower-set` (↓{4,6} = {1,2,3,4,6} in divisors of 12). Run every listed wire scenario.
Acceptance: just test-push

### Unit U335: T29047
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T29047 id = "T29047"
    order = 97
    prerequisites = ["dzackgarza/lean-categories#278:T20108", "dzackgarza/lean-categories#278:T20109"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.412. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.412, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U301: T29013
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
Agent: standard
- [ ] T29013 id = "T29013"
    order = 98
    prerequisites = ["T29047", "T20063"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover the order induced on a subset and compute its ideals and intervals (`008.subposet`). Role: contract. Items: `008.subposet`, `008.embedding`. The exported rows state the mathematics; the entries are in the category file [008-partial-orders](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/008-partial-orders.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U67: T20064
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.75h
Agent: standard
- [ ] T20064 id = "T20064"
    order = 99
    prerequisites = ["T29047", "T29013"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover the order induced on a subset and compute its ideals and intervals (`008.is-induced-subposet`). Role: contract. Items: `008.is-induced-subposet`, `008.isomorphism`, `008.transport`, `008.lower-sets`, `008.principal-ideal`, `008.generated-lower-set`, `008.interval`. The exported rows state the mathematics; the entries are in the category file [008-partial-orders](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/008-partial-orders.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.52: Find covers and suprema and test the lattice laws in a divisibility poset
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `008.supremum` (sup{4,6} = 12 in divisors of 12) from the public protocol. These obligations support the calculation “Find covers and suprema and test the lattice laws in a divisibility poset”.
Inspect: Compare `api/obligations/008.supremum.md` with `tests/scenarios/laws/008.supremum/example.json`. Check the request, answer and admitted region against the reference implementation. Check `008.is-semilattice-or-lattice` ((ℕ_{>0},∣) is a lattice). Run every listed wire scenario.
Acceptance: just test-push

### Unit U68: T20065
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T20065 id = "T20065"
    order = 100
    prerequisites = ["dzackgarza/lean-categories#278:T20110", "dzackgarza/lean-categories#278:T20111", "dzackgarza/lean-categories#278:T20112"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.52. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.52, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U69: T20066
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.75h
Agent: standard
- [ ] T20066 id = "T20066"
    order = 101
    prerequisites = ["T20065", "T20064"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to find covers and suprema and test the lattice laws in a divisibility poset (`008.supremum`). Role: contract. Items: `008.covers`, `008.maximal-elements`, `008.greatest-element`, `008.upper-bounds`, `008.supremum`, `008.is-chain`, `008.is-antichain`. The exported rows state the mathematics; the entries are in the category file [008-partial-orders](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/008-partial-orders.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U70: T20067
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
Agent: standard
- [ ] T20067 id = "T20067"
    order = 102
    prerequisites = ["T20065", "T20066"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to find covers and suprema and test the lattice laws in a divisibility poset (`008.is-semilattice-or-lattice`). Role: contract. Items: `008.is-well-founded`, `008.is-semilattice-or-lattice`, `008.divisibility-order`. The exported rows state the mathematics; the entries are in the category file [008-partial-orders](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/008-partial-orders.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.213: Recognize when a multiplication table defines a semigroup
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `010.is-associative` (subtraction on ℤ/3 is not associative, addition is) from the public protocol. These obligations support the calculation “Recognize when a multiplication table defines a semigroup”.
Inspect: Compare `api/obligations/010.is-associative.md` with `tests/scenarios/laws/010.is-associative/example.json`. Check the request, answer and admitted region against the reference implementation. Check `011.semigroup` (the null semigroup on 3 elements has xyz=0 for all x,y,z). Run every listed wire scenario.
Acceptance: just test-push

### Unit U266: T28011
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: weaker
- [ ] T28011 id = "T28011"
    order = 103
    prerequisites = ["dzackgarza/lean-categories#278:T20129", "dzackgarza/lean-categories#278:T20130"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.213. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.213, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U82: T20079
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
Agent: standard
- [ ] T20079 id = "T20079"
    order = 104
    prerequisites = ["T28011"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recognize when a multiplication table defines a semigroup (`010.is-associative`). Role: contract. Items: `010.magma`, `010.op`, `010.is-associative`. The exported rows state the mathematics; the entries are in the category file [010-magmas](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/010-magmas.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U83: T20080
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T20080 id = "T20080"
    order = 105
    prerequisites = ["T28011"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recognize when a multiplication table defines a semigroup (`011.semigroup`). Role: contract. Items: `011.semigroup`. The exported rows state the mathematics; the entries are in the category file [011-semigroups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/011-semigroups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.413: Classify finite chains and construct their ordinal sums and products
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `009.finite-classification` ({5,2,9} ⊂ ℤ: 2↦0, 5↦1, 9↦2) from the public protocol. These obligations support the calculation “Classify finite chains and construct their ordinal sums and products”.
Inspect: Compare `api/obligations/009.finite-classification.md` with `tests/scenarios/laws/009.finite-classification/example.json`. Check the request, answer and admitted region against the reference implementation. Check `008.lexicographic-sum` (over the 2-chain with Q₀ = Q₁ = 2-antichain: every (0,q) < (1,q′)). Run every listed wire scenario.
Acceptance: just test-push

### Unit U336: T29048
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T29048 id = "T29048"
    order = 106
    prerequisites = ["dzackgarza/lean-categories#278:T29015", "dzackgarza/lean-categories#278:T20113", "dzackgarza/lean-categories#278:T20114", "dzackgarza/lean-categories#278:T20115", "dzackgarza/lean-categories#278:T20131"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.413. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.413, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U302: T29014
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T29014 id = "T29014"
    order = 107
    prerequisites = ["T29048", "T20067"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to classify finite chains and construct their ordinal sums and products (`008.lexicographic-sum`). Role: contract. Items: `008.lexicographic-sum`. The exported rows state the mathematics; the entries are in the category file [008-partial-orders](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/008-partial-orders.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U71: T20068
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
Agent: standard
- [ ] T20068 id = "T20068"
    order = 108
    prerequisites = ["T29048", "T20029"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to classify finite chains and construct their ordinal sums and products (`009.finite-classification`). Role: contract. Items: `009.finite-chain`, `009.finite-classification`, `009.number-orders`, `009.limit`. The exported rows state the mathematics; the entries are in the category file [009-linear-orders](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/009-linear-orders.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.53: Compare well orders by initial segments and construct their ordered products
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `065.least-element` (min{5,3,8} = 3 in ℕ) from the public protocol. These obligations support the calculation “Compare well orders by initial segments and construct their ordered products”.
Inspect: Compare `api/obligations/065.least-element.md` with `tests/scenarios/laws/065.least-element/example.json`. Check the request, answer and admitted region against the reference implementation. Check `008.lexicographic-power` (in ℕ², (0,5) < (1,0) lexicographically). Run every listed wire scenario.
Acceptance: just test-push

### Unit U72: T20069
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T20069 id = "T20069"
    order = 109
    prerequisites = ["dzackgarza/lean-categories#278:T20116", "dzackgarza/lean-categories#278:T20117", "dzackgarza/lean-categories#278:T20118", "dzackgarza/lean-categories#278:T20119", "dzackgarza/lean-categories#278:T20120"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.53. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.53, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U73: T20070
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
Agent: standard
- [ ] T20070 id = "T20070"
    order = 110
    prerequisites = ["T20069"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compare well orders by initial segments and construct their ordered products (`065.least-element`). Role: contract. Items: `065.least-element`, `065.initial-segment`, `065.finite-and-omega-isomorphisms`. The exported rows state the mathematics; the entries are in the category file [065-well-ordered-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/065-well-ordered-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U74: T20071
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T20071 id = "T20071"
    order = 111
    prerequisites = ["T20069", "T29014"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compare well orders by initial segments and construct their ordered products (`008.lexicographic-power`). Role: contract. Items: `008.lexicographic-power`. The exported rows state the mathematics; the entries are in the category file [008-partial-orders](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/008-partial-orders.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.212: Extend a finite partial order and compare the resulting well orders up to isomorphism
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `linear-extensions.linear-extension` (1,2,3,6 for divisors of 6) from the public protocol. These obligations support the calculation “Extend a finite partial order and compare the resulting well orders up to isomorphism”.
Inspect: Compare `api/obligations/linear-extensions.linear-extension.md` with `tests/scenarios/laws/linear-extensions.linear-extension/example.json`. Check the request, answer and admitted region against the reference implementation. Check `066.core-isomorphism` (n ↦ 2n from ℕ to the even numbers), `finite-posets.is-finite` (divisors of 12). Run every listed wire scenario.
Acceptance: just test-push

### Unit U265: T28010
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: weaker
- [ ] T28010 id = "T28010"
    order = 112
    prerequisites = ["dzackgarza/lean-categories#278:T20121", "dzackgarza/lean-categories#278:T20122", "dzackgarza/lean-categories#278:T20123"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.212. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.212, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U75: T20072
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
Agent: standard
- [ ] T20072 id = "T20072"
    order = 113
    prerequisites = ["T28010"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to extend a finite partial order and compare the resulting well orders up to isomorphism (`finite-posets.is-finite`). Role: contract. Items: `finite-posets.is-finite`, `finite-posets.hasse-diagram`. The exported rows state the mathematics; the entries are in the category file [finite-posets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/finite-posets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U76: T20073
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T20073 id = "T20073"
    order = 114
    prerequisites = ["T28010"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to extend a finite partial order and compare the resulting well orders up to isomorphism (`linear-extensions.linear-extension`). Role: contract. Items: `linear-extensions.linear-extension`. The exported rows state the mathematics; the entries are in the category file [linear-extensions](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/linear-extensions.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U77: T20074
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T20074 id = "T20074"
    order = 115
    prerequisites = ["T28010"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to extend a finite partial order and compare the resulting well orders up to isomorphism (`066.core-isomorphism`). Role: contract. Items: `066.core-isomorphism`. The exported rows state the mathematics; the entries are in the category file [066-core-well-ordered-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/066-core-well-ordered-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.54: Compute the order type, Cantor normal form and natural sum of ordinals
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `068.cantor-normal-form` ((ω+1)·2 = ω·2+1) from the public protocol. These obligations support the calculation “Compute the order type, Cantor normal form and natural sum of ordinals”.
Inspect: Compare `api/obligations/068.cantor-normal-form.md` with `tests/scenarios/laws/068.cantor-normal-form/example.json`. Check the request, answer and admitted region against the reference implementation. Check `066.order-type` (type(ℕ ⊕ 1) = ω+1). Run every listed wire scenario.
Acceptance: just test-push

### Unit U78: T20075
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T20075 id = "T20075"
    order = 116
    prerequisites = ["dzackgarza/lean-categories#278:T20124", "dzackgarza/lean-categories#278:T20125", "dzackgarza/lean-categories#278:T20126", "dzackgarza/lean-categories#278:T20127", "dzackgarza/lean-categories#278:T20128"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.54. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.54, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U79: T20076
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
Agent: standard
- [ ] T20076 id = "T20076"
    order = 117
    prerequisites = ["T20075"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compute the order type, Cantor normal form and natural sum of ordinals (`068.ordinal`). Role: contract. Items: `068.ordinal`, `068.le`, `068.supremum`, `068.cardinality`, `068.addition`, `068.multiplication`, `068.exponentiation`, `068.subtraction-and-division`. The exported rows state the mathematics; the entries are in the category file [068-ordinals](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/068-ordinals.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U80: T20077
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
Agent: standard
- [ ] T20077 id = "T20077"
    order = 118
    prerequisites = ["T20075", "T20076"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compute the order type, Cantor normal form and natural sum of ordinals (`068.cantor-normal-form`). Role: contract. Items: `068.cantor-normal-form`, `068.natural-sum`, `068.natural-product`. The exported rows state the mathematics; the entries are in the category file [068-ordinals](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/068-ordinals.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U81: T20078
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T20078 id = "T20078"
    order = 119
    prerequisites = ["T20075", "T20074"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compute the order type, Cantor normal form and natural sum of ordinals (`066.order-type`). Role: contract. Items: `066.order-type`. The exported rows state the mathematics; the entries are in the category file [066-core-well-ordered-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/066-core-well-ordered-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.55: Find lattice complements and compute Heyting implication under its hypotheses
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `bounded-lattices.complement` (an atom of M₃ has 2 complements) from the public protocol. These obligations support the calculation “Find lattice complements and compute Heyting implication under its hypotheses”.
Inspect: Compare `api/obligations/bounded-lattices.complement.md` with `tests/scenarios/laws/bounded-lattices.complement/example.json`. Check the request, answer and admitted region against the reference implementation. Check `heyting-algebras.implication` (in the 3-chain 0<a<1: a ⇒ 0 = 0), `bounded-posets.bounded-poset` (divisors of 12 with 0̂ = 1, 1̂ = 12). Run every listed wire scenario.
Acceptance: just test-push

### Unit U84: T20081
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T20081 id = "T20081"
    order = 120
    prerequisites = ["dzackgarza/lean-categories#278:T20132", "dzackgarza/lean-categories#278:T20133", "dzackgarza/lean-categories#278:T20134", "dzackgarza/lean-categories#278:T20135", "dzackgarza/lean-categories#278:T20136", "dzackgarza/lean-categories#278:T20137", "dzackgarza/lean-categories#278:T20138", "dzackgarza/lean-categories#278:T20139"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.55. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.55, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U85: T20082
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
Agent: standard
- [ ] T20082 id = "T20082"
    order = 121
    prerequisites = ["T20081"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to find lattice complements and compute Heyting implication under its hypotheses (`bounded-posets.bounded-poset`). Role: contract. Items: `bounded-posets.bounded-poset`, `bounded-posets.with-bounds`, `bounded-posets.is-complemented-pair`. The exported rows state the mathematics; the entries are in the category file [bounded-posets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/bounded-posets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U86: T20083
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T20083 id = "T20083"
    order = 122
    prerequisites = ["T20081"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to find lattice complements and compute Heyting implication under its hypotheses (`complete-lattices.is-complete`). Role: contract. Items: `complete-lattices.is-complete`. The exported rows state the mathematics; the entries are in the category file [complete-lattices](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/complete-lattices.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U87: T20084
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T20084 id = "T20084"
    order = 123
    prerequisites = ["T20081"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to find lattice complements and compute Heyting implication under its hypotheses (`join-semilattices.semilattice`). Role: contract. Items: `join-semilattices.semilattice`. The exported rows state the mathematics; the entries are in the category file [join-semilattices](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/join-semilattices.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U88: T20085
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T20085 id = "T20085"
    order = 124
    prerequisites = ["T20081"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to find lattice complements and compute Heyting implication under its hypotheses (`order-lattices.lattice`). Role: contract. Items: `order-lattices.lattice`. The exported rows state the mathematics; the entries are in the category file [order-lattices](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/order-lattices.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U89: T20086
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
Agent: standard
- [ ] T20086 id = "T20086"
    order = 125
    prerequisites = ["T20081"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to find lattice complements and compute Heyting implication under its hypotheses (`bounded-lattices.complement`). Role: contract. Items: `bounded-lattices.bounded-lattice`, `bounded-lattices.complement`, `bounded-lattices.is-complemented`. The exported rows state the mathematics; the entries are in the category file [bounded-lattices](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/bounded-lattices.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U90: T20087
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T20087 id = "T20087"
    order = 126
    prerequisites = ["T20081"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to find lattice complements and compute Heyting implication under its hypotheses (`distributive-lattices.is-distributive`). Role: contract. Items: `distributive-lattices.is-distributive`. The exported rows state the mathematics; the entries are in the category file [distributive-lattices](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/distributive-lattices.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U91: T20088
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T20088 id = "T20088"
    order = 127
    prerequisites = ["T20081"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to find lattice complements and compute Heyting implication under its hypotheses (`heyting-algebras.implication`). Role: contract. Items: `heyting-algebras.implication`. The exported rows state the mathematics; the entries are in the category file [heyting-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/heyting-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.56: Compute the Boolean algebra of a set from its subsets
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `006.to-boolean-algebras` (Hom([3],[2]) corresponds to the 8 Boolean maps P([2])→P([3])) from the public protocol. These obligations support the calculation “Compute the Boolean algebra of a set from its subsets”.
Inspect: Compare `api/obligations/006.to-boolean-algebras.md` with `tests/scenarios/laws/006.to-boolean-algebras/example.json`. Check the request, answer and admitted region against the reference implementation. Check `007.boolean-algebra` (divisors of 30). Run every listed wire scenario.
Acceptance: just test-push

### Unit U92: T20089
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T20089 id = "T20089"
    order = 128
    prerequisites = ["dzackgarza/lean-categories#278:T20140", "dzackgarza/lean-categories#278:T20141", "dzackgarza/lean-categories#278:T20142"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.56. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.56, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U93: T20090
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
Agent: standard
- [ ] T20090 id = "T20090"
    order = 129
    prerequisites = ["T20089"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compute the Boolean algebra of a set from its subsets (`007.boolean-algebra`). Role: contract. Items: `007.boolean-algebra`, `007.power-set`, `007.complement`. The exported rows state the mathematics; the entries are in the category file [007-boolean-algebras](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/007-boolean-algebras.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U94: T20091
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T20091 id = "T20091"
    order = 130
    prerequisites = ["T20089", "T20023"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compute the Boolean algebra of a set from its subsets (`006.to-boolean-algebras`). Role: contract. Items: `006.to-boolean-algebras`. The exported rows state the mathematics; the entries are in the category file [006-subobjects-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/006-subobjects-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.214: Construct an endomorphism monoid and check compatibility of its order
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `002.endomorphism-monoid` (|End([3])|=27) from the public protocol. These obligations support the calculation “Construct an endomorphism monoid and check compatibility of its order”.
Inspect: Compare `api/obligations/002.endomorphism-monoid.md` with `tests/scenarios/laws/002.endomorphism-monoid/example.json`. Check the request, answer and admitted region against the reference implementation. Check `ordered-monoids.is-compatible` ((ℕ^n,+) componentwise), `unital-magmas.unital-magma` ((ℤ,·,1) is one). Run every listed wire scenario.
Acceptance: just test-push

### Unit U267: T28012
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: weaker
- [ ] T28012 id = "T28012"
    order = 131
    prerequisites = ["dzackgarza/lean-categories#278:T20143", "dzackgarza/lean-categories#278:T20144", "dzackgarza/lean-categories#278:T20145", "dzackgarza/lean-categories#278:T20146"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.214. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.214, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U95: T20092
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T20092 id = "T20092"
    order = 132
    prerequisites = ["T28012"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to construct an endomorphism monoid and check compatibility of its order (`unital-magmas.unital-magma`). Role: contract. Items: `unital-magmas.unital-magma`. The exported rows state the mathematics; the entries are in the category file [unital-magmas](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/unital-magmas.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U96: T20093
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T20093 id = "T20093"
    order = 133
    prerequisites = ["T28012"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to construct an endomorphism monoid and check compatibility of its order (`012.monoid`). Role: contract. Items: `012.monoid`. The exported rows state the mathematics; the entries are in the category file [012-monoids](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/012-monoids.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U97: T20094
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T20094 id = "T20094"
    order = 134
    prerequisites = ["T28012", "T20051"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to construct an endomorphism monoid and check compatibility of its order (`002.endomorphism-monoid`). Role: contract. Items: `002.endomorphism-monoid`. The exported rows state the mathematics; the entries are in the category file [002-core-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/002-core-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U98: T20095
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T20095 id = "T20095"
    order = 135
    prerequisites = ["T28012"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to construct an endomorphism monoid and check compatibility of its order (`ordered-monoids.is-compatible`). Role: contract. Items: `ordered-monoids.is-compatible`. The exported rows state the mathematics; the entries are in the category file [ordered-monoids](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/ordered-monoids.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.57: Compute the image of a magma homomorphism and its submagma structure
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `010.is-homomorphism` (the map ℤ/4→ℤ/2, x↦x mod 2, is additive) from the public protocol. These obligations support the calculation “Compute the image of a magma homomorphism and its submagma structure”.
Inspect: Compare `api/obligations/010.is-homomorphism.md` with `tests/scenarios/laws/010.is-homomorphism/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U99: T20096
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T20096 id = "T20096"
    order = 136
    prerequisites = ["dzackgarza/lean-categories#278:T20147", "dzackgarza/lean-categories#278:T20148", "dzackgarza/lean-categories#278:T20149"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.57. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.57, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U100: T20097
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.5h
Agent: standard
- [ ] T20097 id = "T20097"
    order = 137
    prerequisites = ["T20096", "T20079"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compute the image of a magma homomorphism and its submagma structure. Role: contract. Items: `010.forget-to-sets`, `010.hom`, `010.hom-set`, `010.is-homomorphism`, `010.is-isomorphic`, `010.submagma`. The exported rows state the mathematics; the entries are in the category file [010-magmas](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/010-magmas.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.414: Evaluate free magma terms modulo a generated congruence
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `010.quotient` ((ℤ,+)/(≡ mod 5) has 5 elements and [3][4]=[2]) from the public protocol. These obligations support the calculation “Evaluate free magma terms modulo a generated congruence”.
Inspect: Compare `api/obligations/010.quotient.md` with `tests/scenarios/laws/010.quotient/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U337: T29049
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T29049 id = "T29049"
    order = 138
    prerequisites = ["dzackgarza/lean-categories#278:T29016", "dzackgarza/lean-categories#278:T20150", "dzackgarza/lean-categories#278:T20151"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.414. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.414, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U303: T29015
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
Agent: standard
- [ ] T29015 id = "T29015"
    order = 139
    prerequisites = ["T29049", "T20097"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to evaluate free magma terms modulo a generated congruence (`010.congruence`). Role: contract. Items: `010.congruence`, `010.generated-congruence`. The exported rows state the mathematics; the entries are in the category file [010-magmas](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/010-magmas.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U101: T20098
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.5h
Agent: standard
- [ ] T20098 id = "T20098"
    order = 140
    prerequisites = ["T29049", "T29015"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to evaluate free magma terms modulo a generated congruence (`010.quotient`). Role: contract. Items: `010.quotient`, `010.kernel-congruence`, `010.coequalizer`, `010.free-magma`, `010.free-adjunction`, `010.generated-submagma`. The exported rows state the mathematics; the entries are in the category file [010-magmas](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/010-magmas.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.58: Recover units, idempotents and centralizers from a multiplication table
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `010.centralizer` (C_{S₃}((123))=A₃) from the public protocol. These obligations support the calculation “Recover units, idempotents and centralizers from a multiplication table”.
Inspect: Compare `api/obligations/010.centralizer.md` with `tests/scenarios/laws/010.centralizer/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U102: T20099
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T20099 id = "T20099"
    order = 141
    prerequisites = ["dzackgarza/lean-categories#278:T20152", "dzackgarza/lean-categories#278:T20153"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.58. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.58, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U103: T20100
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.75h
Agent: standard
- [ ] T20100 id = "T20100"
    order = 142
    prerequisites = ["T20099", "T20098"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover units, idempotents and centralizers from a multiplication table. Role: contract. Items: `010.finitely-generated`, `010.opposite`, `010.is-commutative`, `010.has-unit`, `010.idempotents`, `010.center`, `010.centralizer`. The exported rows state the mathematics; the entries are in the category file [010-magmas](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/010-magmas.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.415: Adjoin a unit to a magma and compute quotients that preserve it
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `unital-magmas.one` (one(M₂(ℤ),·)= identity matrix) from the public protocol. These obligations support the calculation “Adjoin a unit to a magma and compute quotients that preserve it”.
Inspect: Compare `api/obligations/unital-magmas.one.md` with `tests/scenarios/laws/unital-magmas.one/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U338: T29050
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T29050 id = "T29050"
    order = 143
    prerequisites = ["dzackgarza/lean-categories#278:T20154", "dzackgarza/lean-categories#278:T20155"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.415. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.415, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U104: T20101
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T20101 id = "T20101"
    order = 144
    prerequisites = ["T29050", "T20092"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to adjoin a unit to a magma and compute quotients that preserve it. Role: contract. Items: `unital-magmas.one`. The exported rows state the mathematics; the entries are in the category file [unital-magmas](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/unital-magmas.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.59: Compute products of words in a semigroup and compare their principal ideals
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `011.green-preorders` (in the transformation monoid of {1,2}, the constant maps are ≤_J-minimal) from the public protocol. These obligations support the calculation “Compute products of words in a semigroup and compare their principal ideals”.
Inspect: Compare `api/obligations/011.green-preorders.md` with `tests/scenarios/laws/011.green-preorders/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U105: T20102
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T20102 id = "T20102"
    order = 145
    prerequisites = ["dzackgarza/lean-categories#278:T20156", "dzackgarza/lean-categories#278:T20157", "dzackgarza/lean-categories#278:T20158"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.59. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.59, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U106: T20103
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.75h
Agent: standard
- [ ] T20103 id = "T20103"
    order = 146
    prerequisites = ["T20102", "T20080"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compute products of words in a semigroup and compare their principal ideals. Role: contract. Items: `011.forget-to-magmas`, `011.free-semigroup`, `011.free-adjunction`, `011.coproduct`, `011.ideal`, `011.green-preorders`, `011.natural-idempotent-order`. The exported rows state the mathematics; the entries are in the category file [011-semigroups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/011-semigroups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.60: Evaluate words and their reversals in a unital monoid
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `012.free-adjunction` (the extension of a↦2,b↦3 to (ℤ,·) sends aba to 12) from the public protocol. These obligations support the calculation “Evaluate words and their reversals in a unital monoid”.
Inspect: Compare `api/obligations/012.free-adjunction.md` with `tests/scenarios/laws/012.free-adjunction/example.json`. Check the request, answer and admitted region against the reference implementation. Check `012.reversal` (rev(ab)=ba). Run every listed wire scenario.
Acceptance: just test-push

### Unit U107: T20104
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T20104 id = "T20104"
    order = 147
    prerequisites = ["dzackgarza/lean-categories#278:T20159", "dzackgarza/lean-categories#278:T20160", "dzackgarza/lean-categories#278:T20161"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.60. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.60, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U108: T20105
Paths: api/**, CasContract/**, tests/scenarios/laws/**, tests/scenarios/forms/**
Budget: 1.25h
Agent: standard
- [ ] T20105 id = "T20105"
    order = 148
    prerequisites = ["T20104", "T20093"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to evaluate words and their reversals in a unital monoid. Role: contract. Items: `012.free-monoid`, `012.free-adjunction`, `012.power` (derived; form: the operation (x, n) ↦ xⁿ of a monoid M as a map M × ℕ → M that can stand in the place of any map, with the pair as its argument; a malformed argument has a negative n), `012.word-letters`, `012.reversal`. The exported rows state the mathematics; the entries are in the category file [012-monoids](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/012-monoids.md). A map or a family is sent as a registered map or by its values on a finite index set, never as text of a program. An item marked derived is composed by the kernel. It gets its value form and no page below `api/obligations/`. Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `cas-peer run` accepts each `accepted.json` and prints `malformed` for each `malformed.json` below `tests/scenarios/forms/` of these items; `just test-commit` exits 0."

## Milestone v2.416: Determine how a monoid action factors through a quotient and compute element orders
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `012.order` (2 has order 4 in (ℤ/5)^×) from the public protocol. These obligations support the calculation “Determine how a monoid action factors through a quotient and compute element orders”.
Inspect: Compare `api/obligations/012.order.md` with `tests/scenarios/laws/012.order/example.json`. Check the request, answer and admitted region against the reference implementation. Check `012.action` (a (ℕ,+)-set is a set with a self-map). Run every listed wire scenario.
Acceptance: just test-push

### Unit U339: T29051
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T29051 id = "T29051"
    order = 149
    prerequisites = ["dzackgarza/lean-categories#278:T29017", "dzackgarza/lean-categories#278:T20162", "dzackgarza/lean-categories#278:T20163", "dzackgarza/lean-categories#278:T20164"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.416. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.416, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U304: T29016
Paths: api/**, CasContract/**, tests/scenarios/laws/**, tests/scenarios/forms/**
Budget: 0.75h
Agent: standard
- [ ] T29016 id = "T29016"
    order = 150
    prerequisites = ["T29051", "T20105"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to determine how a monoid action factors through a quotient and compute element orders (`012.order`). Role: contract. Items: `012.is-unit`, `012.submonoid`, `012.order`. The exported rows state the mathematics; the entries are in the category file [012-monoids](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/012-monoids.md). A map or a family is sent as a registered map or by its values on a finite index set, never as text of a program. An item marked derived is composed by the kernel. It gets its value form and no page below `api/obligations/`. Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `cas-peer run` accepts each `accepted.json` and prints `malformed` for each `malformed.json` below `tests/scenarios/forms/` of these items; `just test-commit` exits 0."

### Unit U109: T20106
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
Agent: standard
- [ ] T20106 id = "T20106"
    order = 151
    prerequisites = ["T29051", "T29016"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to determine how a monoid action factors through a quotient and compute element orders (`012.action`). Role: contract. Items: `012.discrete-log`, `012.coproduct`, `012.endomorphism-monoid`, `012.action`. The exported rows state the mathematics; the entries are in the category file [012-monoids](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/012-monoids.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.64: Factor a group homomorphism through its kernel quotient and image
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `013.kernel` (ker(sign)=A₃) from the public protocol. These obligations support the calculation “Factor a group homomorphism through its kernel quotient and image”.
Inspect: Compare `api/obligations/013.kernel.md` with `tests/scenarios/laws/013.kernel/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U120: T20117
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T20117 id = "T20117"
    order = 152
    prerequisites = ["dzackgarza/lean-categories#278:T20181", "dzackgarza/lean-categories#278:T20182", "dzackgarza/lean-categories#278:T20183", "dzackgarza/lean-categories#278:T20184", "dzackgarza/lean-categories#278:T20186"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.64. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.64, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U121: T20118
Paths: api/**, CasContract/**, tests/scenarios/laws/**, tests/scenarios/forms/**
Budget: 1.5h
Agent: standard
- [ ] T20118 id = "T20118"
    order = 153
    prerequisites = ["T20117"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to factor a group homomorphism through its kernel quotient and image (`013.kernel`). Role: contract. Items: `013.group`, `013.homomorphism` (form: a homomorphism with its source and target, and a composite g ∘ f with the group in the middle; in a malformed composite the target of f is not the source of g), `013.inverse`, `013.trivial-group`, `013.conjugation`, `013.kernel`. The exported rows state the mathematics; the entries are in the category file [013-groups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/013-groups.md). The value that stands in the bracket after an item needs a form of its own. Define it in `CasContract/Value.lean` with its encoder, decoder and round-trip check, describe it in `api/wire-examples.md` with one example, and write `tests/scenarios/forms/<item id>/accepted.json` and `malformed.json`; the second one breaks the condition that the bracket states. A map or a family is sent as a registered map or by its values on a finite index set, never as text of a program. Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `cas-peer run` accepts each `accepted.json` and prints `malformed` for each `malformed.json` below `tests/scenarios/forms/` of these items; `just test-commit` exits 0."

### Unit U122: T20119
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T20119 id = "T20119"
    order = 154
    prerequisites = ["T20117", "T20118"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to factor a group homomorphism through its kernel quotient and image (`013.hom-set`). Role: contract. Items: `013.hom-set`. The exported rows state the mathematics; the entries are in the category file [013-groups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/013-groups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.417: Evaluate words, compute element orders and test cyclicity in a group
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `013.free-group-element-methods` (abab=(ab)² has root ab) from the public protocol. These obligations support the calculation “Evaluate words, compute element orders and test cyclicity in a group”.
Inspect: Compare `api/obligations/013.free-group-element-methods.md` with `tests/scenarios/laws/013.free-group-element-methods/example.json`. Check the request, answer and admitted region against the reference implementation. Check `013.is-cyclic` (ℤ/2×ℤ/3 is cyclic). Run every listed wire scenario.
Acceptance: just test-push

### Unit U340: T29052
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T29052 id = "T29052"
    order = 155
    prerequisites = ["dzackgarza/lean-categories#278:T29019", "dzackgarza/lean-categories#278:T20185", "dzackgarza/lean-categories#278:T29020"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.417. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.417, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U306: T29018
Paths: api/**, CasContract/**, tests/scenarios/laws/**, tests/scenarios/forms/**
Budget: 0.5h
Agent: standard
- [ ] T29018 id = "T29018"
    order = 156
    prerequisites = ["T29052", "T20119"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to evaluate words, compute element orders and test cyclicity in a group (`013.free-group`). Role: contract. Items: `013.free-group`, `013.free-adjunction`. The exported rows state the mathematics; the entries are in the category file [013-groups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/013-groups.md). A map or a family is sent as a registered map or by its values on a finite index set, never as text of a program. Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `cas-peer run` accepts each `accepted.json` and prints `malformed` for each `malformed.json` below `tests/scenarios/forms/` of these items; `just test-commit` exits 0."

### Unit U307: T29019
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.25h
Agent: standard
- [ ] T29019 id = "T29019"
    order = 157
    prerequisites = ["T29052", "T29018"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to evaluate words, compute element orders and test cyclicity in a group (`013.free-group-element-methods`). Role: contract. Items: `013.free-group-element-methods`, `013.commutator`, `013.exponent`, `013.torsion`, `013.is-cyclic`. The exported rows state the mathematics; the entries are in the category file [013-groups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/013-groups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.65: Recover the group of units of a monoid and its inversion map
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `012.units` ((ℤ/8,·)^×≅ℤ/2×ℤ/2) from the public protocol. These obligations support the calculation “Recover the group of units of a monoid and its inversion map”.
Inspect: Compare `api/obligations/012.units.md` with `tests/scenarios/laws/012.units/example.json`. Check the request, answer and admitted region against the reference implementation. Check `013.isomorphism` (S₃≅GL₂(𝔽₂)). Run every listed wire scenario.
Acceptance: just test-push

### Unit U123: T20120
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T20120 id = "T20120"
    order = 158
    prerequisites = ["dzackgarza/lean-categories#278:T20187", "dzackgarza/lean-categories#278:T20188"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.65. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.65, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U124: T20121
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T20121 id = "T20121"
    order = 159
    prerequisites = ["T20120", "T29019"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover the group of units of a monoid and its inversion map (`013.isomorphism`). Role: contract. Items: `013.isomorphism`. The exported rows state the mathematics; the entries are in the category file [013-groups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/013-groups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U125: T20122
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T20122 id = "T20122"
    order = 160
    prerequisites = ["T20120", "T20106"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover the group of units of a monoid and its inversion map (`012.units`). Role: contract. Items: `012.units`. The exported rows state the mathematics; the entries are in the category file [012-monoids](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/012-monoids.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.61: Compute finite sums and progressions by folding an additive operation
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `014.additive-magma` ((ℤ,+) and (ℤ,−)) from the public protocol. These obligations support the calculation “Compute finite sums and progressions by folding an additive operation”.
Inspect: Compare `api/obligations/014.additive-magma.md` with `tests/scenarios/laws/014.additive-magma/example.json`. Check the request, answer and admitted region against the reference implementation. Check `015.additive-semigroup` ((ℤ_{>0},+)), `016.additive-monoid` ((ℕ,+,0)). Run every listed wire scenario.
Acceptance: just test-push

### Unit U110: T20107
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T20107 id = "T20107"
    order = 161
    prerequisites = ["dzackgarza/lean-categories#278:T20165", "dzackgarza/lean-categories#278:T20166", "dzackgarza/lean-categories#278:T20167", "dzackgarza/lean-categories#278:T20168", "dzackgarza/lean-categories#278:T20169", "dzackgarza/lean-categories#278:T20170"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.61. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.61, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U111: T20108
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T20108 id = "T20108"
    order = 162
    prerequisites = ["T20107"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compute finite sums and progressions by folding an additive operation (`014.additive-magma`). Role: contract. Items: `014.additive-magma`. The exported rows state the mathematics; the entries are in the category file [014-additive-magmas](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/014-additive-magmas.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U112: T20109
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T20109 id = "T20109"
    order = 163
    prerequisites = ["T20107"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compute finite sums and progressions by folding an additive operation (`015.additive-semigroup`). Role: contract. Items: `015.additive-semigroup`. The exported rows state the mathematics; the entries are in the category file [015-additive-semigroups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/015-additive-semigroups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U113: T20110
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
Agent: standard
- [ ] T20110 id = "T20110"
    order = 164
    prerequisites = ["T20107"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compute finite sums and progressions by folding an additive operation (`016.additive-monoid`). Role: contract. Items: `016.additive-monoid`, `016.multiplicative`. The exported rows state the mathematics; the entries are in the category file [016-additive-monoids](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/016-additive-monoids.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.62: Evaluate unordered finite products and sums in commutative monoids
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `018.finite-sum` (Σ_{d|6}d=12) from the public protocol. These obligations support the calculation “Evaluate unordered finite products and sums in commutative monoids”.
Inspect: Compare `api/obligations/018.finite-sum.md` with `tests/scenarios/laws/018.finite-sum/example.json`. Check the request, answer and admitted region against the reference implementation. Check `021.commutative-monoid` ((ℕ_{>0},·) is one). Run every listed wire scenario.
Acceptance: just test-push

### Unit U114: T20111
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T20111 id = "T20111"
    order = 165
    prerequisites = ["dzackgarza/lean-categories#278:T20171", "dzackgarza/lean-categories#278:T20172", "dzackgarza/lean-categories#278:T20173", "dzackgarza/lean-categories#278:T20174", "dzackgarza/lean-categories#278:T20175", "dzackgarza/lean-categories#278:T20176"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.62. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.62, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U115: T20112
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.25h
Agent: standard
- [ ] T20112 id = "T20112"
    order = 166
    prerequisites = ["T20111"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to evaluate unordered finite products and sums in commutative monoids (`021.commutative-monoid`). Role: contract. Items: `021.commutative-monoid`, `021.abelianization`, `021.free-commutative-monoid`, `021.biproduct`, `021.hom-monoid`. The exported rows state the mathematics; the entries are in the category file [021-commutative-monoids](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/021-commutative-monoids.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U116: T20113
Paths: api/**, CasContract/**, tests/scenarios/laws/**, tests/scenarios/forms/**
Budget: 0.5h
Agent: standard
- [ ] T20113 id = "T20113"
    order = 167
    prerequisites = ["T20111"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to evaluate unordered finite products and sums in commutative monoids (`018.finite-sum`). Role: contract. Items: `018.additive-commutative-monoid`, `018.finite-sum` (derived; form: a finite sum as a finite index set I and a map I → A, written by its values or as a registered map; a malformed sum has a map with another source). The exported rows state the mathematics; the entries are in the category file [018-additive-commutative-monoids](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/018-additive-commutative-monoids.md). A map or a family is sent as a registered map or by its values on a finite index set, never as text of a program. An item marked derived is composed by the kernel. It gets its value form and no page below `api/obligations/`. Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `cas-peer run` accepts each `accepted.json` and prints `malformed` for each `malformed.json` below `tests/scenarios/forms/` of these items; `just test-commit` exits 0."

## Milestone v2.66: Find a generated subgroup, compute its index and choose coset representatives
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `040.membership` ((1234)∉A₄) from the public protocol. These obligations support the calculation “Find a generated subgroup, compute its index and choose coset representatives”.
Inspect: Compare `api/obligations/040.membership.md` with `tests/scenarios/laws/040.membership/example.json`. Check the request, answer and admitted region against the reference implementation. Check `040.cosets` (|S₃/⟨(12)⟩|=3), `040.transversal` ({1,(13),(23)} for ⟨(12)⟩ in S₃). Run every listed wire scenario.
Acceptance: just test-push

### Unit U126: T20123
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T20123 id = "T20123"
    order = 168
    prerequisites = ["dzackgarza/lean-categories#278:T20189", "dzackgarza/lean-categories#278:T20190", "dzackgarza/lean-categories#278:T20191"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.66. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.66, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U127: T20124
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
Agent: standard
- [ ] T20124 id = "T20124"
    order = 169
    prerequisites = ["T20123"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to find a generated subgroup, compute its index and choose coset representatives. Role: contract. Items: `040.subgroup`, `040.domain`, `040.membership`, `040.image-preimage`, `040.lattice`, `040.comparison`, `040.cosets`, `040.transversal`. The exported rows state the mathematics; the entries are in the category file [040-subobjects-groups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/040-subobjects-groups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.418: Compute normal quotients and the derived and lower central series of a group
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `040.quotient-functor` (S₄/A₄≅ℤ/2) from the public protocol. These obligations support the calculation “Compute normal quotients and the derived and lower central series of a group”.
Inspect: Compare `api/obligations/040.quotient-functor.md` with `tests/scenarios/laws/040.quotient-functor/example.json`. Check the request, answer and admitted region against the reference implementation. Check `040.derived-series` (S₄⊃A₄⊃V₄⊃1), `040.lower-central-series` (γ_2(S₃)=γ_3(S₃)=A₃). Run every listed wire scenario.
Acceptance: just test-push

### Unit U341: T29053
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T29053 id = "T29053"
    order = 170
    prerequisites = ["dzackgarza/lean-categories#278:T20192", "dzackgarza/lean-categories#278:T20193"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.418. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.418, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U128: T20125
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.5h
Agent: standard
- [ ] T20125 id = "T20125"
    order = 171
    prerequisites = ["T29053", "T20124"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compute normal quotients and the derived and lower central series of a group. Role: contract. Items: `040.normal-subgroup`, `040.normal-closure`, `040.quotient-functor`, `040.derived-subgroup`, `040.derived-series`, `040.lower-central-series`. The exported rows state the mathematics; the entries are in the category file [040-subobjects-groups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/040-subobjects-groups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.67: Find orbit representatives, compute stabilizers and test transitivity
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `074.orbit-stabilizer` (|S₄·1|=24/6) from the public protocol. These obligations support the calculation “Find orbit representatives, compute stabilizers and test transitivity”.
Inspect: Compare `api/obligations/074.orbit-stabilizer.md` with `tests/scenarios/laws/074.orbit-stabilizer/example.json`. Check the request, answer and admitted region against the reference implementation. Check `074.canonical-representative` (the least vector for S_n on ℕ^n is the sorted one), `074.transitivity` (A₅ is 3-transitive on 5 points). Run every listed wire scenario.
Acceptance: just test-push

### Unit U129: T20126
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T20126 id = "T20126"
    order = 172
    prerequisites = ["dzackgarza/lean-categories#278:T20194", "dzackgarza/lean-categories#278:T20195", "dzackgarza/lean-categories#278:T20196", "dzackgarza/lean-categories#278:T20197"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.67. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.67, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U130: T20127
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
Agent: standard
- [ ] T20127 id = "T20127"
    order = 173
    prerequisites = ["T20126"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to find orbit representatives, compute stabilizers and test transitivity (`074.orbit-stabilizer`). Role: contract. Items: `074.g-set`, `074.regular-action`, `074.orbits`, `074.restriction`, `074.stabilizer`, `074.orbit-stabilizer`, `074.transporter`, `074.canonical-representative`. The exported rows state the mathematics; the entries are in the category file [074-group-actions-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/074-group-actions-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U131: T20128
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T20128 id = "T20128"
    order = 174
    prerequisites = ["T20126", "T20127"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to find orbit representatives, compute stabilizers and test transitivity (`074.transitivity`). Role: contract. Items: `074.transitivity`. The exported rows state the mathematics; the entries are in the category file [074-group-actions-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/074-group-actions-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.216: Classify conjugacy classes and test simplicity and solvability of standard groups
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `013.abelianization` (S_n^ab=ℤ/2 for n≥2) from the public protocol. These obligations support the calculation “Classify conjugacy classes and test simplicity and solvability of standard groups”.
Inspect: Compare `api/obligations/013.abelianization.md` with `tests/scenarios/laws/013.abelianization/example.json`. Check the request, answer and admitted region against the reference implementation. Check `013.is-conjugate` ((12)(34)~(13)(24) in A₄), `013.is-solvable` (S₄ has derived length 3). Run every listed wire scenario.
Acceptance: just test-push

### Unit U269: T28014
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: weaker
- [ ] T28014 id = "T28014"
    order = 175
    prerequisites = ["dzackgarza/lean-categories#278:T20198", "dzackgarza/lean-categories#278:T20199"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.216. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.216, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U132: T20129
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.5h
Agent: standard
- [ ] T20129 id = "T20129"
    order = 176
    prerequisites = ["T28014", "T20121"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to classify conjugacy classes and test simplicity and solvability of standard groups. Role: contract. Items: `013.standard-groups`, `013.abelianization`, `013.conjugacy-classes`, `013.is-conjugate`, `013.is-simple`, `013.is-solvable`. The exported rows state the mathematics; the entries are in the category file [013-groups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/013-groups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.68: Compare torsors by equivariant bijections
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `086.iso-bitorsor` (linear orders on a 3-set form an S₃-torsor) from the public protocol. These obligations support the calculation “Compare torsors by equivariant bijections”.
Inspect: Compare `api/obligations/086.iso-bitorsor.md` with `tests/scenarios/laws/086.iso-bitorsor/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U133: T20130
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T20130 id = "T20130"
    order = 177
    prerequisites = ["dzackgarza/lean-categories#278:T20200", "dzackgarza/lean-categories#278:T20201"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.68. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.68, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U134: T20131
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
Agent: standard
- [ ] T20131 id = "T20131"
    order = 178
    prerequisites = ["T20130"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compare torsors by equivariant bijections. Role: contract. Items: `086.torsor`, `086.morphisms`, `086.iso-bitorsor`. The exported rows state the mathematics; the entries are in the category file [086-torsors](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/086-torsors.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.217: Recover the automorphism group and its subgroup of inner automorphisms
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `024.automorphism-group` (Aut((ℤ/2)²)≅S₃) from the public protocol. These obligations support the calculation “Recover the automorphism group and its subgroup of inner automorphisms”.
Inspect: Compare `api/obligations/024.automorphism-group.md` with `tests/scenarios/laws/024.automorphism-group/example.json`. Check the request, answer and admitted region against the reference implementation. Check `024.inner-automorphisms` (Out(S₃)=1). Run every listed wire scenario.
Acceptance: just test-push

### Unit U270: T28015
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: weaker
- [ ] T28015 id = "T28015"
    order = 179
    prerequisites = ["dzackgarza/lean-categories#278:T20202", "dzackgarza/lean-categories#278:T20203", "dzackgarza/lean-categories#278:T20204", "dzackgarza/lean-categories#278:T20206"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.217. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.217, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U135: T20132
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
Agent: standard
- [ ] T20132 id = "T20132"
    order = 180
    prerequisites = ["T28015"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover the automorphism group and its subgroup of inner automorphisms. Role: contract. Items: `024.isomorphism`, `024.automorphism-group`, `024.endomorphism-monoid`, `024.inner-automorphisms`. The exported rows state the mathematics; the entries are in the category file [024-core-groups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/024-core-groups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.419: Compute subgroup stabilizers and fixed points on coset spaces
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `074.cosets-as-g-sets` (Aut_G(G/1)≅G) from the public protocol. These obligations support the calculation “Compute subgroup stabilizers and fixed points on coset spaces”.
Inspect: Compare `api/obligations/074.cosets-as-g-sets.md` with `tests/scenarios/laws/074.cosets-as-g-sets/example.json`. Check the request, answer and admitted region against the reference implementation. Check `074.fixed-points` (conjugation: U(G)^G=Z(G)), `040.conjugate-subgroups` (⟨(12)⟩~⟨(13)⟩ in S₃). Run every listed wire scenario.
Acceptance: just test-push

### Unit U342: T29054
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T29054 id = "T29054"
    order = 181
    prerequisites = ["dzackgarza/lean-categories#278:T29021", "dzackgarza/lean-categories#278:T20205", "dzackgarza/lean-categories#278:T20207"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.419. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.419, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U136: T20133
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
Agent: standard
- [ ] T20133 id = "T20133"
    order = 182
    prerequisites = ["T29054", "T20125"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compute subgroup stabilizers and fixed points on coset spaces (`040.conjugate-subgroups`). Role: contract. Items: `040.conjugate-subgroups`, `040.characteristic-subgroups`. The exported rows state the mathematics; the entries are in the category file [040-subobjects-groups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/040-subobjects-groups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U137: T20134
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
Agent: standard
- [ ] T20134 id = "T20134"
    order = 183
    prerequisites = ["T29054", "T20128"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compute subgroup stabilizers and fixed points on coset spaces (`074.cosets-as-g-sets`). Role: contract. Items: `074.cosets-as-g-sets`, `074.fixed-points`. The exported rows state the mathematics; the entries are in the category file [074-group-actions-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/074-group-actions-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.69: Recognize exactness and compute kernels and cokernels of group homomorphisms
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `039.kernel` (for (id,q) the map 1→N) from the public protocol. These obligations support the calculation “Recognize exactness and compute kernels and cokernels of group homomorphisms”.
Inspect: Compare `api/obligations/039.kernel.md` with `tests/scenarios/laws/039.kernel/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U138: T20135
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T20135 id = "T20135"
    order = 184
    prerequisites = ["dzackgarza/lean-categories#278:T20208", "dzackgarza/lean-categories#278:T20209", "dzackgarza/lean-categories#278:T20210", "dzackgarza/lean-categories#278:T20211"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.69. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.69, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U139: T20136
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
Agent: standard
- [ ] T20136 id = "T20136"
    order = 185
    prerequisites = ["T20135"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recognize exactness and compute kernels and cokernels of group homomorphisms. Role: contract. Items: `039.arrow`, `039.kernel`, `039.fibre`, `039.image`. The exported rows state the mathematics; the entries are in the category file [039-arrows-groups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/039-arrows-groups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.218: Compute integer multiples and residue classes using the additive group laws
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `017.residue-groups` (|ℤ/12|=12) from the public protocol. These obligations support the calculation “Compute integer multiples and residue classes using the additive group laws”.
Inspect: Compare `api/obligations/017.residue-groups.md` with `tests/scenarios/laws/017.residue-groups/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U271: T28016
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: weaker
- [ ] T28016 id = "T28016"
    order = 186
    prerequisites = ["dzackgarza/lean-categories#278:T20212", "dzackgarza/lean-categories#278:T20213"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.218. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.218, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U140: T20137
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
Agent: standard
- [ ] T20137 id = "T20137"
    order = 187
    prerequisites = ["T28016"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compute integer multiples and residue classes using the additive group laws. Role: contract. Items: `017.additive-group`, `017.multiplicative`, `017.residue-groups`. The exported rows state the mathematics; the entries are in the category file [017-additive-groups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/017-additive-groups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.70: Recover torsion from homomorphisms of abelian groups
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `088.torsion-subgroup` (Tors(ℚ/ℤ)=ℚ/ℤ) from the public protocol. These obligations support the calculation “Recover torsion from homomorphisms of abelian groups”.
Inspect: Compare `api/obligations/088.torsion-subgroup.md` with `tests/scenarios/laws/088.torsion-subgroup/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U141: T20138
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T20138 id = "T20138"
    order = 188
    prerequisites = ["dzackgarza/lean-categories#278:T20214", "dzackgarza/lean-categories#278:T20215", "dzackgarza/lean-categories#278:T20216"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.70. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.70, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U142: T20139
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
Agent: standard
- [ ] T20139 id = "T20139"
    order = 189
    prerequisites = ["T20138"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover torsion from homomorphisms of abelian groups. Role: contract. Items: `088.abelian-group`, `088.torsion-subgroup`. The exported rows state the mathematics; the entries are in the category file [088-abelian-groups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/088-abelian-groups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.219: Compute the permutation action on subsets and classify its orbits
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `002.automorphism-group` (Aut(∅) and Aut([1]) are trivial, |Aut([4])|=24) from the public protocol. These obligations support the calculation “Compute the permutation action on subsets and classify its orbits”.
Inspect: Compare `api/obligations/002.automorphism-group.md` with `tests/scenarios/laws/002.automorphism-group/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U272: T28017
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: weaker
- [ ] T28017 id = "T28017"
    order = 190
    prerequisites = ["dzackgarza/lean-categories#278:T20217", "dzackgarza/lean-categories#278:T20219"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.219. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.219, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U143: T20140
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
Agent: standard
- [ ] T20140 id = "T20140"
    order = 191
    prerequisites = ["T28017", "T20094"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compute the permutation action on subsets and classify its orbits. Role: contract. Items: `002.automorphism-group`, `002.displacement`. The exported rows state the mathematics; the entries are in the category file [002-core-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/002-core-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.72: Determine which two-operation structures and laws descend to a quotient
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `069.is-distributive` ((max,+) on ℤ is distributive as (a,m)) from the public protocol. These obligations support the calculation “Determine which two-operation structures and laws descend to a quotient”.
Inspect: Compare `api/obligations/069.is-distributive.md` with `tests/scenarios/laws/069.is-distributive/example.json`. Check the request, answer and admitted region against the reference implementation. Check `069.quotient` (The congruence on (ℤ,+,·) generated by 0~5 has 5 classes). Run every listed wire scenario.
Acceptance: just test-push

### Unit U145: T20142
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T20142 id = "T20142"
    order = 192
    prerequisites = ["dzackgarza/lean-categories#278:T20220", "dzackgarza/lean-categories#278:T20221", "dzackgarza/lean-categories#278:T20222", "dzackgarza/lean-categories#278:T20223"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.72. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.72, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U146: T20143
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
Agent: standard
- [ ] T20143 id = "T20143"
    order = 193
    prerequisites = ["T20142"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to determine which two-operation structures and laws descend to a quotient. Role: contract. Items: `069.hom`, `069.additive-magma`, `069.multiplicative-magma`, `069.law-subcategories`, `069.is-distributive`, `069.opposite`, `069.generated-subobject`, `069.quotient`. The exported rows state the mathematics; the entries are in the category file [069-magmas-with-two-operations](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/069-magmas-with-two-operations.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.421: Compute an ideal quotient and a kernel in a ring without identity
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `nonunital-rings.ideal` (In 2ℤ the ideal generated by 4 is 4ℤ (contains 1·4 by addition)) from the public protocol. These obligations support the calculation “Compute an ideal quotient and a kernel in a ring without identity”.
Inspect: Compare `api/obligations/nonunital-rings.ideal.md` with `tests/scenarios/laws/nonunital-rings.ideal/example.json`. Check the request, answer and admitted region against the reference implementation. Check `nonunital-rings.quotient` (2ℤ/8ℤ has 4 elements and 2·2=4). Run every listed wire scenario.
Acceptance: just test-push

### Unit U343: T29055
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T29055 id = "T29055"
    order = 194
    prerequisites = ["dzackgarza/lean-categories#278:T20224", "dzackgarza/lean-categories#278:T20225", "dzackgarza/lean-categories#278:T20226"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.421. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.421, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U147: T20144
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.75h
Agent: standard
- [ ] T20144 id = "T20144"
    order = 195
    prerequisites = ["T29055"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compute an ideal quotient and a kernel in a ring without identity. Role: contract. Items: `nonunital-rings.hom`, `nonunital-rings.additive-group`, `nonunital-rings.multiplicative-semigroup`, `nonunital-rings.to-two-operations`, `nonunital-rings.has-unit`, `nonunital-rings.ideal`, `nonunital-rings.quotient`. The exported rows state the mathematics; the entries are in the category file [nonunital-rings](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/nonunital-rings.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.73: Evaluate semiring expressions after imposing a congruence
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `019.hom` (Reduction ℕ→ℤ/3 is a morphism with 5↦2) from the public protocol. These obligations support the calculation “Evaluate semiring expressions after imposing a congruence”.
Inspect: Compare `api/obligations/019.hom.md` with `tests/scenarios/laws/019.hom/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U148: T20145
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T20145 id = "T20145"
    order = 196
    prerequisites = ["dzackgarza/lean-categories#278:T20227", "dzackgarza/lean-categories#278:T20228", "dzackgarza/lean-categories#278:T20229", "dzackgarza/lean-categories#278:T20230"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.73. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.73, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U149: T20146
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.5h
Agent: standard
- [ ] T20146 id = "T20146"
    order = 197
    prerequisites = ["T20145"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to evaluate semiring expressions after imposing a congruence. Role: contract. Items: `019.hom`, `019.additive-monoid`, `019.multiplicative-monoid`, `019.to-two-operations`, `019.naturals`, `019.subsemiring-generated`. The exported rows state the mathematics; the entries are in the category file [019-semirings](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/019-semirings.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.74: Determine which elements commute, are invertible or are nilpotent in a ring
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `020.nilpotent-elements` (6 is nilpotent of index 2 in ℤ/12 (36≡0)) from the public protocol. These obligations support the calculation “Determine which elements commute, are invertible or are nilpotent in a ring”.
Inspect: Compare `api/obligations/020.nilpotent-elements.md` with `tests/scenarios/laws/020.nilpotent-elements/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U151: T20148
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T20148 id = "T20148"
    order = 198
    prerequisites = ["dzackgarza/lean-categories#278:T20231", "dzackgarza/lean-categories#278:T20232", "dzackgarza/lean-categories#278:T20233", "dzackgarza/lean-categories#278:T20234"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.74. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.74, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U152: T20149
Paths: api/**, CasContract/**, tests/scenarios/laws/**, tests/scenarios/forms/**
Budget: 1.75h
Agent: standard
- [ ] T20149 id = "T20149"
    order = 199
    prerequisites = ["T20148"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to determine which elements commute, are invertible or are nilpotent in a ring. Role: contract. Items: `020.hom`, `020.operations` (derived; form: the operations + and · of a ring R as maps R × R → R and − as a map R → R, which can stand in the place of any map; a malformed one names an operation that a ring does not have), `020.centralizer`, `020.is-commutative`, `020.regular-elements`, `020.nilpotent-elements`, `020.idempotents`. The exported rows state the mathematics; the entries are in the category file [020-rings](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/020-rings.md). A map or a family is sent as a registered map or by its values on a finite index set, never as text of a program. An item marked derived is composed by the kernel. It gets its value form and no page below `api/obligations/`. Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `cas-peer run` accepts each `accepted.json` and prints `malformed` for each `malformed.json` below `tests/scenarios/forms/` of these items; `just test-commit` exits 0."

## Milestone v2.422: Construct a matrix semiring and compare multiplication over tropical coefficients
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `019.matrix-semiring` (Over ℕ, [[1,1],[0,1]]³=[[1,3],[0,1]]) from the public protocol. These obligations support the calculation “Construct a matrix semiring and compare multiplication over tropical coefficients”.
Inspect: Compare `api/obligations/019.matrix-semiring.md` with `tests/scenarios/laws/019.matrix-semiring/example.json`. Check the request, answer and admitted region against the reference implementation. Check `019.tropical` (In T_min(ℤ), 3⊕5=3 and 3⊙5=8, and ∞⊙5=∞). Run every listed wire scenario.
Acceptance: just test-push

### Unit U344: T29056
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T29056 id = "T29056"
    order = 200
    prerequisites = ["dzackgarza/lean-categories#278:T29022"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.422. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.422, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U308: T29020
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
Agent: standard
- [ ] T29020 id = "T29020"
    order = 201
    prerequisites = ["T29056", "T20146"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to construct a matrix semiring and compare multiplication over tropical coefficients (`019.matrix-semiring`). Role: contract. Items: `019.monoid-semiring`, `019.matrix-semiring`. The exported rows state the mathematics; the entries are in the category file [019-semirings](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/019-semirings.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U150: T20147
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T20147 id = "T20147"
    order = 202
    prerequisites = ["T29056", "T29020"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to construct a matrix semiring and compare multiplication over tropical coefficients (`019.tropical`). Role: contract. Items: `019.tropical`. The exported rows state the mathematics; the entries are in the category file [019-semirings](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/019-semirings.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.423: Recover the image of a ring map from its kernel and transport its ideals
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `020.quotient` (M_2(ℤ)/M_2(2ℤ)≅M_2(F2), 16 elements) from the public protocol. These obligations support the calculation “Recover the image of a ring map from its kernel and transport its ideals”.
Inspect: Compare `api/obligations/020.quotient.md` with `tests/scenarios/laws/020.quotient/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U345: T29057
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T29057 id = "T29057"
    order = 203
    prerequisites = ["dzackgarza/lean-categories#278:T29023", "dzackgarza/lean-categories#278:T20235", "dzackgarza/lean-categories#278:T20236"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.423. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.423, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U309: T29021
Paths: api/**, CasContract/**, tests/scenarios/laws/**, tests/scenarios/forms/**
Budget: 0.25h
Agent: standard
- [ ] T29021 id = "T29021"
    order = 204
    prerequisites = ["T29057", "T20149"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover the image of a ring map from its kernel and transport its ideals (`020.two-sided-ideal`). Role: contract. Items: `020.two-sided-ideal`. The exported rows state the mathematics; the entries are in the category file [020-rings](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/020-rings.md). A map or a family is sent as a registered map or by its values on a finite index set, never as text of a program. An item marked derived is composed by the kernel. It gets its value form and no page below `api/obligations/`. Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `cas-peer run` accepts each `accepted.json` and prints `malformed` for each `malformed.json` below `tests/scenarios/forms/` of these items; `just test-commit` exits 0."

### Unit U153: T20150
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.25h
Agent: standard
- [ ] T20150 id = "T20150"
    order = 205
    prerequisites = ["T29057", "T29021"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover the image of a ring map from its kernel and transport its ideals (`020.quotient`). Role: contract. Items: `020.two-sided-ideal-arithmetic`, `020.quotient`, `020.product-decomposition`, `020.injective-surjective`, `020.inverse-morphism`. The exported rows state the mathematics; the entries are in the category file [020-rings](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/020-rings.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.424: Construct presented rings and compute the ideals of a matrix ring
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `020.subring-generated` (In ℚ the subring generated by 1/2 contains 3/8) from the public protocol. These obligations support the calculation “Construct presented rings and compute the ideals of a matrix ring”.
Inspect: Compare `api/obligations/020.subring-generated.md` with `tests/scenarios/laws/020.subring-generated/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U346: T29058
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T29058 id = "T29058"
    order = 206
    prerequisites = ["dzackgarza/lean-categories#278:T29024", "dzackgarza/lean-categories#278:T20237"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.424. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.424, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U155: T20152
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T20152 id = "T20152"
    order = 207
    prerequisites = ["T29058", "T20150"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to construct presented rings and compute the ideals of a matrix ring. Role: contract. Items: `020.subring-generated`. The exported rows state the mathematics; the entries are in the category file [020-rings](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/020-rings.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.221: Compute left and right division and the centre of a division ring
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `070.left-and-right-quotients` (In ℍ: i/j=−k and j∖i=k) from the public protocol. These obligations support the calculation “Compute left and right division and the centre of a division ring”.
Inspect: Compare `api/obligations/070.left-and-right-quotients.md` with `tests/scenarios/laws/070.left-and-right-quotients/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U274: T28019
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: weaker
- [ ] T28019 id = "T28019"
    order = 208
    prerequisites = ["dzackgarza/lean-categories#278:T20243", "dzackgarza/lean-categories#278:T20244"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.221. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.221, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U158: T20155
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
Agent: standard
- [ ] T20155 id = "T20155"
    order = 209
    prerequisites = ["T28019"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compute left and right division and the centre of a division ring. Role: contract. Items: `070.is-division-ring`, `070.hom`, `070.left-and-right-quotients`. The exported rows state the mathematics; the entries are in the category file [070-division-rings](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/070-division-rings.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.75: Recover the integers by ring completion and compute characteristic by evaluation
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `019.ring-completion` (ℕ completes to ℤ) from the public protocol. These obligations support the calculation “Recover the integers by ring completion and compute characteristic by evaluation”.
Inspect: Compare `api/obligations/019.ring-completion.md` with `tests/scenarios/laws/019.ring-completion/example.json`. Check the request, answer and admitted region against the reference implementation. Check `integer-ring.integers` (−7=(−1)·7), `integer-ring.random-integers` ([0,3): each value with probability 1/3). Run every listed wire scenario.
Acceptance: just test-push

### Unit U154: T20151
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T20151 id = "T20151"
    order = 210
    prerequisites = ["dzackgarza/lean-categories#278:T29025", "dzackgarza/lean-categories#278:T20239", "dzackgarza/lean-categories#278:T20240", "dzackgarza/lean-categories#278:T20241", "dzackgarza/lean-categories#278:T20247"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.75. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.75, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U310: T29022
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T29022 id = "T29022"
    order = 211
    prerequisites = ["T20151", "T20152"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover the integers by ring completion and compute characteristic by evaluation (`020.is-domain`). Role: contract. Items: `020.is-domain`. The exported rows state the mathematics; the entries are in the category file [020-rings](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/020-rings.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U156: T20153
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T20153 id = "T20153"
    order = 212
    prerequisites = ["T20151", "T20147"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover the integers by ring completion and compute characteristic by evaluation (`019.ring-completion`). Role: contract. Items: `019.ring-completion`. The exported rows state the mathematics; the entries are in the category file [019-semirings](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/019-semirings.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U157: T20154
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T20154 id = "T20154"
    order = 213
    prerequisites = ["T20151"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover the integers by ring completion and compute characteristic by evaluation (`022.to-rings`). Role: contract. Items: `022.to-rings`. The exported rows state the mathematics; the entries are in the category file [022-commutative-rings](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/022-commutative-rings.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U161: T20158
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
Agent: standard
- [ ] T20158 id = "T20158"
    order = 214
    prerequisites = ["T20151"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover the integers by ring completion and compute characteristic by evaluation (`integer-ring.integers`). Role: contract. Items: `integer-ring.integers`, `integer-ring.random-integers`. The exported rows state the mathematics; the entries are in the category file [integer-ring](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/integer-ring.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.420: Factor elements of a commutative monoid modulo units
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `021.irreducible-and-prime` (2 and 3 are irreducible in ⟨2,3⟩⊂(ℕ,+)) from the public protocol. These obligations support the calculation “Factor elements of a commutative monoid modulo units”.
Inspect: Compare `api/obligations/021.irreducible-and-prime.md` with `tests/scenarios/laws/021.irreducible-and-prime/example.json`. Check the request, answer and admitted region against the reference implementation. Check `021.factorization` (6 in ⟨2,3⟩ has the two factorizations 2+2+2, 3+3). Run every listed wire scenario.
Acceptance: just test-push

### Unit U347: T29059
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T29059 id = "T29059"
    order = 215
    prerequisites = ["dzackgarza/lean-categories#278:T29018", "dzackgarza/lean-categories#278:T20218"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.420. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.420, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U305: T29017
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
Agent: standard
- [ ] T29017 id = "T29017"
    order = 216
    prerequisites = ["T29059", "T20112"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to factor elements of a commutative monoid modulo units (`021.irreducible-and-prime`). Role: contract. Items: `021.divisibility`, `021.irreducible-and-prime`. The exported rows state the mathematics; the entries are in the category file [021-commutative-monoids](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/021-commutative-monoids.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U144: T20141
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
Agent: standard
- [ ] T20141 id = "T20141"
    order = 217
    prerequisites = ["T29059", "T29017"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to factor elements of a commutative monoid modulo units (`021.factorization`). Role: contract. Items: `021.reduced-quotient`, `021.gcd-lcm`, `021.factorization`. The exported rows state the mathematics; the entries are in the category file [021-commutative-monoids](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/021-commutative-monoids.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.76: Identify the prime field and compute square classes in a field
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `023.prime-fields` (The prime field of F_8 is F2 and of ℚ(√2) is ℚ) from the public protocol. These obligations support the calculation “Identify the prime field and compute square classes in a field”.
Inspect: Compare `api/obligations/023.prime-fields.md` with `tests/scenarios/laws/023.prime-fields/example.json`. Check the request, answer and admitted region against the reference implementation. Check `023.square-classes` (ℚ(√8)=ℚ(√2), class of 8 is that of 2). Run every listed wire scenario.
Acceptance: just test-push

### Unit U159: T20156
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T20156 id = "T20156"
    order = 218
    prerequisites = ["dzackgarza/lean-categories#278:T20245", "dzackgarza/lean-categories#278:T20246"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.76. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.76, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U160: T20157
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
Agent: standard
- [ ] T20157 id = "T20157"
    order = 219
    prerequisites = ["T20156"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to identify the prime field and compute square classes in a field. Role: contract. Items: `023.is-field`, `023.prime-fields`, `023.units-and-inverse`, `023.square-classes`. The exported rows state the mathematics; the entries are in the category file [023-fields](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/023-fields.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.425: Evaluate derivations of a commutative ring on polynomial generators
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `020.derivation` (d/dx on ℤ[x] sends x³ to 3x²) from the public protocol. These obligations support the calculation “Evaluate derivations of a commutative ring on polynomial generators”.
Inspect: Compare `api/obligations/020.derivation.md` with `tests/scenarios/laws/020.derivation/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U348: T29060
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T29060 id = "T29060"
    order = 220
    prerequisites = ["dzackgarza/lean-categories#278:T20238", "dzackgarza/lean-categories#278:T20242", "dzackgarza/lean-categories#278:T20248"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.425. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.425, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U311: T29023
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T29023 id = "T29023"
    order = 221
    prerequisites = ["T29060", "T29022"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to evaluate derivations of a commutative ring on polynomial generators. Role: contract. Items: `020.derivation`. The exported rows state the mathematics; the entries are in the category file [020-rings](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/020-rings.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.215: Reduce a polynomial to normal form in a chosen monomial order
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `009.monomial-order` (lex on ℕ²) from the public protocol. These obligations support the calculation “Reduce a polynomial to normal form in a chosen monomial order”.
Inspect: Compare `api/obligations/009.monomial-order.md` with `tests/scenarios/laws/009.monomial-order/example.json`. Check the request, answer and admitted region against the reference implementation. Check `groebner-ideals.leading-term` (lt(3xy²+x²) is 3xy² for deglex and x² for lex with x>y), `groebner-ideals.normal-form` (NF(x³)=1 for {x²−y,xy−1,y²−x}, since x³→xy→1). Run every listed wire scenario.
Acceptance: just test-push

### Unit U162: T20159
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T20159 id = "T20159"
    order = 222
    prerequisites = ["dzackgarza/lean-categories#278:T20177", "dzackgarza/lean-categories#278:T20249", "dzackgarza/lean-categories#278:T20250"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.215. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.215, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U117: T20114
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
Agent: standard
- [ ] T20114 id = "T20114"
    order = 223
    prerequisites = ["T20159", "T20068"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to reduce a polynomial to normal form in a chosen monomial order (`009.monomial-order`). Role: contract. Items: `009.monomial-order`, `009.named-monomial-orders`. The exported rows state the mathematics; the entries are in the category file [009-linear-orders](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/009-linear-orders.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U163: T20160
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
Agent: standard
- [ ] T20160 id = "T20160"
    order = 224
    prerequisites = ["T20159"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to reduce a polynomial to normal form in a chosen monomial order (`groebner-ideals.leading-term`). Role: contract. Items: `groebner-ideals.matrix-and-block-orders`, `groebner-ideals.leading-term`, `groebner-ideals.normal-form`. The exported rows state the mathematics; the entries are in the category file [groebner-ideals](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/groebner-ideals.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.63: Reduce words in a presented monoid and determine when normal forms decide equality
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `presented-monoids.word-problem` (aab≡baa in ⟨a,b|ab=ba⟩) from the public protocol. These obligations support the calculation “Reduce words in a presented monoid and determine when normal forms decide equality”.
Inspect: Compare `api/obligations/presented-monoids.word-problem.md` with `tests/scenarios/laws/presented-monoids.word-problem/example.json`. Check the request, answer and admitted region against the reference implementation. Check `presented-monoids.is-confluent` ({ba→ab} on two letters is confluent), `presented-monoids.normal-form` (nf(baab)=aabb for {ba→ab}). Run every listed wire scenario.
Acceptance: just test-push

### Unit U118: T20115
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T20115 id = "T20115"
    order = 225
    prerequisites = ["dzackgarza/lean-categories#278:T20178", "dzackgarza/lean-categories#278:T20179", "dzackgarza/lean-categories#278:T20180"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.63. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.63, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U119: T20116
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
Agent: standard
- [ ] T20116 id = "T20116"
    order = 226
    prerequisites = ["T20115"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to reduce words in a presented monoid and determine when normal forms decide equality. Role: contract. Items: `presented-monoids.presentation`, `presented-monoids.generators`, `presented-monoids.lift`, `presented-monoids.word-problem`, `presented-monoids.rewriting-system`, `presented-monoids.is-confluent`, `presented-monoids.knuth-bendix`, `presented-monoids.normal-form`. The exported rows state the mathematics; the entries are in the category file [presented-monoids](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/presented-monoids.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.224: Compute affine images and preimages of unions of congruence classes
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `congruence-sets.normal-form` ({x≡0 or 2 mod 4} has N=2) from the public protocol. These obligations support the calculation “Compute affine images and preimages of unions of congruence classes”.
Inspect: Compare `api/obligations/congruence-sets.normal-form.md` with `tests/scenarios/laws/congruence-sets.normal-form/example.json`. Check the request, answer and admitted region against the reference implementation. Check `congruence-sets.affine-image` (3x+2 sends 1+2ℤ to 5+6ℤ), `congruence-sets.affine-preimage` ({x : 4x≡2 mod 6}=2+3ℤ). Run every listed wire scenario.
Acceptance: just test-push

### Unit U276: T28021
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: weaker
- [ ] T28021 id = "T28021"
    order = 227
    prerequisites = ["dzackgarza/lean-categories#278:T20251", "dzackgarza/lean-categories#278:T20252", "dzackgarza/lean-categories#278:T20253"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.224. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.224, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U164: T20161
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.5h
Agent: standard
- [ ] T20161 id = "T20161"
    order = 228
    prerequisites = ["T28021"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compute affine images and preimages of unions of congruence classes. Role: contract. Items: `congruence-sets.progression`, `congruence-sets.normal-form`, `congruence-sets.boolean-operations`, `congruence-sets.enumerate`, `congruence-sets.affine-image`, `congruence-sets.affine-preimage`. The exported rows state the mathematics; the entries are in the category file [congruence-sets](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/congruence-sets.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.78: Recover module operations from a ring action on an abelian group
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `025.from-action` (Z^2 with Z[i] -> End(Z^2) sending i to (a,b)|->(-b,a) is a Z[i]-module and i(i(a,b)) = -(a,b)) from the public protocol. These obligations support the calculation “Recover module operations from a ring action on an abelian group”.
Inspect: Compare `api/obligations/025.from-action.md` with `tests/scenarios/laws/025.from-action/example.json`. Check the request, answer and admitted region against the reference implementation. Check `025.regular` (U(_Z Z)=Z, and the submodule generated by 4 and 6 is 2Z), `025.scalar-action` (3(1,2)=(3,6), 0x=0 and (-1)x=-x). Run every listed wire scenario.
Acceptance: just test-push

### Unit U165: T20162
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T20162 id = "T20162"
    order = 229
    prerequisites = ["dzackgarza/lean-categories#278:T20254", "dzackgarza/lean-categories#278:T20255", "dzackgarza/lean-categories#278:T20256", "dzackgarza/lean-categories#278:T20257"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.78. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.78, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U166: T20163
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
Agent: standard
- [ ] T20163 id = "T20163"
    order = 230
    prerequisites = ["T20162"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover module operations from a ring action on an abelian group. Role: contract. Items: `025.from-action`, `025.from-scalar-operation`, `025.right-modules`, `025.regular`, `025.zero-module`, `025.integer-modules`, `025.scalar-action`, `025.element-equality`. The exported rows state the mathematics; the entries are in the category file [025-modules-r](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/025-modules-r.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.426: Evaluate and compose linear maps and recover the endomorphism ring
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `025.hom-module` (Hom_Z(Z/m,Z/n) is isomorphic to Z/gcd(m,n); for the matrix A with rows (1,2), (0,1), (3,-1), A(2,-1)=(0,-1,7), and v after A after u with u(t)=(t,2t) and v(a,b,c)=a-c is t|->4t) from the public protocol. These obligations support the calculation “Evaluate and compose linear maps and recover the endomorphism ring”.
Inspect: Compare `api/obligations/025.hom-module.md` with `tests/scenarios/laws/025.hom-module/example.json`. Check the request, answer and admitted region against the reference implementation. Check `025.endomorphism-ring` (End_Z(Z/n)=Z/n and End_Z(Q)=Q). Run every listed wire scenario.
Acceptance: just test-push

### Unit U349: T29061
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T29061 id = "T29061"
    order = 231
    prerequisites = ["dzackgarza/lean-categories#278:T20258", "dzackgarza/lean-categories#278:T20259", "dzackgarza/lean-categories#278:T20260"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.426. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.426, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U167: T20164
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.75h
Agent: standard
- [ ] T20164 id = "T20164"
    order = 232
    prerequisites = ["T29061", "T20163"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to evaluate and compose linear maps and recover the endomorphism ring (`025.hom-module`). Role: contract. Items: `025.represented-by-regular`, `025.linear-map`, `025.identity`, `025.homothety`, `025.compose`, `025.hom-group`, `025.hom-module`. The exported rows state the mathematics; the entries are in the category file [025-modules-r](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/025-modules-r.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U169: T20166
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T20166 id = "T20166"
    order = 233
    prerequisites = ["T29061", "T20164"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to evaluate and compose linear maps and recover the endomorphism ring (`025.endomorphism-ring`). Role: contract. Items: `025.endomorphism-ring`. The exported rows state the mathematics; the entries are in the category file [025-modules-r](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/025-modules-r.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.79: Identify a module isomorphism by its kernel, cokernel and coimage map
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `025.product` ((1,1,1,...) is an element of Z^N, and Z^N is uncountable) from the public protocol. These obligations support the calculation “Identify a module isomorphism by its kernel, cokernel and coimage map”.
Inspect: Compare `api/obligations/025.product.md` with `tests/scenarios/laws/025.product/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U168: T20165
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T20165 id = "T20165"
    order = 234
    prerequisites = ["dzackgarza/lean-categories#278:T29026", "dzackgarza/lean-categories#278:T20261", "dzackgarza/lean-categories#278:T20262", "dzackgarza/lean-categories#278:T20263"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.79. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.79, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U312: T29024
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
Agent: standard
- [ ] T29024 id = "T29024"
    order = 235
    prerequisites = ["T20165", "T20166"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to identify a module isomorphism by its kernel, cokernel and coimage map. Role: contract. Items: `025.product`, `025.equalizer`, `025.quotient`. The exported rows state the mathematics; the entries are in the category file [025-modules-r](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/025-modules-r.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.427: Recover obstructions to solving a linear equation from an exact sequence
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `025.snake-lemma` (For multiplication by 2 on 0->Z-2->Z->Z/2->0, d:Z/2->Z/2 is an isomorphism) from the public protocol. These obligations support the calculation “Recover obstructions to solving a linear equation from an exact sequence”.
Inspect: Compare `api/obligations/025.snake-lemma.md` with `tests/scenarios/laws/025.snake-lemma/example.json`. Check the request, answer and admitted region against the reference implementation. Check `025.solve-or-refute` ((1,1) is not in the span of (2,0),(0,2) in Z^2). Run every listed wire scenario.
Acceptance: just test-push

### Unit U350: T29062
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T29062 id = "T29062"
    order = 236
    prerequisites = ["dzackgarza/lean-categories#278:T29027", "dzackgarza/lean-categories#278:T20264"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.427. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.427, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U313: T29025
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
Agent: standard
- [ ] T29025 id = "T29025"
    order = 237
    prerequisites = ["T29062", "T29024"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover obstructions to solving a linear equation from an exact sequence. Role: contract. Items: `025.snake-lemma`, `025.solve-or-refute`, `025.choose-solution`. The exported rows state the mathematics; the entries are in the category file [025-modules-r](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/025-modules-r.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.428: Recover the span and relations of a family using its free module
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `025.canonical-presentation` (For M=Z/2 the cover R^(U M) is Z^2 and its kernel is free of rank 2) from the public protocol. These obligations support the calculation “Recover the span and relations of a family using its free module”.
Inspect: Compare `api/obligations/025.canonical-presentation.md` with `tests/scenarios/laws/025.canonical-presentation/example.json`. Check the request, answer and admitted region against the reference implementation. Check `028.span` (span(empty)=0, span(4,6)=2Z). Run every listed wire scenario.
Acceptance: just test-push

### Unit U351: T29063
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T29063 id = "T29063"
    order = 238
    prerequisites = ["dzackgarza/lean-categories#278:T29028", "dzackgarza/lean-categories#278:T20265", "dzackgarza/lean-categories#278:T20271"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.428. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.428, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U314: T29026
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T29026 id = "T29026"
    order = 239
    prerequisites = ["T29063", "T29025"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover the span and relations of a family using its free module (`025.free`). Role: contract. Items: `025.free`. The exported rows state the mathematics; the entries are in the category file [025-modules-r](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/025-modules-r.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U170: T20167
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
Agent: standard
- [ ] T20167 id = "T20167"
    order = 240
    prerequisites = ["T29063", "T29026"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover the span and relations of a family using its free module (`025.canonical-presentation`). Role: contract. Items: `025.free-forgetful-adjunction`, `025.canonical-presentation`. The exported rows state the mathematics; the entries are in the category file [025-modules-r](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/025-modules-r.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U173: T20170
Paths: api/**, CasContract/**, tests/scenarios/laws/**, tests/scenarios/forms/**
Budget: 0.5h
Agent: standard
- [ ] T20170 id = "T20170"
    order = 241
    prerequisites = ["T29063"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover the span and relations of a family using its free module (`028.span`). Role: contract. Items: `028.submodule`, `028.span` (derived; form: the submodule that a family generates, as the module M with an index set X, finite or not, and a map X → M; it is never replaced by a list; a malformed span has a map into another module). The exported rows state the mathematics; the entries are in the category file [028-subobjects-modules-r](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/028-subobjects-modules-r.md). A map or a family is sent as a registered map or by its values on a finite index set, never as text of a program. An item marked derived is composed by the kernel. It gets its value form and no page below `api/obligations/`. Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `cas-peer run` accepts each `accepted.json` and prints `malformed` for each `malformed.json` below `tests/scenarios/forms/` of these items; `just test-commit` exits 0."

## Milestone v2.80: Form biproducts and recognize a split exact sequence of modules
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `025.split-sequence` (0->Z->Z^2->Z->0 splits) from the public protocol. These obligations support the calculation “Form biproducts and recognize a split exact sequence of modules”.
Inspect: Compare `api/obligations/025.split-sequence.md` with `tests/scenarios/laws/025.split-sequence/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U171: T20168
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T20168 id = "T20168"
    order = 242
    prerequisites = ["dzackgarza/lean-categories#278:T20266", "dzackgarza/lean-categories#278:T20267", "dzackgarza/lean-categories#278:T20268"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.80. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.80, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U172: T20169
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
Agent: standard
- [ ] T20169 id = "T20169"
    order = 243
    prerequisites = ["T20168", "T20167"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to form biproducts and recognize a split exact sequence of modules. Role: contract. Items: `025.direct-sum`, `025.split-sequence`, `025.free-to-functions`. The exported rows state the mathematics; the entries are in the category file [025-modules-r](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/025-modules-r.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.431: Compute maps and tensor products from generators and relations
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `025.balanced-map` ((a,b)|->ab mod 6 from Z/12 x Z to Z/6 is bilinear) from the public protocol. These obligations support the calculation “Compute maps and tensor products from generators and relations”.
Inspect: Compare `api/obligations/025.balanced-map.md` with `tests/scenarios/laws/025.balanced-map/example.json`. Check the request, answer and admitted region against the reference implementation. Check `025.map-from-generators` (There is a map Z/4->Z/2 with 1|->1, and Z/6->Z/6 with 1|->2, which is not invertible), `025.tensor-hom-adjunction` (Hom_Z(Z/m tensor Z/n,W)=elements of W killed by m and by n). Run every listed wire scenario.
Acceptance: just test-push

### Unit U174: T20171
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T20171 id = "T20171"
    order = 244
    prerequisites = ["dzackgarza/lean-categories#278:T29029", "dzackgarza/lean-categories#278:T20272", "dzackgarza/lean-categories#278:T20273", "dzackgarza/lean-categories#278:T20274"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.431. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.431, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U315: T29027
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T29027 id = "T29027"
    order = 245
    prerequisites = ["T20171", "T20169"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compute maps and tensor products from generators and relations (`025.balanced-map`). Role: contract. Items: `025.balanced-map`. The exported rows state the mathematics; the entries are in the category file [025-modules-r](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/025-modules-r.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U175: T20172
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.5h
Agent: standard
- [ ] T20172 id = "T20172"
    order = 246
    prerequisites = ["T20171", "T29027"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compute maps and tensor products from generators and relations (`025.map-from-generators`). Role: contract. Items: `025.from-generators-relations`, `025.map-from-generators`, `025.map-equality`, `025.tensor`, `025.tensor-hom-adjunction`, `025.tensor-monoidal`. The exported rows state the mathematics; the entries are in the category file [025-modules-r](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/025-modules-r.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.429: Compare restriction, extension and coextension of scalars by their pairings
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `025.restriction-of-scalars` (C restricted to the reals has dimension 2) from the public protocol. These obligations support the calculation “Compare restriction, extension and coextension of scalars by their pairings”.
Inspect: Compare `api/obligations/025.restriction-of-scalars.md` with `tests/scenarios/laws/025.restriction-of-scalars/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U352: T29064
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T29064 id = "T29064"
    order = 247
    prerequisites = ["dzackgarza/lean-categories#278:T29030", "dzackgarza/lean-categories#278:T20269", "dzackgarza/lean-categories#278:T29032", "dzackgarza/lean-categories#278:T20275"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.429. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.429, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U316: T29028
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T29028 id = "T29028"
    order = 248
    prerequisites = ["T29064", "T20172"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compare restriction, extension and coextension of scalars by their pairings (`025.restriction-of-scalars`). Role: contract. Items: `025.restriction-of-scalars`. The exported rows state the mathematics; the entries are in the category file [025-modules-r](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/025-modules-r.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U318: T29030
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T29030 id = "T29030"
    order = 249
    prerequisites = ["T29064", "T29028"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compare restriction, extension and coextension of scalars by their pairings (`025.double-dual`). Role: contract. Items: `025.double-dual`. The exported rows state the mathematics; the entries are in the category file [025-modules-r](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/025-modules-r.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.82: Compute an ideal quotient ring and recover its ideals by correspondence
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `047.ideal` (The ideals of ℤ/12 form the divisor lattice of 12 with 6 elements) from the public protocol. These obligations support the calculation “Compute an ideal quotient ring and recover its ideals by correspondence”.
Inspect: Compare `api/obligations/047.ideal.md` with `tests/scenarios/laws/047.ideal/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U176: T20173
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T20173 id = "T20173"
    order = 250
    prerequisites = ["dzackgarza/lean-categories#278:T20276", "dzackgarza/lean-categories#278:T20277", "dzackgarza/lean-categories#278:T20278", "dzackgarza/lean-categories#278:T20279", "dzackgarza/lean-categories#278:T20283"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.82. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.82, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U177: T20174
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.5h
Agent: standard
- [ ] T20174 id = "T20174"
    order = 251
    prerequisites = ["T20173"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compute an ideal quotient ring and recover its ideals by correspondence. Role: contract. Items: `047.ideal`, `047.membership`, `047.sum`, `047.extension-contraction`, `047.annihilator`, `047.is-finitely-generated`. The exported rows state the mathematics; the entries are in the category file [047-ideals-r](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/047-ideals-r.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.430: Compute annihilators, the torsion quotient and its splitting
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `025.torsion` (tors(Z+Z/4)=Z/4 and tors(R*)={-1,1} for the multiplicative group of the reals) from the public protocol. These obligations support the calculation “Compute annihilators, the torsion quotient and its splitting”.
Inspect: Compare `api/obligations/025.torsion.md` with `tests/scenarios/laws/025.torsion/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U353: T29065
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T29065 id = "T29065"
    order = 252
    prerequisites = ["dzackgarza/lean-categories#278:T29031", "dzackgarza/lean-categories#278:T20270", "dzackgarza/lean-categories#278:T29033", "dzackgarza/lean-categories#278:T20282"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.430. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.430, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U317: T29029
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
Agent: standard
- [ ] T29029 id = "T29029"
    order = 253
    prerequisites = ["T29065", "T29030"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compute annihilators, the torsion quotient and its splitting. Role: contract. Items: `025.torsion`, `025.is-projective`. The exported rows state the mathematics; the entries are in the category file [025-modules-r](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/025-modules-r.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.432: Adjoin a root, compare the resulting presentations and test integrality
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `022.square-root` (4 has in ℤ/15 the roots 2,7,8,13) from the public protocol. These obligations support the calculation “Adjoin a root, compare the resulting presentations and test integrality”.
Inspect: Compare `api/obligations/022.square-root.md` with `tests/scenarios/laws/022.square-root/example.json`. Check the request, answer and admitted region against the reference implementation. Check `047.is-principal` ((4,6)⊂ℤ is principal). Run every listed wire scenario.
Acceptance: just test-push

### Unit U179: T20176
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T20176 id = "T20176"
    order = 254
    prerequisites = ["dzackgarza/lean-categories#278:T29034", "dzackgarza/lean-categories#278:T20280", "dzackgarza/lean-categories#278:T20281", "dzackgarza/lean-categories#278:T29036"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.432. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.432, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U178: T20175
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.0h
Agent: standard
- [ ] T20175 id = "T20175"
    order = 255
    prerequisites = ["T20176", "T20154"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to adjoin a root, compare the resulting presentations and test integrality (`022.square-root`). Role: contract. Items: `022.divides`, `022.square-root`, `022.roots-of-unity`, `022.integral-element`. The exported rows state the mathematics; the entries are in the category file [022-commutative-rings](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/022-commutative-rings.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U180: T20177
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T20177 id = "T20177"
    order = 256
    prerequisites = ["T20176", "T20174"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to adjoin a root, compare the resulting presentations and test integrality (`047.is-principal`). Role: contract. Items: `047.is-principal`. The exported rows state the mathematics; the entries are in the category file [047-ideals-r](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/047-ideals-r.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.434: Recover the space of lifts in a linear square from the kernel and cokernel
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `027.square` ((2,1) is a square from 2:Z->Z to 1:Z->Z) from the public protocol. These obligations support the calculation “Recover the space of lifts in a linear square from the kernel and cokernel”.
Inspect: Compare `api/obligations/027.square.md` with `tests/scenarios/laws/027.square/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U354: T29066
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T29066 id = "T29066"
    order = 257
    prerequisites = ["dzackgarza/lean-categories#278:T20288", "dzackgarza/lean-categories#278:T20289", "dzackgarza/lean-categories#278:T20290"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.434. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.434, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U182: T20179
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
Agent: standard
- [ ] T20179 id = "T20179"
    order = 258
    prerequisites = ["T29066"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover the space of lifts in a linear square from the kernel and cokernel. Role: contract. Items: `027.square`, `027.domain`, `027.codomain`. The exported rows state the mathematics; the entries are in the category file [027-arrows-modules-r](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/027-arrows-modules-r.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.84: Determine a map by generators and compare the relations of two covers
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `051.schanuel` (covers ℤ → ℤ/2 and (1̄,1̄) : ℤ² → ℤ/2 give kernels of rank 1 and 2 with 1+2 = 2+1) from the public protocol. These obligations support the calculation “Determine a map by generators and compare the relations of two covers”.
Inspect: Compare `api/obligations/051.schanuel.md` with `tests/scenarios/laws/051.schanuel/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U183: T20180
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T20180 id = "T20180"
    order = 259
    prerequisites = ["dzackgarza/lean-categories#278:T20291", "dzackgarza/lean-categories#278:T20292", "dzackgarza/lean-categories#278:T20293", "dzackgarza/lean-categories#278:T20294"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.84. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.84, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U184: T20181
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.5h
Agent: standard
- [ ] T20181 id = "T20181"
    order = 260
    prerequisites = ["T20180"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to determine a map by generators and compare the relations of two covers. Role: contract. Items: `051.from-generators`, `051.generators`, `051.forget-to-modules`, `051.fibre-is-poset`, `051.compatible-lifts`, `051.schanuel`. The exported rows state the mathematics; the entries are in the category file [051-free-cover-indexed](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/051-free-cover-indexed.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.433: Construct a localization and recover the fraction field with its integer embedding
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `022.localization` (ℤ[1/6]→ℤ/5 exists with 1/6↦1) from the public protocol. These obligations support the calculation “Construct a localization and recover the fraction field with its integer embedding”.
Inspect: Compare `api/obligations/022.localization.md` with `tests/scenarios/laws/022.localization/example.json`. Check the request, answer and admitted region against the reference implementation. Check `023.integers-in-fractions` (6/3↦2). Run every listed wire scenario.
Acceptance: just test-push

### Unit U355: T29067
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T29067 id = "T29067"
    order = 261
    prerequisites = ["dzackgarza/lean-categories#278:T29035", "dzackgarza/lean-categories#278:T20298"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.433. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.433, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U319: T29031
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T29031 id = "T29031"
    order = 262
    prerequisites = ["T29067", "T20175"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to construct a localization and recover the fraction field with its integer embedding (`022.localization`). Role: contract. Items: `022.localization`. The exported rows state the mathematics; the entries are in the category file [022-commutative-rings](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/022-commutative-rings.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U186: T20183
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
Agent: standard
- [ ] T20183 id = "T20183"
    order = 263
    prerequisites = ["T29067", "T20157"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to construct a localization and recover the fraction field with its integer embedding (`023.integers-in-fractions`). Role: contract. Items: `023.integers-in-fractions`, `023.finite-presentation`. The exported rows state the mathematics; the entries are in the category file [023-fields](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/023-fields.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.226: Compute endomorphisms and direct sums of abelian groups as modules
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `020.endomorphism-ring` (End(ℤ)=ℤ and End((ℤ/2)²)=M_2(F2) has 16 elements) from the public protocol. These obligations support the calculation “Compute endomorphisms and direct sums of abelian groups as modules”.
Inspect: Compare `api/obligations/020.endomorphism-ring.md` with `tests/scenarios/laws/020.endomorphism-ring/example.json`. Check the request, answer and admitted region against the reference implementation. Check `088.to-modules` (tensor, Hom, exactness of 025 apply). Run every listed wire scenario.
Acceptance: just test-push

### Unit U187: T20184
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T20184 id = "T20184"
    order = 264
    prerequisites = ["dzackgarza/lean-categories#278:T20297", "dzackgarza/lean-categories#278:T20299"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.226. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.226, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U185: T20182
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T20182 id = "T20182"
    order = 265
    prerequisites = ["T20184", "T29023"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compute endomorphisms and direct sums of abelian groups as modules (`020.endomorphism-ring`). Role: contract. Items: `020.endomorphism-ring`. The exported rows state the mathematics; the entries are in the category file [020-rings](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/020-rings.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U188: T20185
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T20185 id = "T20185"
    order = 266
    prerequisites = ["T20184", "T20139"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compute endomorphisms and direct sums of abelian groups as modules (`088.to-modules`). Role: contract. Items: `088.to-modules`. The exported rows state the mathematics; the entries are in the category file [088-abelian-groups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/088-abelian-groups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.225: Compute a semilinear map and recover the scalar restriction by a cartesian lift
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `026.semilinear-map` (Conjugation C->C is semilinear over conjugation) from the public protocol. These obligations support the calculation “Compute a semilinear map and recover the scalar restriction by a cartesian lift”.
Inspect: Compare `api/obligations/026.semilinear-map.md` with `tests/scenarios/laws/026.semilinear-map/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U277: T28022
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: weaker
- [ ] T28022 id = "T28022"
    order = 267
    prerequisites = ["dzackgarza/lean-categories#278:T20284", "dzackgarza/lean-categories#278:T20285", "dzackgarza/lean-categories#278:T20286", "dzackgarza/lean-categories#278:T20287"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.225. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.225, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U181: T20178
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T20178 id = "T20178"
    order = 268
    prerequisites = ["T28022"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compute a semilinear map and recover the scalar restriction by a cartesian lift. Role: contract. Items: `026.semilinear-map`. The exported rows state the mathematics; the entries are in the category file [026-modules-total](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/026-modules-total.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.228: Recover an ideal and its initial ideal from a reduced Gröbner basis
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `groebner-ideals.groebner-basis` (For (x²−y,xy−1), deglex x>y: {x²−y,xy−1,y²−x}) from the public protocol. These obligations support the calculation “Recover an ideal and its initial ideal from a reduced Gröbner basis”.
Inspect: Compare `api/obligations/groebner-ideals.groebner-basis.md` with `tests/scenarios/laws/groebner-ideals.groebner-basis/example.json`. Check the request, answer and admitted region against the reference implementation. Check `generated-ideals.from-family` ((2,0,4) in ℤ has 3 generators and ideal 2ℤ). Run every listed wire scenario.
Acceptance: just test-push

### Unit U280: T28025
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: weaker
- [ ] T28025 id = "T28025"
    order = 269
    prerequisites = ["dzackgarza/lean-categories#278:T20300", "dzackgarza/lean-categories#278:T20301", "dzackgarza/lean-categories#278:T20302"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.228. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.228, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U189: T20186
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
Agent: standard
- [ ] T20186 id = "T20186"
    order = 270
    prerequisites = ["T28025"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover an ideal and its initial ideal from a reduced Gröbner basis (`generated-ideals.from-family`). Role: contract. Items: `generated-ideals.from-family`, `generated-ideals.forget-generators`, `generated-ideals.principal-generator`. The exported rows state the mathematics; the entries are in the category file [generated-ideals](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/generated-ideals.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U190: T20187
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
Agent: standard
- [ ] T20187 id = "T20187"
    order = 271
    prerequisites = ["T28025", "T20160"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover an ideal and its initial ideal from a reduced Gröbner basis (`groebner-ideals.groebner-basis`). Role: contract. Items: `groebner-ideals.initial-ideal`, `groebner-ideals.groebner-basis`. The exported rows state the mathematics; the entries are in the category file [groebner-ideals](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/groebner-ideals.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.86: Test independence of an indexed family, extend it and recover a basis of its span
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `053.extend-to-basis` (over ℚ, (2,0) extends to a basis with a standard vector) from the public protocol. These obligations support the calculation “Test independence of an indexed family, extend it and recover a basis of its span”.
Inspect: Compare `api/obligations/053.extend-to-basis.md` with `tests/scenarios/laws/053.extend-to-basis/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U191: T20188
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T20188 id = "T20188"
    order = 272
    prerequisites = ["dzackgarza/lean-categories#278:T20303", "dzackgarza/lean-categories#278:T20304", "dzackgarza/lean-categories#278:T20305", "dzackgarza/lean-categories#278:T20306"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.86. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.86, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U192: T20189
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
Agent: standard
- [ ] T20189 id = "T20189"
    order = 273
    prerequisites = ["T20188"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to test independence of an indexed family, extend it and recover a basis of its span. Role: contract. Items: `053.to-free-cover`, `053.extend-to-basis`. The exported rows state the mathematics; the entries are in the category file [053-based-module-indexed](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/053-based-module-indexed.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.436: Convert an ordered basis to coordinates and compute dual and tensor bases
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `054.basis-torsor` (ℤ has the two bases (1),(−1), a torsor under {±1}) from the public protocol. These obligations support the calculation “Convert an ordered basis to coordinates and compute dual and tensor bases”.
Inspect: Compare `api/obligations/054.basis-torsor.md` with `tests/scenarios/laws/054.basis-torsor/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U356: T29068
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T29068 id = "T29068"
    order = 274
    prerequisites = ["dzackgarza/lean-categories#278:T20307", "dzackgarza/lean-categories#278:T20308", "dzackgarza/lean-categories#278:T20309"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.436. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.436, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U193: T20190
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T20190 id = "T20190"
    order = 275
    prerequisites = ["T29068"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to convert an ordered basis to coordinates and compute dual and tensor bases. Role: contract. Items: `054.basis-torsor`. The exported rows state the mathematics; the entries are in the category file [054-based-module](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/054-based-module.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.87: Change the basis of a linear map and read off a quotient basis from echelon data
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `055.echelon-family` (span of b_1+b_2, b_1−b_2 over ℚ has the reduced family b_1, b_2) from the public protocol. These obligations support the calculation “Change the basis of a linear map and read off a quotient basis from echelon data”.
Inspect: Compare `api/obligations/055.echelon-family.md` with `tests/scenarios/laws/055.echelon-family/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U194: T20191
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T20191 id = "T20191"
    order = 276
    prerequisites = ["dzackgarza/lean-categories#278:T20310", "dzackgarza/lean-categories#278:T20311", "dzackgarza/lean-categories#278:T20312"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.87. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.87, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U195: T20192
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
Agent: standard
- [ ] T20192 id = "T20192"
    order = 277
    prerequisites = ["T20191"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to change the basis of a linear map and read off a quotient basis from echelon data. Role: contract. Items: `055.triangular-map`, `055.echelon-family`. The exported rows state the mathematics; the entries are in the category file [055-coord-indexed](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/055-coord-indexed.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.437: Evaluate compositions, direct sums and tensor products of maps using matrices
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `matrices-r.composition` ([[1,1],[0,1]]² = [[1,2],[0,1]]) from the public protocol. These obligations support the calculation “Evaluate compositions, direct sums and tensor products of maps using matrices”.
Inspect: Compare `api/obligations/matrices-r.composition.md` with `tests/scenarios/laws/matrices-r.composition/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U357: T29069
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T29069 id = "T29069"
    order = 278
    prerequisites = ["dzackgarza/lean-categories#278:T20313", "dzackgarza/lean-categories#278:T20314", "dzackgarza/lean-categories#278:T20315", "dzackgarza/lean-categories#278:T20316"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.437. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.437, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U196: T20193
Paths: api/**, CasContract/**, tests/scenarios/laws/**, tests/scenarios/forms/**
Budget: 1.25h
Agent: standard
- [ ] T20193 id = "T20193"
    order = 279
    prerequisites = ["T29069"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to evaluate compositions, direct sums and tensor products of maps using matrices. Role: contract. Items: `matrices-r.matrix` (form: a matrix as finite index sets I and J, a ring R and the entries (i, j) ↦ a_ij, with I or J empty allowed; a malformed matrix has a row of another length), `matrices-r.composition`, `matrices-r.to-modules`, `matrices-r.biproduct`, `matrices-r.transpose`. The exported rows state the mathematics; the entries are in the category file [matrices-r](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/matrices-r.md). The value that stands in the bracket after an item needs a form of its own. Define it in `CasContract/Value.lean` with its encoder, decoder and round-trip check, describe it in `api/wire-examples.md` with one example, and write `tests/scenarios/forms/<item id>/accepted.json` and `malformed.json`; the second one breaks the condition that the bracket states. A map or a family is sent as a registered map or by its values on a finite index set, never as text of a program. Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `cas-peer run` accepts each `accepted.json` and prints `malformed` for each `malformed.json` below `tests/scenarios/forms/` of these items; `just test-commit` exits 0."

## Milestone v2.438: Compute the determinant, adjugate and characteristic polynomial of a structured matrix
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `matrices-r.determinant` (det [[1,2],[3,4]] = −2) from the public protocol. These obligations support the calculation “Compute the determinant, adjugate and characteristic polynomial of a structured matrix”.
Inspect: Compare `api/obligations/matrices-r.determinant.md` with `tests/scenarios/laws/matrices-r.determinant/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U358: T29070
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T29070 id = "T29070"
    order = 280
    prerequisites = ["dzackgarza/lean-categories#278:T29038", "dzackgarza/lean-categories#278:T20317", "dzackgarza/lean-categories#278:T20319"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.438. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.438, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U320: T29032
Paths: api/**, CasContract/**, tests/scenarios/laws/**, tests/scenarios/forms/**
Budget: 0.25h
Agent: standard
- [ ] T29032 id = "T29032"
    order = 281
    prerequisites = ["T29070", "T20193"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compute the determinant, adjugate and characteristic polynomial of a structured matrix. Role: contract. Items: `matrices-r.determinant`. The exported rows state the mathematics; the entries are in the category file [matrices-r](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/matrices-r.md). A map or a family is sent as a registered map or by its values on a finite index set, never as text of a program. Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `cas-peer run` accepts each `accepted.json` and prints `malformed` for each `malformed.json` below `tests/scenarios/forms/` of these items; `just test-commit` exits 0."

## Milestone v2.88: Solve integral systems and congruences by normal forms and complete primitive rows
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `matrices-r.smith-form` (diag(2,3) has D = diag(1,6) with U = [[−1,1],[−3,2]], V = [[1,−3],[1,−2]]) from the public protocol. These obligations support the calculation “Solve integral systems and congruences by normal forms and complete primitive rows”.
Inspect: Compare `api/obligations/matrices-r.smith-form.md` with `tests/scenarios/laws/matrices-r.smith-form/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U197: T20194
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T20194 id = "T20194"
    order = 282
    prerequisites = ["dzackgarza/lean-categories#278:T29039", "dzackgarza/lean-categories#278:T20318", "dzackgarza/lean-categories#278:T29040"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.88. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.88, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U198: T20195
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
Agent: standard
- [ ] T20195 id = "T20195"
    order = 283
    prerequisites = ["T20194", "T29032"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to solve integral systems and congruences by normal forms and complete primitive rows. Role: contract. Items: `matrices-r.row-echelon`, `matrices-r.hermite-form`, `matrices-r.smith-form`. The exported rows state the mathematics; the entries are in the category file [matrices-r](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/matrices-r.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.229: Decide isomorphism of free modules after forgetting the chosen bases
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `057.free` (ℤ² and ℤ[x] are free over ℤ) from the public protocol. These obligations support the calculation “Decide isomorphism of free modules after forgetting the chosen bases”.
Inspect: Compare `api/obligations/057.free.md` with `tests/scenarios/laws/057.free/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U281: T28026
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: weaker
- [ ] T28026 id = "T28026"
    order = 284
    prerequisites = ["dzackgarza/lean-categories#278:T20320", "dzackgarza/lean-categories#278:T20321", "dzackgarza/lean-categories#278:T20322", "dzackgarza/lean-categories#278:T20323", "dzackgarza/lean-categories#278:T20324"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.229. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.229, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U199: T20196
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
Agent: standard
- [ ] T20196 id = "T20196"
    order = 285
    prerequisites = ["T28026"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to decide isomorphism of free modules after forgetting the chosen bases. Role: contract. Items: `057.free`, `057.submodules-over-pid`, `057.projective-torsion-free`, `057.choose-basis`. The exported rows state the mathematics; the entries are in the category file [057-free-modules](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/057-free-modules.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.89: Recover a minimal generating family from a finite cover
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `058.minimal-number-of-generators` (μ(ℤ/2⊕ℤ/3) = 1 and μ(ℤ/2⊕ℤ/2) = 2) from the public protocol. These obligations support the calculation “Recover a minimal generating family from a finite cover”.
Inspect: Compare `api/obligations/058.minimal-number-of-generators.md` with `tests/scenarios/laws/058.minimal-number-of-generators/example.json`. Check the request, answer and admitted region against the reference implementation. Check `052.minimal-cover` (over ℤ_(2) the module ℤ/2⊕ℤ/4 needs exactly 2 generators). Run every listed wire scenario.
Acceptance: just test-push

### Unit U200: T20197
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T20197 id = "T20197"
    order = 286
    prerequisites = ["dzackgarza/lean-categories#278:T20325", "dzackgarza/lean-categories#278:T20326", "dzackgarza/lean-categories#278:T20329", "dzackgarza/lean-categories#278:T20330"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.89. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.89, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U201: T20198
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
Agent: standard
- [ ] T20198 id = "T20198"
    order = 287
    prerequisites = ["T20197"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover a minimal generating family from a finite cover (`058.minimal-number-of-generators`). Role: contract. Items: `058.choose-cover`, `058.noetherian`, `058.minimal-number-of-generators`. The exported rows state the mathematics; the entries are in the category file [058-finitely-generated-modules](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/058-finitely-generated-modules.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U203: T20200
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T20200 id = "T20200"
    order = 288
    prerequisites = ["T20197"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover a minimal generating family from a finite cover (`052.minimal-cover`). Role: contract. Items: `052.minimal-cover`. The exported rows state the mathematics; the entries are in the category file [052-free-cover](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/052-free-cover.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.440: Recover a cyclic module from an ideal and decompose it by coprime factors
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `085.chinese-remainder` (ℤ/2⊕ℤ/3 ≅ ℤ/6 with 1̄ ↦ (1̄,1̄)) from the public protocol. These obligations support the calculation “Recover a cyclic module from an ideal and decompose it by coprime factors”.
Inspect: Compare `api/obligations/085.chinese-remainder.md` with `tests/scenarios/laws/085.chinese-remainder/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U359: T29071
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T29071 id = "T29071"
    order = 289
    prerequisites = ["dzackgarza/lean-categories#278:T20327", "dzackgarza/lean-categories#278:T20328"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.440. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.440, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U202: T20199
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
Agent: standard
- [ ] T20199 id = "T20199"
    order = 290
    prerequisites = ["T29071"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover a cyclic module from an ideal and decompose it by coprime factors. Role: contract. Items: `085.cyclic`, `085.chinese-remainder`. The exported rows state the mathematics; the entries are in the category file [085-cyclic-modules](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/085-cyclic-modules.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.439: Classify finitely generated modules by invariant factors and primary summands
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `058.structure-theorem` (ℤ/4⊕ℤ/6 ≅ ℤ/2⊕ℤ/12) from the public protocol. These obligations support the calculation “Classify finitely generated modules by invariant factors and primary summands”.
Inspect: Compare `api/obligations/058.structure-theorem.md` with `tests/scenarios/laws/058.structure-theorem/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U360: T29072
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T29072 id = "T29072"
    order = 291
    prerequisites = ["dzackgarza/lean-categories#278:T29041", "dzackgarza/lean-categories#278:T20331", "dzackgarza/lean-categories#278:T20332"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.439. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.439, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U321: T29033
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
Agent: standard
- [ ] T29033 id = "T29033"
    order = 292
    prerequisites = ["T29072", "T20198"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to classify finitely generated modules by invariant factors and primary summands. Role: contract. Items: `058.structure-theorem`, `058.divisors-conversion`. The exported rows state the mathematics; the entries are in the category file [058-finitely-generated-modules](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/058-finitely-generated-modules.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.90: Classify finite free modules by rank and compare the choices of basis
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `059.finite-free` (Hom_ℤ(ℤ²,ℤ) is finite free) from the public protocol. These obligations support the calculation “Classify finite free modules by rank and compare the choices of basis”.
Inspect: Compare `api/obligations/059.finite-free.md` with `tests/scenarios/laws/059.finite-free/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U204: T20201
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T20201 id = "T20201"
    order = 293
    prerequisites = ["dzackgarza/lean-categories#278:T20333", "dzackgarza/lean-categories#278:T20334", "dzackgarza/lean-categories#278:T20335"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.90. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.90, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U205: T20202
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T20202 id = "T20202"
    order = 294
    prerequisites = ["T20201"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to classify finite free modules by rank and compare the choices of basis. Role: contract. Items: `059.finite-free`. The exported rows state the mathematics; the entries are in the category file [059-finite-rank-modules](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/059-finite-rank-modules.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.91: Recover finitely generated abelian groups, subgroups and maps in decomposition coordinates
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `fg-abelian-groups.isomorphism-decision` (ℤ/2⊕ℤ/6≅ℤ/2⊕ℤ/2⊕ℤ/3) from the public protocol. These obligations support the calculation “Recover finitely generated abelian groups, subgroups and maps in decomposition coordinates”.
Inspect: Compare `api/obligations/fg-abelian-groups.isomorphism-decision.md` with `tests/scenarios/laws/fg-abelian-groups.isomorphism-decision/example.json`. Check the request, answer and admitted region against the reference implementation. Check `decomposed-abelian-groups.matrix-of-homomorphism` (ℤ/2→ℤ/4 is (2)), `decomposed-abelian-groups.subgroup-as-lattice` (in ℤ/4 L=2ℤ gives 2ℤ/4). Run every listed wire scenario.
Acceptance: just test-push

### Unit U206: T20203
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T20203 id = "T20203"
    order = 295
    prerequisites = ["dzackgarza/lean-categories#278:T20344", "dzackgarza/lean-categories#278:T20345", "dzackgarza/lean-categories#278:T20346", "dzackgarza/lean-categories#278:T20347", "dzackgarza/lean-categories#278:T20348"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.91. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.91, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U207: T20204
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
Agent: standard
- [ ] T20204 id = "T20204"
    order = 296
    prerequisites = ["T20203"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover finitely generated abelian groups, subgroups and maps in decomposition coordinates (`fg-abelian-groups.isomorphism-decision`). Role: contract. Items: `fg-abelian-groups.structure`, `fg-abelian-groups.invariants`, `fg-abelian-groups.isomorphism-decision`. The exported rows state the mathematics; the entries are in the category file [fg-abelian-groups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/fg-abelian-groups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U208: T20205
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.5h
Agent: standard
- [ ] T20205 id = "T20205"
    order = 297
    prerequisites = ["T20203"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover finitely generated abelian groups, subgroups and maps in decomposition coordinates (`decomposed-abelian-groups.matrix-of-homomorphism`). Role: contract. Items: `decomposed-abelian-groups.decomposition`, `decomposed-abelian-groups.exponent-vector`, `decomposed-abelian-groups.values-map`, `decomposed-abelian-groups.matrix-of-homomorphism`, `decomposed-abelian-groups.canonical-decompositions`, `decomposed-abelian-groups.subgroup-as-lattice`. The exported rows state the mathematics; the entries are in the category file [decomposed-abelian-groups](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/decomposed-abelian-groups.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.230: Compute extension degrees and distinguish embeddings by their square root branches
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `023.extension-degree` ([ℚ(√2,√3):ℚ]=4) from the public protocol. These obligations support the calculation “Compute extension degrees and distinguish embeddings by their square root branches”.
Inspect: Compare `api/obligations/023.extension-degree.md` with `tests/scenarios/laws/023.extension-degree/example.json`. Check the request, answer and admitted region against the reference implementation. Check `023.embeddings` (Hom(ℚ(2^{1/3}),ℂ) has 3 elements and Hom(ℚ(2^{1/3}),ℝ) has 1), `023.square-root-branches` (√4=2; √−1·√−1=−1). Run every listed wire scenario.
Acceptance: just test-push

### Unit U282: T28027
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: weaker
- [ ] T28027 id = "T28027"
    order = 298
    prerequisites = ["dzackgarza/lean-categories#278:T20349", "dzackgarza/lean-categories#278:T20350"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.230. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.230, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U209: T20206
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.25h
Agent: standard
- [ ] T20206 id = "T20206"
    order = 299
    prerequisites = ["T28027", "T20183"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compute extension degrees and distinguish embeddings by their square root branches. Role: contract. Items: `023.extension-degree`, `023.algebraic-element`, `023.embeddings`, `023.real-and-complex-fields`, `023.square-root-branches`. The exported rows state the mathematics; the entries are in the category file [023-fields](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/023-fields.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.92: Recover polynomial coefficients and divide by a monic polynomial
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `polynomial-rings.coefficients` (3x²y−5: over ℤ support {(2,1),(0,0)}, 2 terms, constant coefficient −5) from the public protocol. These obligations support the calculation “Recover polynomial coefficients and divide by a monic polynomial”.
Inspect: Compare `api/obligations/polynomial-rings.coefficients.md` with `tests/scenarios/laws/polynomial-rings.coefficients/example.json`. Check the request, answer and admitted region against the reference implementation. Check `polynomial-rings.division-by-monic` (x³=(x)(x²+1)+(−x); pseudo: 2²x²=(2x−1)(2x+1)+1). Run every listed wire scenario.
Acceptance: just test-push

### Unit U211: T20208
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T20208 id = "T20208"
    order = 300
    prerequisites = ["dzackgarza/lean-categories#278:T20353"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.92. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.92, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U212: T20209
Paths: api/**, CasContract/**, tests/scenarios/laws/**, tests/scenarios/forms/**
Budget: 1h
Agent: standard
- [ ] T20209 id = "T20209"
    order = 301
    prerequisites = ["T20208"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover polynomial coefficients and divide by a monic polynomial. Role: contract. Items: `polynomial-rings.coefficients`, `polynomial-rings.degree` (form: a degree as `none` for the zero polynomial and as `some` of a natural number, or of an integer for a weighted degree; a malformed degree is a number without `some`), `polynomial-rings.leading-coefficient`, `polynomial-rings.division-by-monic`. The exported rows state the mathematics; the entries are in the category file [polynomial-rings](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/polynomial-rings.md). The value that stands in the bracket after an item needs a form of its own. Define it in `CasContract/Value.lean` with its encoder, decoder and round-trip check, describe it in `api/wire-examples.md` with one example, and write `tests/scenarios/forms/<item id>/accepted.json` and `malformed.json`; the second one breaks the condition that the bracket states. A map or a family is sent as a registered map or by its values on a finite index set, never as text of a program. Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `cas-peer run` accepts each `accepted.json` and prints `malformed` for each `malformed.json` below `tests/scenarios/forms/` of these items; `just test-commit` exits 0."

## Milestone v2.93: Compare module invariants, construct isomorphisms and recover automorphisms as units
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `030.isomorphism-decision` (Z/6=Z/2+Z/3) from the public protocol. These obligations support the calculation “Compare module invariants, construct isomorphisms and recover automorphisms as units”.
Inspect: Compare `api/obligations/030.isomorphism-decision.md` with `tests/scenarios/laws/030.isomorphism-decision/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U213: T20210
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T20210 id = "T20210"
    order = 302
    prerequisites = ["dzackgarza/lean-categories#278:T20354", "dzackgarza/lean-categories#278:T20355", "dzackgarza/lean-categories#278:T20356", "dzackgarza/lean-categories#278:T20357"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.93. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.93, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U214: T20211
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.75h
Agent: standard
- [ ] T20211 id = "T20211"
    order = 303
    prerequisites = ["T20210"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compare module invariants, construct isomorphisms and recover automorphisms as units. Role: contract. Items: `030.isomorphism`, `030.isomorphism-decision`, `030.choose-isomorphism`, `030.action-by-functors`, `030.rank`, `030.number-of-generators`, `030.fitting-ideal`. The exported rows state the mathematics; the entries are in the category file [030-core-modules-r](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/030-core-modules-r.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.94: Compute sums and intersections of submodules and project along a complement
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `028.membership` ((2,4) in Z(1,2)) from the public protocol. These obligations support the calculation “Compute sums and intersections of submodules and project along a complement”.
Inspect: Compare `api/obligations/028.membership.md` with `tests/scenarios/laws/028.membership/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U215: T20212
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T20212 id = "T20212"
    order = 304
    prerequisites = ["dzackgarza/lean-categories#278:T20358", "dzackgarza/lean-categories#278:T20359", "dzackgarza/lean-categories#278:T20360", "dzackgarza/lean-categories#278:T20361"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.94. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.94, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U216: T20213
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
Agent: standard
- [ ] T20213 id = "T20213"
    order = 305
    prerequisites = ["T20212", "T20170"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compute sums and intersections of submodules and project along a complement. Role: contract. Items: `028.membership`, `028.order`, `028.bottom-top`, `028.lattice`. The exported rows state the mathematics; the entries are in the category file [028-subobjects-modules-r](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/028-subobjects-modules-r.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.95: Compute ideal radicals and saturations and test the Chinese remainder decomposition
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `047.radical` (√(12)=(6) in ℤ, √(x²,xy)=(x)) from the public protocol. These obligations support the calculation “Compute ideal radicals and saturations and test the Chinese remainder decomposition”.
Inspect: Compare `api/obligations/047.radical.md` with `tests/scenarios/laws/047.radical/example.json`. Check the request, answer and admitted region against the reference implementation. Check `028.product-with-ideal` (2(Z/8)=2Z/8). Run every listed wire scenario.
Acceptance: just test-push

### Unit U217: T20214
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T20214 id = "T20214"
    order = 306
    prerequisites = ["dzackgarza/lean-categories#278:T20363", "dzackgarza/lean-categories#278:T20364", "dzackgarza/lean-categories#278:T20365"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.95. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.95, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U218: T20215
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
Agent: standard
- [ ] T20215 id = "T20215"
    order = 307
    prerequisites = ["T20214", "T20177"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compute ideal radicals and saturations and test the Chinese remainder decomposition (`047.radical`). Role: contract. Items: `047.product`, `047.radical`, `047.is-prime`, `047.is-maximal`. The exported rows state the mathematics; the entries are in the category file [047-ideals-r](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/047-ideals-r.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U219: T20216
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T20216 id = "T20216"
    order = 308
    prerequisites = ["T20214", "T20213"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compute ideal radicals and saturations and test the Chinese remainder decomposition (`028.product-with-ideal`). Role: contract. Items: `028.product-with-ideal`. The exported rows state the mathematics; the entries are in the category file [028-subobjects-modules-r](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/028-subobjects-modules-r.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.444: Descend a linear map to a quotient and compare successive quotients
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `048.quotient` (Z->Z/6) from the public protocol. These obligations support the calculation “Descend a linear map to a quotient and compare successive quotients”.
Inspect: Compare `api/obligations/048.quotient.md` with `tests/scenarios/laws/048.quotient/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U361: T29073
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T29073 id = "T29073"
    order = 309
    prerequisites = ["dzackgarza/lean-categories#278:T20366", "dzackgarza/lean-categories#278:T20367", "dzackgarza/lean-categories#278:T20368", "dzackgarza/lean-categories#278:T20369"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.444. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.444, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U220: T20217
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T20217 id = "T20217"
    order = 310
    prerequisites = ["T29073"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to descend a linear map to a quotient and compare successive quotients. Role: contract. Items: `048.quotient`. The exported rows state the mathematics; the entries are in the category file [048-quotients-modules-r](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/048-quotients-modules-r.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.96: Recover quotient invariants and composition lengths under transport of submodules
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `025.composition-series` (Z/12 has factors Z/2,Z/2,Z/3) from the public protocol. These obligations support the calculation “Recover quotient invariants and composition lengths under transport of submodules”.
Inspect: Compare `api/obligations/025.composition-series.md` with `tests/scenarios/laws/025.composition-series/example.json`. Check the request, answer and admitted region against the reference implementation. Check `029.isomorphism` (The swap carries Z x 0 to 0 x Z in Z^2). Run every listed wire scenario.
Acceptance: just test-push

### Unit U221: T20218
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T20218 id = "T20218"
    order = 311
    prerequisites = ["dzackgarza/lean-categories#278:T20370", "dzackgarza/lean-categories#278:T20371", "dzackgarza/lean-categories#278:T20372", "dzackgarza/lean-categories#278:T20373", "dzackgarza/lean-categories#278:T20374", "dzackgarza/lean-categories#278:T20375"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.96. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.96, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U222: T20219
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T20219 id = "T20219"
    order = 312
    prerequisites = ["T20218"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover quotient invariants and composition lengths under transport of submodules (`029.isomorphism`). Role: contract. Items: `029.isomorphism`. The exported rows state the mathematics; the entries are in the category file [029-core-subobjects-modules-r](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/029-core-subobjects-modules-r.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U223: T20220
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
Agent: standard
- [ ] T20220 id = "T20220"
    order = 313
    prerequisites = ["T20218", "T29029"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover quotient invariants and composition lengths under transport of submodules (`025.composition-series`). Role: contract. Items: `025.simple`, `025.composition-series`, `025.length`. The exported rows state the mathematics; the entries are in the category file [025-modules-r](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/025-modules-r.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.445: Transport maps between finite presentations and recover subquotients
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `025.coherent` (k[x_1,x_2,…] is coherent and not noetherian) from the public protocol. These obligations support the calculation “Transport maps between finite presentations and recover subquotients”.
Inspect: Compare `api/obligations/025.coherent.md` with `tests/scenarios/laws/025.coherent/example.json`. Check the request, answer and admitted region against the reference implementation. Check `finitely-presented-modules-r.with-presentation` (Z/2 as coker(2), and as coker(2,0;0,1)). Run every listed wire scenario.
Acceptance: just test-push

### Unit U362: T29074
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T29074 id = "T29074"
    order = 314
    prerequisites = ["dzackgarza/lean-categories#278:T20376", "dzackgarza/lean-categories#278:T20377", "dzackgarza/lean-categories#278:T20378", "dzackgarza/lean-categories#278:T20379"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.445. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.445, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U322: T29034
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T29034 id = "T29034"
    order = 315
    prerequisites = ["T29074", "T20220"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to transport maps between finite presentations and recover subquotients (`025.coherent`). Role: contract. Items: `025.coherent`. The exported rows state the mathematics; the entries are in the category file [025-modules-r](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/025-modules-r.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U224: T20221
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
Agent: standard
- [ ] T20221 id = "T20221"
    order = 316
    prerequisites = ["T29074"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to transport maps between finite presentations and recover subquotients (`finitely-presented-modules-r.with-presentation`). Role: contract. Items: `finitely-presented-modules-r.with-presentation`, `finitely-presented-modules-r.inclusion`. The exported rows state the mathematics; the entries are in the category file [finitely-presented-modules-r](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/finitely-presented-modules-r.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.232: Classify finite dimensional vector spaces and split their subspaces
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `vector-spaces-k.basis-exists` ((1,1),(1,2) in Q^2) from the public protocol. These obligations support the calculation “Classify finite dimensional vector spaces and split their subspaces”.
Inspect: Compare `api/obligations/vector-spaces-k.basis-exists.md` with `tests/scenarios/laws/vector-spaces-k.basis-exists/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U225: T20222
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T20222 id = "T20222"
    order = 317
    prerequisites = ["dzackgarza/lean-categories#278:T20383", "dzackgarza/lean-categories#278:T20384"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.232. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.232, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U226: T20223
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T20223 id = "T20223"
    order = 318
    prerequisites = ["T20222"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to classify finite dimensional vector spaces and split their subspaces. Role: contract. Items: `vector-spaces-k.basis-exists`. The exported rows state the mathematics; the entries are in the category file [vector-spaces-k](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/vector-spaces-k.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.98: Compute kernels and homomorphisms from presentation matrices
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `presentations-r.presentation` (d = [6] presents ℤ/6) from the public protocol. These obligations support the calculation “Compute kernels and homomorphisms from presentation matrices”.
Inspect: Compare `api/obligations/presentations-r.presentation.md` with `tests/scenarios/laws/presentations-r.presentation/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U227: T20224
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T20224 id = "T20224"
    order = 319
    prerequisites = ["dzackgarza/lean-categories#278:T20385", "dzackgarza/lean-categories#278:T20386", "dzackgarza/lean-categories#278:T20387"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.98. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.98, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U228: T20225
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
Agent: standard
- [ ] T20225 id = "T20225"
    order = 320
    prerequisites = ["T20224"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compute kernels and homomorphisms from presentation matrices. Role: contract. Items: `presentations-r.presentation`, `presentations-r.to-modules`. The exported rows state the mathematics; the entries are in the category file [presentations-r](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/presentations-r.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.446: Recover Smith generators and decide isomorphism independently of the presentation
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `presentations-r.tietze-moves` (([2]) ∼ (diag(2,1))) from the public protocol. These obligations support the calculation “Recover Smith generators and decide isomorphism independently of the presentation”.
Inspect: Compare `api/obligations/presentations-r.tietze-moves.md` with `tests/scenarios/laws/presentations-r.tietze-moves/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U363: T29075
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T29075 id = "T29075"
    order = 321
    prerequisites = ["dzackgarza/lean-categories#278:T20388", "dzackgarza/lean-categories#278:T20389", "dzackgarza/lean-categories#278:T20390"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.446. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.446, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U323: T29035
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T29035 id = "T29035"
    order = 322
    prerequisites = ["T29075", "T20225"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover Smith generators and decide isomorphism independently of the presentation. Role: contract. Items: `presentations-r.tietze-moves`. The exported rows state the mathematics; the entries are in the category file [presentations-r](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/presentations-r.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.233: Compute Frobenius and detect nilpotents in prime characteristic
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `022.frobenius` (On F2[x], F(1+x)=1+x²) from the public protocol. These obligations support the calculation “Compute Frobenius and detect nilpotents in prime characteristic”.
Inspect: Compare `api/obligations/022.frobenius.md` with `tests/scenarios/laws/022.frobenius/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U284: T28029
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: weaker
- [ ] T28029 id = "T28029"
    order = 323
    prerequisites = ["dzackgarza/lean-categories#278:T20391"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.233. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.233, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U229: T20226
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
Agent: standard
- [ ] T20226 id = "T20226"
    order = 324
    prerequisites = ["T28029", "T29031"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compute Frobenius and detect nilpotents in prime characteristic. Role: contract. Items: `022.prime-element`, `022.frobenius`. The exported rows state the mathematics; the entries are in the category file [022-commutative-rings](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/022-commutative-rings.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.447: Factor a semilinear map by extension of scalars and test for isomorphism
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `071.morphism` ((Z->Z/3, Z/3 tensor Z/6=Z/3->Z/3)) from the public protocol. These obligations support the calculation “Factor a semilinear map by extension of scalars and test for isomorphism”.
Inspect: Compare `api/obligations/071.morphism.md` with `tests/scenarios/laws/071.morphism/example.json`. Check the request, answer and admitted region against the reference implementation. Check `026.isomorphism` (Over Q x Q, the modules Q x 0 and 0 x Q are isomorphic in TotalModules through the swap, and not in Mod_R). Run every listed wire scenario.
Acceptance: just test-push

### Unit U230: T20227
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T20227 id = "T20227"
    order = 325
    prerequisites = ["dzackgarza/lean-categories#278:T20395", "dzackgarza/lean-categories#278:T20396", "dzackgarza/lean-categories#278:T20397", "dzackgarza/lean-categories#278:T20398"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.447. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.447, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U231: T20228
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T20228 id = "T20228"
    order = 326
    prerequisites = ["T20227"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to factor a semilinear map by extension of scalars and test for isomorphism (`071.morphism`). Role: contract. Items: `071.morphism`. The exported rows state the mathematics; the entries are in the category file [071-modules-over-rings-ext](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/071-modules-over-rings-ext.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U232: T20229
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T20229 id = "T20229"
    order = 327
    prerequisites = ["T20227", "T20178"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to factor a semilinear map by extension of scalars and test for isomorphism (`026.isomorphism`). Role: contract. Items: `026.isomorphism`. The exported rows state the mathematics; the entries are in the category file [026-modules-total](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/026-modules-total.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.100: Recover the minimal and characteristic polynomials of an operator as a polynomial module
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `endomorphism-modules.from-endomorphism` ((ℤ², (x,y) ↦ (y,x))) from the public protocol. These obligations support the calculation “Recover the minimal and characteristic polynomials of an operator as a polynomial module”.
Inspect: Compare `api/obligations/endomorphism-modules.from-endomorphism.md` with `tests/scenarios/laws/endomorphism-modules.from-endomorphism/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U233: T20230
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T20230 id = "T20230"
    order = 328
    prerequisites = ["dzackgarza/lean-categories#278:T20399", "dzackgarza/lean-categories#278:T20400", "dzackgarza/lean-categories#278:T20401"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.100. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.100, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U234: T20231
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
Agent: standard
- [ ] T20231 id = "T20231"
    order = 329
    prerequisites = ["T20230"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to recover the minimal and characteristic polynomials of an operator as a polynomial module. Role: contract. Items: `endomorphism-modules.from-endomorphism`, `endomorphism-modules.characteristic-presentation`. The exported rows state the mathematics; the entries are in the category file [endomorphism-modules](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/endomorphism-modules.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.101: Compute the relations and Bézout witnesses of a generated ideal
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `generated-ideals.syzygies` (Syz(x,y) over k[x,y] is generated by (y,−x)) from the public protocol. These obligations support the calculation “Compute the relations and Bézout witnesses of a generated ideal”.
Inspect: Compare `api/obligations/generated-ideals.syzygies.md` with `tests/scenarios/laws/generated-ideals.syzygies/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U235: T20232
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T20232 id = "T20232"
    order = 330
    prerequisites = ["dzackgarza/lean-categories#278:T20403", "dzackgarza/lean-categories#278:T20404"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.101. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.101, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U236: T20233
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1h
Agent: standard
- [ ] T20233 id = "T20233"
    order = 331
    prerequisites = ["T20232", "T20186"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compute the relations and Bézout witnesses of a generated ideal. Role: contract. Items: `generated-ideals.free-cover-map`, `generated-ideals.syzygies`, `generated-ideals.cover-ideal-comparison`, `generated-ideals.sum-product-generators`. The exported rows state the mathematics; the entries are in the category file [generated-ideals](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/generated-ideals.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.102: Check a Gröbner basis and eliminate variables
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `groebner-ideals.buchberger-criterion` (S(x²−y,xy−1)=x−y² for {x²−y,xy−1}, which is nonzero, so this is not a basis) from the public protocol. These obligations support the calculation “Check a Gröbner basis and eliminate variables”.
Inspect: Compare `api/obligations/groebner-ideals.buchberger-criterion.md` with `tests/scenarios/laws/groebner-ideals.buchberger-criterion/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U237: T20234
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T20234 id = "T20234"
    order = 332
    prerequisites = ["dzackgarza/lean-categories#278:T20405"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.102. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.102, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U238: T20235
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T20235 id = "T20235"
    order = 333
    prerequisites = ["T20234", "T20187"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to check a Gröbner basis and eliminate variables. Role: contract. Items: `groebner-ideals.buchberger-criterion`. The exported rows state the mathematics; the entries are in the category file [groebner-ideals](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/groebner-ideals.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.237: Determine which division laws yield gcds and Bézout witnesses in a domain
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `gcd-domains.gcd` (gcd(x²−1,x²−3x+2)=x−1 in ℚ[x]) from the public protocol. These obligations support the calculation “Determine which division laws yield gcds and Bézout witnesses in a domain”.
Inspect: Compare `api/obligations/gcd-domains.gcd.md` with `tests/scenarios/laws/gcd-domains.gcd/example.json`. Check the request, answer and admitted region against the reference implementation. Check `bezout-domains.bezout-identity` (xgcd(12,42)=(6,−3,1)), `euclidean-domains.is-euclidean` (ℤ, K[x], ℤ[i], ℤ[ω] are Euclidean). Run every listed wire scenario.
Acceptance: just test-push

### Unit U285: T28030
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: weaker
- [ ] T28030 id = "T28030"
    order = 334
    prerequisites = ["dzackgarza/lean-categories#278:T20406", "dzackgarza/lean-categories#278:T20407", "dzackgarza/lean-categories#278:T20408", "dzackgarza/lean-categories#278:T20409", "dzackgarza/lean-categories#278:T20410", "dzackgarza/lean-categories#278:T20412", "dzackgarza/lean-categories#278:T20413", "dzackgarza/lean-categories#278:T20414"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.237. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.237, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U239: T20236
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
Agent: standard
- [ ] T20236 id = "T20236"
    order = 335
    prerequisites = ["T28030"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to determine which division laws yield gcds and Bézout witnesses in a domain (`integral-domains.is-integral-domain`). Role: contract. Items: `integral-domains.is-integral-domain`, `integral-domains.associates-and-divisibility-order`, `integral-domains.irreducible-element`. The exported rows state the mathematics; the entries are in the category file [integral-domains](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/integral-domains.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U240: T20237
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
Agent: standard
- [ ] T20237 id = "T20237"
    order = 336
    prerequisites = ["T28030"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to determine which division laws yield gcds and Bézout witnesses in a domain (`gcd-domains.gcd`). Role: contract. Items: `gcd-domains.gcd`, `gcd-domains.content`, `gcd-domains.gcd-of-polynomials`. The exported rows state the mathematics; the entries are in the category file [gcd-domains](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/gcd-domains.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U241: T20238
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
Agent: standard
- [ ] T20238 id = "T20238"
    order = 337
    prerequisites = ["T28030"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to determine which division laws yield gcds and Bézout witnesses in a domain (`bezout-domains.bezout-identity`). Role: contract. Items: `bezout-domains.is-bezout`, `bezout-domains.bezout-identity`. The exported rows state the mathematics; the entries are in the category file [bezout-domains](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/bezout-domains.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U242: T20239
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T20239 id = "T20239"
    order = 338
    prerequisites = ["T28030"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to determine which division laws yield gcds and Bézout witnesses in a domain (`normalized-gcd-domains.normal-form`). Role: contract. Items: `normalized-gcd-domains.normal-form`. The exported rows state the mathematics; the entries are in the category file [normalized-gcd-domains](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/normalized-gcd-domains.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U243: T20240
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T20240 id = "T20240"
    order = 339
    prerequisites = ["T28030"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to determine which division laws yield gcds and Bézout witnesses in a domain (`principal-ideal-domains.is-pid`). Role: contract. Items: `principal-ideal-domains.is-pid`. The exported rows state the mathematics; the entries are in the category file [principal-ideal-domains](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/principal-ideal-domains.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U244: T20241
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T20241 id = "T20241"
    order = 340
    prerequisites = ["T28030"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to determine which division laws yield gcds and Bézout witnesses in a domain (`euclidean-domains.is-euclidean`). Role: contract. Items: `euclidean-domains.is-euclidean`. The exported rows state the mathematics; the entries are in the category file [euclidean-domains](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/euclidean-domains.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.103: Factor elements and polynomials using Euclidean division and unique factorization
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `unique-factorization-domains.polynomial-factorisation` (x⁴+1 is irreducible over ℚ and reducible modulo every prime) from the public protocol. These obligations support the calculation “Factor elements and polynomials using Euclidean division and unique factorization”.
Inspect: Compare `api/obligations/unique-factorization-domains.polynomial-factorisation.md` with `tests/scenarios/laws/unique-factorization-domains.polynomial-factorisation/example.json`. Check the request, answer and admitted region against the reference implementation. Check `euclidean-domains-with-function.function` (δ(3+4i)=25). Run every listed wire scenario.
Acceptance: just test-push

### Unit U245: T20242
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T20242 id = "T20242"
    order = 341
    prerequisites = ["dzackgarza/lean-categories#278:T20415", "dzackgarza/lean-categories#278:T20416"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.103. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.103, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U246: T20243
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
Agent: standard
- [ ] T20243 id = "T20243"
    order = 342
    prerequisites = ["T20242"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to factor elements and polynomials using Euclidean division and unique factorization (`euclidean-domains-with-function.function`). Role: contract. Items: `euclidean-domains-with-function.function`, `euclidean-domains-with-function.division`. The exported rows state the mathematics; the entries are in the category file [euclidean-domains-with-function](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/euclidean-domains-with-function.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U247: T20244
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
Agent: standard
- [ ] T20244 id = "T20244"
    order = 343
    prerequisites = ["T20242"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to factor elements and polynomials using Euclidean division and unique factorization (`unique-factorization-domains.polynomial-factorisation`). Role: contract. Items: `unique-factorization-domains.is-ufd`, `unique-factorization-domains.factorisation`, `unique-factorization-domains.polynomial-factorisation`. The exported rows state the mathematics; the entries are in the category file [unique-factorization-domains](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/unique-factorization-domains.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.239: Construct a splitting field and test whether an extension is Galois
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `023.splitting-field` (x³−2 over ℚ: degree 6) from the public protocol. These obligations support the calculation “Construct a splitting field and test whether an extension is Galois”.
Inspect: Compare `api/obligations/023.splitting-field.md` with `tests/scenarios/laws/023.splitting-field/example.json`. Check the request, answer and admitted region against the reference implementation. Check `023.normal-and-galois` (ℚ(ζ_n)/ℚ is Galois). Run every listed wire scenario.
Acceptance: just test-push

### Unit U286: T28031
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: weaker
- [ ] T28031 id = "T28031"
    order = 344
    prerequisites = ["dzackgarza/lean-categories#278:T20417", "dzackgarza/lean-categories#278:T20418"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.239. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.239, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U248: T20245
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 1.25h
Agent: standard
- [ ] T20245 id = "T20245"
    order = 345
    prerequisites = ["T28031", "T20206"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to construct a splitting field and test whether an extension is Galois. Role: contract. Items: `023.splitting-field`, `023.algebraic-closure`, `023.separable-and-perfect`, `023.normal-and-galois`, `023.inclusion-factor-field`. The exported rows state the mathematics; the entries are in the category file [023-fields](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/023-fields.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.104: Verify prime power decompositions of integers by exact roots and factorization
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `integer-ring.integer-roots` (⌊√10⌋=3 remainder 1; 64=2^6 maximal; −8=(−2)³) from the public protocol. These obligations support the calculation “Verify prime power decompositions of integers by exact roots and factorization”.
Inspect: Compare `api/obligations/integer-ring.integer-roots.md` with `tests/scenarios/laws/integer-ring.integer-roots/example.json`. Check the request, answer and admitted region against the reference implementation. Check `integer-ring.prime-power-test` (81=3⁴), `integer-ring.factorisation-methods` (−360=−2³3²5; B=3 on 91·12: 12 and cofactor 91). Run every listed wire scenario.
Acceptance: just test-push

### Unit U249: T20246
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T20246 id = "T20246"
    order = 346
    prerequisites = ["dzackgarza/lean-categories#278:T20419", "dzackgarza/lean-categories#278:T20420", "dzackgarza/lean-categories#278:T20421"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.104. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.104, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U250: T20247
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
Agent: standard
- [ ] T20247 id = "T20247"
    order = 347
    prerequisites = ["T20246", "T20158"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to verify prime power decompositions of integers by exact roots and factorization (`integer-ring.integer-roots`). Role: contract. Items: `integer-ring.to-euclidean`, `integer-ring.is-prime`, `integer-ring.primes`, `integer-ring.prime-search`, `integer-ring.integer-roots`, `integer-ring.prime-power-test`, `integer-ring.integer-logarithm`, `integer-ring.digits`. The exported rows state the mathematics; the entries are in the category file [integer-ring](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/integer-ring.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

### Unit U251: T20248
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.75h
Agent: standard
- [ ] T20248 id = "T20248"
    order = 348
    prerequisites = ["T20246", "T20247"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to verify prime power decompositions of integers by exact roots and factorization (`integer-ring.factorisation-methods`). Role: contract. Items: `integer-ring.factorisation-methods`, `integer-ring.residue-sets`, `integer-ring.square-guards`. The exported rows state the mathematics; the entries are in the category file [integer-ring](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/integer-ring.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.241: Compute polynomial gcds and recover root multiplicities over a field
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `polynomial-rings.roots-with-multiplicity` (x³−x²−x+1: roots 1 (2), −1 (1)) from the public protocol. These obligations support the calculation “Compute polynomial gcds and recover root multiplicities over a field”.
Inspect: Compare `api/obligations/polynomial-rings.roots-with-multiplicity.md` with `tests/scenarios/laws/polynomial-rings.roots-with-multiplicity/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U288: T28033
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: weaker
- [ ] T28033 id = "T28033"
    order = 349
    prerequisites = ["dzackgarza/lean-categories#278:T20426"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.241. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.241, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U255: T20252
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T20252 id = "T20252"
    order = 350
    prerequisites = ["T28033", "T20209"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compute polynomial gcds and recover root multiplicities over a field. Role: contract. Items: `polynomial-rings.roots-with-multiplicity`. The exported rows state the mathematics; the entries are in the category file [polynomial-rings](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/polynomial-rings.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.231: Compute a Jacobian ideal and the standard monomials of its quotient
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `groebner-ideals.standard-monomials` (For (x²−y,xy−1): {1,x,y}, dimension 3) from the public protocol. These obligations support the calculation “Compute a Jacobian ideal and the standard monomials of its quotient”.
Inspect: Compare `api/obligations/groebner-ideals.standard-monomials.md` with `tests/scenarios/laws/groebner-ideals.standard-monomials/example.json`. Check the request, answer and admitted region against the reference implementation. Run every listed wire scenario.
Acceptance: just test-push

### Unit U283: T28028
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: weaker
- [ ] T28028 id = "T28028"
    order = 351
    prerequisites = ["dzackgarza/lean-categories#278:T20351", "dzackgarza/lean-categories#278:T20352"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.231. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.231, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U210: T20207
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.25h
Agent: standard
- [ ] T20207 id = "T20207"
    order = 352
    prerequisites = ["T28028", "T20235"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to compute a Jacobian ideal and the standard monomials of its quotient. Role: contract. Items: `groebner-ideals.standard-monomials`. The exported rows state the mathematics; the entries are in the category file [groebner-ideals](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/groebner-ideals.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.240: Construct finite fields, compare their embeddings and count points of polynomial functions
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `finite-fields.presentation` (x²+x+1 over F2, x²+1 over F3) from the public protocol. These obligations support the calculation “Construct finite fields, compare their embeddings and count points of polynomial functions”.
Inspect: Compare `api/obligations/finite-fields.presentation.md` with `tests/scenarios/laws/finite-fields.presentation/example.json`. Check the request, answer and admitted region against the reference implementation. Check `finite-fields.embeddings-and-lattice` (F_4→F_16 has 2 embeddings). Run every listed wire scenario.
Acceptance: just test-push

### Unit U287: T28032
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: weaker
- [ ] T28032 id = "T28032"
    order = 353
    prerequisites = ["dzackgarza/lean-categories#278:T20422", "dzackgarza/lean-categories#278:T20423", "dzackgarza/lean-categories#278:T20424"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.240. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.240, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U252: T20249
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 2h
Agent: standard
- [ ] T20249 id = "T20249"
    order = 354
    prerequisites = ["T28032"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to construct finite fields, compare their embeddings and count points of polynomial functions. Role: contract. Items: `finite-fields.existence-and-uniqueness`, `finite-fields.presentation`, `finite-fields.to-finite-sets`, `finite-fields.embeddings-and-lattice`, `finite-fields.multiplicative-generator`, `finite-fields.conway-polynomials`, `finite-fields.discrete-logarithm`, `finite-fields.squares-and-powers`. The exported rows state the mathematics; the entries are in the category file [finite-fields](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/finite-fields.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

## Milestone v2.105: Evaluate quadratic residue symbols on integer inputs
Deliverable: An implementer can determine the request, expected reply and admitted inputs for `integer-ring.legendre-symbol` ((2/7)=1 (3²=2), (3/7)=−1) from the public protocol. These obligations support the calculation “Evaluate quadratic residue symbols on integer inputs”.
Inspect: Compare `api/obligations/integer-ring.legendre-symbol.md` with `tests/scenarios/laws/integer-ring.legendre-symbol/example.json`. Check the request, answer and admitted region against the reference implementation. Check `integer-ring.kronecker-symbol` ((2/15)=1 with 2 no square mod 15; (−4/p)=1 iff p≡1 mod 4). Run every listed wire scenario.
Acceptance: just test-push

### Unit U253: T20250
Paths: lakefile.lean, lake-manifest.json, api/**
Budget: 0.25h
Agent: standard
- [ ] T20250 id = "T20250"
    order = 355
    prerequisites = ["dzackgarza/lean-categories#278:T20425"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Set the formal revision to milestone v2.105. Role: integration. Set the lean-categories revision in `lakefile.lean` and `lake-manifest.json` to the one published by lean-categories 015 v2.105, run `just export-api`, and stage the files that it writes below `api/`. Change nothing else; no other task of the milestone changes a revision. Working rules: [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl."
    acceptance = "`just check-export` exits 0; `just test-commit` exits 0."

### Unit U254: T20251
Paths: api/**, CasContract/**, tests/scenarios/laws/**
Budget: 0.5h
Agent: standard
- [ ] T20251 id = "T20251"
    order = 356
    prerequisites = ["T20250", "T20248"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the wire scenarios and obligations needed to evaluate quadratic residue symbols on integer inputs. Role: contract. Items: `integer-ring.legendre-symbol`, `integer-ring.kronecker-symbol`. The exported rows state the mathematics; the entries are in the category file [integer-ring](https://github.com/dzackgarza/lean-categories/blob/main/specs/012-category-interfaces/items/integer-ring.md). Add each other value form that the rows of these items need and that `CasContract/Value.lean` lacks, with its encoder, decoder and round-trip check, then run `just export-api`. Write in `tests/scenarios/laws/<item id>/` one scenario for the example, one for each law and one for each constructor of each region, with inputs and outputs on the wire. Read `api/obligations/<item id>.md` as a leaf author who has no other source: it begins with the plain sentence of the catalogue, states the meaning of every argument, of the result and of every region with its class of maps, and names the Lean declaration last. A sentence that is missing or wrong is a defect of the row or of the exporter: the sentence of a row is corrected in lean-categories, the exporter here. Working rules: [docs/roles/contract.md](../../docs/roles/contract.md)."
    acceptance = "`just check-export` exits 0; the reference leaf passes every scenario below `tests/scenarios/laws/` of these items; `just test-commit` exits 0."

<!-- itree-task-document:v1:end -->
