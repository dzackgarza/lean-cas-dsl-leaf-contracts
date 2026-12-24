# Tasks for [sets with injective maps, contract part](https://github.com/dzackgarza/lean-cas-dsl-leaf-contracts/issues/19)

The tasks below are the authority for the work of this feature. The first list was rendered from the records in [records/](records/), which hold the full text of each task. Boxes and evidence are changed by the workflow only; ids are never reused. The [roadmap](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/roadmap.md) lists the milestones of all versions, and [plan/milestones.tsv](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/plan/milestones.tsv) has one row for each milestone with its title, its features and its task counts. The repository is pushed after the last task of each `## Milestone` section, when `just test-push` has passed, and at no other point.

<!-- itree-task-document:v1:start -->
## Milestone v1.19: The interface of sets with injective maps
Deliverable: A published revision whose generated interface contains the category of sets and injective maps, with scenarios for every law of its four requests, and the document of the contract role, checked against the finished tools.
Inspect: open `api/obligations/087.k-subsets.md`; it begins with the sentence of the catalogue, X ↦ the set of subsets of X with k elements, then has the laws, the finite and the infinite region with an example of each, and the form of the request; the name in the formal library stands at its end. Open `tests/scenarios/laws/087.k-subsets/maps.json`: the image of {0, 1} under 0 ↦ 2, 1 ↦ 0, 2 ↦ 3 is {0, 2}.
Acceptance: just test-ci

### Unit 1: T002
Paths: docs/roles/contract.md, AGENTS.md
Budget: 1h
- [ ] T002 id = "T002"
    order = 0
    prerequisites = ["dzackgarza/lean-cas-dsl-leaf-contracts#16:T009"]
    requirements = ["FR-006"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Run the commands of the contract role document. Role: integration. Agent: weaker. Proves: a new author can work in this repository from one document. Full text: [records/v1.19.md](records/v1.19.md), section T002."
    acceptance = "- `test \"$(wc -l < docs/roles/contract.md)\" -lt 150` exits 0.\n- The commit message lists every command of the table with its first output line.\n- `just test-commit` exits 0."

### Unit 2: T003
Paths: lean-toolchain, lakefile.lean, lake-manifest.json, api/**
Budget: 0.5h
- [ ] T003 id = "T003"
    order = 1
    prerequisites = ["T002", "dzackgarza/lean-categories#277:T006"]
    requirements = ["FR-001", "FR-002", "FR-003", "FR-005", "SC-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Pin the revision with sets and injective maps and export it. Role: integration. Items: `087.injection`, `087.to-sets`, `087.core-inclusion`, `087.disjoint-union`, `087.core-triangle`, `087.cardinality`, `087.cardinality-triangle`, `087.k-subsets`, `087.k-subsets-inclusion`, `087.two-subsets-comparison`, `087.partial-inverse`, `087.count-injections`. Agent: weaker. Proves: a new category enters the interface by a pin and the unchanged export. Full text: [records/v1.19.md](records/v1.19.md), section T003."
    acceptance = "- `ls api/obligations/087.*.md | wc -l` prints `9`.\n- `just export-api && git diff --exit-code api/` exits 0 on the committed tree.\n- `git diff --name-only HEAD~1 -- CasContract peer python tools | wc -l` prints `0`.\n- `cas-peer audit leaves.json`, with the manifest of the revision in `tests/leaves.pin`, exits 0. It has a block for each of `087.injection`, `087.k-subsets`, `087.k-subsets-inclusion` and `087.partial-inverse`, in which the finite and the infinite region are `open`.\n- `just test-commit` exits 0."

### Unit 3: T001
Paths: tests/scenarios/laws/087.*/*.json, tests/contract/test_mono_sets.py, docs/releases/v1.19.md
Budget: 2h
- [ ] T001 id = "T001"
    order = 2
    prerequisites = ["T003"]
    requirements = ["FR-001", "FR-002", "FR-003", "FR-004", "FR-005", "SC-001", "SC-002"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Compare the interface with the catalogue and write the scenarios of its laws. Role: contract. Items: `087.injection`, `087.to-sets`, `087.core-inclusion`, `087.disjoint-union`, `087.core-triangle`, `087.cardinality`, `087.cardinality-triangle`, `087.k-subsets`, `087.k-subsets-inclusion`, `087.two-subsets-comparison`, `087.partial-inverse`, `087.count-injections`. Agent: weaker. Proves: a new category reaches the author of a leaf by an export. Full text: [records/v1.19.md](records/v1.19.md), section T001."
    acceptance = "- `ls tests/scenarios/laws/087.*/*.json | wc -l` prints `12`.\n- `git diff --name-only HEAD~1 -- api | wc -l` prints `0`.\n- `git diff --name-only <commit of 002 T009> -- CasContract peer python tools` prints nothing. This is a check of this task and no test, because later features change these directories.\n- `uv run --frozen --no-sync pytest -q tests/contract/test_mono_sets.py` ends with `3 passed`.\n- `just test-push` exits 0 on the outgoing commits, and `just test-ci` exits 0."

<!-- itree-task-document:v1:end -->
