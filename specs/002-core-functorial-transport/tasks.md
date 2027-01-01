# Tasks for core public-API composition [dzackgarza/lean-cas-dsl-leaf-contracts#16](https://github.com/dzackgarza/lean-cas-dsl-leaf-contracts/issues/16)
<!-- GENERATED FROM plan.json — DO NOT EDIT -->

- **Feature:** `002-core-functorial-transport`
- **Workflow:** `owner-sdd`

<!-- itree-task-document:v1:start -->
## Milestone v1.1: Build and check a contract change on the pinned toolchain
Deliverable: A contract author can regenerate the version domains, build `cas-peer` with the Lean and Mathlib versions of lean-categories at `bd18721e4bb472eea6586ab3360c2271fe678bdd`, run focused Python and Lean checks and detect a broken scenario or stale export locally.
Inspect: Compare `lean-toolchain` and the Mathlib lock with the pinned revision. In a scratch checkout, separately stage a truncated `tests/scenarios/peer-roundtrip.json` and a stale export. Check each refusal with `just test-commit`. On the clean revision `just check-export` passes and `.lake/build/bin/cas-peer run tests/scenarios/sdk-immediate.json -- .venv/bin/python tests/leaves/immediate.py` prints `"status":"ok"` after a cardinality request and reply.
Acceptance: just test-push && just test-ci

### Unit U01: T020
Paths: lean-toolchain, lakefile.lean, lake-manifest.json, CasContract/**, peer/**, AxiomAudit.lean, .github/workflows/ci.yml, specs/002-core-functorial-transport/tasks.md
Budget: 2h
Agent: weaker
- [x] T020 id = "T020"
    order = 0
    prerequisites = []
    requirements = ["SC-003", "CT-10", "FR-026", "SC-007"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Move the contract to Lean 4.37.0 and a fixed lean-categories revision. Role: contract. Agent: weaker. Proves: formalization and contract compile with one toolchain and one Mathlib. Full text: [records/v1.1.md](records/v1.1.md), section T020."
    acceptance = "```console\n$ cat lean-toolchain\nleanprover/lean4:v4.37.0\n$ grep -c 'BrauerGroup' lake-manifest.json\n0\n$ jq -r '.packages[] | select(.name==\"mathlib\").rev' lake-manifest.json\nd9b52be35d67acc443d5524b8c8766ce6c777716\n$ just setup && just test\n...\n64 passed in ...\n$ lake build CasContract AxiomAudit cas-peer; echo $?\n...\n0\n$ QC_ENFORCEMENT=correctness just test-ci; echo $?\n...\n0\n```"

### Unit U02: T022
Paths: tools/derive_domain.py, CasContract/DomainVersions.lean, specs/002-core-functorial-transport/tasks.md, specs/002-core-functorial-transport/debt.md
Budget: 1h
Agent: weaker
- [x] T022 id = "T022"
    order = 1
    prerequisites = ["T020"]
    requirements = ["SC-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Generate the version domains in the form that the linter accepts. Role: contract. Agent: weaker. Proves: a generated file of the contract is the output of its generator. Full text: [records/v1.1.md](records/v1.1.md), section T022."
    acceptance = "```console\n$ just generate-domains && git diff --exit-code CasContract/DomainVersions.lean; echo $?\n...\n0\n$ awk 'length>100' CasContract/DomainVersions.lean tools/derive_domain.py | wc -l\n0\n```"

### Unit U03: T034
Paths: justfile, README.md, specs/002-core-functorial-transport/tasks.md
Budget: 0.5h
Token budget: 2057
Focused preparation: just _prepare-python
Agent: open-standard
- [x] T034 id = "T034"
    order = 2
    prerequisites = ["T020"]
    requirements = ["SC-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Run the tests of one Python file with a time limit. Role: contract. Agent: open-standard. Proves: an author checks one Python file with the command that AGENTS.md names. Full text: [records/v1.1.md](records/v1.1.md), section T034."
    acceptance = "At the root of the repository:\n```console\n$ python3 - <<'PY'\nimport subprocess\nfrom pathlib import Path\n\nprobe = Path(\"tests/contract/test_focus_probe.py\")\nempty = Path(\"tests/contract/test_empty_probe.py\")\nprobe.write_text(\"def test_true():\\n    assert True\\n\\n\\ndef test_false():\\n    assert False\\n\")\nempty.write_text(\"\")\ndomains = \"tests/contract/test_manifest.py\", \"test_published_domains_come_from_the_pinned_source\"\nexpected = [\n    (domains, 0, \"\"),\n    ((str(probe), \"test_true\"), 0, \"\"),\n    ((str(probe), \"test_false\"), 1, \"\"),\n    ((str(probe),), 1, \"\"),\n    ((\"tests/none.py\",), 2, \"test-file: tests/none.py is missing or empty\"),\n    ((str(empty),), 2, f\"test-file: {empty} is missing or empty\"),\n    ((\"tests\",), 2, \"test-file: tests is missing or empty\"),\n    ((\"README.md\",), 2, \"test-file: no check for README.md\"),\n    ((\"python/cas_port.py\",), 2, \"test-file: no check for python/cas_port.py\"),\n]\ntry:\n    for arguments, status, message in expected:\n        run = subprocess.run([\"just\", \"test-file\", *arguments], capture_output=True, text=True)\n        assert run.returncode == status, (arguments, run.returncode, run.stdout, run.stderr)\n        assert not message or message in run.stderr.splitlines(), (arguments, run.stderr)\n    import os\n    import tempfile\n    with tempfile.TemporaryDirectory() as directory:\n        blocker = Path(directory, \"uv\")\n        blocker.write_text(\"#!/bin/sh\\nexit 99\\n\")\n        blocker.chmod(0o755)\n        import xml.etree.ElementTree as ET\n        report = Path(directory, \"selected.xml\")\n        env = os.environ | {\"PATH\": directory + os.pathsep + os.environ[\"PATH\"],\n                            \"AI_REVIEW_CI_TEST_PYTHON\": str(blocker),\n                            \"AI_REVIEW_CI_JUNIT_REPORT\": str(report)}\n        subprocess.run([\"just\", \"test-file\", *domains], check=True, env=env)\n        results = ET.parse(report).findall(\".//testcase\")\n        assert [case.attrib[\"name\"] for case in results] == [domains[1]]\n        assert not any(results[0].find(tag) is not None for tag in (\"failure\", \"error\", \"skipped\"))\n        for invalid in [(\"test_missing\",), (\"test_*\",), (str(empty),)]:\n            result = subprocess.run([\"just\", \"test-file\", str(probe), *invalid], env=env)\n            assert result.returncode != 0, invalid\n        recipes = subprocess.check_output([\"just\", \"--summary\"], text=True)\n        assert recipes.split() == [\"test-file\"], recipes\nfinally:\n    probe.unlink()\n    empty.unlink()\nprint(\"accepted\")\nPY\naccepted\n$ grep -c '^## Development$' README.md\n1\n$ base=$(jq -ser 'map(select(.feature == \"specs/002-core-functorial-transport\" and .tasks == [\"T034\"])) | select(length == 1) | .[0].base_sha | select(test(\"^[0-9a-f]{40}$\"))' .specify/workflows/runs/*/binding.json) || exit 1\n$ git diff --quiet \"$base\" -- . ':!specs' ':!justfile' ':!README.md' || exit 1\n$ git diff \"$base\" --stat -- justfile README.md | tail -n 1\n 2 files changed, 24 insertions(+)\n$ git diff --cached --quiet -- . ':!specs' ':!justfile' ':!README.md' || exit 1\n$ git diff --cached --stat -- justfile README.md | tail -n 1\n 2 files changed, 24 insertions(+)\n$ just test-commit; echo $?\n...\n0\n```\nThe workflow runs the nine probes on staged files, repeats the real domain check with an unavailable dependency manager, rejects zero tests, a pattern and a second file, and checks the public surface. The 24 insertions comprise 3 privacy attributes, 14 lines for both recipes including the separator and 7 lines in the README. Run it and the count of lines before the commit. Stage `justfile` and `README.md` for `just test-commit`. The workflow also records the task completion in `specs/002-core-functorial-transport/tasks.md`. Both counts exclude the entire `specs` directory. For T034 and T035, stage the named files before the native checkpoint. The first count compares all tracked changes outside `specs`, including unstaged edits, with the [revision recorded at binding](https://github.com/dzackgarza/ai/blob/fe095379/spec-kit/workflows/formal/Stage.lean#L1836-L1891). The second checks the staged changes. Both counts must match. A missing or ambiguous binding stops the check.\n\nNot in this unit: files that end in `.lean` (the recipe exits 2 with `no check for` until T011 adds them) and the other recipes of T011."

### Unit U23: T037
Paths: justfile, specs/002-core-functorial-transport/records/v1.1.md, specs/002-core-functorial-transport/tasks.md
Budget: 0.5h
Token budget: 2057
Focused preparation: just _prepare-python
Agent: open-standard
- [x] T037 id = "T037"
    order = 3
    prerequisites = ["T034"]
    requirements = ["SC-003"]
    evidence = {"pending": "Native checks of the two refused paths, the real domain and the T034 scope."}
    goals = []
    description = "Keep the contract selector inside the test tree. Role: contract. Agent: open-standard. Proves: a file outside tests cannot enter pytest through a relative path or a link. Full text: [records/v1.1.md](records/v1.1.md), section T037."
    acceptance = "At the repository root, after focused preparation:\n```console\n$ python3 - <<'PY'\nfrom pathlib import Path\nfrom tempfile import TemporaryDirectory\nimport subprocess\n\ndef select(file, status, *case):\n    result = subprocess.run([\"just\", \"test-file\", str(file), *case], capture_output=True, text=True)\n    assert result.returncode == status, (file, result.returncode, result.stdout, result.stderr)\n    if status == 2:\n        assert f\"test-file: no check for {file}\" in result.stderr.splitlines()\n\nsource = Path(\"python/cas_port.py\")\nassert source.is_file()\nselect(\"tests/../python/cas_port.py\", 2)\nwith TemporaryDirectory(dir=\"tests\") as directory:\n    link = Path(directory).resolve().relative_to(Path.cwd()) / \"test_link.py\"\n    link.symlink_to(source.resolve())\n    select(link, 2)\nselect(\"tests/contract/test_manifest.py\", 0, \"test_published_domains_come_from_the_pinned_source\")\nprint(\"two paths refused, pinned domain passed\")\nPY\ntwo paths refused, pinned domain passed\n$ git diff --numstat e9cb2ac1478e6ea115f7901b1e00b00aace6bd6e 4519afb30875a2ab378cb91a72248ecbdb2b239b -- README.md justfile\n7\t0\tREADME.md\n17\t0\tjustfile\n$ just test-commit; echo $?\n...\n0\n```\nPreserve the original T034 checks. The last comparison identifies the two authored files, not the timing records that the workflow appends after acceptance."

### Unit U24: T038
Paths: justfile, specs/002-core-functorial-transport/records/v1.1.md, specs/002-core-functorial-transport/tasks.md
Budget: 0.5h
Token budget: 2057
Focused preparation: just _prepare-python
Agent: open-standard
- [x] T038 id = "T038"
    order = 4
    prerequisites = ["T037"]
    requirements = ["SC-003"]
    evidence = {"pending": "Pinned-domain selection by three spellings and both refusals."}
    goals = []
    description = "Select the same test through its explicit relative path. Role: contract. Agent: open-standard. Proves: the same in-tree test runs with or without a leading dot. Full text: [records/v1.1.md](records/v1.1.md), section T038."
    acceptance = "```console\n$ python3 - <<'PY'\nfrom pathlib import Path\nimport subprocess\n\nfile = \"tests/contract/test_manifest.py\"\ncase = \"test_published_domains_come_from_the_pinned_source\"\nfor path in (file, \"./\" + file, str(Path(file).resolve())):\n    subprocess.run([\"just\", \"test-file\", path, case], check=True, stdout=subprocess.PIPE)\nfor path in (\"tests/../python/cas_port.py\", \"./tests/../python/cas_port.py\"):\n    result = subprocess.run([\"just\", \"test-file\", path], text=True, capture_output=True)\n    assert result.returncode == 2 and f\"test-file: no check for {path}\" in result.stderr.splitlines()\nprint(\"one pinned case through three paths, two escapes refused\")\nPY\none pinned case through three paths, two escapes refused\n$ just test-commit; echo $?\n...\n0\n```"

### Unit U04: T035
Paths: justfile, specs/002-core-functorial-transport/tasks.md
Budget: 0.5h
Token budget: 967
Agent: open-standard
- [x] T035 id = "T035"
    order = 5
    prerequisites = ["T034"]
    requirements = ["SC-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Run the CI check locally with the level that CI has. Role: contract. Agent: open-standard. Proves: a failure that blocks in CI also fails the local command. Full text: [records/v1.1.md](records/v1.1.md), section T035. Budget: 0.5h. Token budget: 967."
    acceptance = "At the root of the repository:\n```console\n$ python3 - <<'PY'\nimport os, subprocess, tempfile\nfrom pathlib import Path\n\nwith tempfile.TemporaryDirectory() as home:\n    shared = Path(home, \"ai-review-ci/justfiles/lean.just\")\n    shared.parent.mkdir(parents=True)\n    shared.write_text('test-ci:\\n    @echo \"level $QC_ENFORCEMENT\"\\n    @exit \"$SHARED_STATUS\"\\n')\n    for given, level, status in [(None, \"correctness\", 0), (None, \"correctness\", 3), (\"all\", \"all\", 0)]:\n        env = {k: v for k, v in os.environ.items() if k != \"QC_ENFORCEMENT\"}\n        env |= {\"HOME\": home, \"SHARED_STATUS\": str(status)}\n        if given:\n            env[\"QC_ENFORCEMENT\"] = given\n        run = subprocess.run([\"just\", \"test-ci\"], env=env, capture_output=True, text=True)\n        assert run.stdout == f\"level {level}\\n\", (given, run.stdout, run.stderr)\n        assert run.returncode == status, (given, run.returncode)\nprint(\"accepted\")\nPY\naccepted\n$ base=$(jq -ser 'map(select(.feature == \"specs/002-core-functorial-transport\" and .tasks == [\"T035\"])) | select(length == 1) | .[0].base_sha | select(test(\"^[0-9a-f]{40}$\"))' .specify/workflows/runs/*/binding.json) || exit 1\n$ git diff --quiet \"$base\" -- . ':!specs' ':!justfile' || exit 1\n$ git diff \"$base\" --stat -- justfile | tail -n 1\n 1 file changed, 1 insertion(+), 1 deletion(-)\n$ git diff --cached --quiet -- . ':!specs' ':!justfile' || exit 1\n$ git diff --cached --stat -- justfile | tail -n 1\n 1 file changed, 1 insertion(+), 1 deletion(-)\n$ just test-commit; echo $?\n...\n0\n```\nThe command runs the recipe with a directory in place of the home directory, whose shared recipe prints the level and exits with a given status. So it tests the level, a level of the caller, and that the exit status is passed on. Run it before the commit. Stage only `justfile` outside `specs` for `just test-commit`. The workflow also stages the task state in `specs/002-core-functorial-transport/tasks.md`, which both counts exclude.\n\nNot in this unit: that the shared check itself exits non-zero for a wrong proof; the acceptance of T011 tests it with a Lean build."

### Unit U05: T011
Paths: justfile, tools/export_api.py, tools/export_declared_ports.lean, api/declared-ports.json, api/extension-ports.json, api/README.md, README.md, specs/002-core-functorial-transport/tasks.md, specs/002-core-functorial-transport/debt.md
Budget: 1.5h
Focused preparation: just setup
Agent: frontier
- [ ] T011 id = "T011"
    order = 6
    prerequisites = ["T020", "T022", "T034", "T038", "T035"]
    requirements = ["SC-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Run the contract tests and the export check in the local tiers. Role: integration. Agent: frontier. Proves: a contract author sees a protocol error at the commit. Full text: [records/v1.1.md](records/v1.1.md), section T011. Budget: 1.5h."
    acceptance = "The workflow first prepares the submitted tree and verifies that both selectors use the prepared inputs. The [native step](https://github.com/dzackgarza/ai/blob/64e9fbd0cc815df7b41b62d66e5e7f41788fea40/spec-kit/workflows/formal/Stage.lean#L1285-L1317) copies `tasks` from the binding, here exactly `[\"T011\"]`, and appends the result of `[\"just\",\"setup\"]` to this run's `focused-preparation.jsonl` before either check. The guard below reads the latest attempt in this run. For each selected Lean file verify that the logged invocation is `python3 \"$HOME/ai-review-ci/scripts/test-focus.py\" --runner lean --file FILE` with FILE set to that path. The selector runs Lake with builds and cache downloads disabled. The workflow prepares the library and peer before first use and repeats preparation when the library gains a module or import. Keep row 50c79a73 D1 in `debt.md` until T011 passes this acceptance and demonstrates that private setup prepared the peer before the first selection, including shared push selection. Writing the recipe leaves the row open. Private `setup` must build the library and peer together with `lake build CasContract cas-peer`. The clone checks both compiled imports of `RegistrationTests` before any selection. The [existing interface tests](https://github.com/dzackgarza/lean-cas-dsl-leaf-contracts/blob/6939a18c821e9b4fefc7ba67dec76b755b08ce73/CasContract/InterfaceTests.lean#L1-L6) also use `Supplier`. T001 must repeat preparation after changing those sources. The first two commands require a successful preparation record from the bound run. The [native step](https://github.com/dzackgarza/ai/blob/fe095379/spec-kit/workflows/formal/Stage.lean#L1182-L1227) writes that record before the checks. A timed-out private check supplies no passing evidence. The full push check must succeed. The following acceptance works only in a disposable clone of the staged candidate. Keep the commands in a single console block so every trial stays inside that clone. The initial guard must succeed before any mutation. Keep the same environment for all checks. Require `just test-file CasContract/RegistrationTests.lean; echo $?` and `just test-file tests/contract/test_peer.py; echo $?` each to print `0` last. The workflow captures the [selector's printed command and absolute log path](https://github.com/dzackgarza/ai-review-ci/blob/e806356a4c2594aa8b28101983a5b739648203dd/src/ai_review_ci/focused_test.py#L54-L62) for each call. Read `Command:` from that output and follow `Full log:` to the [native output for that call](https://github.com/dzackgarza/ai-review-ci/blob/e806356a4c2594aa8b28101983a5b739648203dd/src/ai_review_ci/focused_test.py#L168-L187) under the clone’s Git common directory in `ai-review-ci/test-focus/run-*/output.log`. Only the evaluator reads this evidence. Require one elaboration per Lean selection with builds and cache fetches disabled and one pytest run with the real prepared peer. The second source imports `CasContract.Interface` and `CasContract.Supplier` in addition to the registration dependencies. Only this workflow step invokes private setup in each cold clone, outside the selectors and hooks. A broken proof must fail CI.\n\nThe second clone has one outgoing change to the negotiation case relative to its [tracked upstream](https://github.com/dzackgarza/ai-review-ci/blob/e806356a4c2594aa8b28101983a5b739648203dd/src/ai_review_ci/local_check.py#L84-L104). The fresh clone already has the source branch `peer-base` as `origin/peer-base`. The explicit upstream makes `@{upstream}` resolve to that common parent for the local push check. The workflow verifies the peer is absent, prepares it and checks its presence before running the shared push selection as the first consumer. The [actual pass line](https://github.com/dzackgarza/ai-review-ci/blob/e806356a4c2594aa8b28101983a5b739648203dd/src/ai_review_ci/local_feedback.py#L246-L278) distinguishes a fresh pass from reuse or omission. Keep that output with the acceptance. Both clones stay local. The last check looks for instructions to create or rewrite a commit. It groups the alternatives after each verb so the pattern does not supply its own example. Only the workflow creates the fixture commits below. The stale fixture exercises push refusal. The trial starts on the named fixture branch `source-trial` at `peer-base`, the parent of the stale fixture. Check both the staged paths and the single commit on that branch. Neither reference denotes the task commit.\n\n```console\n$ binding=$(jq -ner '[inputs | select(.feature == \"specs/002-core-functorial-transport\" and .tasks == [\"T011\"]) | input_filename] | select(length == 1) | .[0]' .specify/workflows/runs/*/binding.json) || exit 1\n$ jq -es 'last | .tasks == [\"T011\"] and .command == [\"just\",\"setup\"] and .exit_code == 0' \"${binding%/*}/focused-preparation.jsonl\" || exit 1\ntrue\n$ trial=$(mktemp -d) && git diff --cached --binary > \"$trial/changes\" && git clone -q --no-hardlinks . \"$trial/repo\" && cd \"$trial/repo\" || exit 1\n$ git apply --index \"$trial/changes\" && git commit -qm candidate && just setup || exit 1\n$ test -s .lake/build/lib/lean/CasContract/Registration.olean && test -s .lake/build/lib/lean/CasContract/CategoryIdentity.olean && test -s .lake/build/lib/lean/CasContract/Supplier.olean && test -x .lake/build/bin/cas-peer || exit 1\n$ just test-file CasContract/CategoryIdentity.lean; echo $?\n...\n0\n$ just test-file CasContract/RegistrationTests.lean; echo $?\n...\n0\n$ just test-file CasContract/InterfaceTests.lean; echo $?\n...\n0\n$ just test-file tests/contract/test_peer.py; echo $?\n...\n0\n$ python3 - <<'PATHS' || exit 1\nfrom pathlib import Path\nimport subprocess, tempfile\n\ndef check(file, status, *args):\n    result = subprocess.run(['just', 'test-file', str(file), *args],\n                            text=True, capture_output=True)\n    assert result.returncode == status, (file, result.stdout, result.stderr)\n    if status == 2:\n        assert f'test-file: no check for {file}' in result.stderr\n\nwith tempfile.TemporaryDirectory(dir=Path.cwd().parent) as outside:\n    for source in ('CasContract/RegistrationTests.lean', 'tests/contract/test_peer.py'):\n        path = Path(source)\n        check('./' + source, 0)\n        check(path.absolute(), 0)\n        other = Path(outside) / path.name\n        other.write_bytes(path.read_bytes())\n        check(other, 2)\n        link = path.with_name('escape' + path.suffix)\n        link.symlink_to(other)\n        try:\n            check(link, 2)\n        finally:\n            link.unlink()\n        other.unlink()\n        other.symlink_to(path.absolute())\n        check(other, 2)\ncheck('tests/../tools/export_api.py', 2)\nprint('selector boundaries verified')\nPATHS\nselector boundaries verified\n$ git branch peer-base && git switch -qc peer-check || exit 1\n$ sed -i '/scenario = .*sdk-immediate.json/a\\    assert scenario.is_file()' tests/contract/test_peer.py && git commit -qm \"Check the negotiation input\" -- tests/contract/test_peer.py || exit 1\n$ git clone -q --no-hardlinks . \"$trial/fresh\" && git switch -q - && cd \"$trial/fresh\" || exit 1\n$ git branch --set-upstream-to=origin/peer-base peer-check && unset CAS_PEER_BIN && test ! -e .lake/build/bin/cas-peer || exit 1\n$ just setup && test -x .lake/build/bin/cas-peer || exit 1\n$ just test-push > \"$trial/push.log\" 2>&1 || { cat \"$trial/push.log\"; exit 1; }\n$ grep -Fx 'Test passed: tests/contract/test_peer.py: test_sdk_leaf_immediate' \"$trial/push.log\" || exit 1\nTest passed: tests/contract/test_peer.py: test_sdk_leaf_immediate\n$ cd \"$trial/repo\" || exit 1\n$ printf 'example : False := rfl\\n' >> CasContract/Interface.lean && ! just test-ci\n$ git restore CasContract/Interface.lean\n$ python3 - <<'PY'\nimport json, pathlib\np = pathlib.Path(\"tests/scenarios/peer-roundtrip.json\")\nd = json.loads(p.read_text())\nd[\"steps\"] = d[\"steps\"][:1]\np.write_text(json.dumps(d))\nPY\n$ git add -A && just test-commit; echo $?\n...\nFAILED tests/contract/test_peer.py::test_scenario_leaf - ...\n1\n$ git restore --staged --worktree . && just test-push\n$ jq 'del(.functors)' api/declared-ports.json > \"$trial/stale\" && cp \"$trial/stale\" api/declared-ports.json && git commit -qm stale -- api/declared-ports.json\n$ just _contract-push; echo $?\n...\napi/ is not the export of these sources; stage the files that just export-api wrote\n1\n$ git restore --staged --worktree -- api && git switch -qc source-trial peer-base || exit 1\n$ just check-export; echo $?\n...\n0\n$ jq -r '.provenance | keys[]' api/declared-ports.json\ndependencies\nexporterSha256\nmathematicsRevision\npublicationKind\ntoolchain\n$ original=$(git rev-parse refs/heads/peer-base) || exit 1\n$ printf -- '-- trial\\n' >> tools/export_declared_ports.lean && just check-export; echo $?\n...\n1\n$ git add tools api && just check-export; echo $?\n...\n0\n$ test \"$(git rev-parse refs/heads/source-trial)\" = \"$original\" && git diff --quiet || exit 1\n$ git diff --cached --name-only \"$original\" > \"$trial/staged\" && printf '%s\\n' api/declared-ports.json api/extension-ports.json tools/export_declared_ports.lean | cmp - \"$trial/staged\" || exit 1\n$ submitted=$(git write-tree) || exit 1\n$ git commit -qm trial && just check-export; echo $?\n...\n0\n$ result=$(git rev-parse refs/heads/source-trial) || exit 1\n$ test \"$(git rev-parse \"$result^\")\" = \"$original\" && test \"$(git rev-list --count \"$original..$result\")\" = 1 && test \"$(git rev-parse \"$result^{tree}\")\" = \"$submitted\" || exit 1\n$ git diff --name-only \"$original\" \"$result\" > \"$trial/changed\" && printf '%s\\n' api/declared-ports.json api/extension-ports.json tools/export_declared_ports.lean | cmp - \"$trial/changed\" && cat \"$trial/changed\" || exit 1\napi/declared-ports.json\napi/extension-ports.json\ntools/export_declared_ports.lean\n$ printf -- '-- second trial\\n' >> tools/export_declared_ports.lean && git add tools && just _contract-commit; echo $?\n...\napi/ is not the export of these sources; stage the files that just export-api wrote\n1\n$ git add api && just _contract-commit; echo $?\n...\n0\n$ test \"$(git rev-parse refs/heads/source-trial)\" = \"$result\" && test \"$(git rev-parse \"$result^\")\" = \"$original\" || exit 1\n$ if grep -niE 'commit (again|and build|(the |your )?sources)|git (reset|commit --amend)|amend (the |your )?commit' api/README.md specs/002-core-functorial-transport/records/v1.1.md specs/002-core-functorial-transport/tasks.md; then exit 1; else test \"$?\" = 1 || exit 1; fi\n```\nA timeout in either private commit check must report no result and return 124. The workflow stops without committing. After the required preparation retry the same check. Only a completed check supplies its result. `just --list` does not list `check-export`.\n\n`git restore --staged --worktree .` undoes the second trial. `git show --stat --format= \"$result\"` then lists `tools/export_declared_ports.lean`, `api/declared-ports.json` and `api/extension-ports.json`, and `grep -nE 'reset --soft|amend|protocolRevision|workspaceRevision' api/README.md` prints nothing."

### Unit U06: T023
Paths: lean-toolchain, lakefile.lean, lake-manifest.json, CasContract/**, peer/**, tools/**, AxiomAudit.lean, api/declared-ports.json, api/extension-ports.json, specs/002-core-functorial-transport/tasks.md
Budget: 1h
Agent: weaker
- [ ] T023 id = "T023"
    order = 7
    prerequisites = ["T020", "T022", "T011"]
    requirements = ["SC-003", "CT-10"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Move the contract to the present toolchain of lean-categories. Role: contract. Agent: weaker. Proves: a change of the common toolchain is one commit in this repository. Full text: [records/v1.2.md](records/v1.2.md), section T023."
    acceptance = "- The workflow requires exactly one `lean_categories` lock at `bd18721e4bb472eea6586ab3360c2271fe678bdd`. Alongside the retained ancestry check, check the pin and both dependency versions.\n\n```console\n$ jq -e '[.packages[] | select(.name == \"lean_categories\") | .rev] == [\"bd18721e4bb472eea6586ab3360c2271fe678bdd\"] and [.packages[] | select(.name == \"mathlib\") | .rev] == [\"61e98f632101feebd747533ec2eaa116c1c7bd25\"]' lake-manifest.json\ntrue\n$ cat lean-toolchain\nleanprover/lean4:v4.38.0-rc2\n```\n\n- With the locked lean-categories checkout prepared by Lake, `rev=$(jq -r '.packages[] | select(.name == \"lean_categories\").rev' lake-manifest.json)` and `git -C .lake/packages/lean_categories merge-base --is-ancestor 34d4f87fdf366a124e34d8a47cecada9380013b6 \"$rev\"; echo $?` prints `0`.\n- `git -C .lake/packages/lean_categories show \"$rev:lean-toolchain\" | diff - lean-toolchain` prints nothing, and `diff <(git -C .lake/packages/lean_categories show \"$rev:lake-manifest.json\" | jq -r '.packages[] | select(.name == \"mathlib\").rev') <(jq -r '.packages[] | select(.name == \"mathlib\").rev' lake-manifest.json)` prints nothing.\n- `grep -c \"$rev\" lakefile.lean` prints `1`.\n- `just setup && just test` passes, `lake build CasContract AxiomAudit cas-peer` exits 0, and `just check-export` exits 0.\n- `QC_ENFORCEMENT=correctness just test-ci` exits 0."

## Milestone v1.3: Use finite and pointed sets through the public contract
Deliverable: A caller can construct finite sets, sums, products and pointed sets over `cas-computation/3` in both bindings. A backend author can replay an exported scenario with the reference leaf and see where an invalid request fails.
Inspect: `.lake/build/bin/cas-peer run tests/scenarios/core/cardinality.json -- .lake/build/bin/cas-peer serve tests/scenarios/core/cardinality.json` prints a JSON object with `"status":"ok"` and `"steps":1`; the lines `send` and `receive` above it show the request for the cardinality of `Fin 3` and the answer 3.
Acceptance: just test-push

### Unit U07: T021
Paths: lean-toolchain, lakefile.lean, lake-manifest.json, api/declared-ports.json, api/extension-ports.json, specs/002-core-functorial-transport/tasks.md
Budget: 1h
Agent: weaker
- [ ] T021 id = "T021"
    order = 8
    prerequisites = ["T023", "T011", "dzackgarza/lean-categories#264:T011"]
    requirements = ["SC-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Build the contract against the published pointed sets and finite sets. Role: integration. Agent: weaker. Proves: the requests are read from one published revision of the mathematics. Full text: [records/v1.3.md](records/v1.3.md), section T021."
    acceptance = "- `just test-push` exits 0, which builds the library and compares the export.\n- `git diff --cached -- api/declared-ports.json | grep -c '^-  *\"id\"'` prints `0`."

### Unit U08: T001
Paths: CasContract/Interface.lean, CasContract/Supplier.lean, CasContract/InterfaceTests.lean, CasContract/RegistrationTests.lean, peer/Driver.lean, tools/export_declared_ports.lean, tools/export_api.py, api/declared-ports.json, api/extension-ports.json, api/manifest.md, tests/contract/test_core_transport.py, specs/002-core-functorial-transport/tasks.md
Budget: 3h
Focused preparation: just setup
Agent: frontier
- [ ] T001 id = "T001"
    order = 9
    prerequisites = ["T021"]
    requirements = ["CT-01", "CT-07"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Export the primitive requests for finite, pointed and arrow objects. Role: contract. Items: `001.finite-set`, `001.map`, `001.evaluate`, `001.identity`, `001.compose`, `001.equal-maps`, `001.terminal`, `001.product`, `001.coproduct`, `002.iso`, `002.cardinality`, `005.cardinality`, `041.arrow`, `041.square`, `062.point`, `062.pointed-set`, `062.forget`. Agent: frontier. Proves: the arguments of a request are read from the mathematical declaration and are written down nowhere else. Full text: [records/v1.3.md](records/v1.3.md), section T001."
    acceptance = "```console\n$ lake build CasContract cas-peer >/dev/null && echo \"peer built\"\npeer built\n```\n\n- `uv run --frozen --no-sync pytest -q tests/contract/test_core_transport.py::test_exact_object_reference_publication` exits 0.\n- `lake build CasContract` exits 0, which includes the tests of item 7.\n- `jq '[.primitives[] | select(.operation == \"obj.pointed_sets.make\")] | length' api/declared-ports.json` prints `1`.\n- `git diff --cached --exit-code -- tests/scenarios tests/contract/test_manifest.py tests/contract/test_peer.py tests/contract/test_negotiation.py` and `git diff --exit-code -- tests/scenarios tests/contract/test_manifest.py tests/contract/test_peer.py tests/contract/test_negotiation.py` both exit 0 without output before the commit.\n- `just test-commit` exits 0 on the staged files."

### Unit U09: T007
Paths: CasContract/Port.lean, CasContract/Failure.lean, python/cas_control.py, python/cas_port.py, python/cas_session.py, api/deferred.schema.json, peer/Driver.lean, peer/protocol_peer.py, peer/README.md, api/wire-examples.md, tests/leaves/immediate.py, tests/scenarios/*.json, tests/contract/test_peer.py, tests/contract/test_core_transport.py, specs/002-core-functorial-transport/tasks.md
Budget: 2h
Focused preparation: just setup
Agent: frontier
- [ ] T007 id = "T007"
    order = 10
    prerequisites = ["T001"]
    requirements = ["CT-02", "CT-03", "CT-05"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Speak cas-computation/3 and manage kept values in both bindings. Role: contract. Items: `001.map`, `001.evaluate`. Agent: frontier. Proves: one protocol is spoken, and a failed or lost request leaves no partial result. Full text: [records/v1.3.md](records/v1.3.md), section T007."
    acceptance = "```console\n$ lake build CasContract cas-peer >/dev/null && echo \"peer built\"\npeer built\n```\n\n- `uv run --frozen --no-sync pytest -q tests/contract/test_core_transport.py::test_v3_generic_binding_contract` exits 0.\n- The real-peer and SDK controls of items 5 and 6 pass on the approved tuple. Inspect the import graph and call sites. Require exactly one reference grammar, ordered decoder, template walker and ordinary/project/apply validator, with no session import in the codec or validation back-edge. Keep the generated-signature, scoped invocation, cancellation and retirement checks and every independent mathematical acceptance.\n\n```console\n$ uv run --frozen --no-sync pytest -q tests/contract/test_core_transport.py::test_v3_control_codec\n```\n\n- `grep -rn 'cas-computation/2' CasContract python peer tests/leaves` prints nothing.\n- `grep -rlE '\"protocol\": *2|cas-computation/2' tests/scenarios` prints only `tests/scenarios/negotiation-incompatible-major.json`.\n- `just test` exits 0.\n- `just test-commit` exits 0 on the staged files."

### Unit U10: T002
Paths: CasContract/Port.lean, CasContract/Interface.lean, python/cas_port.py, python/cas_interfaces.py, tools/export_declared_ports.lean, api/declared-ports.json, api/extension-ports.json, api/wire-examples.md, api/README.md, tests/leaves/finite_sets.py, tests/contract/test_core_transport.py, specs/002-core-functorial-transport/tasks.md
Budget: 3h
Focused preparation: just setup
Agent: frontier
- [ ] T002 id = "T002"
    order = 11
    prerequisites = ["T007"]
    requirements = ["CT-01", "CT-02", "CT-03", "CT-04", "CT-07"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Check typed calls against a leaf that computes finite sets. Role: contract. Items: `001.finite-set`, `001.map`, `001.evaluate`, `001.identity`, `001.compose`, `001.equal-maps`, `001.product`, `001.coproduct`, `002.iso`, `005.cardinality`, `062.point`, `062.pointed-set`, `062.add-point`, `062.forget`. Agent: frontier. Proves: a target constructor gets all its arguments from public results, without any record of how they were made. Full text: [records/v1.3.md](records/v1.3.md), section T002."
    acceptance = "```console\n$ lake build CasContract cas-peer >/dev/null && echo \"peer built\"\npeer built\n```\n\n- `uv run --frozen --no-sync pytest -q tests/contract/test_core_transport.py::test_real_v3_constructor_admission` exits 0.\n- `grep -nE 'def (method_invocation|action_invocation|action_map_invocation|action_address|action_identity|constructed_cell_component)' python/cas_port.py` prints nothing.\n- `grep -nE 'decodeMethod|decodeActionMap|decodeAction' CasContract/Port.lean` prints nothing.\n- `just test` exits 0.\n- `just test-commit` exits 0 on the staged files."

### Unit U11: T010
Paths: peer/Driver.lean, peer/README.md, tests/scenarios/core/cardinality.json, tests/scenarios/core/maps.json, tests/scenarios/core/release.json, tests/scenarios/core/refusal.json, tests/contract/test_reference_leaf.py, specs/002-core-functorial-transport/tasks.md
Budget: 3h
Agent: frontier
- [ ] T010 id = "T010"
    order = 12
    prerequisites = ["T002"]
    requirements = ["CT-02", "CT-03", "CT-05", "CT-09"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Add a reference leaf that checks its caller. Role: contract. Items: `001.finite-set`, `001.map`, `001.compose`, `001.evaluate`, `001.coproduct`, `005.cardinality`. Agent: frontier. Proves: a caller of the contract can be tested without a computer algebra system. Full text: [records/v1.3.md](records/v1.3.md), section T010."
    acceptance = "```console\n$ lake build cas-peer && uv run --frozen --no-sync pytest -q tests/contract/test_reference_leaf.py; echo $?\n...\n0\n$ .lake/build/bin/cas-peer run tests/scenarios/core/cardinality.json -- .lake/build/bin/cas-peer serve tests/scenarios/core/cardinality.json 2>/dev/null | jq -c '[.status, .steps]'\n[\"ok\",1]\n$ sed 's/meth.cardinality/mor.sets.product_map/' tests/scenarios/core/cardinality.json > /tmp/edited.json\n$ .lake/build/bin/cas-peer run /tmp/edited.json -- .lake/build/bin/cas-peer serve tests/scenarios/core/cardinality.json 2>&1 >/dev/null | grep '^request'\nrequest 0: operation mor.sets.product_map is not in the scenario\n```\n\n`just test-push` exits 0."

## Milestone v1.16: Continue one computation across two independently written backends
Deliverable: An author can implement a second finite-set backend from public files alone. A client can continue a computation in that backend using the map returned by the first.
Inspect: `uv run --frozen --no-sync pytest -q tests/contract/test_core_transport.py -k 'second_author or mixed'` prints only passed tests, among them the map 0 ↦ 0, 1 ↦ 1 with an added point, built in one engine, returned through the pointed sets of the other and read there as 0, 1, 3; `api/README.md` has the section "Writing a second backend".
Acceptance: just test-ci

### Unit U13: T030
Paths: tests/leaves.pin, justfile
Budget: 0.5h
Agent: weaker
- [ ] T030 id = "T030"
    order = 13
    prerequisites = ["dzackgarza/lean-cas-dsl-leaves#11:T011"]
    requirements = ["CT-08"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Pin the leaves with two engines. Role: integration. Agent: weaker. Proves: the tests of two engines run against one published revision of the leaves. Full text: [records/v1.16.md](records/v1.16.md), section T030. Budget: 0.5h."
    acceptance = "- `just setup` exits 0, and `git -C .leaves rev-parse HEAD | diff - tests/leaves.pin` prints nothing.\n- `just test-commit` exits 0."

### Unit U14: T004
Paths: api/README.md, api/wire-examples.md, python/cas_interfaces.py, tests/contract/test_core_transport.py, tests/scenarios/core/**
Budget: 3h
Agent: frontier
- [ ] T004 id = "T004"
    order = 14
    prerequisites = ["dzackgarza/lean-cas-dsl-leaf-contracts#17:T021", "T030"]
    requirements = ["CT-03", "CT-04", "CT-05", "CT-06"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Complete the public guide for a second backend. Role: contract. Items: `001.finite-set`, `001.map`, `001.compose`, `001.product`, `001.coproduct`, `062.pointed-set`. Agent: frontier. Proves: a backend is written from the published interface, without knowledge of another backend. Full text: [records/v1.16.md](records/v1.16.md), section T004."
    acceptance = "- `uv run --frozen --no-sync pytest -q tests/contract/test_core_transport.py::test_cap_copair_swap_retained_map tests/contract/test_core_transport.py::test_public_only_second_author` exits 0.\n- `git diff --cached --exit-code -- CasContract/` and `git diff --exit-code -- CasContract/` both exit 0 without output before the commit.\n- `just test-commit` exits 0 on the staged files."

### Unit U15: T008
Paths: tests/contract/test_core_transport.py, docs/releases/v1.16.md
Budget: 2h
Agent: frontier
- [ ] T008 id = "T008"
    order = 15
    prerequisites = ["T004"]
    requirements = ["CT-03", "CT-05", "CT-07", "CT-08"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Run one computation across both engines. Role: contract. Items: `001.map`, `001.compose`, `001.coproduct`, `001.product`, `062.add-point`, `062.forget`. Agent: frontier. Proves: actual results of two engines are combined through public descriptions only. Full text: [records/v1.16.md](records/v1.16.md), section T008."
    acceptance = "- `uv run --frozen --no-sync pytest -q tests/contract/test_core_transport.py -k mixed` exits 0 with at least 3 passed tests.\n- Compare the staged transfer law and the rest of the library with the last revision of the law before this unit. The working files must match the index.\n\n```console\n$ base=$(jq -ser 'map(select(.feature == \"specs/002-core-functorial-transport\" and .tasks == [\"T008\"])) | select(length == 1) | .[0].base_sha' .specify/workflows/runs/*/binding.json) || exit 1\n$ transfer=$(git log --format=%H -1 \"$base\" -- CasContract/Transfer.lean) && test -n \"$transfer\" || exit 1\n$ git diff --cached --exit-code \"$transfer\" -- CasContract/ && git diff --exit-code -- CasContract/\n```\n\n- `just test-push` exits 0 on the outgoing commits, and `just test-ci` exits 0."

## Milestone v1.17: Use new mathematics through the existing requests
Deliverable: A client can form diagonals and arrows of pointed sets and rank rational numbers and vectors with the existing primitive signatures and value forms. Earlier requests still work.
Inspect: At position 24, `api/wire-examples.md` gives 3/2. In `api/routes/cat.arrows_pointed_sets.txt`, compare `Domain()` and `Codomain()` on an arrow and a square. Check the additions against T008 in `git diff --stat <commit of T008> -- api/` and the unchanged primitive list in T005. In the integration workspace run `uv run --frozen --no-sync pytest -q tests/contract/test_core_transport.py tests/qualification/test_extension_session.py -k extension`. In the contract workspace run `uv run --frozen --no-sync pytest -q tests/contract/test_rankings.py -k rationals`.
Acceptance: just test-ci

### Unit U16: T031
Paths: lean-toolchain, lakefile.lean, lake-manifest.json, api/**, justfile
Budget: 0.5h
Agent: weaker
- [ ] T031 id = "T031"
    order = 16
    prerequisites = ["T008", "dzackgarza/lean-cas-dsl-leaf-contracts#17:T011", "dzackgarza/lean-categories#275:T019"]
    requirements = ["CT-08"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Pin the published diagonal, arrows and rationals. Role: integration. Items: `001.diagonal`, `041.arrow`, `046.rationals-traversal`. Agent: weaker. Proves: the interface of a new revision of the mathematics is generated and not written. Full text: [records/v1.17.md](records/v1.17.md), section T031. Budget: 0.5h."
    acceptance = "- `just check-export` exits 0.\n- `ls api/routes/cat.arrows_pointed_sets.txt` exits 0.\n- `just test-commit` exits 0."

### Unit U17: T005
Paths: tests/contract/test_core_transport.py, tests/qualification/test_extension_session.py, docs/releases/v1.17.md
Budget: 1.5h
Agent: frontier
- [ ] T005 id = "T005"
    order = 17
    prerequisites = ["T031", "dzackgarza/cas-dsl#2:T168"]
    requirements = ["CT-01", "CT-06", "CT-07", "CT-08"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Export the diagonal and the arrow category without a new request. The contract checkout exercises the public export and the peer. The independent evaluator prepares a separate session for the five checked-body cases using T168 and the T031 pin. Role: contract. Items: `001.diagonal`, `041.arrow`, `041.square`, `041.domain`, `041.codomain`. Agent: frontier. Proves: derived mathematics reaches a backend as requests that the backend already serves, or as none. Full text: [records/v1.17.md](records/v1.17.md), section T005. Budget: 1.5h."
    acceptance = "- `git diff --cached --exit-code -- api/ CasContract/` and `git diff --exit-code -- api/ CasContract/` both exit 0 without output before the commit.\n- `grep -l '^derived from ' api/obligations/001.diagonal.md` prints the name of the file, and `grep -lx 'no request' api/obligations/041.domain.md api/obligations/041.codomain.md` prints two names.\n- `jq -r '.primitives[].operation' api/declared-ports.json | grep -cE '^(obj|mor|fun)\\.(arrows_pointed_sets\\.|pointed_sets\\.(diagonal|arrow_))'` prints 0, and `diff <(git show <commit of T008>:api/declared-ports.json | jq .primitives) <(jq .primitives api/declared-ports.json)` prints nothing.\n- Before committing, the workflow runs the additive check in the contract checkout without a kernel installation.\n\n```console\n$ uv run --frozen --no-sync pytest -q tests/contract/test_core_transport.py::test_extension_is_additive\n...\n1 passed in ...\n```\n\n- Before accepting T005 the independent evaluator must run `uv run --frozen --no-sync pytest -q tests/contract/test_core_transport.py tests/qualification/test_extension_session.py -k extension` in the [prepared integration workspace](../plan.md#caller-for-the-six-t005-checks) on the exact T005 commit. Require exit 0 and `6 passed`. Match all six names above, the five session results, the frame log, the input revisions and the executable digest. Any missing, repeated, extra, skipped or failed case fails qualification. A local additive pass alone cannot satisfy T005.\n- `just test-push` exits 0 on the outgoing commits, and `just test-ci` exits 0."

### Unit U25: T039
Paths: CasContract/Ports/Rankings.lean, api/**, tests/leaves/enumerated_sets.py, tests/scenarios/laws/**, tests/contract/test_rankings.py, docs/releases/v1.17-rationals.md
Budget: 2h
Agent: weaker
- [ ] T039 id = "T039"
    order = 18
    prerequisites = ["dzackgarza/lean-cas-dsl-leaf-contracts#17:T011", "T005"]
    requirements = []
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Admit rationals in the ranking and coordinate requests. Role: contract. Items: `046.rationals-traversal`, `046.nth`, `046.rank`, `054.coordinates`. Agent: weaker. Proves: a new enumerated object uses the existing requests and the existing value forms. Full text: [the original record](../003-slice-ports/records/v1.17.md), section T004. This is the original issue #17 T004 obligation, moved here as T039."
    acceptance = "- `uv run --frozen --no-sync pytest -q tests/contract/test_rankings.py -k rationals` exits 0 with at least 3 passed tests.\n- `just check-export` exits 0.\n- `.lake/build/bin/cas-peer run --manifest tests/claims/reference.json tests/scenarios/laws | grep -c '^failed'` prints `0`.\n- `git diff --cached --name-only -- CasContract/` prints only `CasContract/Ports/Rankings.lean`.\n- `git diff --exit-code -- CasContract/` exits 0 and prints nothing. The tested files must match the index.\n- `just test-push` exits 0 on the outgoing commits, and `just test-ci` exits 0."

## Milestone v1.18a: Install and use the core contract from a clean checkout
Deliverable: A leaf author can install one qualified revision of `cas-computation/3` and run the core scenarios with its public files, generated interface, library and peer. The kernel can pin that same revision.
Inspect: From the public files at Q, run `cas-peer run --manifest <leaves checkout>/leaves.json tests/scenarios/core` and read the operations by category and the formal pin in `docs/releases/v1.18.md`. Match Q to the fresh-clone result and the hosted `Verify the core candidate` step on [issue 16](https://github.com/dzackgarza/lean-cas-dsl-leaf-contracts/issues/16).
Acceptance: just test-ci

### Unit U18: T032
Paths: lean-toolchain, lakefile.lean, lake-manifest.json, api/**
Budget: 0.5h
Agent: weaker
- [ ] T032 id = "T032"
    order = 19
    prerequisites = ["T005", "T008", "T039", "dzackgarza/lean-categories#264:T012"]
    requirements = ["CT-08"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Pin the complete transport mathematics. Role: integration. Agent: weaker. Proves: the contract that is frozen reads the formal revision that is frozen. Full text: [records/v1.18.md](records/v1.18.md), section T032. Budget: 0.5h."
    acceptance = "- `just check-export` exits 0.\n- `just test-commit` exits 0."

### Unit U19: T006
Paths: docs/releases/v1.18.md, README.md, tests/qualification/test_core_release.py, justfile, .github/workflows/ci.yml
Budget: 2h
Agent: frontier
- [ ] T006 id = "T006"
    order = 20
    prerequisites = ["T032"]
    requirements = ["CT-06", "CT-07", "SC-003"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Publish the contract revision of the core. Role: contract. Agent: frontier. Proves: a leaf author and cas-dsl use the same tested interface. Before qualification, the integrator verifies the held commits for lean-cas-dsl-leaves 089 T005 and cas-dsl 001 T169. Full text: [records/v1.18.md](records/v1.18.md), section T006."
    acceptance = "**1. Local controls before committing.** Check the staged release inventory\nand resolve every README link. The private commit tier must pass. The\nidentity test below must accept matching local refs and reject a distinct\ncommit with identical generated files and locks. These are controls of\nthe comparison only. They cannot establish a remote result.\n\n```console\n$ uv run --frozen --no-sync pytest -q tests/qualification/test_core_release.py::test_core_contract_release_identity || exit 1\n...1 passed...\n```\n\n**2. Commit once and qualify before pushing.** The native T006 commit is\nQ. There is no later release or evidence commit. Take Q from the outgoing\nmain ref in the native push, never from a working directory or an earlier\nT032 revision. In private `test-push`, clone the local repository into a\nnew empty directory, check out Q, require a clean tree at that SHA and\nrun workflow-owned `just setup`. Run all of the following on Q. Retain\nthe exact SHA, commands and results in the native push evidence. Failure\nstops the push. Any change to the outgoing commit restarts qualification.\n\n- The T017 successor check in `test_core_contract_candidate_identity` compares the regenerated `api/obligations/`, `api/regions/` and `api/routes/` at Q, resolves each published link and exercises the missing, stale and forbidden-content controls above. No language name or help table is generated here.\n\n- `uv run --frozen --no-sync pytest -q tests/qualification/test_core_release.py::test_core_contract_candidate_identity tests/qualification/test_core_release.py::test_core_contract_release_candidate` exits 0 with both tests passed. The qualification evidence names Q, the compatible native 089 T005 and CAS T169 inputs and every version-one 001 FR-022 quickstart command and result. Repeat the whole qualification after any change to Q.\n- `just test-ci` exits 0. It includes the tests of returned maps, lifetimes and transfer and the mixed computation with two engines.\n- `just check-export` exits 0.\n- With only `api/`, `docs/claims.md`, `python/`, `tests/scenarios/`, `README.md` and the program `cas-peer` copied to another empty directory, `cas-peer run --manifest <leaves checkout>/leaves.json tests/scenarios/core` exits 0. The leaves checkout is the revision in `tests/leaves.pin`.\n\n**3. Push that same Q and check remote identity.** Only a successful\nqualification permits the native push. Its main push event starts the\nrequired CI step `Verify the core candidate`. Use the event's outgoing\nrevision and require the checkout, hosted revision and actual remote\nmain to agree. In this step the identity test must exercise the remote.\nNeither a local fixture nor an absent result can satisfy this check.\nThe publisher independently matches the event to the qualified outgoing\nSHA in step 4.\n\n- `uv run --frozen --no-sync pytest -q tests/qualification/test_core_release.py::test_core_contract_release_identity` passes against the remote and the qualified Q.\n\n- `test -n \"$Q\" && test \"$GITHUB_SHA\" = \"$Q\" && test \"$(git ls-remote origin refs/heads/main | cut -f1)\" = \"$Q\" && echo same` prints `same`.\n\n\n**4. Compare the two independent records at T006 convergence.** With no\nfurther commit, link the native pre-push result and the hosted job on\nissue 16. Verify the complete native qualification linked on\n[issue 16](https://github.com/dzackgarza/lean-cas-dsl-leaf-contracts/issues/16)\nand the hosted check below. Export `Q` from that independent qualification\nand `RUN_ID` from the main push run. This check requires a published\ncommit and a completed run. It must print `qualified`. Keep its result,\nthe exact revision, the run link and the job link on issue 16. Reject\na wrong SHA, an absent or skipped identity step, and any missing, pending,\ncancelled or failed result. A different candidate requires the whole trial\nagain. Never infer qualification from a task state.\n\n```bash\npython3 - <<'VERIFY'\nimport json\nimport os\nimport re\nimport subprocess\n\n\ndef read(*args):\n    return subprocess.check_output(args, text=True).strip()\n\n\nsha, run = os.environ[\"Q\"], os.environ[\"RUN_ID\"]\nassert re.fullmatch(\"[0-9a-f]{40}\", sha) and re.fullmatch(\"[1-9][0-9]*\", run)\nassert read(\"git\", \"ls-remote\", \"origin\", \"refs/heads/main\").split()[0] == sha\napi = f\"repos/dzackgarza/lean-cas-dsl-leaf-contracts/actions/runs/{run}\"\nresult = json.loads(read(\"gh\", \"api\", api))\nassert result[\"path\"] == \".github/workflows/ci.yml\"\nassert result[\"event\"] == \"push\" and result[\"head_branch\"] == \"main\"\nassert result[\"head_sha\"] == sha and result[\"conclusion\"] == \"success\"\njobs = json.loads(read(\"gh\", \"api\", f\"{api}/attempts/{result['run_attempt']}/jobs?per_page=100\"))\nassert len(jobs[\"jobs\"]) == jobs[\"total_count\"]\nsteps = [step for job in jobs[\"jobs\"] if job[\"head_sha\"] == sha and job[\"conclusion\"] == \"success\"\n         for step in job[\"steps\"] if step[\"name\"] == \"Verify the core candidate\"]\nassert len(steps) == 1 and steps[0][\"conclusion\"] == \"success\"\nprint(\"qualified\")\nVERIFY\n```\n\nOnly the passing result authorizes consumers to pin that same Q. T033 and T009 compare against Q. Leaves 089 T030\ncopies Q to `contract.pin` before auditing the three manifests. For each\nof `leaves.json`, `leaves.gap.json` and `leaves.mixed.json`, its\n`cas-peer audit` must exit 0 with the v1.17 summary. Leaves 089 T006\npublishes only after T030 passes. CAS T182 uses Q in the Lake dependency\nand freeze record and requires agreement with the leaves pin."

## Milestone v1.18b: Use independently chosen mathematics with the frozen contract
Deliverable: After `core-B` fixes the baseline, a client can run C16 through the existing requests and exchange the arguments and results of C17 with the same protocol. The contract exports both independently chosen constructions with an unchanged library and peer.
Inspect: `api/independent.md` states both constructions in ordinary notation with one finite example each and lists their exported entries; `git diff --stat <commit of T006> -- CasContract peer python tools` prints nothing.
Acceptance: just test-ci

### Unit U20: T033
Paths: lean-toolchain, lakefile.lean, lake-manifest.json, api/**
Budget: 0.5h
Agent: weaker
- [ ] T033 id = "T033"
    order = 21
    prerequisites = ["T006", "dzackgarza/lean-categories#264:T017"]
    requirements = ["CT-08"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Pin the mathematics chosen after the freeze. Role: integration. Agent: weaker. Proves: the export of new mathematics is generated by the unchanged program. Before changing the export, the integrator verifies CAS 001 T183 on the held suite-1.11 tag for v1.18d. Record the verified commit in the evidence. Full text: [records/v1.18.md](records/v1.18.md), section T033. Budget: 0.5h."
    acceptance = "- The verified T183 commit matches the held suite-1.11 tag.\n- `git diff --stat <commit of T006> -- CasContract peer python tools` prints nothing.\n- `just check-export` exits 0.\n- `just test-commit` exits 0."

### Unit U21: T009
Paths: api/independent.md, tests/scenarios/core/independent-*.json, tests/contract/test_independent.py, docs/releases/v1.18.md
Budget: 2h
Agent: weaker
- [ ] T009 id = "T009"
    order = 22
    prerequisites = ["T033"]
    requirements = ["CT-01", "CT-07", "SC-002"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Export the independent constructions with the unchanged contract. Role: contract. Agent: weaker. Proves: new mathematics passes the contract without a change of its library. Full text: [records/v1.18.md](records/v1.18.md), section T009."
    acceptance = "- `git diff --stat <commit of T006> -- CasContract peer python tools` prints nothing.\n- `uv run --frozen --no-sync pytest -q tests/contract/test_independent.py` ends with `4 passed`.\n- `just test-push` exits 0 on the outgoing commits, and `just test-ci` exits 0."

<!-- itree-task-document:v1:end -->
