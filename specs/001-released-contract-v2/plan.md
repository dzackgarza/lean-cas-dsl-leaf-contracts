# Implementation Plan: Services, public documents and timing records of the contract

> **Task numbers.** A task number of this feature that is not in [tasks.md](tasks.md) is a former task. [replaced-tasks.md](replaced-tasks.md) states which items of the category catalogue hold its content and in which scope they are done, or its successor. [plan.json](plan.json) defines the units and prerequisites shown in [tasks.md](tasks.md).

**Spec**: [spec.md](spec.md) | **Work is committed on** `main`
**Input**: [spec.md](spec.md); [data-model.md](data-model.md); [contracts/protocol-2.md](contracts/protocol-2.md) (the grammar of the frames, with its changes for protocol 3); [quickstart.md](quickstart.md); [research.md](research.md) (the investigations of November and December 2026; it assigns no work)

## Summary

The protocol `cas-computation/3` has one specification and four features that implement it. Version 1 implements what the first computations need: the frames and sessions (feature 002), exact values (feature 003) and claims (feature 004). This feature adds the rest after version 1, in three milestones:

1. In **v2.13**, [T022](https://github.com/dzackgarza/lean-cas-dsl-leaf-contracts/commit/ba1135e40ab2d352a4bb82e19ee4658bdb959256) supplies the completed image build. T037, T038, T036, T600, T606 and T035 let a maintainer compare the results and durations of runs by revision in `records/timing/`.
2. In **v2.14**, T008, T603, T604 and T601 take a request from a manifest to a value or one of seven failure kinds in `CasContract.call` and `cas-peer call`. T009, T010, T605, T011 and T012 let the caller complete deferred and suspended work, interpret decision replies and trace the call. Each case has a scenario.
3. In **v2.15**, T013, T602, T014, T015, T016 and T020 let an author implement a category using one published revision. The Python helpers use the exported signatures and the tests replay every public example.

No task of this feature computes a mathematical value. The programs in `tests/leaves/` return prescribed data.

## Technical context

- **Languages**: Lean 4 (`CasContract`, `peer/Driver.lean`) and Python 3.12 or later (the SDK in `python/`).
- **Pins**: the toolchain and Mathlib of the pinned revision of lean-categories, built in the research image (FR-026). No open task of this feature changes a pin, `lean-toolchain`, `lakefile.lean` or a lock file; T606 changes `pyproject.toml` for a test marker only.
- **Dependencies**: lean-categories (the registry rows that the exporter reads), `pydantic` (frame models of the SDK), `pytest` (tests). No dependency is added.
- **Storage**: the generated public files under `api/` and the published records under `records/timing/` are committed. `tests/logs/` and `tests/timing/` are local.
- **Platform**: Linux, in the research container.
- **Constraints**: no file under `api/` names a file of the kernel (RC9). Generated files are not edited (RC3).

## Constitution check

| Article | How the plan follows it |
| --- | --- |
| RC1, RC2 | No task adds a mathematical field. The unit of the export is the category (T014). |
| RC3 | `api/declared-ports.json` and `api/extension-ports.json` come from `just export-api`. T014 changes the exporter and regenerates the files; nobody edits them. `just check-export` (002 T011) compares them with the sources. |
| RC4 | A child without an implementation gives `noImplementation` for this child, in a deferred program (T009) and in a suspension (T010). |
| RC5, RC6 | Two backends that claim one object give `ambiguousRealization` (T603). No field orders them. |
| RC7 | Seven kinds of failure (T008). `unknown` is an answer and no failure (T011). |
| RC8 | T013 deletes the remarks on earlier frames. There is one protocol. |
| RC9 | T016 checks that the index is complete; feature 002 T004 checks the work of an author from the published files alone. |
| RC10 | Source location and release follow the locked-state rule; SC-006 checks the pin exists; FR-026 keeps `main` on the toolchain and Mathlib of the pinned lean-categories revision. |
| RC12, RC13 | Every scenario and every Lean test of `call` starts a real process and uses real pipes. |
| RC14 | T013 and T016 write the present rules into the public documents. |
| RC17–RC19 | The log on standard error is T012. The native workflow retains timing from the first run. Feature 001 qualifies the recorder and reader in v2.13, as the [feedback specification](../000-feedback-loop/spec.md) states. |

## Requirements and their tasks

"002 T007" is task T007 of feature 002. The tasks of features 002, 003 and 004 belong to version 1 and come first.

| Requirement | Tasks |
| --- | --- |
| FR-001, FR-002, FR-003 | 002 T007 |
| FR-004 | format 2: delivered; format 3: 004 T001, T002, T003, T005, T006; the public document: T013 |
| FR-005 | the frames and shared control syntax: [002 T007](../002-core-functorial-transport/records/v1.3.md#t007-speak-cas-computation3-and-manage-kept-values-in-both-bindings); `resultRef` and `inputRef`: T009; `scopeRef`: T010; `$cas.project` and `$cas.apply`: T605 |
| FR-006, FR-007, FR-008 | 002 T007 and 003 T021 |
| FR-009 | T009, T605 |
| FR-010 | T010 |
| FR-011 | T008, T603, T604, T601 |
| FR-012 | T011 |
| FR-013, FR-023 | T012 |
| FR-014, FR-015 | first export: 002 T001; complete export: T014 |
| FR-016 | T015 |
| FR-017, FR-018 | 002 T001, T002 and T005; statement in the public documents: T013; helpers: T015 |
| FR-019 | T013, T602 |
| FR-020 | `run` and `manifest`: delivered; the leaf that checks its caller: 002 T010; `call`: T603, T604, T009, T010, T605, T011 |
| FR-021 | 002 T004; index: T016 |
| FR-022, FR-027 | first published revision: 002 T006; revision with the services: T020 |
| FR-025 | the contract tasks of the categories, features 006 to 009; [replaced-tasks.md](replaced-tasks.md#value-forms) lists the items |
| FR-026 | T022 (completed image build in v2.13); 002 T020 (delivered) and T023 for the later toolchains |
| FR-028 | 002 T001 and T007, which start from the recovered sources that are on `main` |
| FR-029 | 004 T004 exports the obligations, regions and routes; 002 T006 publishes them; the names and help are tasks of cas-dsl |
| FR-030 | 002 T007 and 003 T021 |
| FR-031 | 002 T008 |
| SC-001 | every task runs its tests in the checks before a commit; T020 runs all of them |
| SC-002 | delivered for the local files; T037, T038, T036, T600, T606, T035 |
| SC-003 | 002 T004; with the services of v2.14: T015 |
| SC-004 | T013, T602 |
| SC-005 | T014 |
| SC-006 | T020 |
| SC-007 | T022, T020 |

## Design

### The path of a call

`CasContract.call` (T603) is the one path from a manifest and a request to an outcome. It is a function of the library, and `cas-peer call` (T604) and the Lean tests use it. The kernel uses the same functions `LeafManifest.parse`, `ClaimManifest.admit` and `selectObject` of the library (cas-dsl 001, record v1.11). It does not use `CasContract.call`, because it also evaluates published bodies and extensions. Its argument `send` is the only access to a process. Its argument and result `CallState` is what a caller keeps between two requests: the tokens that each backend has issued, under the names `t0`, `t1`, …, and the next request number of each backend.

1. `LeafManifest.parse` and `ClaimManifest.admit` (feature 004) read and admit the manifest; `Manifest.admit` admits one of format 2, which has only registrations. A failure is `malformed` or `invalid`.
2. A request that names a pair of routes and not a functor needs one meaning for this pair. If the published answer is that both routes have their own name, or if there is no answer, the outcome is `semanticAmbiguity`.
3. The names of tokens in the request are looked up. A name that no reply has introduced is a defect of the caller. Then `readObject` and `selectObject` (feature 004) give one backend, `ambiguousRealization` or `noImplementation`. `readObject` puts an unknown term in the place of a value that a backend keeps; `selectObject` gives `undetermined`, and so the kind `noImplementation`, only if the answer depends on a region that the visible parts do not decide.
4. A token that another backend issued is `unavailable`. Otherwise the frame gets the next request number of the backend, and `send` passes it. A lost process or an `error` reply is `unavailable`.
5. `Reply.classify` (T008) reads the reply. A reply of another form is `malformed`. A wrong value in the right form is no failure of the protocol.
6. The value of a reply may be a deferred program (T009), and a reply may be a suspension (T010). Each call in them starts again at step 3 with the same manifest. A reference in a call is first replaced by the value that it names. The controls `$cas.project` and `$cas.apply` (T605) are evaluated by the caller: the first takes a field of a value and sends nothing, and the second becomes the ordinary request `mor.sets.apply`.
7. The value of a yes/no question is decoded to `yes`, `no` or `unknown` (T011).
8. An exception without a tag in the program of the caller is `internal`.

The outcome of a failure is `CallFailure` with the kind, a subject and a message. The subject names the operation, the claim, the pair or the field, so that a test checks it without reading the message.

`cas-peer run` stays the program that compares frames with prescribed ones and chooses nothing. It serves the tests of a single frame form and of the documents.

### Timing records

The recorder, its reader and the publication are releases of other repositories (ai-review-ci 000 T009 and ai 000 T004). This repository calls them at four places: the recipes of `justfile`, `tests/conftest.py`, the hooks and the CI recipe. `cas-peer` calls no recorder: the observer of descendant processes, which is part of the release of ai-review-ci, records `cas-peer` and the programs that it starts (T035). T600 and T606 test the complete way on a clone with a local remote, so that the test pushes nothing to the real remote.

### Documents

An example in a document under `api/` is a complete JSON document in a fence marked `json`. T602 reads these fences and replays the frames. A document that changes without its example being right fails this test.

## Contract tests

Each file is written by the task in the last column. "peer" is the command that the test starts.

| Test file | Program of the leaf | Peer | What it checks | Task |
| --- | --- | --- | --- | --- |
| `CasContract/FailureTests.lean` | `tests/leaves/scripted.py` for `call` (T601); none for `Reply.classify`, which reads one frame (T008) | the test itself | FR-011: the kind and the subject for each form of a reply, and the seven kinds | T008, T601 |
| `CasContract/CallTests.lean` | `tests/leaves/scripted.py`, which replies with the frames that a file prescribes | the test itself | FR-011, FR-020: the state of a caller: request numbers, names of tokens, a token of another backend | T603 |
| `tests/contract/test_failures.py` | `tests/leaves/failing.py` | `cas-peer call` | FR-011: the seven kinds from actual inputs | T604, T601 |
| `tests/contract/test_deferred.py` | `tests/leaves/deferred.py` | `cas-peer call` | FR-009: references to earlier results; parts of the request; a call without a claim | T009 |
| `tests/contract/test_suspension.py` | `tests/leaves/suspending.py` | `cas-peer call` | FR-010: slots, a second suspension, `NoImplementation` | T010 |
| `tests/contract/test_graph_controls.py` | `tests/leaves/controls.py` | `cas-peer call` | FR-005, FR-009: a field of a value; the application of a map | T605 |
| `tests/contract/test_decision.py` | `tests/leaves/predicate.py` | `cas-peer call` | FR-012: the three packets; every other value is malformed | T011 |
| `tests/contract/test_routines.py` | `tests/leaves/immediate.py`, `tests/leaves/failing.py` | `cas-peer run`, `cas-peer call`; one case starts the program itself | FR-013, FR-023: the entries of `routines`; the log on standard error | T012 |
| `tests/contract/test_document_examples.py` | `peer/protocol_peer.py` | `cas-peer run`, `cas-peer manifest` | FR-019: every example of `api/*.md` | T602 |
| `tests/contract/test_interfaces.py` | `tests/leaves/sets_category.py` | `cas-peer run` | FR-014 to FR-018: the export of `cat.sets` and its helpers | T014, T015 |
| `tests/contract/test_public_index.py` | — | — | FR-021: the index of `api/README.md` | T016 |
| `tests/contract/test_timing_record.py` | `tests/contract/timing_child.py` | — | nested records, and a record that cannot be written | T036 |
| `tests/contract/test_timing_publication.py` | none; the directory that `prepare_timing_history.py` (T600) wrote | — | the published history of two revisions; started only with `-m qualification` | T606 |

`tests/contract/test_peer.py` exists and stays. The tests of versions 1 to 5 for frames, sessions, exact values and claims are listed in the records of their features.

## Checks during work

- One Lean or Python file: `just test-file FILE`, the recipe of feature 002 T011. It stops after 60 seconds, prints `No result: FILE (60 s of 60 s)` and exits 124, which is neither a failure nor evidence. A task needs a result, so a file that reaches this limit is divided.
- One case: `uv run --frozen --no-sync pytest -q FILE::CASE`.
- T600: one step of `prepare_timing_history.py` at a time; a second call goes on after the last finished step, so an error in one step repeats no other. T606: its one case on a directory that was prepared once, within 60 seconds.
- Before a commit: `just test-commit`. At the end of a milestone: the recipe after `Acceptance:` in [tasks.md](tasks.md).
- Preparation (`just setup`) is run once, before the work, and by no test.

## Decisions on differences between the documents and the design

| Subject | Decision | Task |
| --- | --- | --- |
| The document describes protocol 3 as planned and keeps remarks on earlier frames | They are deleted | T013 |
| Example replies without `exports` or `protocol` | The fields are added | T013 |
| A rule for operations of a containing category by the nearest binding | It is deleted. The answers for parallel functors (feature 004) decide | T013 |
| A greatest common divisor in the admission of a rational number | The older record `[n, d]` is admitted by its fields and a positive denominator. The exact value `{"rat": [n, d]}` of feature 003 is admitted in its normal form only, because equal values have equal forms | T013 |
| Six kinds of failure and no `internal` | Seven kinds | T008 |
| A deferred call without an implementation had no named outcome | The original request ends with `noImplementation` for the operation of this call | T009 |
| A resumed generator received only proxies | It receives `NoImplementation(operation, input)` at the place of a call without an implementation | T010 |
| Two forms of a truth value | `{"bool": b}` (003 T001) is an element or an argument. The answer to a question is one of the three packets of `Option Bool` (RC7), from version 1 on: 002 T002 states it for `mor.sets.map_eq`, and the kernel and the leaves of version 1 read and write it | T011, T013 |
| The calls `$cas.project` and `$cas.apply` are accepted by the Python decoder and refused by the Lean decoder and the schema | All three accept them, and the caller evaluates them | T605 |
| `structural` was only in the metadata of a row | It is a field of each functor row, which the export has today and T014 checks | T014 |
| The names and help texts of the language | They are published by cas-dsl (FR-029) | — |

## Project structure

```text
specs/001-released-contract-v2/
├── spec.md, plan.md, tasks.md, replaced-tasks.md
├── data-model.md, contracts/protocol-2.md, quickstart.md
├── research.md, initial-form-demand.dot      (records; they assign no work)
└── checklists/requirements.md

CasContract/{Port,Failure,Call,Interface,FailureTests,CallTests}.lean
python/{cas_port,cas_session,cas_interfaces}.py
api/{README,manifest,kernel-service,python-sdk,wire-examples}.md
api/{declared,extension}-ports.json, api/deferred.schema.json
peer/{Driver.lean,protocol_peer.py,README.md}
tools/{export_api.py,export_declared_ports.lean,probes/functor_flags.lean}
tests/{conftest.py,contract/,leaves/,scenarios/,claims/}
records/timing/, docs/releases/contract-services.md
```
