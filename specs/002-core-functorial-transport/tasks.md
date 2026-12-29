<!-- GENERATED FROM plan.json — DO NOT EDIT -->

# Tasks for core public-API composition dzackgarza/lean-cas-dsl-leaf-contracts#16 (dzackgarza/lean-cas-dsl-leaf-contracts#16)

- **Feature:** `002-core-functorial-transport`
- **Workflow:** `owner-sdd`

## Milestone v1.1a: The contract builds on the toolchain of lean-categories
- **Deliverable:** The contract library and cas-peer built with Lean 4.37.0 against a fixed revision of lean-categories.
- **Inspect:** ``.lake/build/bin/cas-peer run tests/scenarios/sdk-immediate.json -- .venv/bin/python tests/leaves/immediate.py` starts a real process and prints an object with `"status":"ok"`; the lines `send` and `receive` above it show the request for a cardinality and its reply as the two processes exchange them`
- **Acceptance:** `just test-ci`
- **Budget:** 1h

### U01 (T020) — 1h [weaker]
- [x] T020 Move the contract to Lean 4.37.0 and a fixed lean-categories revision. Role: contract. Agent: weaker. Proves: formalization and contract compile with one toolchain and one Mathlib. Full text: [records/v1.1.md](records/v1.1.md), section T020. FR-026 and SC-007 concern the image build and its check in feature 001.
  - Acceptance: ```console
$ cat lean-toolchain
leanprover/lean4:v4.37.0
$ grep -c 'BrauerGroup' lake-manifest.json
0
$ jq -r '.packages[] | select(.name=="mathlib").rev' lake-manifest.json
d9b52be35d67acc443d5524b8c8766ce6c777716
$ just setup && just test
...
64 passed in ...
$ lake build CasContract AxiomAudit cas-peer; echo $?
...
0
$ QC_ENFORCEMENT=correctness just test-ci; echo $?
...
0
```

## Milestone v1.1b: A broken scenario or a stale interface export is refused locally
- **Deliverable:** Commit and push recipes that run the shared Lean tiers and then the checks that only this repository has.
- **Inspect:** `remove all steps except the first from `tests/scenarios/peer-roundtrip.json`, stage the file and run `just test-commit`; the output names the test that compared the file with the running program, and the commit is refused`
- **Acceptance:** `just test-push`
- **Budget:** 1h

### U02 (T022, T034, T037, T038, T035, T011) — 1h [frontier]
Paths: justfile, tools/export_api.py, tools/export_declared_ports.lean, api/declared-ports.json, api/extension-ports.json, api/README.md, README.md, specs/002-core-functorial-transport/tasks.md, specs/002-core-functorial-transport/debt.md
- [x] T022 Generate the version domains in the form that the linter accepts. Role: contract. Agent: weaker. Proves: a generated file of the contract is the output of its generator. Full text: [records/v1.1.md](records/v1.1.md), section T022. *(after: T020)*
  - Acceptance: ```console
$ just generate-domains && git diff --exit-code CasContract/DomainVersions.lean; echo $?
...
0
$ awk 'length>100' CasContract/DomainVersions.lean tools/derive_domain.py | wc -l
0
```
- [x] T034 Run the tests of one Python file with a time limit. Role: contract. Agent: open-standard. Proves: an author checks one Python file with the command that AGENTS.md names. Full text: [records/v1.1.md](records/v1.1.md), section T034. Budget: 0.5h. Token budget: 2057. *(after: T020)*
  - Acceptance: At the root of the repository:
```console
$ python3 - <<'PY'
import subprocess
from pathlib import Path

probe = Path("tests/contract/test_focus_probe.py")
empty = Path("tests/contract/test_empty_probe.py")
probe.write_text("def test_true():\n    assert True\n\n\ndef test_false():\n    assert False\n")
empty.write_text("")
domains = "tests/contract/test_manifest.py", "test_published_domains_come_from_the_pinned_source"
expected = [
    (domains, 0, ""),
    ((str(probe), "test_true"), 0, ""),
    ((str(probe), "test_false"), 1, ""),
    ((str(probe),), 1, ""),
    (("tests/none.py",), 2, "test-file: tests/none.py is missing or empty"),
    ((str(empty),), 2, f"test-file: {empty} is missing or empty"),
    (("tests",), 2, "test-file: tests is missing or empty"),
    (("README.md",), 2, "test-file: no check for README.md"),
    (("python/cas_port.py",), 2, "test-file: no check for python/cas_port.py"),
]
try:
    for arguments, status, message in expected:
        run = subprocess.run(["just", "test-file", *arguments], capture_output=True, text=True)
        assert run.returncode == status, (arguments, run.returncode, run.stdout, run.stderr)
        assert not message or message in run.stderr.splitlines(), (arguments, run.stderr)
    import os
    import tempfile
    with tempfile.TemporaryDirectory() as directory:
        blocker = Path(directory, "uv")
        blocker.write_text("#!/bin/sh\nexit 99\n")
        blocker.chmod(0o755)
        import xml.etree.ElementTree as ET
        report = Path(directory, "selected.xml")
        env = os.environ | {"PATH": directory + os.pathsep + os.environ["PATH"],
                            "AI_REVIEW_CI_TEST_PYTHON": str(blocker),
                            "AI_REVIEW_CI_JUNIT_REPORT": str(report)}
        subprocess.run(["just", "test-file", *domains], check=True, env=env)
        results = ET.parse(report).findall(".//testcase")
        assert [case.attrib["name"] for case in results] == [domains[1]]
        assert not any(results[0].find(tag) is not None for tag in ("failure", "error", "skipped"))
        for invalid in [("test_missing",), ("test_*",), (str(empty),)]:
            result = subprocess.run(["just", "test-file", str(probe), *invalid], env=env)
            assert result.returncode != 0, invalid
        recipes = subprocess.check_output(["just", "--summary"], text=True)
        assert recipes.split() == ["test-file"], recipes
finally:
    probe.unlink()
    empty.unlink()
print("accepted")
PY
accepted
$ grep -c '^## Development$' README.md
1
$ base=$(jq -ser 'map(select(.feature == "specs/002-core-functorial-transport" and .tasks == ["T034"])) | select(length == 1) | .[0].base_sha | select(test("^[0-9a-f]{40}$"))' .specify/workflows/runs/*/binding.json) || exit 1
$ git diff --quiet "$base" -- . ':!specs' ':!justfile' ':!README.md' || exit 1
$ git diff "$base" --stat -- justfile README.md | tail -n 1
 2 files changed, 24 insertions(+)
$ git diff --cached --quiet -- . ':!specs' ':!justfile' ':!README.md' || exit 1
$ git diff --cached --stat -- justfile README.md | tail -n 1
 2 files changed, 24 insertions(+)
$ just test-commit; echo $?
...
0
```
The workflow runs the nine probes on staged files, repeats the real domain check with an unavailable dependency manager, rejects zero tests, a pattern and a second file, and checks the public surface. The 24 insertions comprise 3 privacy attributes, 14 lines for both recipes including the separator and 7 lines in the README. Run it and the count of lines before the commit. Stage `justfile` and `README.md` for `just test-commit`. The workflow also records the task completion in `specs/002-core-functorial-transport/tasks.md`. Both counts exclude the entire `specs` directory. For T034 and T035, stage the named files before the native checkpoint. The first count compares all tracked changes outside `specs`, including unstaged edits, with the [revision recorded at binding](https://github.com/dzackgarza/ai/blob/fe095379/spec-kit/workflows/formal/Stage.lean#L1836-L1891). The second checks the staged changes. Both counts must match. A missing or ambiguous binding stops the check.

Not in this unit: files that end in `.lean` (the recipe exits 2 with `no check for` until T011 adds them) and the other recipes of T011.
- [x] T037 Keep the contract selector inside the test tree. Role: contract. Agent: open-standard. Proves: a file outside tests cannot enter pytest through a relative path or a link. Full text: [records/v1.1.md](records/v1.1.md), section T037. Budget: 0.5h. Token budget: 2057. *(after: T034)*
  - Acceptance: At the repository root, after focused preparation:
```console
$ python3 - <<'PY'
from pathlib import Path
from tempfile import TemporaryDirectory
import subprocess

def select(file, status, *case):
    result = subprocess.run(["just", "test-file", str(file), *case], capture_output=True, text=True)
    assert result.returncode == status, (file, result.returncode, result.stdout, result.stderr)
    if status == 2:
        assert f"test-file: no check for {file}" in result.stderr.splitlines()

source = Path("python/cas_port.py")
assert source.is_file()
select("tests/../python/cas_port.py", 2)
with TemporaryDirectory(dir="tests") as directory:
    link = Path(directory).resolve().relative_to(Path.cwd()) / "test_link.py"
    link.symlink_to(source.resolve())
    select(link, 2)
select("tests/contract/test_manifest.py", 0, "test_published_domains_come_from_the_pinned_source")
print("two paths refused, pinned domain passed")
PY
two paths refused, pinned domain passed
$ git diff --numstat e9cb2ac1478e6ea115f7901b1e00b00aace6bd6e 4519afb30875a2ab378cb91a72248ecbdb2b239b -- README.md justfile
7	0	README.md
17	0	justfile
$ just test-commit; echo $?
...
0
```
Preserve the original T034 checks. The last comparison identifies the two authored files, not the timing records that the workflow appends after acceptance.
- [x] T038 Select the same test through its explicit relative path. Role: contract. Agent: open-standard. Proves: the same in-tree test runs with or without a leading dot. Full text: [records/v1.1.md](records/v1.1.md), section T038. Budget: 0.5h. Token budget: 2057. *(after: T037)*
  - Acceptance: ```console
$ python3 - <<'PY'
from pathlib import Path
import subprocess

file = "tests/contract/test_manifest.py"
case = "test_published_domains_come_from_the_pinned_source"
for path in (file, "./" + file, str(Path(file).resolve())):
    subprocess.run(["just", "test-file", path, case], check=True, stdout=subprocess.PIPE)
for path in ("tests/../python/cas_port.py", "./tests/../python/cas_port.py"):
    result = subprocess.run(["just", "test-file", path], text=True, capture_output=True)
    assert result.returncode == 2 and f"test-file: no check for {path}" in result.stderr.splitlines()
print("one pinned case through three paths, two escapes refused")
PY
one pinned case through three paths, two escapes refused
$ just test-commit; echo $?
...
0
```
- [ ] T035 Run the CI check locally with the level that CI has. Role: contract. Agent: open-standard. Proves: a failure that blocks in CI also fails the local command. Full text: [records/v1.1.md](records/v1.1.md), section T035. Budget: 0.5h. Token budget: 967. *(after: T034)*
  - Acceptance: At the root of the repository:
```console
$ python3 - <<'PY'
import os, subprocess, tempfile
from pathlib import Path

with tempfile.TemporaryDirectory() as home:
    shared = Path(home, "ai-review-ci/justfiles/lean.just")
    shared.parent.mkdir(parents=True)
    shared.write_text('test-ci:\n    @echo "level $QC_ENFORCEMENT"\n    @exit "$SHARED_STATUS"\n')
    for given, level, status in [(None, "correctness", 0), (None, "correctness", 3), ("all", "all", 0)]:
        env = {k: v for k, v in os.environ.items() if k != "QC_ENFORCEMENT"}
        env |= {"HOME": home, "SHARED_STATUS": str(status)}
        if given:
            env["QC_ENFORCEMENT"] = given
        run = subprocess.run(["just", "test-ci"], env=env, capture_output=True, text=True)
        assert run.stdout == f"level {level}\n", (given, run.stdout, run.stderr)
        assert run.returncode == status, (given, run.returncode)
print("accepted")
PY
accepted
$ base=$(jq -ser 'map(select(.feature == "specs/002-core-functorial-transport" and .tasks == ["T035"])) | select(length == 1) | .[0].base_sha | select(test("^[0-9a-f]{40}$"))' .specify/workflows/runs/*/binding.json) || exit 1
$ git diff --quiet "$base" -- . ':!specs' ':!justfile' || exit 1
$ git diff "$base" --stat -- justfile | tail -n 1
 1 file changed, 1 insertion(+), 1 deletion(-)
$ git diff --cached --quiet -- . ':!specs' ':!justfile' || exit 1
$ git diff --cached --stat -- justfile | tail -n 1
 1 file changed, 1 insertion(+), 1 deletion(-)
$ just test-commit; echo $?
...
0
```
The command runs the recipe with a directory in place of the home directory, whose shared recipe prints the level and exits with a given status. So it tests the level, a level of the caller, and that the exit status is passed on. Run it before the commit. Stage only `justfile` outside `specs` for `just test-commit`. The workflow also stages the task state in `specs/002-core-functorial-transport/tasks.md`, which both counts exclude.

Not in this unit: that the shared check itself exits non-zero for a wrong proof; the acceptance of T011 tests it with a Lean build.
- [ ] T011 Run the contract tests and the export check in the local tiers. Role: integration. Agent: frontier. Proves: a contract author sees a protocol error at the commit. Full text: [records/v1.1.md](records/v1.1.md), section T011. Budget: 1.5h. *(after: T020, T034, T035)*
  - Acceptance: The workflow first prepares the submitted tree and verifies that both selectors use the prepared inputs. The [native step](https://github.com/dzackgarza/ai/blob/64e9fbd0cc815df7b41b62d66e5e7f41788fea40/spec-kit/workflows/formal/Stage.lean#L1285-L1317) copies `tasks` from the binding, here exactly `["T011"]`, and appends the result of `["just","setup"]` to this run's `focused-preparation.jsonl` before either check. The guard below reads the latest attempt in this run. For each selected Lean file verify that the logged invocation is `python3 "$HOME/ai-review-ci/scripts/test-focus.py" --runner lean --file FILE` with FILE set to that path. The selector runs Lake with builds and cache downloads disabled. The workflow prepares the library and peer before first use and repeats preparation when the library gains a module or import. Keep row 50c79a73 D1 in `debt.md` until T011 passes this acceptance and demonstrates that private setup prepared the peer before the first selection, including shared push selection. Writing the recipe leaves the row open. Private `setup` must build the library and peer together with `lake build CasContract cas-peer`. The clone checks both compiled imports of `RegistrationTests` before any selection. The [existing interface tests](https://github.com/dzackgarza/lean-cas-dsl-leaf-contracts/blob/6939a18c821e9b4fefc7ba67dec76b755b08ce73/CasContract/InterfaceTests.lean#L1-L6) also use `Supplier`. T001 must repeat preparation after changing those sources. The first two commands require a successful preparation record from the bound run. The [native step](https://github.com/dzackgarza/ai/blob/fe095379/spec-kit/workflows/formal/Stage.lean#L1182-L1227) writes that record before the checks. A timed-out private check supplies no passing evidence. The full push check must succeed. The following acceptance works only in a disposable clone of the staged candidate. Keep the commands in a single console block so every trial stays inside that clone. The initial guard must succeed before any mutation. Keep the same environment for all checks. Require `just test-file CasContract/RegistrationTests.lean; echo $?` and `just test-file tests/contract/test_peer.py; echo $?` each to print `0` last. The workflow captures the [selector's printed command and absolute log path](https://github.com/dzackgarza/ai-review-ci/blob/e806356a4c2594aa8b28101983a5b739648203dd/src/ai_review_ci/focused_test.py#L54-L62) for each call. Read `Command:` from that output and follow `Full log:` to the [native output for that call](https://github.com/dzackgarza/ai-review-ci/blob/e806356a4c2594aa8b28101983a5b739648203dd/src/ai_review_ci/focused_test.py#L168-L187) under the clone’s Git common directory in `ai-review-ci/test-focus/run-*/output.log`. Only the evaluator reads this evidence. Require one elaboration per Lean selection with builds and cache fetches disabled and one pytest run with the real prepared peer. The second source imports `CasContract.Interface` and `CasContract.Supplier` in addition to the registration dependencies. Only this workflow step invokes private setup in each cold clone, outside the selectors and hooks. A broken proof must fail CI.

The second clone has one outgoing change to the negotiation case relative to its [tracked upstream](https://github.com/dzackgarza/ai-review-ci/blob/e806356a4c2594aa8b28101983a5b739648203dd/src/ai_review_ci/local_check.py#L84-L104). The fresh clone already has the source branch `peer-base` as `origin/peer-base`. The explicit upstream makes `@{upstream}` resolve to that common parent for the local push check. The workflow verifies the peer is absent, prepares it and checks its presence before running the shared push selection as the first consumer. The [actual pass line](https://github.com/dzackgarza/ai-review-ci/blob/e806356a4c2594aa8b28101983a5b739648203dd/src/ai_review_ci/local_feedback.py#L246-L278) distinguishes a fresh pass from reuse or omission. Keep that output with the acceptance. Both clones stay local. The last check looks for instructions to create or rewrite a commit. It groups the alternatives after each verb so the pattern does not supply its own example. Only the workflow creates the fixture commits below. The stale fixture exercises push refusal. The trial starts on the named fixture branch `source-trial` at `peer-base`, the parent of the stale fixture. Check both the staged paths and the single commit on that branch. Neither reference denotes the task commit.

```console
$ binding=$(jq -ner '[inputs | select(.feature == "specs/002-core-functorial-transport" and .tasks == ["T011"]) | input_filename] | select(length == 1) | .[0]' .specify/workflows/runs/*/binding.json) || exit 1
$ jq -es 'last | .tasks == ["T011"] and .command == ["just","setup"] and .exit_code == 0' "${binding%/*}/focused-preparation.jsonl" || exit 1
true
$ trial=$(mktemp -d) && git diff --cached --binary > "$trial/changes" && git clone -q --no-hardlinks . "$trial/repo" && cd "$trial/repo" || exit 1
$ git apply --index "$trial/changes" && git commit -qm candidate && just setup || exit 1
$ test -s .lake/build/lib/lean/CasContract/Registration.olean && test -s .lake/build/lib/lean/CasContract/CategoryIdentity.olean && test -s .lake/build/lib/lean/CasContract/Supplier.olean && test -x .lake/build/bin/cas-peer || exit 1
$ just test-file CasContract/CategoryIdentity.lean; echo $?
...
0
$ just test-file CasContract/RegistrationTests.lean; echo $?
...
0
$ just test-file CasContract/InterfaceTests.lean; echo $?
...
0
$ just test-file tests/contract/test_peer.py; echo $?
...
0
$ git branch peer-base && git switch -qc peer-check || exit 1
$ sed -i '/scenario = .*sdk-immediate.json/a\    assert scenario.is_file()' tests/contract/test_peer.py && git commit -qm "Check the negotiation input" -- tests/contract/test_peer.py || exit 1
$ git clone -q --no-hardlinks . "$trial/fresh" && git switch -q - && cd "$trial/fresh" || exit 1
$ git branch --set-upstream-to=origin/peer-base peer-check && unset CAS_PEER_BIN && test ! -e .lake/build/bin/cas-peer || exit 1
$ just setup && test -x .lake/build/bin/cas-peer || exit 1
$ just test-push > "$trial/push.log" 2>&1 || { cat "$trial/push.log"; exit 1; }
$ grep -Fx 'Test passed: tests/contract/test_peer.py: test_sdk_leaf_immediate' "$trial/push.log" || exit 1
Test passed: tests/contract/test_peer.py: test_sdk_leaf_immediate
$ cd "$trial/repo" || exit 1
$ printf 'example : False := rfl\n' >> CasContract/Interface.lean && ! just test-ci
$ git restore CasContract/Interface.lean
$ python3 - <<'PY'
import json, pathlib
p = pathlib.Path("tests/scenarios/peer-roundtrip.json")
d = json.loads(p.read_text())
d["steps"] = d["steps"][:1]
p.write_text(json.dumps(d))
PY
$ git add -A && just test-commit; echo $?
...
FAILED tests/contract/test_peer.py::test_scenario_leaf - ...
1
$ git restore --staged --worktree . && just test-push
$ jq 'del(.functors)' api/declared-ports.json > "$trial/stale" && cp "$trial/stale" api/declared-ports.json && git commit -qm stale -- api/declared-ports.json
$ just _contract-push; echo $?
...
api/ is not the export of these sources; stage the files that just export-api wrote
1
$ git restore --staged --worktree -- api && git switch -qc source-trial peer-base || exit 1
$ just check-export; echo $?
...
0
$ jq -r '.provenance | keys[]' api/declared-ports.json
dependencies
exporterSha256
mathematicsRevision
publicationKind
toolchain
$ original=$(git rev-parse refs/heads/peer-base) || exit 1
$ printf -- '-- trial\n' >> tools/export_declared_ports.lean && just check-export; echo $?
...
1
$ git add tools api && just check-export; echo $?
...
0
$ test "$(git rev-parse refs/heads/source-trial)" = "$original" && git diff --quiet || exit 1
$ git diff --cached --name-only "$original" > "$trial/staged" && printf '%s\n' api/declared-ports.json api/extension-ports.json tools/export_declared_ports.lean | cmp - "$trial/staged" || exit 1
$ submitted=$(git write-tree) || exit 1
$ git commit -qm trial && just check-export; echo $?
...
0
$ result=$(git rev-parse refs/heads/source-trial) || exit 1
$ test "$(git rev-parse "$result^")" = "$original" && test "$(git rev-list --count "$original..$result")" = 1 && test "$(git rev-parse "$result^{tree}")" = "$submitted" || exit 1
$ git diff --name-only "$original" "$result" > "$trial/changed" && printf '%s\n' api/declared-ports.json api/extension-ports.json tools/export_declared_ports.lean | cmp - "$trial/changed" && cat "$trial/changed" || exit 1
api/declared-ports.json
api/extension-ports.json
tools/export_declared_ports.lean
$ printf -- '-- second trial\n' >> tools/export_declared_ports.lean && git add tools && just _contract-commit; echo $?
...
api/ is not the export of these sources; stage the files that just export-api wrote
1
$ git add api && just _contract-commit; echo $?
...
0
$ test "$(git rev-parse refs/heads/source-trial)" = "$result" && test "$(git rev-parse "$result^")" = "$original" || exit 1
$ if grep -niE 'commit (again|and build|(the |your )?sources)|git (reset|commit --amend)|amend (the |your )?commit' api/README.md specs/002-core-functorial-transport/records/v1.1.md specs/002-core-functorial-transport/tasks.md; then exit 1; else test "$?" = 1 || exit 1; fi
```
A timeout in either private commit check must report no result and return 124. The workflow stops without committing. After the required preparation retry the same check. Only a completed check supplies its result. `just --list` does not list `check-export`.

`git restore --staged --worktree .` undoes the second trial. `git show --stat --format= "$result"` then lists `tools/export_declared_ports.lean`, `api/declared-ports.json` and `api/extension-ports.json`, and `grep -nE 'reset --soft|amend|protocolRevision|workspaceRevision' api/README.md` prints nothing.

## Milestone v1.2: The contract follows the toolchain of lean-categories
- **Deliverable:** The contract library and cas-peer built with the Lean toolchain and Mathlib revision of lean-categories at `bd18721e4bb472eea6586ab3360c2271fe678bdd`.
- **Inspect:** ``cat lean-toolchain` matches `lean-toolchain` at that exact lean-categories revision, and `.lake/build/bin/cas-peer run tests/scenarios/sdk-immediate.json -- .venv/bin/python tests/leaves/immediate.py` prints an object with `"status":"ok"`.`
- **Acceptance:** `just test-ci`
- **Budget:** 1h

### U03 (T023) — 1h [weaker]
- [ ] T023 Move the contract to the present toolchain of lean-categories. Role: contract. Agent: weaker. Proves: a change of the common toolchain is one commit in this repository. Full text: [records/v1.2.md](records/v1.2.md), section T023. *(after: T020, T022, T011)*
  - Acceptance: - The workflow requires exactly one `lean_categories` lock at `bd18721e4bb472eea6586ab3360c2271fe678bdd`. Alongside the retained ancestry check, check the pin and both dependency versions.

```console
$ jq -e '[.packages[] | select(.name == "lean_categories") | .rev] == ["bd18721e4bb472eea6586ab3360c2271fe678bdd"] and [.packages[] | select(.name == "mathlib") | .rev] == ["61e98f632101feebd747533ec2eaa116c1c7bd25"]' lake-manifest.json
true
$ cat lean-toolchain
leanprover/lean4:v4.38.0-rc2
```

- With a checkout of lean-categories beside this one, `rev=$(jq -r '.packages[] | select(.name == "lean_categories").rev' lake-manifest.json)` and `git -C ../lean-categories merge-base --is-ancestor 34d4f87fdf366a124e34d8a47cecada9380013b6 "$rev"; echo $?` prints `0`.
- `git -C ../lean-categories show "$rev:lean-toolchain" | diff - lean-toolchain` prints nothing, and `diff <(git -C ../lean-categories show "$rev:lake-manifest.json" | jq -r '.packages[] | select(.name == "mathlib").rev') <(jq -r '.packages[] | select(.name == "mathlib").rev' lake-manifest.json)` prints nothing.
- `grep -c "$rev" lakefile.lean` prints `1`.
- `just setup && just test` passes, `lake build CasContract AxiomAudit cas-peer` exits 0, and `just check-export` exits 0.
- `QC_ENFORCEMENT=correctness just test-ci` exits 0.

## Milestone v1.3: Requests for finite and pointed sets, and a reference leaf
- **Deliverable:** The exported requests for finite sets, sums, products and pointed sets, the protocol `cas-computation/3` in both bindings, and a reference leaf that answers a recorded scenario and refuses a wrong caller.
- **Inspect:** ``.lake/build/bin/cas-peer run tests/scenarios/core/cardinality.json -- .lake/build/bin/cas-peer serve tests/scenarios/core/cardinality.json` prints a JSON object with `"status":"ok"` and `"steps":1`; the lines `send` and `receive` above it show the request for the cardinality of `Fin 3` and the answer 3.`
- **Acceptance:** `just test-push`
- **Budget:** 3h

### U04 (T021, T001, T007, T002, T010) — 3h [frontier]
Paths: peer/Driver.lean, peer/README.md, tests/scenarios/core/cardinality.json, tests/scenarios/core/maps.json, tests/scenarios/core/release.json, tests/scenarios/core/refusal.json, tests/contract/test_reference_leaf.py, specs/002-core-functorial-transport/tasks.md
- [ ] T021 Build the contract against the published pointed sets and finite sets. Role: integration. Agent: weaker. Proves: the requests are read from one published revision of the mathematics. Full text: [records/v1.3.md](records/v1.3.md), section T021. *(after: T023, T011, dzackgarza/lean-categories#264:T011)*
  - Acceptance: - `just test-push` exits 0, which builds the library and compares the export.
- `git diff --cached -- api/declared-ports.json | grep -c '^-  *"id"'` prints `0`.
- [ ] T001 Export the primitive requests for finite, pointed and arrow objects. Role: contract. Items: `001.finite-set`, `001.map`, `001.evaluate`, `001.identity`, `001.compose`, `001.equal-maps`, `001.terminal`, `001.product`, `001.coproduct`, `002.iso`, `002.cardinality`, `005.cardinality`, `041.arrow`, `041.square`, `062.point`, `062.pointed-set`, `062.forget`. Agent: frontier. Proves: the arguments of a request are read from the mathematical declaration and are written down nowhere else. Full text: [records/v1.3.md](records/v1.3.md), section T001. *(after: T021)*
  - Acceptance: - `uv run --frozen --no-sync pytest -q tests/contract/test_core_transport.py::test_exact_object_reference_publication` exits 0.
- `lake build CasContract` exits 0, which includes the tests of item 7.
- `jq '[.primitives[] | select(.operation == "obj.pointed_sets.make")] | length' api/declared-ports.json` prints `1`.
- `git diff --cached --exit-code -- tests/scenarios tests/contract/test_manifest.py tests/contract/test_peer.py tests/contract/test_negotiation.py` and `git diff --exit-code -- tests/scenarios tests/contract/test_manifest.py tests/contract/test_peer.py tests/contract/test_negotiation.py` both exit 0 without output before the commit.
- `just test-commit` exits 0 on the staged files.
- [ ] T007 Speak cas-computation/3 and manage kept values in both bindings. Role: contract. Items: `001.map`, `001.evaluate`. Agent: frontier. Proves: one protocol is spoken, and a failed or lost request leaves no partial result. Full text: [records/v1.3.md](records/v1.3.md), section T007. *(after: T001)*
  - Acceptance: - `uv run --frozen --no-sync pytest -q tests/contract/test_core_transport.py::test_v3_generic_binding_contract` exits 0.
- The real-peer and SDK controls of items 5 and 6 pass on the approved tuple. Inspect the import graph and call sites. Require exactly one reference grammar, ordered decoder, template walker and ordinary/project/apply validator, with no session import in the codec or validation back-edge. Keep the generated-signature, scoped invocation, cancellation and retirement checks and every independent mathematical acceptance.

```console
$ uv run --frozen --no-sync pytest -q tests/contract/test_core_transport.py::test_v3_control_codec
```

- `grep -rn 'cas-computation/2' CasContract python peer tests/leaves` prints nothing.
- `grep -rlE '"protocol": *2|cas-computation/2' tests/scenarios` prints only `tests/scenarios/negotiation-incompatible-major.json`.
- `just test` exits 0.
- `just test-commit` exits 0 on the staged files.
- [ ] T002 Check typed calls against a leaf that computes finite sets. Role: contract. Items: `001.finite-set`, `001.map`, `001.evaluate`, `001.identity`, `001.compose`, `001.equal-maps`, `001.product`, `001.coproduct`, `002.iso`, `005.cardinality`, `062.point`, `062.pointed-set`, `062.add-point`, `062.forget`. Agent: frontier. Proves: a target constructor gets all its arguments from public results, without any record of how they were made. Full text: [records/v1.3.md](records/v1.3.md), section T002. *(after: T007)*
  - Acceptance: - `uv run --frozen --no-sync pytest -q tests/contract/test_core_transport.py::test_real_v3_constructor_admission` exits 0.
- `grep -nE 'def (method_invocation|action_invocation|action_map_invocation|action_address|action_identity|constructed_cell_component)' python/cas_port.py` prints nothing.
- `grep -nE 'decodeMethod|decodeActionMap|decodeAction' CasContract/Port.lean` prints nothing.
- `just test` exits 0.
- `just test-commit` exits 0 on the staged files.
- [ ] T010 Add a reference leaf that checks its caller. Role: contract. Items: `001.finite-set`, `001.map`, `001.compose`, `001.evaluate`, `001.coproduct`, `005.cardinality`. Agent: frontier. Proves: a caller of the contract can be tested without a computer algebra system. Full text: [records/v1.3.md](records/v1.3.md), section T010. *(after: T002)*
  - Acceptance: ```console
$ lake build cas-peer && uv run --frozen --no-sync pytest -q tests/contract/test_reference_leaf.py; echo $?
...
0
$ .lake/build/bin/cas-peer run tests/scenarios/core/cardinality.json -- .lake/build/bin/cas-peer serve tests/scenarios/core/cardinality.json 2>/dev/null | jq -c '[.status, .steps]'
["ok",1]
$ sed 's/meth.cardinality/mor.sets.product_map/' tests/scenarios/core/cardinality.json > /tmp/edited.json
$ .lake/build/bin/cas-peer run /tmp/edited.json -- .lake/build/bin/cas-peer serve tests/scenarios/core/cardinality.json 2>&1 >/dev/null | grep '^request'
request 0: operation mor.sets.product_map is not in the scenario
```

`just test-push` exits 0.

## Milestone v1.15: Returned maps, lifetimes and transfer between backends
- **Deliverable:** A library for values that a backend owns, with fixed rules for reuse, loss and release and for the passage of a finite set or map from one backend to another.
- **Inspect:** `The section "Values that a backend keeps" of `api/README.md` follows the map 0 ↦ 0, 1 ↦ 2 from Fin 2 to Fin 3 from one program to another: which questions are asked, and that the second program receives its values and not a name; `uv run --frozen --no-sync pytest -q tests/contract/test_core_transport.py -k 'returned_maps or transfer'` prints only passed tests.`
- **Acceptance:** `just test-ci`
- **Budget:** 1h

### U05 (T003) — 1h [frontier]
- [ ] T003 Fix lifetime, atomic failure and transfer of returned values. Role: contract. Items: `001.map`, `001.evaluate`, `001.product`, `001.coproduct`. Agent: frontier. Proves: a returned value can be used later, is never revived after a loss, and crosses backends only by its public description. Full text: [records/v1.15.md](records/v1.15.md), section T003. *(after: T002, T007, T010, dzackgarza/lean-cas-dsl-leaf-contracts#17:T011)*
  - Acceptance: - `uv run --frozen --no-sync pytest -q tests/contract/test_core_transport.py` exits 0.
- `grep -nEi 'sage|gap' CasContract/Managed.lean CasContract/Transfer.lean` prints nothing.
- `just test-push` exits 0 on the outgoing commits, and `just test-ci` exits 0.

## Milestone v1.16: A second engine through the same interface
- **Deliverable:** Guide, examples and tests with which a second backend for finite sets is written from public files only and works together with the first one in a single computation.
- **Inspect:** ``uv run --frozen --no-sync pytest -q tests/contract/test_core_transport.py -k 'second_author or mixed'` prints only passed tests, among them the map 0 ↦ 0, 1 ↦ 1 with an added point, built in one engine, returned through the pointed sets of the other and read there as 0, 1, 3; `api/README.md` has the section "Writing a second backend".`
- **Acceptance:** `just test-ci`
- **Budget:** 2h

### U06 (T030, T004, T008) — 2h [frontier]
Paths: tests/contract/test_core_transport.py, docs/releases/v1.16.md
- [ ] T030 Pin the leaves with two engines. Role: integration. Agent: weaker. Proves: the tests of two engines run against one published revision of the leaves. Full text: [records/v1.16.md](records/v1.16.md), section T030. Budget: 0.5h. *(after: dzackgarza/lean-cas-dsl-leaves#11:T011)*
  - Acceptance: - `just setup` exits 0, and `git -C .leaves rev-parse HEAD | diff - tests/leaves.pin` prints nothing.
- `just test-commit` exits 0.
- [ ] T004 Complete the public guide for a second backend. Role: contract. Items: `001.finite-set`, `001.map`, `001.compose`, `001.product`, `001.coproduct`, `062.pointed-set`. Agent: frontier. Proves: a backend is written from the published interface, without knowledge of another backend. Full text: [records/v1.16.md](records/v1.16.md), section T004. *(after: T003, T030)*
  - Acceptance: - `uv run --frozen --no-sync pytest -q tests/contract/test_core_transport.py::test_cap_copair_swap_retained_map tests/contract/test_core_transport.py::test_public_only_second_author` exits 0.
- `git diff --cached --exit-code -- CasContract/` and `git diff --exit-code -- CasContract/` both exit 0 without output before the commit.
- `just test-commit` exits 0 on the staged files.
- [ ] T008 Run one computation across both engines. Role: contract. Items: `001.map`, `001.compose`, `001.coproduct`, `001.product`, `062.add-point`, `062.forget`. Agent: frontier. Proves: actual results of two engines are combined through public descriptions only. Full text: [records/v1.16.md](records/v1.16.md), section T008. *(after: T004)*
  - Acceptance: - `uv run --frozen --no-sync pytest -q tests/contract/test_core_transport.py -k mixed` exits 0 with at least 3 passed tests.
- Compare the staged transfer law and the rest of the library with the last revision of the law before this unit. The working files must match the index.

```console
$ base=$(jq -ser 'map(select(.feature == "specs/002-core-functorial-transport" and .tasks == ["T008"])) | select(length == 1) | .[0].base_sha' .specify/workflows/runs/*/binding.json) || exit 1
$ transfer=$(git log --format=%H -1 "$base" -- CasContract/Transfer.lean) && test -n "$transfer" || exit 1
$ git diff --cached --exit-code "$transfer" -- CasContract/ && git diff --exit-code -- CasContract/
```

- `just test-push` exits 0 on the outgoing commits, and `just test-ci` exits 0.

## Milestone v1.17: The interface after new mathematics
- **Deliverable:** The exported interface at the lean-categories revision that has the diagonal, the category of arrows of pointed sets and the ranked rationals, with tests that nothing earlier changed.
- **Inspect:** ``api/routes/cat.arrows_pointed_sets.txt` shows the two routes from an arrow to a pointed set, `Domain()` and `Codomain()`, with what each does to an arrow and to a square, and the answer that they are different; `git diff --stat <commit of 002 T008> -- api/` shows added files and added lines only; `uv run --frozen --no-sync pytest -q tests/contract/test_core_transport.py -k extension` prints only passed tests.`
- **Acceptance:** `just test-ci`
- **Budget:** 1h

### U07 (T031, T005) — 1h [frontier]
Paths: tests/contract/test_core_transport.py, docs/releases/v1.17.md
- [ ] T031 Pin the published diagonal, arrows and rationals. Role: integration. Items: `001.diagonal`, `041.arrow`, `046.rationals-traversal`. Agent: weaker. Proves: the interface of a new revision of the mathematics is generated and not written. Full text: [records/v1.17.md](records/v1.17.md), section T031. Budget: 0.5h. *(after: T008, dzackgarza/lean-cas-dsl-leaf-contracts#17:T011, dzackgarza/lean-categories#275:T019)*
  - Acceptance: - `just check-export` exits 0.
- `ls api/routes/cat.arrows_pointed_sets.txt` exits 0.
- `just test-commit` exits 0.
- [ ] T005 Export the diagonal and the arrow category without a new request. Before testing, the workflow builds cas-elaborator in a separate cas-dsl core-baseline-A checkout from T168 with the registry pin of T031 and exposes the executable on PATH. Role: contract. Items: `001.diagonal`, `041.arrow`, `041.square`, `041.domain`, `041.codomain`. Agent: frontier. Proves: derived mathematics reaches a backend as requests that the backend already serves, or as none. Full text: [records/v1.17.md](records/v1.17.md), section T005. Budget: 1.5h. *(after: T031)*
  - Acceptance: - `git diff --cached --exit-code -- api/ CasContract/` and `git diff --exit-code -- api/ CasContract/` both exit 0 without output before the commit.
- `grep -l '^derived from ' api/obligations/001.diagonal.md` prints the name of the file, and `grep -lx 'no request' api/obligations/041.domain.md api/obligations/041.codomain.md` prints two names.
- `jq -r '.primitives[].operation' api/declared-ports.json | grep -cE '^(obj|mor|fun)\.(arrows_pointed_sets\.|pointed_sets\.(diagonal|arrow_))'` prints 0, and `diff <(git show <commit of T008>:api/declared-ports.json | jq .primitives) <(jq .primitives api/declared-ports.json)` prints nothing.
- `uv run --frozen --no-sync pytest -q tests/contract/test_core_transport.py -k extension` exits 0 with 6 passed tests.
- `just test-push` exits 0 on the outgoing commits, and `just test-ci` exits 0.

## Milestone v1.18a: The published contract of the core
- **Deliverable:** One published revision of the protocol `cas-computation/3` with its library, its generated interface and its program, qualified as a whole from a fresh clone.
- **Inspect:** `follow the T006 push evidence on [issue 16](https://github.com/dzackgarza/lean-cas-dsl-leaf-contracts/issues/16) to revision Q. Match Q to the hosted run, the successful `Verify the core candidate` step and the result of each check. At Q, `docs/releases/v1.18.md` gives the lean-categories pin and one sentence of mathematics for each operation by category.`
- **Acceptance:** `just test-ci`
- **Budget:** 2h

### U08 (T032, T006) — 2h [frontier]
Paths: docs/releases/v1.18.md, README.md, tests/contract/test_core_transport.py, justfile, .github/workflows/ci.yml
- [ ] T032 Pin the complete transport mathematics. Role: integration. Agent: weaker. Proves: the contract that is frozen reads the formal revision that is frozen. Full text: [records/v1.18.md](records/v1.18.md), section T032. Budget: 0.5h. *(after: T005, T008, dzackgarza/lean-cas-dsl-leaf-contracts#17:T004, dzackgarza/lean-categories#264:T012)*
  - Acceptance: - `just check-export` exits 0.
- `just test-commit` exits 0.
- [ ] T006 Publish the contract revision of the core. Role: contract. Agent: frontier. Proves: a leaf author and cas-dsl use the same tested interface. Full text: [records/v1.18.md](records/v1.18.md), section T006. *(after: T032, dzackgarza/lean-cas-dsl-leaves#11:T005, dzackgarza/cas-dsl#2:T169)*
  - Acceptance: **1. Local controls before committing.** Check the staged release inventory
and resolve every README link. The private commit tier must pass. The
identity test below must accept matching local refs and reject a distinct
commit with identical generated files and locks. These are controls of
the comparison only. They cannot establish a remote result.

```console
$ uv run --frozen --no-sync pytest -q tests/contract/test_core_transport.py::test_core_contract_release_identity || exit 1
...1 passed...
```

**2. Commit once and qualify before pushing.** The native T006 commit is
Q. There is no later release or evidence commit. Take Q from the outgoing
main ref in the native push, never from a working directory or an earlier
T032 revision. In private `test-push`, clone the local repository into a
new empty directory, check out Q, require a clean tree at that SHA and
run workflow-owned `just setup`. Run all of the following on Q. Retain
the exact SHA, commands and results in the native push evidence. Failure
stops the push. Any change to the outgoing commit restarts qualification.

- The T017 successor check in `test_core_contract_candidate_identity` compares the regenerated `api/obligations/`, `api/regions/` and `api/routes/` at Q, resolves each published link and exercises the missing, stale and forbidden-content controls above. No language name or help table is generated here.

- `uv run --frozen --no-sync pytest -q tests/contract/test_core_transport.py::test_core_contract_candidate_identity tests/contract/test_core_transport.py::test_core_contract_release_candidate` exits 0 with both tests passed. The qualification evidence names Q, the compatible native 089 T005 and CAS T169 inputs and every applicable 001 T018 quickstart command and result. Repeat the whole qualification after any change to Q.
- `just test-ci` exits 0. It includes the tests of returned maps, lifetimes and transfer and the mixed computation with two engines.
- `just check-export` exits 0.
- With only `api/`, `docs/claims.md`, `python/`, `tests/scenarios/`, `README.md` and the program `cas-peer` copied to another empty directory, `cas-peer run --manifest <leaves checkout>/leaves.json tests/scenarios/core` exits 0. The leaves checkout is the revision in `tests/leaves.pin`.

**3. Push that same Q and check remote identity.** Only a successful
qualification permits the native push. Its main push event starts the
required CI step `Verify the core candidate`. Use the event's outgoing
revision and require the checkout, hosted revision and actual remote
main to agree. In this step the identity test must exercise the remote.
Neither a local fixture nor an absent result can satisfy this check.
The publisher independently matches the event to the qualified outgoing
SHA in step 4.

- `uv run --frozen --no-sync pytest -q tests/contract/test_core_transport.py::test_core_contract_release_identity` passes against the remote and the qualified Q.

- `test -n "$Q" && test "$GITHUB_SHA" = "$Q" && test "$(git ls-remote origin refs/heads/main | cut -f1)" = "$Q" && echo same` prints `same`.


**4. Compare the two independent records at T006 convergence.** With no
further commit, link the native pre-push result and the hosted job on
issue 16. Verify the complete native qualification linked on
[issue 16](https://github.com/dzackgarza/lean-cas-dsl-leaf-contracts/issues/16)
and the hosted check below. Export `Q` from that independent qualification
and `RUN_ID` from the main push run. This check requires a published
commit and a completed run. It must print `qualified`. Keep its result,
the exact revision, the run link and the job link on issue 16. Reject
a wrong SHA, an absent or skipped identity step, and any missing, pending,
cancelled or failed result. A different candidate requires the whole trial
again. Never infer qualification from a task state.

```bash
python3 - <<'VERIFY'
import json
import os
import re
import subprocess


def read(*args):
    return subprocess.check_output(args, text=True).strip()


sha, run = os.environ["Q"], os.environ["RUN_ID"]
assert re.fullmatch("[0-9a-f]{40}", sha) and re.fullmatch("[1-9][0-9]*", run)
assert read("git", "ls-remote", "origin", "refs/heads/main").split()[0] == sha
api = f"repos/dzackgarza/lean-cas-dsl-leaf-contracts/actions/runs/{run}"
result = json.loads(read("gh", "api", api))
assert result["path"] == ".github/workflows/ci.yml"
assert result["event"] == "push" and result["head_branch"] == "main"
assert result["head_sha"] == sha and result["conclusion"] == "success"
jobs = json.loads(read("gh", "api", f"{api}/attempts/{result['run_attempt']}/jobs?per_page=100"))
assert len(jobs["jobs"]) == jobs["total_count"]
steps = [step for job in jobs["jobs"] if job["head_sha"] == sha and job["conclusion"] == "success"
         for step in job["steps"] if step["name"] == "Verify the core candidate"]
assert len(steps) == 1 and steps[0]["conclusion"] == "success"
print("qualified")
VERIFY
```

Only the passing result authorizes consumers to pin that same Q. T033 and T009 compare against Q. Leaves 089 T030
copies Q to `contract.pin` before auditing the three manifests. For each
of `leaves.json`, `leaves.gap.json` and `leaves.mixed.json`, its
`cas-peer audit` must exit 0 with the v1.17 summary. Leaves 089 T006
publishes only after T030 passes. CAS T182 uses Q in the Lake dependency
and freeze record and requires agreement with the leaves pin.

## Milestone v1.18b: The interface of the two independent constructions
- **Deliverable:** The exported interface of the two constructions that lean-categories chose after the freeze, with scenarios for them, produced by the unchanged library and program.
- **Inspect:** ``api/independent.md` states both constructions in ordinary notation with one finite example each and lists their exported entries; `git diff --stat <commit of T006> -- CasContract peer python tools` prints nothing.`
- **Acceptance:** `just test-ci`
- **Budget:** 2h

### U09 (T033, T009) — 2h [weaker]
Paths: api/independent.md, tests/scenarios/core/independent-*.json, tests/contract/test_independent.py, docs/releases/v1.18.md
- [ ] T033 Pin the mathematics chosen after the freeze. Role: integration. Agent: weaker. Proves: the export of new mathematics is generated by the unchanged program. Full text: [records/v1.18.md](records/v1.18.md), section T033. Budget: 0.5h. *(after: T006, dzackgarza/lean-categories#264:T017, dzackgarza/cas-dsl#2:T183)*
  - Acceptance: - `git diff --stat <commit of T006> -- CasContract peer python tools` prints nothing.
- `just check-export` exits 0.
- `just test-commit` exits 0.
- [ ] T009 Export the independent constructions with the unchanged contract. Role: contract. Agent: weaker. Proves: new mathematics passes the contract without a change of its library. Full text: [records/v1.18.md](records/v1.18.md), section T009. *(after: T033)*
  - Acceptance: - `git diff --stat <commit of T006> -- CasContract peer python tools` prints nothing.
- `uv run --frozen --no-sync pytest -q tests/contract/test_independent.py` ends with `4 passed`.
- `just test-push` exits 0 on the outgoing commits, and `just test-ci` exits 0.
