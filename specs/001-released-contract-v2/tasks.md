# Tasks for [Core contract, protocol 3 migration](https://github.com/dzackgarza/lean-cas-dsl-leaf-contracts/issues/1)

Input: [spec.md](spec.md), [plan.md](plan.md), [research.md](research.md), [data-model.md](data-model.md), [contracts/protocol-2.md](contracts/protocol-2.md), [quickstart.md](quickstart.md).

The file is an [itree v1 task document](https://github.com/dzackgarza/itree/blob/e32c566/src/itree/tasks.py). Each milestone has a deliverable that a person can open. Each unit is one commit; its budget is the time in which a run is stopped. All paths start at the repository root.

The protocol `cas-computation/3`, the requests of finite and pointed sets, the lifetime of returned values and the first published revision belong to [feature 002](../002-core-functorial-transport/tasks.md). The format of a manifest and the exported obligations, regions and routes belong to [feature 004](../004-claims/spec.md). The value forms of a category belong to the contract tasks of its version, features [006](../006-version-2/tasks.md) to [009](../009-version-5/tasks.md). This file has the rest: the timing records, the services of the protocol that the first version does not use, and the public documents.

Rules for every task of this file:

- A definition that is already on `main` is used again. The task adds the part that is missing and the tests of its acceptance.
- Every scenario starts a real child process and passes real frames through `cas-peer`.
- During work run `just test-file FILE` for a Lean file and `uv run --frozen --no-sync pytest -q FILE::CASE` for a Python test; before the commit run `just test-commit`; at the end of the milestone run the recipe after `Acceptance:`.

The former tasks of this file that are not listed here are in [replaced-tasks.md](replaced-tasks.md) with their successors.

<!-- itree-task-document:v1:start -->

## Milestone v0.1: The contract builds in the research image

Deliverable: a toolchain and a Mathlib revision that are those of the research image
Inspect: open lean-toolchain and lake-manifest.json
Acceptance: just test-ci

This milestone is delivered. The later move to the toolchain of the first version is T020 of [feature 002](../002-core-functorial-transport/tasks.md).

### Unit 1: T022

Paths: `lean-toolchain`, `lake-manifest.json`, `.github/workflows/ci.yml`
Budget: 1h

- [x] T022 id = "T022"
    order = 0
    prerequisites = []
    requirements = ["FR-026", "SC-007"]
    evidence = {"resolved": [{"kind": "commit", "repository": "dzackgarza/lean-cas-dsl-leaf-contracts", "sha": "ba1135e40ab2d352a4bb82e19ee4658bdb959256", "url": "https://github.com/dzackgarza/lean-cas-dsl-leaf-contracts/commit/ba1135e40ab2d352a4bb82e19ee4658bdb959256"}]}
    goals = []
    description = "Move `main` to the Mathlib revision and the toolchain that the research image records. On `main`, `lean-toolchain` names the toolchain of the image and `lake update lean_categories` was run; the modules that the new Mathlib broke are repaired with their statements unchanged."
    acceptance = "In a container made from the image, `lake build` passes, `lake env lean` elaborates a file whose only line is `import Mathlib`, and `lake-manifest.json` names the Mathlib revision that the image records."

## Milestone v2.13: Timing records of every run of this repository

Deliverable: one record in the shared format for every setup, build and check of this repository, published with the next commit of the workflow
Inspect: run just timing-history test-commit, which prints one line for each recorded run with its revision, result and duration
Acceptance: just test-push

Role: integration. Agent: frontier for T036 and T600, weaker otherwise.

The recorder, the reader and the publication are not written here. The recorder and the reader are the release of [ai-review-ci 000 T009](https://github.com/dzackgarza/ai-review-ci/blob/main/specs/000-feedback-loop/tasks.md). The publication is the native Git stage of the workflow of the repository `ai` ([ai 000 T004](https://github.com/dzackgarza/ai/blob/main/specs/000-feedback-loop/tasks.md)), which copies the finished records of a clone into `records/timing/` and stages them. This repository adds no second recorder, parser, history store or publication, and no program that commits or pushes by itself.

A record contains the run, its parent and its children, the source revision and the state of the working tree, the environment and the tool versions, the operation and its input, a monotonic start and end, and the exit status. Work that was not executed is recorded as not executed. The recorder does not change the output or the exit status of a run. The raw logs under `tests/logs/` and `tests/timing/records.jsonl` stay local and untracked. The mathematical tasks do not depend on this milestone.

### Unit 2: T037

Paths: `records/timing/**`, `README.md`
Budget: 1h

- [ ] T037 id = "T037"
    order = 1
    prerequisites = ["T022", "dzackgarza/ai#84:T004"]
    requirements = []
    evidence = {"pending": "the commit that implements T037 and the passing recipes of its acceptance"}
    goals = []
    description = "Publish timing records through the native Git stage. Run `just test-commit` once through the commit stage of the workflow, which copies the finished records of the clone into `records/timing/`, and commit the record files that the stage added without editing them. Add the section \"Timing records\" to `README.md`: where the published records are, which stage publishes them, and that `tests/logs/` and `tests/timing/` are local."
    acceptance = "`git ls-tree -r --name-only HEAD records/timing/ | wc -l` prints a positive number; `git check-ignore records/timing/x.jsonl` prints nothing; `git check-ignore tests/logs/x.log` prints the path; `just test-commit` exits 0."

### Unit 3: T038

Paths: `justfile`, `README.md`
Budget: 1h

- [ ] T038 id = "T038"
    order = 2
    prerequisites = ["T037", "dzackgarza/ai-review-ci#573:T009"]
    requirements = []
    evidence = {"pending": "the commit that implements T038 and the passing recipes of its acceptance"}
    goals = []
    description = "Use the released recorder and reader. Add the private recipe `timing-history *WORDS` to `justfile`: it runs `uv run \"$HOME/ai-review-ci/tool-artifacts/scripts/pytest_history.py\" records/timing/ {{WORDS}}` and returns its exit status. Name in the section \"Timing records\" of `README.md` the revision of ai-review-ci that contains this release and the recipe."
    acceptance = "`just timing-history test-commit` exits 0 and lists the run that T037 published, with its revision, result and duration; `just test-commit` exits 0."

### Unit 4: T036

Paths: `justfile`, `tests/conftest.py`, `.github/workflows/ci.yml`, `tests/contract/test_timing_record.py`, `tests/contract/timing_child.py`
Budget: 4h

- [ ] T036 id = "T036"
    order = 3
    prerequisites = ["T038"]
    requirements = []
    evidence = {"pending": "the commit that implements T036 and the passing recipes of its acceptance"}
    goals = []
    description = "Record the selected routes of this repository with the shared recorder: `just setup`, one test through pytest, the commit hook, the push hook and the CI recipe. `tests/conftest.py` calls the recorder at the places where it now measures time itself, and its own clock is no longer the source of a duration; the selection of tests, the limits, the printed output and the exit statuses do not change. `uv sync` and `lake build cas-peer` are children of the setup record; fixture, call and teardown are children of a test. Write `tests/contract/test_timing_record.py` with the program `timing_child.py`, which exits with the status given as its argument. `test_nested_records`: a parent run starts a child with status 0 and a child with status 3; both child records name the parent, their intervals lie in the interval of the parent, and the statuses are 0 and 3. `test_failed_delivery`: with a record directory that is not writable the parent still ends with the status 3 of its child, and the check of complete history fails and names the run."
    acceptance = "`uv run --frozen --no-sync pytest -q tests/contract/test_timing_record.py` exits 0 with at least 2 passed tests and no skipped test. A run of `just setup` leaves a record with one child for `uv sync` and one for `lake build cas-peer`; `uv run --frozen --no-sync pytest -q tests/contract/test_peer.py::test_sdk_leaf_immediate` leaves one with fixture, call and teardown. `just test-commit` exits 0."

### Unit 5: T600

Paths: `tests/contract/test_timing_publication.py`, `records/timing/**`
Budget: 4h

- [ ] T600 id = "T600"
    order = 4
    prerequisites = ["T036"]
    requirements = []
    evidence = {"pending": "the commit that implements T600 and the passing recipes of its acceptance"}
    goals = []
    description = "Qualify the published history on two revisions. At each of two commits with different sources run the four routes: one test through pytest, the commit hook on the staged files, the push hook on the outgoing commit, and the CI recipe. One of these runs fails, by a scenario with a wrong expected reply, and one is interrupted by its time limit. Publish the records with the commit stage. The test `test_selected_core_history_publication` makes a fresh clone of the remote, reads `records/timing/` with the shared reader and requires, for both revisions and all four routes: the revision, the state of the tree, the environment, the input, the parent and child runs, the duration and the actual result; one run is recorded as failed and one as interrupted; each run occurs once. The test reads the published records and starts no route again. Records of the hook that publishes stay pending in the clone and appear with the next publication."
    acceptance = "`uv run --frozen --no-sync pytest -q tests/contract/test_timing_publication.py::test_selected_core_history_publication` prints `1 passed` in a clone without the directories `tests/logs/` and `tests/timing/`; `just test-push` exits 0."

### Unit 6: T035

Paths: `justfile`, `tests/conftest.py`, `.github/workflows/ci.yml`, `README.md`, `specs/000-feedback-loop/spec.md`, `specs/001-released-contract-v2/spec.md`, `specs/001-released-contract-v2/quickstart.md`, `records/timing/**`
Budget: 3h

- [ ] T035 id = "T035"
    order = 5
    prerequisites = ["T600"]
    requirements = []
    evidence = {"pending": "the commit that implements T035 and the passing recipes of its acceptance"}
    goals = []
    description = "Record the remaining entry points in the same way: `just test`, `just export-api`, `just generate-domains`, the axiom audit, `lake build` with one child for each module that Lake reports, the peer processes and the backend processes that a test starts. A module that Lake replays is recorded as replayed and not as new work. Preparation stays outside the commit and push checks. State in `README.md`, in the quickstart and in the specifications of features 000 and 001 the present route: which recipes record, where the history is, and how it is read. Remove from these texts every statement that a later integration is planned."
    acceptance = "For every recipe of `just --list` and for each private recipe that a hook or `ci.yml` calls, `just timing-history RECIPE` lists a run of this milestone; a run in which `CasContract/Port.lean` was edited has this module as new work and `CasContract/Failure.lean` as replayed; `just test-push` exits 0."

## Milestone v2.14: The remaining services of the protocol

Deliverable: failure kinds, deferred programs, suspension, decision replies and routine observations with one scenario set for each
Inspect: run .lake/build/bin/cas-peer run tests/scenarios/suspension-two-children.json -- .venv/bin/python tests/leaves/suspending.py and read the frames
Acceptance: just test-push

Role: contract. Agent: frontier for T008, T010 and T011, weaker otherwise.

The protocol is `cas-computation/3`, and every frame has the fields that T007 of [feature 002](../002-core-functorial-transport/tasks.md) fixed. The names `scoped-values/2`, `deferred/2`, `suspend-resume/2`, `export-capture-frames/2` and `routine-observations/1` stay. The atomic publication of results, lost processes and stale references belong to feature 002 T003; the tests here do not repeat them.

A *scenario* is a file under `tests/scenarios/` that `cas-peer run` sends to a small program under `tests/leaves/`. The programs return prescribed data. The tests check the form of frames; they make no statement about a computed value.

### Unit 7: T008

Paths: `CasContract/Failure.lean`, `CasContract/Port.lean`, `api/kernel-service.md`, `tests/contract/test_failures.py`, `tests/leaves/failing.py`, `tests/scenarios/failures-*.json`
Budget: 4h

- [ ] T008 id = "T008"
    order = 6
    prerequisites = ["dzackgarza/lean-cas-dsl-leaf-contracts#16:T006"]
    requirements = ["FR-011"]
    evidence = {"pending": "the commit that implements T008 and the passing recipes of its acceptance"}
    goals = []
    description = "Complete the kinds of failure. `Stratum` in `CasContract/Failure.lean` has `invalid`, `semanticAmbiguity`, `noImplementation`, `ambiguousRealization`, `unavailable` and `malformed`; add `internal` with its tag and the label `internal defect`, and add it to `Stratum.all`. `internal` is an exception without a tag that arises in the program of the caller, for example in a decoder. Add `Reply.classify` to `CasContract/Port.lean`: for the request it was sent for it reads one reply and returns the value, the suspension or a failure. `status: \"error\"` with `kind` and `message` is `unavailable`; `status: \"unsupported\"` with the operation of the request is `noImplementation` for this operation; an unknown status, another operation in `unsupported`, a missing or an unknown field is `malformed`. Arbitrary data in the value of a reply of the right form is accepted: a wrong value is not a failure of the protocol. Rewrite the table of the section \"Framing, failures and authority\" of `api/kernel-service.md` with these names. Pull request #6 of this repository, which contains a former version of `internal`, is closed with a reference to the commit."
    acceptance = "`uv run --frozen --no-sync pytest -q tests/contract/test_failures.py` exits 0 with at least 6 passed tests and no skipped test. The scenarios contain one reply for each line of the table: `error`, `unsupported` with the operation of the request, `unsupported` with another one, an unknown status, a missing `exports`, and an accepted reply with an arbitrary JSON object as value. `just test-commit` exits 0."

### Unit 8: T601

Paths: `CasContract/FailureTests.lean`, `tests/contract/test_failures.py`, `tests/scenarios/failures-*.json`
Budget: 3h

- [ ] T601 id = "T601"
    order = 7
    prerequisites = ["T008"]
    requirements = ["FR-011"]
    evidence = {"pending": "the commit that implements T601 and the passing recipes of its acceptance"}
    goals = []
    description = "Test that each of the seven kinds is reached from an actual input. In `CasContract/FailureTests.lean` (Lean, through `Stratum.all` and `Exception.stratum?`): the seven tags are distinct, and an exception that `throwStratum s` throws has the stratum s. In `test_failures.py`: `invalid` from a manifest whose second claim names an operation that is not published; `semanticAmbiguity` from a call for which two registered routes are given without a comparison; `noImplementation` from an empty set of claims and from an `unsupported` reply; `ambiguousRealization` from the two backends of `two-providers.json` without a preference; `unavailable` from a backend whose command does not exist; `malformed` from a reply with an unknown field; `internal` from an exception without a tag. For each case the test requires the kind and that the message names the operation, the claim or the field."
    acceptance = "`uv run --frozen --no-sync pytest -q tests/contract/test_failures.py` exits 0 with at least 13 passed tests and no skipped test. `lake build CasContract.FailureTests` exits 0; the seven kinds occur in the output of the tests. `just test-commit` exits 0."

### Unit 9: T009

Paths: `CasContract/Port.lean`, `python/cas_port.py`, `api/deferred.schema.json`, `api/kernel-service.md`, `tests/contract/test_deferred.py`, `tests/leaves/deferred.py`, `tests/scenarios/deferred-*.json`
Budget: 3h

- [ ] T009 id = "T009"
    order = 8
    prerequisites = ["T601"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T009 and the passing recipes of its acceptance"}
    goals = []
    description = "Deferred programs. A backend returns `{\"ctor\":\"deferredData\",\"args\":[calls,template]}` as the value of an ordinary reply; `resultRef(i)` in a later call or in the template is the result of call i. `DeferredData.decode`, `DeferredCall.decode` and `deferred_computation` exist. Add `DeferredData.step` in `CasContract/Port.lean`, which replaces the references of a call by the results so far, and the rule for a missing backend: when no claim covers the operation of a call, the original request ends with `noImplementation`, and the failure names the operation of this call and not that of the original request. State the rule and the number of the call in `api/kernel-service.md`. The Lean and the Python decoder and the JSON schema refuse the same frames; what the schema cannot state is the bound on the number of a reference."
    acceptance = "`test_deferred.py` checks with both decoders: two calls of which the second contains `resultRef(0)` are accepted, and the second frame that is sent has the first result at this place; `resultRef(1)` in call 1, `resultRef(2)` in a template after two calls and a `deferredData` inside an argument are refused as `malformed`; a program whose second call names an operation without a claim ends with `noImplementation` for that operation. `uv run --frozen --no-sync pytest -q tests/contract/test_deferred.py` exits 0 with at least 5 passed tests and no skipped test. `just test-commit` exits 0."

### Unit 10: T010

Paths: `CasContract/Port.lean`, `python/cas_session.py`, `api/python-sdk.md`, `api/README.md`, `api/kernel-service.md`, `tests/contract/test_suspension.py`, `tests/leaves/suspending.py`, `tests/scenarios/suspension-*.json`
Budget: 4h

- [ ] T010 id = "T010"
    order = 9
    prerequisites = ["T009"]
    requirements = ["FR-010"]
    evidence = {"pending": "the commit that implements T010 and the passing recipes of its acceptance"}
    goals = []
    description = "Suspension with an answer for a missing implementation. A backend that needs further values replies with exactly `request_id`, `status: \"suspended\"`, `continuation`, `captures`, `calls` (not empty) and `exports`; the caller answers with `$cas.resume`, in which capture i has the slot i and call j the slot c + j for c captures. Add the Lean decoder of this reply and the encoder of the resume frame. When no claim covers call j, the entry j of `results` is `{\"ctor\":\"noImplementation\",\"args\":[operation,input]}` and the exchange goes on. Only the caller writes this constructor: the Lean decoder and the SDK refuse a reply that contains it at any depth, and the SDK raises before the frame is written. Add the class `NoImplementation(operation, input)` to `python/cas_session.py`; a generator that yielded a suspension receives it at the place of the call, and a `Proxy` at the other places. A continuation is used once. Create `api/python-sdk.md` with the reference of `cas_session` (serve, export, keep, suspend, NoImplementation) and link it in `api/README.md`."
    acceptance = "`test_suspension.py`: a program suspends with two calls, receives a proxy and `NoImplementation(\"op.x\", \"in.x\")`, suspends a second time with another continuation, and returns; a second resume with a used continuation is an error; an empty list of calls is refused; a reply that contains `noImplementation` raises in the SDK, and the transcript has no frame for it. `uv run --frozen --no-sync pytest -q tests/contract/test_suspension.py` exits 0 with at least 4 passed tests and no skipped test. `just test-commit` exits 0."

### Unit 11: T011

Paths: `CasContract/Port.lean`, `python/cas_session.py`, `api/python-sdk.md`, `api/kernel-service.md`, `tests/contract/test_decision.py`, `tests/leaves/predicate.py`, `tests/scenarios/decision-*.json`
Budget: 3h

- [ ] T011 id = "T011"
    order = 10
    prerequisites = ["T010"]
    requirements = ["FR-012"]
    evidence = {"pending": "the commit that implements T011 and the passing recipes of its acceptance"}
    goals = []
    description = "Replies to yes/no questions. A question is a request for a property or for a map into the set of truth values (`obj.sets.truth_values`). The value of its reply, given directly, by a deferred program or after a suspension, is one of `{\"ctor\":\"some\",\"args\":[{\"ctor\":\"true\",\"args\":[]}]}`, `{\"ctor\":\"some\",\"args\":[{\"ctor\":\"false\",\"args\":[]}]}` and `{\"ctor\":\"none\",\"args\":[]}`. Define in `CasContract/Port.lean` the inductive type `Decision` with `yes`, `no` and `unknown`, its decoder and its encoder. `unknown` states that the backend did not establish an answer: it is neither a truth value nor one of the kinds of failure, and there is no `status` for it. Add `cas_session.decision(value)`, which takes `True`, `False` or `None` and returns the packet. State in `api/kernel-service.md` that a backend answers `none` only when its method gives no answer and that `none` is never a replacement for `false`."
    acceptance = "`test_decision.py`: the three packets decode to `yes`, `no` and `unknown`, `decision` followed by the decoder is the identity on these three, and each packet arrives also through a deferred program; the values `true`, `\"yes\"`, `null`, `{\"ctor\":\"true\",\"args\":[]}` and a reply with `status: \"unknown\"` are `malformed`. `uv run --frozen --no-sync pytest -q tests/contract/test_decision.py` exits 0 with at least 8 passed tests and no skipped test. `just test-commit` exits 0."

### Unit 12: T012

Paths: `python/cas_session.py`, `api/python-sdk.md`, `tests/contract/test_routines.py`, `tests/leaves/immediate.py`, `tests/scenarios/routines-*.json`
Budget: 3h

- [ ] T012 id = "T012"
    order = 11
    prerequisites = ["T011"]
    requirements = ["FR-013", "FR-023"]
    evidence = {"pending": "the commit that implements T012 and the passing recipes of its acceptance"}
    goals = []
    description = "Routine observations and the log of the SDK. When the caller asks for `routine-observations/1` in `hello`, every ordinary, deferred and suspended reply has the field `routines` with one entry `entrypoint` for the handler and one entry `delegated` for each call of `invoke_routine`; without the request there is no such field. The entries carry no authority: no decision of a caller reads them. Add a log on standard error with one line for each received and each sent frame (request id, operation, status), for the start and the end of a handler, and for each export, suspension, resume and discard. The log has no argument and no value of a request, and standard output has frames only."
    acceptance = "`test_routines.py`: with the feature a handler that calls `invoke_routine` once gives one `entrypoint` and one `delegated` entry; without it the reply has no field `routines`; for the scenario with an export, an invocation and a discard the number of frame lines on standard error equals the number of frames, and a marker string in the arguments does not occur there. `uv run --frozen --no-sync pytest -q tests/contract/test_routines.py` exits 0 with at least 3 passed tests and no skipped test. `just test-commit` exits 0."

## Milestone v2.15: Public documents, helpers for authors and the published revision

Deliverable: documents in which every example frame is replayed by a test, an interface export with its flags, Python helpers for one category, and one published revision
Inspect: run uv run --frozen --no-sync pytest -q tests/contract/test_document_examples.py::test_examples and open api/README.md
Acceptance: just test-ci

Role: contract. Agent: frontier for T013 and T014, weaker otherwise.

The documents under `api/` state the form of requests and replies. The statement of an operation, its laws and its regions are in the generated files `api/obligations/`, `api/regions/` and `api/routes/` of [feature 004](../004-claims/spec.md) and are linked, not repeated. The value forms of a category are written with the contract tasks of that category.

### Unit 13: T013

Paths: `api/kernel-service.md`, `api/README.md`, `api/wire-examples.md`, `api/manifest.md`, `python/cas_port.py`
Budget: 4h

- [ ] T013 id = "T013"
    order = 12
    prerequisites = ["T012"]
    requirements = ["FR-004", "FR-017", "FR-018", "FR-019", "SC-004"]
    evidence = {"pending": "the commit that implements T013 and the passing recipes of its acceptance"}
    goals = []
    description = "Bring the public documents to the present protocol. Delete the introductions that describe protocol 3 as planned, the section \"Compatibility with earlier boundary reports\" of `api/wire-examples.md` and the remarks on earlier frames in `python/cas_port.py` (`lift_images`). Each example reply has the field `exports`. Each example is one complete JSON document in a fence that is marked `json`, and a fragment is marked `text`. No document gives a rule that chooses a route by its length or by the nearest binding: `api/manifest.md` links the selection rule of the manifest format. No condition for admission needs a computation: a scalar with numerator and denominator is admitted by its form and by a denominator that is not zero, and neither the greatest common divisor nor a normal form is checked. A frame that an actual reply produced is called the retained result of the request. Mathematical definitions in these files are replaced by links to the generated rows. State with one example each: a derived operation is evaluated by the caller from its published body, and the backend receives requests for primitives with their actual arguments; a request for the action of a functor on a map has the source map, the parameters in order and both images that were computed before."
    acceptance = "`git grep -n -i legacy -- api python` prints nothing; `git grep -n -i -E \"nearest|route length|producer receipt|earlier boundary|planned core contract\" -- api python` prints nothing; `just test` exits 0; `just test-commit` exits 0."

### Unit 14: T602

Paths: `tests/contract/test_document_examples.py`, `tests/scenarios/document-examples-*.json`
Budget: 2h

- [ ] T602 id = "T602"
    order = 13
    prerequisites = ["T013"]
    requirements = ["FR-019", "SC-004"]
    evidence = {"pending": "the commit that implements T602 and the passing recipes of its acceptance"}
    goals = []
    description = "Test the examples of the documents. `test_examples` reads every fence marked `json` of the files `api/*.md`, finds the frames among them by the field `request_id`, groups a request with the reply of the same id, and replays the pair with `cas-peer run` against `peer/protocol_peer.py`; a file `document-examples-<name>.json` adds the partner of a frame that stands alone in the document. The test fails for a frame that no scenario uses and prints the file and the line. `test_other_examples` parses the remaining fences: manifests by `cas-peer manifest`, values by the decoder of their constructor. `test_changed_example` replays one copy in which the field `exports` of the reply is deleted and requires `malformed`."
    acceptance = "`uv run --frozen --no-sync pytest -q tests/contract/test_document_examples.py` exits 0 with at least 3 passed tests and no skipped test. The output of the test gives the number of replayed frames, which equals the number of fences with `request_id` in `api/*.md`. `just test-commit` exits 0."

### Unit 15: T014

Paths: `tools/export_declared_ports.lean`, `CasContract/Interface.lean`, `tools/export_api.py`, `api/README.md`, `api/declared-ports.json`, `api/extension-ports.json`, `tools/probes/functor_flags.lean`, `tests/contract/test_interfaces.py`
Budget: 3h

- [ ] T014 id = "T014"
    order = 14
    prerequisites = ["T602"]
    requirements = ["FR-014", "FR-015", "SC-005"]
    evidence = {"pending": "the commit that implements T014 and the passing recipes of its acceptance"}
    goals = []
    description = "Complete the export of the interface of a category. Each entry of `categoryInterfaces` in `api/declared-ports.json` has the constructors of objects and of maps, the operations at their actual domains, the functors that leave the category with their two actions, and for each of them the parameters in order, the choices and comparisons and the layout of the result. The addresses are the function `InterfacePort.publication` applied to the ports that the admission of a manifest accepts; the exporter has no list of its own. The boolean `structural` stands in every row of `functors` and is read from the registry row; it is present for all rows today and is now checked. Constructors of categories stay in a separate list."
    acceptance = "`test_interfaces.py`: every row of `functors` has a boolean `structural`, and the numbers of true and false rows equal those that `lake env lean tools/probes/functor_flags.lean` prints from the registry snapshot of the pinned lean-categories; for each exported port a manifest with one claim on it is admitted, and with another category, another region or the input form of another operation it is refused; the entry of `cat.sets` contains the action of the cardinality functor on isomorphisms. `uv run --frozen --no-sync pytest -q tests/contract/test_interfaces.py` exits 0 with at least 3 passed tests and no skipped test. Two runs of `just export-api` give equal files up to `provenance`. `just test-commit` exits 0."

### Unit 16: T015

Paths: `python/cas_interfaces.py`, `api/python-sdk.md`, `tests/contract/test_interfaces.py`, `tests/leaves/sets_category.py`, `tests/scenarios/sets-category.json`, `specs/001-released-contract-v2/quickstart.md`
Budget: 3h

- [ ] T015 id = "T015"
    order = 15
    prerequisites = ["T014"]
    requirements = ["FR-016", "FR-017", "FR-018"]
    evidence = {"pending": "the commit that implements T015 and the passing recipes of its acceptance"}
    goals = []
    description = "Helpers for the author of a category. `cas_interfaces.load_interfaces(path)` gives a category with its constructors, calls and result layouts. `CategoryAPI.call` checks today the operation and the input form in two separate lists; it now looks up the exact pair at the category expression. A parameter that depends on another one is an explicit descriptor. A category is found by its expression as data and not by a printed name. The helpers choose no backend and define no form of their own. Write `tests/leaves/sets_category.py`, which serves requests for `cat.sets` with prescribed data and builds every reply with these helpers: one immediate reply, one deferred program, one suspension with a result and a `noImplementation` entry, one export with an invocation, and one discard. Update the command of User Story 1 in the quickstart."
    acceptance = "`cas-peer run tests/scenarios/sets-category.json -- .venv/bin/python tests/leaves/sets_category.py` exits 0; a call with the input form of another operation of the same category raises `ValueError`, and so does a constructor of `cat.groups` asked at `cat.sets`; the request for a map action has the two images of the source and the target; `uv run --frozen --no-sync pytest -q tests/contract/test_interfaces.py` exits 0 with at least 6 passed tests and no skipped test. `just test-commit` exits 0."

### Unit 17: T016

Paths: `api/README.md`, `README.md`, `AGENTS.md`, `tests/contract/test_public_index.py`
Budget: 2h

- [ ] T016 id = "T016"
    order = 16
    prerequisites = ["T015"]
    requirements = ["FR-021"]
    evidence = {"pending": "the commit that implements T016 and the passing recipes of its acceptance"}
    goals = []
    description = "Guide for authors. `api/README.md` has an index of every document, generated file and Python module that the author of a backend needs, with the command for the Python environment. `README.md` and `AGENTS.md` state: the unit of work is the implementation of a category; a claim names an obligation and a region; the internal structure of a backend, its private helper functions and the reuse of other private code are free; a backend decides no mathematical definition, gives no proof and does not accept its own values. `test_index_is_complete` reads the imports from `python/` and the files of `api/` that the programs of `tests/leaves/` and the scenarios use, and requires a link to each in `api/README.md` whose target exists."
    acceptance = "`uv run --frozen --no-sync pytest -q tests/contract/test_public_index.py` exits 0 with at least 1 passed tests and no skipped test. With one line of the index deleted the test fails and names the file. `just test-commit` exits 0."

### Unit 18: T020

Paths: `lakefile.lean`, `lake-manifest.json`, `docs/releases/contract-services.md`, `README.md`
Budget: 2h

- [ ] T020 id = "T020"
    order = 17
    prerequisites = ["T016", "T035"]
    requirements = ["FR-027", "SC-007"]
    evidence = {"pending": "the commit that implements T020 and the passing recipes of its acceptance"}
    goals = []
    description = "Publish the revision with these services. Set the revision of lean-categories to the one that the consumers use, run the complete tests on the locked toolchain and dependencies, and check in the research image that `lake build` passes and that `lake env lean` elaborates `import Mathlib`. Write `docs/releases/contract-services.md`: the revision, the locked dependencies, the protocol features, and the names of the tests of the milestones v2.13 to v2.15. The protocol number stays 3: every scenario of the release of feature 002 T006 passes unchanged."
    acceptance = "`git diff --stat` between the release of feature 002 T006 and this commit shows no changed file below `tests/scenarios/core/`; `just test-ci` exits 0; `git ls-remote origin main` prints the commit that the CI run tested."

<!-- itree-task-document:v1:end -->
