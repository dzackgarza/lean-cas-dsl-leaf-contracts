# Tasks for [ports of the enumeration slice](https://github.com/dzackgarza/lean-cas-dsl-leaf-contracts/issues/17)

The tasks below are the authority for the work of this feature. The first list was rendered from the records in [records/](records/), which hold the full text of each task. Boxes and evidence are changed by the workflow only; ids are never reused. The [roadmap](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/roadmap.md) lists the milestones of all versions, and [plan/milestones.tsv](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/plan/milestones.tsv) has one row for each milestone with its title, its features and its task counts. The repository is pushed after the last task of each `## Milestone` section, when `just test-push` has passed, and at no other point.

<!-- itree-task-document:v1:start -->
## Milestone v1.6: Requests for the element at a position and the position of an element
Deliverable: A backend author can implement the enumeration of ℤ, of the standard finite sets and of their finite powers from the exported requests and scenarios alone.
Inspect: the section "Positions in enumerated sets" of `api/wire-examples.md` states the order of the pairs of integers, with (0, 0), (0, −1), (−1, 0), (0, 1), (−1, −1) at the positions 0 to 4; `.lake/build/bin/cas-peer run tests/scenarios/rankings/infinite-powers.json -- .lake/build/bin/cas-peer serve tests/scenarios/rankings/infinite-powers.json` prints the same requests and answers. A reader can judge whether this is the order that was asked for.
Acceptance: just test-ci

### Unit 1: T012
Paths: lean-toolchain, lakefile.lean, lake-manifest.json, api/declared-ports.json
Budget: 1h
- [ ] T012 id = "T012"
    order = 0
    prerequisites = ["dzackgarza/lean-cas-dsl-leaf-contracts#16:T010", "dzackgarza/lean-categories#275:T008"]
    requirements = ["FR-004"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Pin the published enumerated sets. Role: integration. Agent: weaker. Proves: both tasks of this milestone read one published revision of the mathematics. Full text: [records/v1.6.md](records/v1.6.md), section T012."
    acceptance = "- `just test-push` exits 0.\n- `lake env lean --version` prints a line with the version number of `lean-toolchain`."

### Unit 2: T001
Paths: CasContract.lean, CasContract/Value.lean, CasContract/ValueTests.lean, CasContract/Port.lean, python/cas_value.py, python/cas_session.py, python/cas_port.py, peer/Driver.lean, peer/README.md, api/wire-examples.md, tests/scenarios/values/**, tests/contract/test_values.py
Budget: 3h
- [ ] T001 id = "T001"
    order = 1
    prerequisites = ["T012"]
    requirements = ["FR-001", "FR-002", "FR-005", "FR-008"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Fix one wire form for each exact value and describe inputs. Role: contract. Agent: frontier. Proves: equal values have equal wire forms, whichever engine produced them. Full text: [records/v1.6.md](records/v1.6.md), section T001."
    acceptance = "- `just test-file CasContract/ValueTests.lean` exits 0.\n- `uv run --frozen --no-sync pytest -q tests/contract/test_values.py` prints `5 passed`.\n- `just test`, with all earlier contract tests, exits 0."

### Unit 3: T002
Paths: CasContract.lean, CasContract/Ports/Rankings.lean, CasContract/Ports/RankingsTests.lean, api/**, tests/scenarios/rankings/**, tests/contract/test_rankings.py, docs/releases/v1.6.md
Budget: 3h
- [ ] T002 id = "T002"
    order = 2
    prerequisites = ["T001"]
    requirements = ["FR-003", "FR-004", "FR-005", "FR-007"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Declare the two requests of enumerated sets with proved scenario values. Role: contract. Items: `046.enumeration`, `046.nth`, `046.rank`, `046.integers-traversal`, `046.product-traversal`, `046.initial-segment`. Agent: frontier. Proves: the traversal of a finite power is reached through two requests that belong to enumerated sets. Full text: [records/v1.6.md](records/v1.6.md), section T002."
    acceptance = "- `just test-file CasContract/Ports/RankingsTests.lean` exits 0.\n- `uv run --frozen --no-sync pytest -q tests/contract/test_rankings.py` prints `6 passed`.\n- `just export-api && git diff --exit-code api/` exits 0 on the committed tree.\n- The acceptance recipe of the milestone, `just test-ci`, exits 0."

## Milestone v1.8: Ports for coordinates in a chosen basis and for ring operations
Deliverable: A backend author can implement coordinates in a chosen basis of Rⁿ, the operations of ℤ and of a power ring, and the scalar multiplication of a module that is given by an action, from the exported ports and scenarios alone.
Inspect: the section "Coordinates and ring operations" of `api/wire-examples.md` shows for the basis b_i = e_{σ(i)} of ℤ³ with σ = (1, 2, 0) that the coordinates (5, 6, 7) give the vector (7, 5, 6), and for two actions of ℤ² on the group ℤ² the products (2, 3) • (5, 7) = (3, 21) and (10, 21); the scenarios with these values pass between `cas-peer run` and `cas-peer serve`.
Acceptance: just test-ci

### Unit 4: T013
Paths: lean-toolchain, lakefile.lean, lake-manifest.json, api/declared-ports.json
Budget: 1h
- [ ] T013 id = "T013"
    order = 3
    prerequisites = ["T002", "dzackgarza/lean-categories#275:T017"]
    requirements = ["FR-004"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Pin the published frames, power rings and actions. Role: integration. Agent: weaker. Proves: the tasks of this milestone read one published revision of the mathematics. Full text: [records/v1.8.md](records/v1.8.md), section T013."
    acceptance = "- `just test-push` exits 0.\n- `uv run --frozen --no-sync pytest -q tests/contract/test_rankings.py` exits 0; the scenarios of v1.6 are unchanged."

### Unit 5: T003
Paths: CasContract.lean, CasContract/Ports/Frames.lean, CasContract/Ports/RingOps.lean, api/**, tests/scenarios/frames/**, tests/contract/test_frames.py, docs/releases/v1.8.md
Budget: 4h
- [ ] T003 id = "T003"
    order = 4
    prerequisites = ["T013"]
    requirements = []
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Declare the ports of the frame comparison and of ring operations. Role: contract. Items: `054.coordinates`, `056.coordinates`, `022.function-ring`, `022.limit`. Agent: frontier. Proves: the module interface has two coordinate maps and no request about positions. Full text: [records/v1.8.md](records/v1.8.md), section T003."
    acceptance = "- `uv run --frozen --no-sync pytest -q tests/contract/test_frames.py` exits 0 with at least 6 passed tests.\n- `just export-api && git diff --exit-code api/` exits 0 on the committed tree.\n- `grep -ciE 'position|rank|enumerat|index_of' CasContract/Ports/RingOps.lean` prints `0`."

### Unit 6: T014
Paths: CasContract.lean, CasContract/Ports/ModuleAction.lean, CasContract/Ports/ModuleActionTests.lean, api/**, tests/scenarios/frames/module-action.json, tests/contract/test_frames.py, docs/releases/v1.8.md
Budget: 3h
- [ ] T014 id = "T014"
    order = 5
    prerequisites = ["T003"]
    requirements = ["FR-001", "FR-004", "FR-005", "FR-010"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Declare the scalar multiplication of a module that is given by an action. Role: contract. Items: `025.from-action`. Agent: frontier. Proves: a module over a ring is determined by the group and the action, and both are sent. Full text: [records/v1.8.md](records/v1.8.md), section T014."
    acceptance = "- `just test-file CasContract/Ports/ModuleActionTests.lean` exits 0.\n- `uv run --frozen --no-sync pytest -q tests/contract/test_frames.py` exits 0 with at least 7 passed tests.\n- `just export-api && git diff --exit-code api/` exits 0 on the committed tree.\n- The acceptance recipe of the milestone, `just test-ci`, exits 0."

## Milestone v1.14: Values with finite support and the ports of ℤ[x] and 𝔽₂[x]
Deliverable: The contract exchanges functions of finite support, such as the coefficients of a polynomial, in one normal form, and has scenarios for their enumeration, with values in an infinite and in a finite set, and for coordinates in an infinite basis.
Inspect: The section "Functions of finite support" of `api/wire-examples.md` shows the polynomials -1 - x over ℤ and 1 + x² over ℤ/2, both at position 5, with the two formulas; `api/regions/cat.enumeration_preserving_sets.txt` says that the set of these functions is finite only if there is one value.
Acceptance: just test-ci

### Unit 7: T020
Paths: lean-toolchain, lakefile.lean, lake-manifest.json, api/**, tests/claims/**, tests/contract/test_answers.py, tests/contract/test_export.py, docs/claims.md
Budget: 1h
- [ ] T020 id = "T020"
    order = 6
    prerequisites = ["dzackgarza/lean-cas-dsl-leaf-contracts#18:T009", "dzackgarza/lean-categories#276:T016"]
    requirements = []
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Pin the published enumeration of functions and the answered pair of routes. Role: integration. Items: `046.finite-support-traversal`, `075.forget-to-modules`. Agent: weaker. Proves: an answer that was given in a manifest is now read from the publication. Full text: [records/v1.14.md](records/v1.14.md), section T020."
    acceptance = "- `uv run --frozen --no-sync pytest -q tests/contract` exits 0.\n- `cat api/routes/*.txt | grep -c 'open [1-9]'` prints `0`.\n- `.lake/build/bin/cas-peer manifest tests/claims/refused/E14-distinct.json` prints the message of the table and exits 1.\n- `.lake/build/bin/cas-peer audit tests/claims/finite.json | tail -1 | grep -c 'obligations 24 '` prints `1`: the milestone publishes no new obligation."

### Unit 8: T011
Paths: CasContract/Value.lean, CasContract/Ports/Frames.lean, CasContract/Ports/Rankings.lean, CasContract/Placement.lean, CasContract/PlacementTests.lean, tests/leaves/enumerated_sets.py, tests/claims/reference.json, api/**, tests/contract/test_values.py, tests/contract/test_frames.py, tests/contract/test_rankings.py, tests/scenarios/frames/**, tests/scenarios/laws/046.nth/**, tests/scenarios/laws/046.rank/**, tests/scenarios/laws/046.initial-segment/**, docs/releases/v1.14.md
Budget: 4h
- [ ] T011 id = "T011"
    order = 7
    prerequisites = ["T020"]
    requirements = []
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Add the value form for finite support and the polynomial ports. Role: contract. Items: `001.finitely-supported-functions`, `046.finite-support-traversal`, `053.from-basis`, `053.coordinates`. Agent: frontier. Proves: an infinite basis needs one new value form and no new kind of request. Full text: [records/v1.14.md](records/v1.14.md), section T011."
    acceptance = "- `uv run --frozen --no-sync pytest -q tests/contract/test_values.py -k finsupp` prints a last line that begins with `4 passed`.\n- `uv run --frozen --no-sync pytest -q tests/contract/test_frames.py tests/contract/test_rankings.py tests/contract/test_laws.py` exits 0.\n- `just test-file CasContract/PlacementTests.lean` exits 0.\n- `just export-api && git diff --exit-code api/` exits 0 on the committed tree.\n- `just test-push` exits 0 on the outgoing commits, and the acceptance recipe of the milestone, `just test-ci`, exits 0."

## Milestone v1.17: Requests for the ranked rationals
Deliverable: Conformance scenarios for the traversal of ℚ and for vectors over ℚ, with values computed from the published definitions.
Inspect: `api/wire-examples.md` shows the frame that asks for the rational at position 24 and its answer 3/2; `uv run --frozen --no-sync pytest -q tests/contract/test_rankings.py -k rationals` prints only passed tests.
Acceptance: just test-ci

### Unit 9: T004
Paths: CasContract/Ports/Rankings.lean, api/**, tests/leaves/enumerated_sets.py, tests/scenarios/laws/**, tests/contract/test_rankings.py, docs/releases/v1.17-rationals.md
Budget: 2h
- [ ] T004 id = "T004"
    order = 8
    prerequisites = ["T011", "dzackgarza/lean-cas-dsl-leaf-contracts#16:T005"]
    requirements = []
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Admit rationals in the ranking and coordinate requests. Role: contract. Items: `046.rationals-traversal`, `046.nth`, `046.rank`, `054.coordinates`. Agent: weaker. Proves: a new enumerated object uses the existing requests and the existing value forms. Full text: [records/v1.17.md](records/v1.17.md), section T004."
    acceptance = "- `uv run --frozen --no-sync pytest -q tests/contract/test_rankings.py -k rationals` exits 0 with at least 3 passed tests.\n- `just export-api && git diff --exit-code api/` exits 0 on the committed tree.\n- `.lake/build/bin/cas-peer run --manifest tests/claims/reference.json tests/scenarios/laws | grep -c '^failed'` prints `0`.\n- `git diff --name-only HEAD~1 -- CasContract/` prints only `CasContract/Ports/Rankings.lean`.\n- `just test-push` exits 0 on the outgoing commits, and `just test-ci` exits 0."

<!-- itree-task-document:v1:end -->
