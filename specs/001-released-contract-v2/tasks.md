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

This milestone is delivered. The later moves of the toolchain are T020 (delivered) and T023 of [feature 002](../002-core-functorial-transport/tasks.md).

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

Role: integration. Agent: frontier for T036, T600 and T606, weaker otherwise.

The recorder, the reader and the publication are not written here. The recorder and the reader are the release of [ai-review-ci 000 T009](https://github.com/dzackgarza/ai-review-ci/blob/main/specs/000-feedback-loop/tasks.md). The publication is the native Git stage of the workflow of the repository `ai` ([ai 000 T004](https://github.com/dzackgarza/ai/blob/main/specs/000-feedback-loop/tasks.md)), which copies the finished records of a clone into `records/timing/` and stages them. This repository adds no second recorder, parser, history store or publication, and no program that commits or pushes by itself.

A record contains the run, its parent and its children, the source revision and the state of the working tree, the environment and the tool versions, the operation and its input, a monotonic start and end, and the exit status. Work that was not executed is recorded as not executed. The recorder does not change the output or the exit status of a run. The raw logs under `tests/logs/` and `tests/timing/records.jsonl` stay local and untracked. The mathematical tasks do not depend on this milestone.

### Unit 2: T037

Paths: `records/timing/**`, `README.md`
Budget: 1h

- [ ] T037 id = "T037"
    order = 1
    prerequisites = ["T022", "dzackgarza/lean-cas-dsl-leaf-contracts#19:T001", "dzackgarza/ai#84:T004", "dzackgarza/ai-review-ci#573:T009"]
    requirements = ["SC-002"]
    evidence = {"pending": "the commit that implements T037 and the passing recipes of its acceptance"}
    goals = []
    description = "Publish timing records through the native Git stage. The release of ai-review-ci 000 T009 records the run of `just test-commit` without a change of this repository. The checkout has the setting `git config speckit.nativeGit true`, without which the commit stage of the workflow publishes nothing. Run `just test-commit` once. After it has ended, commit through the commit stage of the workflow, which copies its finished record into `records/timing/` and adds the file to the commit; do not edit this file. The records of the commit stage itself stay local until the next commit. Add the section \"Timing records\" to `README.md`: where the published records are, which stage publishes them, and that `tests/logs/` and `tests/timing/` are local."
    acceptance = "`git ls-tree -r --name-only HEAD records/timing/ | wc -l` prints a positive number; `git check-ignore records/timing/x.jsonl` prints nothing; `git check-ignore tests/logs/x.log` prints the path; `just test-commit` exits 0."

### Unit 3: T038

Paths: `justfile`, `README.md`
Budget: 1h

- [ ] T038 id = "T038"
    order = 2
    prerequisites = ["T037"]
    requirements = ["SC-002"]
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
    requirements = ["SC-002"]
    evidence = {"pending": "the commit that implements T036 and the passing recipes of its acceptance"}
    goals = []
    description = "Record the selected routes of this repository with the shared recorder: `just setup`, one test through pytest, the commit hook, the push hook and the CI recipe. `tests/conftest.py` calls the recorder at the places where it now measures time itself, and its own clock is no longer the source of a duration; the selection of tests, the limits, the printed output and the exit statuses do not change. `uv sync` and `lake build cas-peer` are children of the setup record; fixture, call and teardown are children of a test. Write `tests/contract/test_timing_record.py` with the program `timing_child.py`, which exits with the status given as its argument. `test_nested_records`: a parent run starts a child with status 0 and a child with status 3; both child records name the parent, their intervals lie in the interval of the parent, and the statuses are 0 and 3. `test_failed_delivery`: the record directory is a path below a regular file, so that no user can create it; the parent still ends with the status 3 of its child, its log has a line that begins with `Timing record incomplete:` and names the failed path, which the released recorder writes, and `just timing-history` lists no completed run for it."
    acceptance = "`uv run --frozen --no-sync pytest -q tests/contract/test_timing_record.py` exits 0 with at least 2 passed tests and no skipped test. A run of `just setup` leaves a record with one child for `uv sync` and one for `lake build cas-peer`; `uv run --frozen --no-sync pytest -q tests/contract/test_peer.py::test_sdk_leaf_immediate` leaves one with fixture, call and teardown. `just test-commit` exits 0."

### Unit 5: T600

Paths: `tests/contract/prepare_timing_history.py`
Budget: 4h

- [ ] T600 id = "T600"
    order = 4
    prerequisites = ["T036"]
    requirements = ["SC-002"]
    evidence = {"pending": "the commit that implements T600 and the passing recipes of its acceptance"}
    goals = []
    description = "Prepare a published history of two revisions, in a copy of the repository. `uv run --frozen --no-sync python tests/contract/prepare_timing_history.py DIR` makes in the directory `DIR` a local bare repository `remote.git` with the present commit as `main`, and a clone `work` of it; the real remote is not used. **The clone.** The native Git stage of the repository ai publishes only to a remote of the owner on GitHub. The one remote `origin` of the clone therefore has the address `git@github.com:dzackgarza/timing-history.git`, a name that is never contacted: the script sets `GIT_SSH_COMMAND` for every command to the released program `$HOME/ai/scripts/tests/fixtures/native-git/ssh-transport` and `FIXTURE_HOSTED` to `DIR/remote.git`, and this program serves each fetch and push from that directory. The clone sets `url.<this address>.insteadOf` to the address itself, so that a rule of the machine that replaces `git@github.com:` does not apply to it. The clone has the setting `speckit.nativeGit true`, the value of `core.hooksPath` that `git rev-parse --path-format=absolute --git-path hooks` prints in this checkout, and the line `.specify/workflows/runs/` in `.git/info/exclude`. **The stage.** For a commit, the script stages the changed files and writes in `.specify/workflows/runs/0123abcd/` the file `state.json` with the fields `run_id: \"0123abcd\"`, `workflow_id: \"owner-sdd\"`, `status: \"running\"`, `current_step_id: \"plan-stage:git-commit-plan\"`, `inputs: {}` and `step_results: {}`, and the file `commit-message.txt`. It then runs `python3 $HOME/ai/spec-kit/workflows/git-stage.py commit` in the clone with `SPECKIT_GIT_RUN=0123abcd` and `SPECKIT_GIT_STEP=git-commit-plan`. For a push, `current_step_id` is `plan-stage:git-push-plan`, `SPECKIT_GIT_STEP` is `git-push-plan`, and the command is `git-stage.py push`. The file `spec-kit/workflows/test_native_timing_publication.py` of ai has the same preparation in its functions `setUp` and `checkpoint`. **The steps.** The script carries out these steps in their order, prints one line `<number> <name>: <exit status>` for each, and writes the number of a finished step to `DIR/steps.json`; when it is started again with the same `DIR`, it goes on with the first step that is not in this file. (1) `lake build flow` in `$HOME/ai/spec-kit/workflows/formal`, which is the program that `git-stage.py` starts, and `just setup` in the clone. (2) The first commit with a changed source, through the commit stage of the workflow; its commit hook is a recorded route. (3) to (5) The three other routes at this commit: one test through pytest, the push hook on the outgoing commit, and the recipe of the CI job, run locally as `QC_ENFORCEMENT=correctness just test-ci`. (6) to (9) The same four routes at a second commit with another source. (10) A run that fails, by a scenario with a wrong expected reply. (11) A run that is interrupted by its time limit. (12) The third commit through the commit stage, which publishes the finished records. (13) The push through the push stage, which updates `main` in `remote.git`. Steps 10 and 11 are finished when the run has ended with the expected failure; every other step must exit 0, and otherwise the script stops with exit status 1 and names the step."
    acceptance = "`uv run --frozen --no-sync python tests/contract/prepare_timing_history.py DIR`, with a new directory `DIR`, exits 0 and prints 13 lines; a second call with the same `DIR` exits 0 and runs no step; `git -C DIR/remote.git ls-tree -r --name-only HEAD -- records/timing` prints files that `git ls-tree -r --name-only HEAD -- records/timing` does not print; before and after these commands `git ls-remote origin main` prints the same commit; `just test-commit` exits 0."

### Unit 6: T606

Paths: `tests/contract/test_timing_publication.py`, `tests/conftest.py`, `pyproject.toml`
Budget: 3h

- [ ] T606 id = "T606"
    order = 5
    prerequisites = ["T600"]
    requirements = ["SC-002"]
    evidence = {"pending": "the commit that implements T606 and the passing recipes of its acceptance"}
    goals = []
    description = "Qualify the published history. The test `test_selected_core_history_publication` gets the directory that `prepare_timing_history.py` wrote by the option `--timing-history DIR` of pytest, which `tests/conftest.py` declares. It makes a fresh clone of `DIR/remote.git`, reads `records/timing/` of this clone with the shared reader and requires, for both revisions and all four routes: the revision, the state of the tree, the environment, the input, the parent and child runs, the duration and the actual result; one run is recorded as failed and one as interrupted; each run occurs once. The test starts no route, and it needs no `just setup` in the fresh clone. Records of the commit stage that publishes stay pending in `DIR/work` and appear with the next publication. The test has the marker `qualification`, which `pyproject.toml` declares and deselects by `addopts`: `just test` and the checks before a commit and a push do not start it. Without the option it fails with the command that prepares the directory. During work the test is run on a directory that was prepared once."
    acceptance = "`uv run --frozen --no-sync pytest -q -m qualification --timing-history DIR tests/contract/test_timing_publication.py::test_selected_core_history_publication` prints `1 passed` within 60 seconds, where `DIR` was prepared by the script at the commit before this one; the same command without `--timing-history DIR` prints `1 failed` and the command for the preparation; `just test-commit` exits 0 and does not start this test."

### Unit 7: T035

Paths: `justfile`, `tests/conftest.py`, `.github/workflows/ci.yml`, `README.md`, `records/timing/**`
Budget: 3h

- [ ] T035 id = "T035"
    order = 6
    prerequisites = ["T606"]
    requirements = ["SC-002"]
    evidence = {"pending": "the commit that implements T035 and the passing recipes of its acceptance"}
    goals = []
    description = "Record the remaining entry points in the same way, so that each of these recipes records its runs: `setup`, `test`, `test-file`, `export-api`, `_lean-axiom-audit`, `test-commit`, `test-push`, `test-ci`. Record as their children `lake build` with one child for each module that Lake reports, the `cas-peer` processes that a test starts and the programs that `cas-peer` starts. For the processes, start the commands of the recipes `test` and `test-file` under the observer of descendant processes of the release (ai-review-ci 000 T011): it records every process below the started command with its parent, start, end and exit status, so that neither `cas-peer` nor `tests/conftest.py` records a process of a backend. A module that Lake replays is recorded as replayed and not as new work. Preparation stays outside the commit and push checks. State in the section \"Timing records\" of `README.md` the present route: which recipes record, where the history is, and how it is read."
    acceptance = "For each of the recipes `setup`, `test`, `test-file`, `export-api`, `_lean-axiom-audit`, `test-commit`, `test-push` and `test-ci`, `just timing-history RECIPE` lists a run of this milestone; a run in which `CasContract/Port.lean` was edited has this module as new work and `CasContract/Failure.lean` as replayed; the run of `just test` has, for `tests/contract/test_peer.py::test_sdk_leaf_immediate`, a record of the process `cas-peer` and below it one of the program `tests/leaves/immediate.py`; `just test-push` exits 0. After the push, a fresh clone of the real remote has the records of this milestone, and `just timing-history test-commit` in it prints them."

## Milestone v2.14: The remaining services of the protocol

Deliverable: failure kinds, deferred programs, suspension, decision replies and routine observations with one scenario set for each
Inspect: run .lake/build/bin/cas-peer call tests/claims/services.json tests/scenarios/suspension-two-children.json and read the frames on standard error and the results on standard output
Acceptance: just test-push

Role: contract. Agent: frontier for T008, T603, T010, T605 and T011, weaker otherwise.

The protocol is `cas-computation/3`, and every frame has the fields that T007 of [feature 002](../002-core-functorial-transport/tasks.md) fixed. The names `scoped-values/2`, `deferred/2`, `suspend-resume/2`, `export-capture-frames/2` and `routine-observations/1` stay. The atomic publication of results, lost processes and stale references belong to feature 002 T003; the tests here do not repeat them.

Two commands of the peer program are used. `cas-peer run SCENARIO -- COMMAND` sends the requests of a file to one program and compares each reply with the expected one as JSON; it chooses nothing. `cas-peer call MANIFEST SCENARIO` (T604) does what a caller does: it selects the backend by the claims of a manifest, reads the reply, performs the steps of a deferred program and answers a suspension. It prints the result of each request or the kind of its failure. The function behind it, `CasContract.call` (T603), is in the library, so the Lean tests use the same path.

A *scenario* is a file under `tests/scenarios/` that `cas-peer run` sends to a small program under `tests/leaves/`. The programs return prescribed data. The manifest `tests/claims/services.json` claims with them the obligations that the scenarios use. The tests check the form of frames; they make no statement about a computed value.

### Unit 8: T008

Paths: `CasContract/Failure.lean`, `CasContract/Port.lean`, `CasContract/FailureTests.lean`, `CasContract.lean`, `api/kernel-service.md`
Budget: 3h

- [ ] T008 id = "T008"
    order = 7
    prerequisites = ["dzackgarza/lean-cas-dsl-leaf-contracts#19:T001"]
    requirements = ["FR-011"]
    evidence = {"pending": "the commit that implements T008 and the passing recipes of its acceptance"}
    goals = []
    description = "Complete the kinds of failure and read a reply. `Stratum` in `CasContract/Failure.lean` has `invalid`, `semanticAmbiguity`, `noImplementation`, `ambiguousRealization`, `unavailable` and `malformed`; add `internal` with its tag and the label `internal defect`, and add it to `Stratum.all`. `internal` is an exception without a tag that arises in the program of the caller. Add to `CasContract/Failure.lean` `structure CallFailure where (kind : Stratum) (subject message : String)`, whose `subject` is the operation, the claim, the pair of routes or the field that the failure is about, and `inductive ReplyOutcome | value (value : Json) (reply : Json) | suspended (reply : Json) | failed (f : CallFailure)`. Add `Reply.classify (request reply : Json) : ReplyOutcome` to `CasContract/Port.lean`. `status: \"error\"` with `kind` and `message` is `unavailable` with the operation as subject; `status: \"unsupported\"` with the operation of the request is `noImplementation` for this operation; an unknown status, another operation in `unsupported`, a missing or an unknown field, another `protocol` or `request_id` is `malformed` with the field as subject. Arbitrary data in the value of a reply of the right form is accepted: a wrong value is not a failure of the protocol. Rewrite the table of the section \"Framing, failures and authority\" of `api/kernel-service.md` with these names; it has one row for each kind with the inputs that lead to it, as listed in this task and in T603. After the push of this milestone, close pull request #6 of this repository, which contains a former version of `internal`, with a reference to the commit; this is no part of the commit."
    acceptance = "`just test-file CasContract/FailureTests.lean` exits 0 and does not print `No result`. The file evaluates `Reply.classify` on one complete reply frame for each line of the description: `error`, `unsupported` with the operation of the request, `unsupported` with another one, an unknown status, a missing `exports`, an additional field, a missing `protocol`, and an accepted reply with an arbitrary JSON object as value; each check states the kind and the subject. `Stratum.all` has 7 entries with distinct tags. `just test-commit` exits 0."

### Unit 9: T603

Paths: `CasContract/Call.lean`, `CasContract/CallTests.lean`, `CasContract.lean`, `tests/leaves/scripted.py`, `tests/leaves/scripted/*.json`
Budget: 4h

- [ ] T603 id = "T603"
    order = 8
    prerequisites = ["T008"]
    requirements = ["FR-011", "FR-020"]
    evidence = {"pending": "the commit that implements T603 and the passing recipes of its acceptance"}
    goals = []
    description = "One call from a manifest to a value or a failure, as a function of the library. `CasContract/Call.lean` defines the state of a caller and one step:\n\n`structure CallState where (tokens : Array (Nat × String) := #[]) (nextRequest : List (Nat × Nat) := [])`\n\n`def call (v : Vocabulary) (ports) (manifest step : Json) (state : CallState) (send : Nat → Json → IO Json) : MetaM (ReplyOutcome × CallState)`\n\n`ports` is the argument of `ClaimManifest.admit`, and `send i frame` passes a frame to the backend with the number i in the manifest and returns its reply. The caller keeps the state from one step to the next. **Tokens.** `tokens` has one entry for each token that a backend has issued: the number of the backend and the token. The caller never shows a token itself. When a reply arrives, each token of its list `exports` is added to `tokens` in the order of the list, and at every place of the reply `{\"ctor\":\"opaqueData\",\"args\":[token]}` the token is replaced by its name, which is `t0` for the first entry of `tokens`, `t1` for the second, and so on. A later request writes this name at the same place. The names belong to this caller alone; the lifetime of a token is that of feature 002 T003, and a scenario of `run` binds the tokens themselves. **Numbers.** `nextRequest` has the next number of a request for each backend; a backend without an entry has 1. `call` sets `request_id` of every frame that it sends from this list and increases the entry; a number that the step has is not sent. A step has the field `request`, as in every scenario, and may have the field `routes` with `{\"category\": …, \"pair\": …}`: the caller wrote no name of a functor, and the meaning of the request depends on this published pair. `call` works in this order and stops at the first failure. (1) `LeafManifest.parse`: the code `malformed` gives the kind `malformed` with the position as subject. (2) `ClaimManifest.admit`: each of the codes E1 to E14 gives `invalid` with the position as subject and the line `<code> <position>: <message>` as message, and the code `malformed` gives the kind `malformed` with the position as subject. A manifest of format 2 is admitted by `Manifest.admit`; a refusal is `invalid` with the position `registrations[i]` as subject. It has no claims and no `answers`: step (3) uses only the published answer, and step (5) uses only the registrations. (3) The pair of `routes`: if its published answer or the entry of the manifest in `answers` is a cell or a preference, the call goes on; if the answer is `distinct`, or if there is none, the kind is `semanticAmbiguity` with the pair as subject and the names of both routes in the message; an unknown pair is `invalid`. (4) Each name of a token in the request is looked up in `tokens`. A name without an entry is an exception without a tag. (5) `readObject` and `selectObject` of feature 004, for which a value that a backend keeps is an unknown term. `call` uses only the facts that `readObject` finds in the request; the further evidence that the kernel has for a claim with the dispatch `carried` or `decided` is not available here, and where the answer depends on it, it is `undetermined`. The answers of `selectObject`: a claim gives the backend, also if some regions of the host are undecided, as long as the claim contains the object in every cell that remains; `ambiguous` gives `ambiguousRealization` with the obligation as subject and the backends in the message; `inProgress`, `unclaimed` and `undetermined` give `noImplementation` with the operation as subject, and the message names the cell or the missing fact; an extension gives `noImplementation` with the message `served by the extension <id>`, because only the kernel evaluates published bodies. An operation without obligation is looked up in the registrations: none gives `noImplementation`, and several give `ambiguousRealization`. (6) A token in the request that another backend issued gives `unavailable` with the operation as subject, and nothing is sent. Otherwise each name is replaced by its token, and the frame is passed to `send`; an exception of `send` is `unavailable`. (7) `Reply.classify`, and the entries for the tokens of the reply. (8) An exception without a tag that arises in one of these steps of the caller is `internal`, with the operation as subject and the text of the exception as message."
    acceptance = "`just test-file CasContract/CallTests.lean` exits 0 and does not print `No result`. The file runs the whole path with real pipes. The task writes `tests/leaves/scripted.py REPLIES`: it announces itself and answers `hello` with the functions of `cas_port`, then writes the k-th entry of the list `replies` of the JSON file REPLIES as the answer to the k-th frame that it reads, without a change, and ends when it has no entry left or its input ends. In the test, `send i frame` starts this program for the backend i with the first frame, with the opening exchange that `cas-peer run` uses, writes the frame with `writeFrame` and reads the reply with `readFrame` of `CasContract/Port.lean`, and adds the frame to a list of the sent frames, by which the test decides what was sent. The programs are ended after each check. The files `tests/leaves/scripted/*.json` have the replies. The file checks: with `tests/claims/finite.json` a request for `046.nth` gives the value of the reply, and two such requests that have the number 7 in the step are sent with the numbers 1 and 2; with a manifest that the test builds and in which one backend claims or registers the operations of `tests/scenarios/core/maps.json`, step 0 gives a value in which the token of the reply is replaced by `t0`, and step 1, with `t0` in place of `m`, is sent with the token of the reply; with a second manifest, in which another backend has the operation of step 1, step 1 gives `unavailable` and is not sent; with two more manifests for a request `mor.sets.apply` with a map whose data have the name `t0`: a claim of `001.evaluate` with `\"inside\": []` sends the frame, and a claim restricted to `clf.arrows_sets.injective` gives `noImplementation` with the subject `mor.sets.apply` and sends nothing; a request with the name `t5`, which has no entry, gives `internal` and is not sent; a manifest of format 2 gives the value of the reply, and one with an invalid second row gives `invalid` with the subject `registrations[1]`. Each check states the kind and the subject of a failure. `just test-commit` exits 0."

### Unit 10: T604

Paths: `peer/Driver.lean`, `peer/README.md`, `tests/leaves/failing.py`, `tests/claims/services.json`, `tests/scenarios/failures-*.json`, `tests/contract/test_failures.py`
Budget: 3h

- [ ] T604 id = "T604"
    order = 9
    prerequisites = ["T603"]
    requirements = ["FR-011", "FR-020"]
    evidence = {"pending": "the commit that implements T604 and the passing recipes of its acceptance"}
    goals = []
    description = "The command `cas-peer call MANIFEST SCENARIO` in `peer/Driver.lean`. It calls `CasContract.call` for the steps of the file in their order and passes the state from each step to the next. It starts the program of a backend when the first request goes to it, with the opening exchange of `run`, and ends the programs at the end of the run. A program that cannot be started or that ends without a reply is an exception of `send`. When the opening exchange agreed on `routine-observations/1`, `send` checks the field `routines` of a reply with `splitRoutineObservations` and returns the reply without this field; a wrong entry gives `malformed` with the subject `routines`. It prints one JSON line for each step: `{\"step\":k,\"status\":\"ok\",\"value\":…}` or `{\"step\":k,\"status\":\"failed\",\"kind\":…,\"subject\":…,\"message\":…}`. The kind is the name of the constructor of `Stratum`. The run ends after the first failed step with exit status 1, and otherwise with 0. The frames are printed on standard error, as by `run`. The fields of a scenario that prescribe a reply are for `run`; `call` does not read them. `peer/README.md` describes the command, the lines, the names `t0`, `t1`, … of the tokens, the numbers of the requests and the difference from `run`. Write `tests/leaves/failing.py`, which sends the reply that its argument names, and `tests/claims/services.json`, in which this program and the later programs of this milestone claim the obligations that the scenarios use."
    acceptance = "`uv run --frozen --no-sync pytest -q tests/contract/test_failures.py` exits 0 with at least 8 passed tests and no skipped test: with `tests/leaves/failing.py` the scenarios give an accepted value, `unavailable` for `error`, `noImplementation` for `unsupported`, and `malformed` for another operation in `unsupported`, for an unknown status and for a missing `exports`; a scenario with two steps for one backend has the numbers 1 and 2 in its two request frames on standard error; a program that `cas_session.serve` runs, which offers `routine-observations/1`, gives an accepted value. Each test checks the exit status, and each test of a failure the fields `kind` and `subject` of the printed line. `just test-commit` exits 0."

### Unit 11: T601

Paths: `CasContract/FailureTests.lean`, `tests/leaves/scripted/*.json`, `tests/contract/test_failures.py`, `tests/claims/failures/missing-command.json`, `tests/claims/failures/no-routes.json`, `tests/leaves/failing.py`, `tests/scenarios/failures-*.json`
Budget: 3h

- [ ] T601 id = "T601"
    order = 10
    prerequisites = ["T604"]
    requirements = ["FR-011"]
    evidence = {"pending": "the commit that implements T601 and the passing recipes of its acceptance"}
    goals = []
    description = "Test that each of the seven kinds is reached from an actual input, through `cas-peer call` in `test_failures.py` and through `CasContract.call` in `CasContract/FailureTests.lean`. The inputs are the same files in both. (a) `invalid`: `tests/claims/refused/E1.json`, whose second claim names the unpublished obligation `046.nht`; the subject is `claims[1].obligation`. (b) `semanticAmbiguity`: a request with the field `routes` for the pair `rc.rings.monoids` of `cat.rings`, with `tests/claims/services.json`. The two routes from rings to monoids are the additive and the multiplicative monoid, and the published answer is `two names`; the subject is the pair, and the message has both names, `AdditiveMonoid()` and `MultiplicativeMonoid()`. Only `FailureTests.lean` tests in addition a pair without an answer, with a vocabulary that the test builds, because the published catalogue leaves no pair open. (c) `ambiguousRealization`: `tests/claims/two-backends.json` with a request for the element at position 3 of the residues modulo 5, which the two backends claim; the subject is `046.nth`. (d) `noImplementation`: `tests/claims/finite.json` with the element at position 4 of the enumerated integers, and the reply `unsupported`. (e) `unavailable`: `tests/claims/failures/missing-command.json`, whose backend has a command that does not exist, and a program that ends without a reply. (f) `malformed`: a reply with an unknown field, and `tests/claims/failures/no-routes.json`, a manifest without the field `routes`. (g) `internal`: a scenario whose second step has the token name `t0` although the first reply exported no token, so that the caller cannot write its request. In Lean, `send` is that of T603, which `FailureTests.lean` imports from `CasContract/CallTests.lean`: for (d) and (f) it starts `tests/leaves/scripted.py` with a file that has the reply frame of the scenario; for (e) it starts the command that does not exist, and in the second case `scripted.py` with an empty list of replies; for the other cases the test requires that the list of sent frames stays empty, in case (g) for the second step."
    acceptance = "`uv run --frozen --no-sync pytest -q tests/contract/test_failures.py` exits 0 with at least 14 passed tests and no skipped test, and `just test-file CasContract/FailureTests.lean` exits 0 and does not print `No result`. Each case checks the kind and the subject. One test in each language collects the kinds of its cases and requires that they are the seven of `Stratum.all`. `just test-commit` exits 0."

### Unit 12: T009

Paths: `CasContract/Port.lean`, `CasContract/Call.lean`, `peer/README.md`, `python/cas_port.py`, `api/deferred.schema.json`, `api/kernel-service.md`, `tests/claims/services.json`, `tests/contract/test_deferred.py`, `tests/leaves/deferred.py`, `tests/scenarios/deferred-*.json`
Budget: 3h

- [ ] T009 id = "T009"
    order = 11
    prerequisites = ["dzackgarza/lean-cas-dsl-leaf-contracts#16:T007", "T601"]
    requirements = ["FR-009", "FR-020"]
    evidence = {"pending": "the commit that implements T009 and the passing recipes of its acceptance"}
    goals = []
    description = "Use the one Python control codec, ordered decoder and template walker of 002 T007 for deferred programs and noImplementation results. Keep live occurrence and owner checks in the gateway. Exercise these controls through the existing real peer. Deferred programs. A backend returns `{\"ctor\":\"deferredData\",\"args\":[calls,template]}` as the value of an ordinary reply; `resultRef(i)` in a later call or in the template is the result of call i, and `inputRef(path)` in a call or in the template is the part of the original request at `path`, whose steps are the names of fields and the positions in lists. `DeferredData.decode`, `DeferredCall.decode` and `deferred_computation` exist. Add `DeferredData.step` in `CasContract/Port.lean`, which replaces these two references in a call by the results so far and by the parts of the request; a path that does not exist is `malformed` with the subject `inputRef`. `CasContract.call` uses it: when the value of a reply is a `deferredData`, each of its calls is a new call by the same manifest from step (4) of T603 on, with its own selection and its own request number, and the value of the original request is the template with the results at the places of the references. When no claim covers the operation of a call, the original request ends with `noImplementation`, and the failure names the operation of this call and not that of the original request. State the rule and the number of the call in `api/kernel-service.md`. The Lean and the Python decoder and the JSON schema refuse the same frames; what the schema cannot state is the bound on the number of a reference and the existence of a path. The calls `$cas.project` and `$cas.apply`, which today only the Python decoder accepts, belong to T605."
    acceptance = "`test_deferred.py` checks with both decoders: two calls of which the second contains `resultRef(0)` are accepted, and in the transcript of `cas-peer call` the second frame that is sent for them has the first result at this place and the printed value is the filled template; `resultRef(1)` in call 1, `resultRef(2)` in a template after two calls and a `deferredData` inside an argument are refused as `malformed`; `inputRef([\"args\",0])` in a call is replaced by the first argument of the original request in the frame that is sent, and `inputRef([\"args\",9])` is `malformed`; a program whose second call names an operation without a claim ends with `noImplementation` for that operation; the request that follows a deferred program with two calls to the same backend has the number 4. `uv run --frozen --no-sync pytest -q tests/contract/test_deferred.py` exits 0 with at least 7 passed tests and no skipped test. `just test-commit` exits 0."

### Unit 13: T010

Paths: `CasContract/Port.lean`, `CasContract/Call.lean`, `peer/README.md`, `python/cas_session.py`, `api/python-sdk.md`, `api/README.md`, `api/kernel-service.md`, `tests/claims/services.json`, `tests/contract/test_suspension.py`, `tests/leaves/suspending.py`, `tests/scenarios/suspension-*.json`
Budget: 4h

- [ ] T010 id = "T010"
    order = 12
    prerequisites = ["dzackgarza/lean-cas-dsl-leaf-contracts#16:T007", "T009"]
    requirements = ["FR-010", "FR-020"]
    evidence = {"pending": "the commit that implements T010 and the passing recipes of its acceptance"}
    goals = []
    description = "Use the one Python control codec, ordered decoder and template walker of 002 T007 for repeated suspension, ordered captures and results, and noImplementation replies. Keep live occurrence and owner checks in the gateway. Exercise these controls through the existing real peer. Suspension with an answer for a missing implementation. A backend that needs further values replies with exactly `protocol` (3), `request_id`, `status: \"suspended\"`, `continuation`, `captures`, `calls` (not empty) and `exports`; the caller answers with `$cas.resume`, in which capture i has the slot i and call j the slot c + j for c captures. Add the Lean decoder of this reply and the encoder of the resume frame. `CasContract.call` answers a suspension: it makes each call j by the same manifest, as T009 does for the calls of a deferred program, keeps a table of the slots, writes the resume frame, sends it to the backend that suspended, and reads the next reply in the same way, until a reply with a value or a failure. **Slots.** The entries of `captures` and `results` in the resume frame are the references `scopeRef(0)`, …, `scopeRef(c+n-1)` for n calls, as the SDK requires, and an entry of `results` is the constructor below where a call has no implementation. The caller keeps the value of each slot: slot i has the value of capture i and slot c + j the result of call j. In the reply to this frame it replaces each `scopeRef(slot)`, in the calls, in the captures, in the arguments of these calls and in the final value, by the value of the slot, before a call is sent or a value is printed. The table is valid for this reply only: the next resume frame has its own table, whose captures already have their values. A slot that is not in the table, and each `scopeRef` in the first reply to an ordinary request, is `malformed` with the subject `scopeRef`. When no claim covers call j, the entry j of `results` is `{\"ctor\":\"noImplementation\",\"args\":[operation,input]}` and the exchange goes on. Any other failure of call j ends the original request with this failure; no resume frame is sent, and the continuation is given up. Only the caller writes this constructor: the Lean decoder and the SDK refuse a reply that contains it at any depth, and the SDK raises before the frame is written. Add the class `NoImplementation(operation, input)` to `python/cas_session.py`; a generator that yielded a suspension receives it at the place of the call, and a `Proxy` at the other places. A continuation is used once. The scenario `tests/scenarios/suspension-two-children.json` has the suspension with two calls, the first with a claim and the second without one. The operand `inputRef(path)` in a reply to a resume frame addresses the original request, not the resume frame. Create `api/python-sdk.md` with the reference of `cas_session` (serve, export, keep, suspend, NoImplementation) and link it in `api/README.md`; every fence of this file has a mark."
    acceptance = "`test_suspension.py`: a program suspends with two calls, receives a proxy and `NoImplementation(\"op.x\", \"in.x\")`, suspends a second time with another continuation, and returns; the resume frames in the transcript of `cas-peer call` have the results at the slots c + j. `.lake/build/bin/cas-peer call tests/claims/services.json tests/scenarios/suspension-two-children.json` exits 0 and prints the value of the last reply. The second suspension has a call with the result of the first call of the first suspension as its argument: the frame that is sent for this call has the value and no `scopeRef`, and the printed value has no `scopeRef`; a program that names the slot c + n, for which it writes its frame without the SDK, because the SDK refuses this slot, gives `malformed` with the subject `scopeRef`. When a call of a suspension gets the reply `error`, the original request ends with `unavailable`, and the transcript has no resume frame. A second resume with a used continuation, which the test sends itself, gets a reply with `status: \"error\"`, and the generator does not run again; an empty list of calls is refused; a reply that contains `noImplementation` raises in the SDK, and the transcript has no frame for it. `uv run --frozen --no-sync pytest -q tests/contract/test_suspension.py` exits 0 with at least 7 passed tests and no skipped test. `just test-commit` exits 0."

### Unit 14: T605

Paths: `CasContract/Port.lean`, `CasContract/Call.lean`, `python/cas_port.py`, `api/deferred.schema.json`, `api/kernel-service.md`, `api/python-sdk.md`, `tests/claims/services.json`, `tests/contract/test_graph_controls.py`, `tests/leaves/controls.py`, `tests/scenarios/controls-*.json`
Budget: 3h

- [ ] T605 id = "T605"
    order = 13
    prerequisites = ["dzackgarza/lean-cas-dsl-leaf-contracts#16:T007", "T010"]
    requirements = ["FR-005", "FR-009", "FR-020"]
    evidence = {"pending": "the commit that implements T605 and the passing recipes of its acceptance"}
    goals = []
    description = "Use the one Python control codec, ordered decoder and template walker of 002 T007 for project and apply controls. Keep live occurrence and owner checks in the gateway. Exercise these controls through the existing real peer. The two controls of a list of calls. A call of a deferred program or of a suspension may be, in place of an ordinary call, `{\"op\":\"$cas.project\",\"args\":{\"value\":V,\"field\":k}}` or `{\"op\":\"$cas.apply\",\"args\":{\"value\":V,\"arguments\":[x]}}`, where V is a `resultRef`, `inputRef` or `scopeRef`. `Proxy.project` and `Proxy.apply` of the SDK and the Python decoder write and accept them; extend the Lean decoder `DeferredCall.decode` and the JSON schema, so that all three accept and refuse the same frames. A control has no field `input`, and it has a result number like every other call. `CasContract.call` evaluates it after V is replaced by its value. **Project.** The value is a record `{\"ctor\":c,\"args\":[a0,…]}`, the result is its entry with the number k, and no frame is sent. A value that is no record, a kept value (`opaqueData`), which has no visible fields, and a number k that does not occur are `malformed` with the subject `$cas.project`. **Apply.** The value is a map of sets `map_data(X, Y, data)`, whose `data` may be a kept value. The caller makes the ordinary request for `mor.sets.apply` with this map and x, in the form that `Backend.primitiveRequest` of feature 002 T002 gives, and this request goes through the steps from (4) of T603 on, as every call does: it has its own request number, and a kept value goes to the backend that issued it. `tests/claims/services.json` claims `001.evaluate` with `\"inside\": []`, so that this claim contains a map whose data are kept. Another value, and a list `arguments` whose length is not 1, are `malformed` with the subject `$cas.apply`. A map of another category is first sent through its functor to sets by an ordinary call. State both rules with one example each in `api/kernel-service.md` and in `api/python-sdk.md`."
    acceptance = "`test_graph_controls.py`: a deferred program with a call whose result is a pair and `$cas.project` with the field 1 prints the second component, and the transcript of `cas-peer call` has no frame for the control; the field 2 of this pair and a projection of a kept value are `malformed` with the subject `$cas.project`; `$cas.apply` with a map that the backend keeps and an element sends one frame with the operation `mor.sets.apply` and the token of the map, and prints the value of its reply; `$cas.apply` with a natural number as value is `malformed`; a suspension whose calls come from `Proxy.project` and `Proxy.apply` gives the same two values. The Lean decoder, the Python decoder and the JSON schema accept both controls and refuse each of them with a field `input`. `uv run --frozen --no-sync pytest -q tests/contract/test_graph_controls.py` exits 0 with at least 6 passed tests and no skipped test. `just test-commit` exits 0."

### Unit 15: T011

Paths: `CasContract/Port.lean`, `CasContract/Call.lean`, `peer/Driver.lean`, `peer/README.md`, `python/cas_session.py`, `api/python-sdk.md`, `api/kernel-service.md`, `tests/claims/services.json`, `tests/contract/test_decision.py`, `tests/leaves/predicate.py`, `tests/scenarios/decision-*.json`
Budget: 3h

- [ ] T011 id = "T011"
    order = 14
    prerequisites = ["T605"]
    requirements = ["FR-012", "FR-020"]
    evidence = {"pending": "the commit that implements T011 and the passing recipes of its acceptance"}
    goals = []
    description = "Replies to yes/no questions. A question is a request for a property or for a map into the set of truth values (`obj.sets.truth_values`). The value of its reply, given directly, by a deferred program or after a suspension, is one of `{\"ctor\":\"some\",\"args\":[{\"ctor\":\"true\",\"args\":[]}]}`, `{\"ctor\":\"some\",\"args\":[{\"ctor\":\"false\",\"args\":[]}]}` and `{\"ctor\":\"none\",\"args\":[]}`. This is the form in which version 1 already answers `mor.sets.map_eq` (feature 002 T002); no present reply changes. The exact value `{\"bool\": b}` of feature 003 is the form of a truth value as an element or as an argument, and it is no answer to a question. Define in `CasContract/Port.lean` the inductive type `Decision` with `yes`, `no` and `unknown`, its decoder and its encoder. `unknown` states that the backend did not establish an answer: it is neither a truth value nor one of the kinds of failure, and there is no `status` for it. `CasContract.call` decodes the final value of a question and gives `malformed` for another value; `cas-peer call` applies the same decoder to this value and prints the additional field `\"decision\"` with `\"yes\"`, `\"no\"` or `\"unknown\"`. Whether a request is a question is read from the published type of the operation. Add `cas_session.decision(value)`, which takes `True`, `False` or `None` and returns the packet. State in `api/kernel-service.md` that a backend answers `none` only when its method gives no answer and that `none` is never a replacement for `false`."
    acceptance = "`test_decision.py`: the three packets decode to `yes`, `no` and `unknown`, `decision` followed by the decoder is the identity on these three, and each packet arrives also through a deferred program; the values `true`, `{\"bool\": true}`, `\"yes\"`, `null`, `{\"ctor\":\"true\",\"args\":[]}` and a reply with `status: \"unknown\"` are `malformed`. `uv run --frozen --no-sync pytest -q tests/contract/test_decision.py` exits 0 with at least 9 passed tests and no skipped test. `just test-commit` exits 0."

### Unit 16: T012

Paths: `python/cas_session.py`, `api/python-sdk.md`, `tests/claims/services.json`, `tests/contract/test_routines.py`, `tests/leaves/failing.py`, `tests/leaves/immediate.py`, `tests/scenarios/routines-*.json`
Budget: 3h

- [ ] T012 id = "T012"
    order = 15
    prerequisites = ["T011"]
    requirements = ["FR-013", "FR-023"]
    evidence = {"pending": "the commit that implements T012 and the passing recipes of its acceptance"}
    goals = []
    description = "Routine observations and the log of the SDK. When the caller asks for `routine-observations/1` in `hello`, every ordinary, deferred and suspended reply has the field `routines` with one entry `entrypoint` for the handler and one entry `delegated` for each call of `invoke_routine`; without the request there is no such field. The entries carry no authority: no decision of a caller reads them. Add a log on standard error with one line for each received and each sent frame (request id, operation, status), for the start and the end of a handler, and for each export, suspension, resume and discard. The log has no argument and no value of a request, and standard output has frames only. The caller of `cas-peer` asks for the feature whenever the program offers it. The case without the feature is therefore no scenario: the test starts the program itself and writes `hello` without `routine-observations/1` with the functions of `cas_port`. The SDK writes only correct entries. For the refused entry `tests/leaves/failing.py` gets the argument `routine-role`: it offers `routine-observations/1` and writes a reply, without the SDK, whose list `routines` has one complete entry with the role `other`. `tests/claims/services.json` has this program as a further backend, with a claim that no other scenario uses. `api/python-sdk.md` describes the negotiation: the field `\"routine_observations\": true` in `hello` and in its acknowledgement, and that neither frame has it when the program does not offer the feature."
    acceptance = "`test_routines.py`: with the feature a handler that calls `invoke_routine` once gives one `entrypoint` and one `delegated` entry; without it the reply has no field `routines`; a deferred and a suspended reply have the field `routines` with the entry `entrypoint`; a reply in which an entry of `routines` has the role `other` ends `cas-peer run` with exit status 1 and the message `a routine observation has an unknown role`, and is `malformed` with the subject `routines` for `cas-peer call`; for the scenario with an export, an invocation and a discard, which `cas-peer run` sends, the number of frame lines on standard error equals the number of frames, the log has one start line and one end line for each handler, one line for the export and one for the discard, and a marker string in the arguments does not occur there; for a scenario with a suspension the log has one line for the suspension and one for the resume. `uv run --frozen --no-sync pytest -q tests/contract/test_routines.py` exits 0 with at least 6 passed tests and no skipped test. `just test-commit` exits 0."

## Milestone v2.15: Public documents, helpers for authors and the published revision

Deliverable: documents in which every example frame is replayed by a test, an interface export with its flags, Python helpers for one category, and one published revision
Inspect: run uv run --frozen --no-sync pytest -q tests/contract/test_document_examples.py::test_examples and open api/README.md
Acceptance: just test-ci

Role: contract. Agent: frontier for T013 and T014, weaker otherwise.

The documents under `api/` state the form of requests and replies. The statement of an operation, its laws and its regions are in the generated files `api/obligations/`, `api/regions/` and `api/routes/` of [feature 004](../004-claims/spec.md) and are linked, not repeated. The value forms of a category are written with the contract tasks of that category.

### Unit 17: T013

Paths: `api/kernel-service.md`, `api/README.md`, `api/wire-examples.md`, `api/manifest.md`, `python/cas_port.py`, `api/python-sdk.md`, `api/independent.md`
Budget: 4h

- [ ] T013 id = "T013"
    order = 16
    prerequisites = ["T012"]
    requirements = ["FR-004", "FR-017", "FR-018", "FR-019", "SC-004"]
    evidence = {"pending": "the commit that implements T013 and the passing recipes of its acceptance"}
    goals = []
    description = "Bring the public documents to the present protocol. Delete the introductions that describe protocol 3 as planned, the section \"Compatibility with earlier boundary reports\" of `api/wire-examples.md` and the remarks on earlier frames in `python/cas_port.py` (`lift_images`, `lift_parameters`), and in `api/wire-examples.md` the clause \"the historical omission-as-empty branch must be removed\", because feature 002 T002 removes this branch. Each example frame has the field `protocol`, and each example of an `ok` or a `suspended` reply has the field `exports`. Each example is one complete JSON document in a fence that is marked `json`, and a fragment is marked `text`. No document gives a rule that chooses a route by its length or by the nearest binding: `api/manifest.md` links the selection rule of the manifest format. `api/wire-examples.md` tells the two forms of a rational number apart. The older record `[n, d]`, which stays the form of the requests that had it before feature 003, is admitted by its two fields and a positive denominator, and its greatest common divisor is not checked. The exact value `{\"rat\": [n, d]}` of feature 003 is in its normal form, with a positive denominator and greatest common divisor 1, and another pair is malformed. This normal form is part of the form of a value; no other condition for admission needs a computation. A frame that an actual reply produced is called the retained result of the request. Mathematical definitions in these files are replaced by links to the generated rows. It tells the two places of a truth value apart: `{\"bool\": b}` is an element or an argument, and the answer to a question is one of the three packets of T011. State with one example each, under the headings `### The two forms of a rational number`, `### A truth value and an answer`, `### A derived operation` and `### The action of a functor on a map` of `api/wire-examples.md`, the two rules above and these two: a derived operation is evaluated by the caller from its published body, and the backend receives requests for primitives with their actual arguments; a request for the action of a functor on a map has the source map, the parameters in order and both images that were computed before."
    acceptance = "`git grep -n -i legacy -- api python` prints nothing; `git grep -n -i -E \"nearest|route length|producer receipt|earlier boundary|planned core contract\" -- api python` prints nothing; `grep -n -i historical python/cas_port.py` and `grep -n omission-as-empty api/wire-examples.md` print nothing; `grep -c -x -E '### (The two forms of a rational number|A truth value and an answer|A derived operation|The action of a functor on a map)' api/wire-examples.md` prints 4, and under each heading there is a fence marked `json`; `awk 'FNR==1{n=0} /^```/{n++; if (n%2==1 && $0==\"```\") print FILENAME\":\"FNR}' api/*.md` prints nothing, that is, every fence has a mark; `just test` exits 0; `just test-commit` exits 0."

### Unit 18: T602

Paths: `tests/contract/test_document_examples.py`, `tests/scenarios/document-examples-*.json`
Budget: 2h

- [ ] T602 id = "T602"
    order = 17
    prerequisites = ["T013"]
    requirements = ["FR-019", "SC-004"]
    evidence = {"pending": "the commit that implements T602 and the passing recipes of its acceptance"}
    goals = []
    description = "Test the examples of the documents. `test_examples` reads every fence marked `json` of the files `api/*.md`, finds the frames with a number among them by the field `request_id`, groups a request with the reply of the same id, and replays the pair with `.lake/build/bin/cas-peer run` against `peer/protocol_peer.py`; a file `document-examples-<name>.json` adds the partner of a frame that stands alone in the document. The test fails for a frame that no scenario uses and prints the file and the line. `test_other_examples` parses the remaining fences: manifests by `.lake/build/bin/cas-peer manifest`; the frames `ready` and `hello` of the opening exchange by the functions of `cas_port` that read them; values with a constructor or with the tag of an exact value by the decoder for it. A fence of another kind fails the test, so a bare list is marked `text` or is shown inside its frame. `test_changed_example` replays one copy in which the field `exports` of the reply is deleted and requires a difference at this field."
    acceptance = "`uv run --frozen --no-sync pytest -q -s tests/contract/test_document_examples.py` exits 0 with at least 3 passed tests and no skipped test. The output of the test gives the number of replayed frames, which equals the number of fences with `request_id` in `api/*.md`. `just test-commit` exits 0."

### Unit 19: T014

Paths: `tools/export_declared_ports.lean`, `CasContract/Interface.lean`, `tools/export_api.py`, `api/README.md`, `api/declared-ports.json`, `api/extension-ports.json`, `tools/probes/functor_flags.lean`, `tests/contract/test_interfaces.py`
Budget: 3h

- [ ] T014 id = "T014"
    order = 18
    prerequisites = ["T602"]
    requirements = ["FR-014", "FR-015", "SC-005"]
    evidence = {"pending": "the commit that implements T014 and the passing recipes of its acceptance"}
    goals = []
    description = "Complete the export of the interface of a category. The file has one entry for each category expression that is the source of an exported functor or the domain of an operation. Each entry of `categoryInterfaces` in `api/declared-ports.json` has the constructors of objects and of maps, the operations at their actual domains, the functors that leave the category with their two actions, and for each of them the parameters in order, the choices and comparisons and the layout of the result. The addresses are the function `InterfacePort.publication` applied to the ports that the admission of a manifest accepts; the exporter has no list of its own. The boolean `structural` stands in every row of `functors` and is read from the registry row; it is present for all rows today and is now checked. Constructors of categories stay in a separate list."
    acceptance = "`test_interfaces.py`: every row of `functors` has a boolean `structural`, and `lake env lean tools/probes/functor_flags.lean` prints one line `<id> <true|false>` for each functor row of the registry snapshot of the pinned lean-categories: the set of these pairs equals the set of the pairs (`id`, `structural`) of `functors`; for each port in `declared-ports.json` that belongs to no obligation a registration is admitted, and with another category or with the input form of another operation it is refused; for each exported obligation with a request a claim on every object of its source is admitted by a manifest with an entry in `answers` for each pair that `api/routes/` shows as open, with a region that is not published it is refused with E3, and with a host that is not its source with E2; the entry of the category expression `Core(cat.sets)`, the constructor `ctor.core` applied to `cat.sets`, contains the cardinality functor with its action on isomorphisms. `uv run --frozen --no-sync pytest -q tests/contract/test_interfaces.py` exits 0 with at least 3 passed tests and no skipped test. `just check-export` exits 0. `just test-commit` exits 0."

### Unit 20: T015

Paths: `python/cas_interfaces.py`, `api/python-sdk.md`, `tests/contract/test_interfaces.py`, `tests/leaves/sets_category.py`, `tests/scenarios/sets-category.json`, `specs/001-released-contract-v2/quickstart.md`
Budget: 3h

- [ ] T015 id = "T015"
    order = 19
    prerequisites = ["T014"]
    requirements = ["FR-016", "FR-017", "FR-018", "SC-003"]
    evidence = {"pending": "the commit that implements T015 and the passing recipes of its acceptance"}
    goals = []
    description = "Helpers for the author of a category. `cas_interfaces.load_interfaces(path)` gives a category with its constructors, calls and result layouts. `CategoryAPI.call` checks today the operation and the input form in two separate lists; it now looks up the exact pair at the category expression. A parameter that depends on another one is an explicit descriptor. A category is found by its expression as data and not by a printed name. The helpers choose no backend and define no form of their own. Write `tests/leaves/sets_category.py`, which serves requests for `cat.sets` with prescribed data and builds every reply with these helpers: one immediate reply, one deferred program, one suspension with a result and a `noImplementation` entry, one export with an invocation, and one discard. Update the command of User Story 1 in the quickstart."
    acceptance = "`.lake/build/bin/cas-peer run tests/scenarios/sets-category.json -- .venv/bin/python tests/leaves/sets_category.py` exits 0; `load_interfaces(\"api/declared-ports.json\").category({\"kind\": \"atom\", \"id\": \"cat.sets\"})` returns the constructors of objects and of maps, the operations, and the functors that leave `cat.sets` with their two actions, their field `structural` and their complete signatures, and a test compares each of these lists with the entry of the export; a call with the input form of another operation of the same category raises `ValueError`, and so does a constructor of `cat.groups` asked at `cat.sets`; the request for a map action has the two images of the source and the target; `uv run --frozen --no-sync pytest -q tests/contract/test_interfaces.py` exits 0 with at least 7 passed tests and no skipped test. `just test-commit` exits 0."

### Unit 21: T016

Paths: `api/README.md`, `README.md`, `AGENTS.md`, `tests/contract/test_public_index.py`
Budget: 2h

- [ ] T016 id = "T016"
    order = 20
    prerequisites = ["T015"]
    requirements = ["FR-021"]
    evidence = {"pending": "the commit that implements T016 and the passing recipes of its acceptance"}
    goals = []
    description = "Guide for authors. `api/README.md` has an index of every document, generated file and Python module that the author of a backend needs, with the command for the Python environment. `README.md` and `AGENTS.md` state: the unit of work is the implementation of a category; a claim names an obligation and a region; the internal structure of a backend, its private helper functions and the reuse of other private code are free; a backend decides no mathematical definition, gives no proof and does not accept its own values. `test_index_is_complete` reads the imports from `python/` and the files of `api/` that the programs of `tests/leaves/` and the scenarios use, and requires a link to each in `api/README.md` whose target exists."
    acceptance = "`uv run --frozen --no-sync pytest -q tests/contract/test_public_index.py` exits 0 with at least 1 passed tests and no skipped test. With one line of the index deleted the test fails and names the file. `just test-commit` exits 0."

### Unit 22: T020

Paths: `docs/releases/contract-services.md`, `README.md`
Budget: 2h

- [ ] T020 id = "T020"
    order = 21
    prerequisites = ["T016", "T035"]
    requirements = ["FR-022", "FR-027", "SC-001", "SC-006", "SC-007"]
    evidence = {"pending": "the commit that implements T020 and the passing recipes of its acceptance"}
    goals = []
    description = "Publish the revision with these services, at the pin of lean-categories that the milestone found. Run the complete tests on the locked toolchain and dependencies, and check in the research image that `lake build` passes and that `lake env lean` elaborates `import Mathlib`. Write `docs/releases/contract-services.md`: that its revision is the commit that contains this file, since a file cannot contain its own hash; the revision of lean-categories and the other locked dependencies; the protocol features; and the names of the tests of the milestones v2.13 to v2.15. The protocol number stays 3: every scenario of the release of feature 002 T006 passes unchanged."
    acceptance = "`git diff --diff-filter=MDR --name-only REV HEAD -- tests/scenarios/core` prints nothing, where REV is the output of `git log --diff-filter=A --format=%H -1 -- docs/releases/v1.18.md`; `QC_ENFORCEMENT=correctness just test-ci` exits 0. After the push, `git ls-remote origin main` prints the commit that the CI run of `main` tested, and this run is green; `git merge-base --is-ancestor \"$(git log --diff-filter=A --format=%H -1 -- docs/releases/contract-services.md)\" origin/main` exits 0; and in a full clone, after `git fetch origin`, `git merge-base --is-ancestor \"$(curl -fsSL https://raw.githubusercontent.com/dzackgarza/cas-dsl/main/lakefile.lean | grep -A1 'lean-cas-dsl-leaf-contracts\"' | grep -oE '[0-9a-f]{40}' | head -1)\" origin/main` exits 0, so the revision that cas-dsl names is published."

<!-- itree-task-document:v1:end -->
