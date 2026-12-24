# Quickstart validation: Planned core contract, protocol 3

> **Task numbers.** A task number of this feature that is not in [tasks.md](tasks.md) is a former task. [replaced-tasks.md](replaced-tasks.md) states which items of the category catalogue hold its content and in which scope they are done, or its successor. The order and the number of the tasks are those of [tasks.md](tasks.md) and not those of this document.

Execute this validation after feature 002 T007 implements the complete generic
protocol-3 binding and peer and T002 establishes real native conformance. Use
the compatible checked candidate during the joint trial; T006 publishes the
tested tuple after T008's actual mixed-engine conformance. An older executable
is not evidence that the new handshake or public-composition grammar works.

Run in the research container from a checkout of this repository. No lean-cas-dsl checkout is
needed.

## Setup (explicit, outside the edit loop)

```bash
just setup        # uv sync --frozen; lake build cas-peer
```

## Tier 1

```bash
just test         # uv run --frozen pytest tests/contract
```

Expected: every test in the [plan's contract-test table](plan.md#contract-tests) passes; one new
file under `tests/logs/`; one new line per test in `tests/timing/records.jsonl`. These raw diagnostic files are local, not committed.
Follow the sole [feedback specification](../000-feedback-loop/spec.md):
before executing setup or checks for the core, T036 integrates the shared QC T009
selected-core recorder/publication release at the actual local callers. It records
actual preparation, tests and nested work from the first run and publishes
normalized history through the normal workflow; T003 reuses that integration for
the full protocol harness. Verify that history from a fresh checkout at the
declared evidence cut. T035's full-profile followthrough uses the same route;
its unrelated profiles are not prerequisites of this core validation.

## User Story 1: a category implementation from this repository

```bash
lake exe cas-peer run tests/scenarios/sets-category.json -- \
  uv run --frozen python tests/leaves/sets_category.py
```

Expected: negotiation, one immediate reply, one deferred program, one suspension resumed with a
result slot and a `noImplementation` slot, one export invocation and one discard, each matched
by the scenario.

## User Story 2: a kernel check with the protocol peer

A kernel engineer registers `peer/leaves.json` with a scenario path and runs the kernel check
of the task in hand. Expected: each frame the kernel sends equals the scenario frame; the peer
exits nonzero and names the first difference otherwise.

## User Story 3: provider replacement

```bash
lake exe cas-peer manifest tests/scenarios/two-providers.json
```

Expected: `cas-peer manifest` parses the document and admits both registrations through the checked `Manifest.admit` relation; the file has no priority field.

The protocol peers establish framing and admission only. Run FR-022's initial
candidate calls with the actual cas-dsl direct Lean client and native finite
Sets/Cardinals and pointed witness at their owners. Those calls need no surface
parser. Final publication under feature002 T006 additionally requires the
public-session witness and baseline freeze, generated language help, T008's
actual mixed-engine Sage/CAP conformance and the complete unchanged-consumer
extension/representation trials in FR-022.
