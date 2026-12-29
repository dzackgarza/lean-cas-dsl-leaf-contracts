# Tasks for ports of the enumeration slice [dzackgarza/lean-cas-dsl-leaf-contracts#17](https://github.com/dzackgarza/lean-cas-dsl-leaf-contracts/issues/17)
<!-- GENERATED FROM plan.json — DO NOT EDIT -->

- **Feature:** `003-slice-ports`
- **Workflow:** `owner-sdd`

<!-- itree-task-document:v1:start -->
## Milestone v1.6: Find an element by position and recover its position
Deliverable: A backend author can implement the enumeration of ℤ, of the standard finite sets and of their finite powers from the exported requests and scenarios alone.
Inspect: the section "Positions in enumerated sets" of `api/wire-examples.md` states the order of the pairs of integers, with (0, 0), (0, −1), (−1, 0), (0, 1), (−1, −1) at the positions 0 to 4; `.lake/build/bin/cas-peer run tests/scenarios/rankings/infinite-powers.json -- .lake/build/bin/cas-peer serve tests/scenarios/rankings/infinite-powers.json` prints the same requests and answers. A reader can judge whether this is the order that was asked for.
Acceptance: just test-ci

### Unit U01: T012
Paths: lean-toolchain, lakefile.lean, lake-manifest.json, api/declared-ports.json, api/extension-ports.json
Budget: 1h
Agent: weaker
- [ ] T012 id = "T012"
    order = 0
    prerequisites = ["dzackgarza/lean-cas-dsl-leaf-contracts#16:T010", "dzackgarza/lean-categories#275:T008"]
    requirements = ["FR-004"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Pin the published enumerated sets. Role: integration. Agent: weaker. Proves: both tasks of this milestone read one published revision of the mathematics. Full text: [records/v1.6.md](records/v1.6.md), section T012."
    acceptance = "- `just test-push` exits 0.\n- `lake env lean --version` prints a line with the version number of `lean-toolchain`."

### Unit U02: T001
Paths: CasContract.lean, CasContract/Value.lean, CasContract/ValueTests.lean, CasContract/Port.lean, python/cas_value.py, python/cas_session.py, python/cas_port.py, peer/Driver.lean, peer/README.md, api/wire-examples.md, tests/scenarios/values/**, tests/contract/test_values.py
Budget: 3h
Agent: frontier
- [ ] T001 id = "T001"
    order = 1
    prerequisites = ["T012"]
    requirements = ["FR-001", "FR-002", "FR-005", "FR-008"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Fix one wire form for each exact value and describe inputs. Role: contract. Agent: frontier. Proves: equal values have equal wire forms, whichever engine produced them. Full text: [records/v1.6.md](records/v1.6.md), section T001."
    acceptance = "- `just test-file CasContract/ValueTests.lean` exits 0.\n- `uv run --frozen --no-sync pytest -q tests/contract/test_values.py` prints `5 passed`.\n- `just test`, with all earlier contract tests, exits 0."

### Unit U03: T002
Paths: CasContract.lean, CasContract/Ports/Rankings.lean, CasContract/Ports/RankingsTests.lean, api/**, tests/scenarios/rankings/**, tests/contract/test_rankings.py, docs/releases/v1.6.md
Budget: 3h
Agent: frontier
- [ ] T002 id = "T002"
    order = 2
    prerequisites = ["T001"]
    requirements = ["FR-003", "FR-004", "FR-005", "FR-007"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Declare the two requests of enumerated sets with proved scenario values. Role: contract. Items: `046.enumeration`, `046.nth`, `046.rank`, `046.integers-traversal`, `046.product-traversal`, `046.initial-segment`. Agent: frontier. Proves: the traversal of a finite power is reached through two requests that belong to enumerated sets. Full text: [records/v1.6.md](records/v1.6.md), section T002."
    acceptance = "- `just test-file CasContract/Ports/RankingsTests.lean` exits 0.\n- `uv run --frozen --no-sync pytest -q tests/contract/test_rankings.py` prints `6 passed`.\n- `just check-export` exits 0.\n- The acceptance recipe of the milestone, `just test-ci`, exits 0."

## Milestone v1.8: Compute with vectors in a chosen basis and scalar action
Deliverable: A backend author can use the exported ports to recover vectors from coordinates in a chosen basis of Rⁿ, perform the ring operations on ℤ and power rings, and apply the specified scalar action on the module.
Inspect: the section "Coordinates and ring operations" of `api/wire-examples.md` shows for the basis b_i = e_{σ(i)} of ℤ³ with σ = (1, 2, 0) that the coordinates (5, 6, 7) give the vector (7, 5, 6), and for two actions of ℤ² on the group ℤ² the products (2, 3) • (5, 7) = (3, 21) and (10, 21); the scenarios with these values pass between `cas-peer run` and `cas-peer serve`.
Acceptance: just test-ci

### Unit U04: T013
Paths: lean-toolchain, lakefile.lean, lake-manifest.json, api/declared-ports.json, api/extension-ports.json
Budget: 1h
Agent: weaker
- [ ] T013 id = "T013"
    order = 3
    prerequisites = ["T002", "dzackgarza/lean-categories#275:T017"]
    requirements = ["FR-004"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Pin the published frames, power rings and actions. Role: integration. Agent: weaker. Proves: the tasks of this milestone read one published revision of the mathematics. Full text: [records/v1.8.md](records/v1.8.md), section T013."
    acceptance = "- `just test-push` exits 0.\n- `uv run --frozen --no-sync pytest -q tests/contract/test_rankings.py` exits 0; the scenarios of v1.6 are unchanged."

### Unit U05: T003
Paths: CasContract.lean, CasContract/Ports/Frames.lean, CasContract/Ports/RingOps.lean, api/**, tests/scenarios/frames/**, tests/contract/test_frames.py, docs/releases/v1.8.md
Budget: 4h
Agent: frontier
- [ ] T003 id = "T003"
    order = 4
    prerequisites = ["T013"]
    requirements = []
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Declare the ports of the frame comparison and of ring operations. Role: contract. Items: `054.coordinates`, `056.coordinates`, `022.function-ring`, `022.limit`. Agent: frontier. Proves: the module interface has two coordinate maps and no request about positions. Full text: [records/v1.8.md](records/v1.8.md), section T003."
    acceptance = "- `uv run --frozen --no-sync pytest -q tests/contract/test_frames.py` exits 0 with at least 6 passed tests.\n- `just check-export` exits 0.\n- `grep -ciE 'position|rank|enumerat|index_of' CasContract/Ports/RingOps.lean` prints `0`."

### Unit U06: T014
Paths: CasContract.lean, CasContract/Ports/ModuleAction.lean, CasContract/Ports/ModuleActionTests.lean, api/**, tests/scenarios/frames/module-action.json, tests/contract/test_frames.py, docs/releases/v1.8.md
Budget: 3h
Agent: frontier
- [ ] T014 id = "T014"
    order = 5
    prerequisites = ["T003"]
    requirements = ["FR-001", "FR-004", "FR-005", "FR-010"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Declare the scalar multiplication of a module that is given by an action. Role: contract. Items: `025.from-action`. Agent: frontier. Proves: a module over a ring is determined by the group and the action, and both are sent. Full text: [records/v1.8.md](records/v1.8.md), section T014."
    acceptance = "- `just test-file CasContract/Ports/ModuleActionTests.lean` exits 0.\n- `uv run --frozen --no-sync pytest -q tests/contract/test_frames.py` exits 0 with at least 7 passed tests.\n- `just check-export` exits 0.\n- The acceptance recipe of the milestone, `just test-ci`, exits 0."

## Milestone v1.14: Reuse returned values in later requests and across backends
Deliverable: A caller can pass a polynomial or a function of finite support by its canonical coefficients and reuse a returned map by reference while its owner is live. Another backend receives the public graph of a finite map. Failure or loss cannot revive an expired reference.
Inspect: In `api/wire-examples.md`, position 5 gives −1 − x over ℤ and 1 + x² over ℤ/2. Compare the two formulas and the one-element exception in `api/regions/cat.enumeration_preserving_sets.txt`. Follow the map 0 ↦ 0, 1 ↦ 2 from Fin 2 to Fin 3 in `api/README.md`. Run `uv run --frozen --no-sync pytest -q tests/contract/test_core_transport.py -k 'returned_maps or transfer'` and check that the receiving backend sees the values only.
Acceptance: just test-ci

### Unit U07: T020
Paths: lean-toolchain, lakefile.lean, lake-manifest.json, api/**, tests/claims/**, tests/contract/test_answers.py, tests/contract/test_export.py, docs/claims.md
Budget: 1h
Agent: weaker
- [ ] T020 id = "T020"
    order = 6
    prerequisites = ["dzackgarza/lean-cas-dsl-leaf-contracts#18:T009", "dzackgarza/lean-categories#276:T016"]
    requirements = []
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Pin the published enumeration of functions and the answered pair of routes. Role: integration. Items: `046.finite-support-traversal`, `075.forget-to-modules`. Agent: weaker. Proves: an answer that was given in a manifest is now read from the publication. Full text: [records/v1.14.md](records/v1.14.md), section T020."
    acceptance = "- `uv run --frozen --no-sync pytest -q tests/contract` exits 0.\n- `cat api/routes/*.txt | grep -c 'open [1-9]'` prints `0`.\n- `.lake/build/bin/cas-peer manifest tests/claims/refused/E14-distinct.json` prints the message of the table and exits 1.\n- `.lake/build/bin/cas-peer audit tests/claims/finite.json | tail -1 | grep -c 'obligations 24 '` prints `1`: the milestone publishes no new obligation."

### Unit U08: T011
Paths: CasContract/Value.lean, CasContract/Ports/Frames.lean, CasContract/Ports/Rankings.lean, CasContract/Placement.lean, CasContract/PlacementTests.lean, tests/leaves/enumerated_sets.py, tests/claims/reference.json, api/**, tests/contract/test_values.py, tests/contract/test_frames.py, tests/contract/test_rankings.py, tests/scenarios/frames/**, tests/scenarios/laws/046.nth/**, tests/scenarios/laws/046.rank/**, tests/scenarios/laws/046.initial-segment/**, docs/releases/v1.14.md
Budget: 4h
Agent: frontier
- [ ] T011 id = "T011"
    order = 7
    prerequisites = ["T020"]
    requirements = []
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Add the value form for finite support and the polynomial ports. Role: contract. Items: `001.finitely-supported-functions`, `046.finite-support-traversal`, `053.from-basis`, `053.coordinates`. Agent: frontier. Proves: an infinite basis needs one new value form and no new kind of request. Full text: [records/v1.14.md](records/v1.14.md), section T011."
    acceptance = "- `uv run --frozen --no-sync pytest -q tests/contract/test_values.py -k finsupp` prints a last line that begins with `4 passed`.\n- `uv run --frozen --no-sync pytest -q tests/contract/test_frames.py tests/contract/test_rankings.py tests/contract/test_laws.py` exits 0.\n- `just test-file CasContract/PlacementTests.lean` exits 0.\n- `just check-export` exits 0.\n- `just test-push` exits 0 on the outgoing commits, and the acceptance recipe of the milestone, `just test-ci`, exits 0."

### Unit U09: T021
Paths: CasContract/Managed.lean, CasContract/Transfer.lean, CasContract.lean, python/cas_session.py, tests/contract/test_core_transport.py, tests/scenarios/core/**, api/README.md
Budget: 3h
Agent: frontier
- [ ] T021 id = "T021"
    order = 8
    prerequisites = ["dzackgarza/lean-cas-dsl-leaf-contracts#16:T002", "dzackgarza/lean-cas-dsl-leaf-contracts#16:T007", "dzackgarza/lean-cas-dsl-leaf-contracts#16:T010", "T011"]
    requirements = ["FR-101", "FR-102", "FR-103"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Fix lifetime, atomic failure and transfer of returned values. Role: contract. Items: `001.map`, `001.evaluate`, `001.product`, `001.coproduct`. Agent: frontier. Proves: a returned value can be used later, is never revived after a loss, and crosses backends only by its public description. Full text: [the original record](../002-core-functorial-transport/records/v1.15.md), section T003. This is the original issue #16 T003 obligation, moved here as T021."
    acceptance = "- `uv run --frozen --no-sync pytest -q tests/contract/test_core_transport.py` exits 0.\n- `grep -nEi 'sage|gap' CasContract/Managed.lean CasContract/Transfer.lean` prints nothing.\n- `just test-push` exits 0 on the outgoing commits, and `just test-ci` exits 0."

<!-- itree-task-document:v1:end -->
