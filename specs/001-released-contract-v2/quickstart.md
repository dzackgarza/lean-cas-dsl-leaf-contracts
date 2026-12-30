# Quickstart: check the contract by hand

> **Task numbers.** A task number of this feature that is not in [tasks.md](tasks.md) is a former task. [replaced-tasks.md](replaced-tasks.md) states which items of the category catalogue hold its content and in which scope they are done, or its successor. The only order of the tasks is the field `prerequisites` in [tasks.md](tasks.md).

Each section names the task after which its commands work. Run them in the research
container from a checkout of this repository. No checkout of cas-dsl is needed.

## Preparation

```bash
just setup        # uv sync --frozen; lake build cas-peer
```

## All contract tests

```bash
just test         # uv run --frozen --no-sync pytest tests/contract
```

Every test passes. The run leaves one new file under `tests/logs/` and one new line per test in
`tests/timing/records.jsonl`; these files are local and not committed. The tests that this
feature adds are in the [table of contract tests](plan.md#contract-tests). From the first invocation,
the native workflow publishes completed runs in the shared format.
Milestone v2.13 qualifies coverage and verifies that `just timing-history test`
lists this run after publication ([feedback specification](../000-feedback-loop/spec.md)).

## User Story 1: a category implementation from this repository (after T015)

```bash
.lake/build/bin/cas-peer run tests/scenarios/sets-category.json -- \
  .venv/bin/python tests/leaves/sets_category.py
```

The scenario matches the opening exchange, one immediate reply, one deferred program, one
suspension that is resumed with a result and a `noImplementation` entry, one invocation of an
export and one discard. The command exits 0.

## User Story 2: a check of a caller (after feature 002 T010 and T010)

The reference leaf of feature 002 T010 checks the frames of its caller and names the first
frame that differs. For the path of a call with a suspension run

```bash
.lake/build/bin/cas-peer call tests/claims/services.json \
  tests/scenarios/suspension-two-children.json
```

Standard error has the frames, and standard output has one line for each request with its value
or the kind of its failure.

## User Story 3: two providers of one operation (after feature 004 T002 and T601)

```bash
.lake/build/bin/cas-peer manifest tests/claims/two-backends.json
uv run --frozen --no-sync pytest -q tests/contract/test_failures.py
```

The first command admits the manifest, in which two backends claim the same element request. The
manifest has no field for a priority. The test makes the request with this manifest by
`cas-peer call` and gets `ambiguousRealization` for `046.nth`.
