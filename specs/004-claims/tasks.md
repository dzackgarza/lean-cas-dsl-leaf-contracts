# Tasks for [claims, regions and coverage](https://github.com/dzackgarza/lean-cas-dsl-leaf-contracts/issues/18)

The tasks below are the authority for the work of this feature. The first list was rendered from the records in [records/](records/), which hold the full text of each task. Boxes and evidence are changed by the workflow only; ids are never reused. The [roadmap](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/roadmap.md) lists the milestones of all versions, and [plan/milestones.tsv](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/plan/milestones.tsv) has one row for each milestone with its title, its features and its task counts. The repository is pushed after the last task of each `## Milestone` section, when `just test-push` has passed, and at no other point.

<!-- itree-task-document:v1:start -->
## Milestone v1.11: Claims, their admission and the part that nobody claims
Deliverable: A program that reads what a leaf claims, refuses an imprecise claim, prints which part of each operation is not covered, and exports for leaf authors the operations, regions and laws.
Inspect: `api/obligations/046.nth.md` states in plain words what the element at a position is, for which sets and maps it is defined, its four laws and the value `RankedFin(9)[8] = 8`; `.lake/build/bin/cas-peer audit --claimed tests/claims/finite.json` shows that the same operation is covered on finite sets, in progress on infinite ones, and that 3 of 22 operations are partly covered.
Acceptance: just test-ci

### Unit 1: T007
Paths: lean-toolchain, lakefile.lean, lake-manifest.json
Budget: 0.5h
- [ ] T007 id = "T007"
    order = 0
    prerequisites = ["dzackgarza/lean-categories#276:T010", "dzackgarza/lean-cas-dsl-leaf-contracts#17:T014"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Pin the published obligations and regions. Role: integration. Agent: weaker. Proves: the contract reads one published revision of the mathematics. Full text: [records/v1.11.md](records/v1.11.md), section T007."
    acceptance = "- `just test`, with all earlier contract tests, exits 0 without a change of another file.\n- `just export-api && git diff --exit-code api/` exits 0."

### Unit 2: T001
Paths: CasContract.lean, CasContract/Vocabulary.lean, CasContract/Claim.lean, CasContract/ClaimTests.lean, peer/Driver.lean, api/manifest.md, api/manifest-3.schema.json, tests/claims/**, tests/contract/test_claims.py, docs/claims.md
Budget: 3.5h
- [ ] T001 id = "T001"
    order = 1
    prerequisites = ["T007"]
    requirements = ["FR-001", "FR-002", "FR-003", "FR-008", "FR-011"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Read a manifest of claims and refuse an imprecise one. Role: contract. Agent: frontier. Proves: a claim can speak only about published operations and published regions. Full text: [records/v1.11.md](records/v1.11.md), section T001."
    acceptance = "- `just test-file CasContract/ClaimTests.lean` exits 0.\n- `uv run --frozen --no-sync pytest -q tests/contract/test_claims.py` exits 0 with at least 18 passed tests.\n- `just test`, with all earlier contract tests, exits 0."

### Unit 3: T002
Paths: CasContract.lean, CasContract/Placement.lean, CasContract/PlacementTests.lean, CasContract/DomainVersions.lean, tools/derive_domain.py, justfile
Budget: 4h
- [ ] T002 id = "T002"
    order = 2
    prerequisites = ["T001"]
    requirements = ["FR-006", "FR-007", "FR-008"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Place an object in a region and select the claim that contains it. Role: contract. Items: `046.product-traversal`, `001.product`. Agent: frontier. Proves: a backend receives only objects of the region that it claims. Full text: [records/v1.11.md](records/v1.11.md), section T002."
    acceptance = "- `just test-file CasContract/PlacementTests.lean` exits 0.\n- `#print axioms CasCatalogue.select_claim_contains` and `#print axioms CasCatalogue.selectCells_claim` in a scratch file print only names among `propext`, `Classical.choice`, `Quot.sound`.\n- `just test` and `just test-commit` exit 0."

### Unit 4: T003
Paths: CasContract.lean, CasContract/Coverage.lean, CasContract/CoverageTests.lean, peer/Audit.lean, peer/Driver.lean, peer/README.md, tests/claims/audit/**, tests/contract/test_coverage.py
Budget: 4h
- [ ] T003 id = "T003"
    order = 3
    prerequisites = ["T002"]
    requirements = ["FR-004", "FR-005", "FR-006"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Compute the residual and print the audit. Role: contract. Items: `046.nth`, `002.cardinality`. Agent: frontier. Proves: what is missing is computed from the claims and not from a run. Full text: [records/v1.11.md](records/v1.11.md), section T003."
    acceptance = "- `just test-file CasContract/CoverageTests.lean` exits 0.\n- `uv run --frozen --no-sync pytest -q tests/contract/test_coverage.py` exits 0.\n- `.lake/build/bin/cas-peer audit tests/claims/finite.json | grep -c 'residual: infinite'` prints `3`.\n- `just test-commit` exits 0."

### Unit 5: T004
Paths: peer/Export.lean, peer/Driver.lean, tools/export_api.py, justfile, api/obligations/**, api/regions/**, api/README.md, tests/contract/test_export.py
Budget: 3h
- [ ] T004 id = "T004"
    order = 4
    prerequisites = ["T003"]
    requirements = ["FR-009"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Export obligations and regions for leaf authors. Role: contract. Agent: frontier. Proves: a leaf author needs no source of lean-categories. Full text: [records/v1.11.md](records/v1.11.md), section T004."
    acceptance = "- `just export-api && git diff --exit-code api/` exits 0 on the committed tree.\n- `uv run --frozen --no-sync pytest -q tests/contract/test_export.py` exits 0.\n- `ls api/obligations | wc -l` prints `31`: 22 obligations with a request, 4 derived ones and 5 constructions without a request.\n- `just test-commit` exits 0."

### Unit 6: T005
Paths: CasContract/Ports/Rankings.lean, CasContract/Ports/RankingsTests.lean, CasContract/Ports/Frames.lean, CasContract/Ports/ModuleActionTests.lean, CasContract/Ports/RingOps.lean, peer/Conform.lean, peer/Driver.lean, peer/README.md, tests/leaves/enumerated_sets.py, tests/claims/reference.json, tests/scenarios/laws/**, tests/contract/test_laws.py, api/**, docs/releases/v1.11.md
Budget: 4h
- [ ] T005 id = "T005"
    order = 5
    prerequisites = ["T004"]
    requirements = ["FR-009", "FR-010"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Test claims by scenarios of the laws and publish the claim language. Role: contract. Items: `046.nth`, `046.rank`, `046.initial-segment`, `046.product-traversal`, `054.coordinates`, `025.from-action`, `002.cardinality`. Agent: frontier. Proves: a leaf is checked exactly on the part that it claims. Full text: [records/v1.11.md](records/v1.11.md), section T005."
    acceptance = "- `uv run --frozen --no-sync pytest -q tests/contract/test_laws.py` exits 0.\n- `.lake/build/bin/cas-peer run --manifest tests/claims/reference.json tests/scenarios/laws | grep -vcE '^(ok|skipped \\(unclaimed\\)) '` prints `0`.\n- `just export-api && git diff --exit-code api/` exits 0 on the committed tree.\n- `just test-push` exits 0 on the outgoing commits, and `just test-ci` exits 0."

## Milestone v1.12: Parallel functors are shown to the leaf author, who answers what is open
Deliverable: One page for each category that shows every pair of parallel functors with its meaning and its answer, a manifest field in which the author of a leaf answers the open pairs, and two requests that name the functor by which an object is regarded as an object of another category.
Inspect: `api/routes/cat.associative_algebras.txt` shows the two modules of an algebra A over R, the module over R and the module over A, with what each does to an algebra and to a homomorphism, and the three possible answers; `.lake/build/bin/cas-peer manifest tests/claims/refused/E13.json` prints `E13 answers: pair pair.associative_algebras.modules_total of cat.associative_algebras has no answer`; in `tests/scenarios/laws/010.op/ring-additive.json` and `ring-multiplicative.json` the operation of 2 and 3 in ℤ/6 is 5 for one functor and 0 for the other.
Acceptance: just test-ci

### Unit 7: T008
Paths: lean-toolchain, lakefile.lean, lake-manifest.json, api/**
Budget: 0.5h
- [ ] T008 id = "T008"
    order = 6
    prerequisites = ["T005", "dzackgarza/lean-categories#276:T011"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Pin the published answers for parallel functors. Role: integration. Agent: weaker. Proves: the pages and the refusals are made from one published revision. Full text: [records/v1.12.md](records/v1.12.md), section T008."
    acceptance = "- `just test`, with all earlier contract tests, exits 0. The numbers of the audit that `tests/contract/test_coverage.py` counts are now 24 obligations and 68 cells.\n- `grep -c 'cat.associative_algebras' api/obligations/075.forget-to-modules.md` prints a number that is at least 1."

### Unit 8: T006
Paths: CasContract/Ports/RingOps.lean, CasContract/Ports/RingOpsTests.lean, CasContract/Ports/AlgebraOps.lean, CasContract/Ports/AlgebraOpsTests.lean, CasContract.lean, CasContract/Placement.lean, python/cas_port.py, tests/leaves/rings.py, tests/claims/reference.json, tests/scenarios/laws/010.op/**, tests/scenarios/laws/075.forget-to-modules/**, tests/contract/test_route_requests.py, api/**, docs/claims.md
Budget: 3.5h
- [ ] T006 id = "T006"
    order = 7
    prerequisites = ["T008"]
    requirements = ["FR-009", "FR-012"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Name the functor in a request. Role: contract. Items: `010.op`, `020.additive-group`, `020.multiplicative-monoid`, `075.forget-to-modules`. Agent: frontier. Proves: a request that depends on one of two functors says which one is meant. Full text: [records/v1.12.md](records/v1.12.md), section T006."
    acceptance = "- `uv run --frozen --no-sync pytest -q tests/contract/test_route_requests.py tests/contract/test_laws.py` exits 0.\n- `just test-file CasContract/Ports/RingOpsTests.lean` and `just test-file CasContract/Ports/AlgebraOpsTests.lean` exit 0.\n- `just export-api && git diff --exit-code api/` exits 0 on the committed tree."

### Unit 9: T009
Paths: CasContract/Vocabulary.lean, CasContract/Claim.lean, CasContract/ClaimTests.lean, peer/Export.lean, peer/Audit.lean, tools/export_api.py, api/**, docs/claims.md, tests/claims/**, tests/contract/test_claims.py, tests/contract/test_answers.py, tests/contract/test_export.py, docs/releases/v1.12.md
Budget: 4h
- [ ] T009 id = "T009"
    order = 8
    prerequisites = ["T006"]
    requirements = ["FR-009", "FR-013", "FR-014"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Show every pair of routes and admit the answers of a leaf. Role: contract. Items: `075.forget-to-modules`, `026.regular-section`, `075.additive-group-cell`. Agent: frontier. Proves: an author who offers a category has seen every pair of routes from it and has answered each open one. Full text: [records/v1.12.md](records/v1.12.md), section T009."
    acceptance = "- `uv run --frozen --no-sync pytest -q tests/contract/test_answers.py tests/contract/test_claims.py tests/contract/test_export.py` exits 0.\n- `just test-file CasContract/ClaimTests.lean` exits 0.\n- `tail -1 api/routes/cat.associative_algebras.txt | grep -c 'open 1$'` prints `1`, and `grep -c 'rc.rings.monoids#' api/routes/cat.rings.txt` prints a number that is at least 2.\n- `just export-api && git diff --exit-code api/` exits 0 on the committed tree.\n- `just test-push` exits 0 on the outgoing commits, and `just test-ci` exits 0."

<!-- itree-task-document:v1:end -->
