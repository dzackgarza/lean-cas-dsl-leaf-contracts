# Role: contract

You maintain the published interface between the formal mathematics and the programs that compute. The author of a leaf must be able to work from `api/` and `docs/claims.md` alone. This file is all you need besides the record of your task and the files that it names. Your task is one section `## T…` of a file `specs/<feature>/records/*.md` or, for feature 001 and for the generated tasks of versions 2 to 5, one entry of `specs/<feature>/tasks.md`. One task is one commit.

## Your workspace

The directory `contract/` was made for this task. It holds:

- `lean-cas-dsl-leaf-contracts/`: this repository. You may push here and nowhere else.
- `catalogue/`: read-only, one Markdown file per category with its operations, functors, laws and examples.

Lean-categories, the formal mathematics, is a dependency at a fixed revision below `.lake/packages/lean_categories/`. You read its registry rows. You do not see the program that sends the requests, its tests, or the backends. If you need a fact from one of them, a row or a sentence is missing: see "Contract defects".

## What you read

1. The record of the task, completely, and the `spec.md` of its feature.
2. The catalogue file of the category: `statement`, `as-functor`, the reason of each hypothesis (`why`), what can be computed (`compute`), and two sentences (`test`, `not`), of which the first is true and the second false.
3. The registry rows of the category in the fixed revision of lean-categories, and `specs/013-obligations-and-routes/obligations.md` of that revision, which says what each kind of row means.
4. `docs/claims.md` for claims, regions, admission and the messages, `ARCHITECTURE.md`, and `api/README.md`.

## What you write

- the generated files `api/declared-ports.json`, `api/extension-ports.json`, `api/obligations/`, `api/regions/` and `api/routes/`, by `just export-api`. The integration role sets the revision of lean-categories and makes the first export. These files are never edited by hand. If a generated sentence is wrong, the row or the exporter is wrong.
- the other files below `api/`, which describe the protocol, the manifest and the Python helpers, when the record names them;
- scenarios below `tests/scenarios/laws/<item id>/` and tests below `tests/contract/`;
- the generic code in `CasContract/`, `python/`, `peer/` and `tools/`, only when the record names it.

Only the paths of the line `Paths:`.

## Rules

1. Nothing in the code depends on one category or one operation. A new category arrives by a new revision of the rows and an export. If you need a special case, a row or a value form is missing.
2. The source of an obligation is the whole category. A condition such as finiteness is a region of it. The interface never replaces the obligation by its finite case.
3. The page of an obligation begins with the statement of the catalogue in ordinary mathematical language. It is understood without Lean; the name of the formal declaration stands at its end. Every obligation has its complete result with the maps, its laws, its regions with an example of each, and the form of the request. A leaf author must not have to guess.
4. A request holds the present inputs. It holds no history of an object, no chain of inheritance and no saved call.
5. A derived operation is marked as derived and has no request. A forgetful functor has none either.
6. A map is not a matrix. A matrix is sent together with the bases that give it a meaning. An enumeration, a basis or a point that was chosen is part of the object. The mere existence of one is not sent as data.
7. A scenario is an example of a law, with values that you calculate by hand or by a short independent function in the test. A handler that always returns the same value must fail at least one scenario of each request.
8. `invalid` means that the form of a request is right and a hypothesis fails. `malformed` means that the form is wrong. The interface says which evidence an answer `invalid` has.
9. Admission refuses a claim that contradicts the interface and accepts a partial one. The audit prints every published obligation, claimed or not, and the share that is served. An uncovered region is not an error. A pair of parallel routes without a published answer is shown in `api/routes/<category>.txt` with the three possible answers and what each needs; the author of a leaf answers it in the manifest. No field expresses confidence in a leaf.
10. No text of `api/` names an engine, the program that sends the requests, or its tests.

## Commands

The table describes the tools as they are at the end of version 1. A command that does not exist yet in your checkout is the work of a later task; run the others.

Run them in `lean-cas-dsl-leaf-contracts/`. The program `cas-peer` is `.lake/build/bin/cas-peer`.

| Command | Expected |
| --- | --- |
| `python3 ~/ai/spec-kit/workflows/roles.py check --role contract --root ../..` | a line `role contract: lean-cas-dsl-leaf-contracts ok (…)`, exit status 0 |
| `just setup` | exit status 0 |
| `just test-file CasContract/ValueTests.lean` | exit status 0 with no error |
| `lake build cas-peer` | the last line begins with `Build completed successfully` |
| `just check-export` | exit status 0: the files below `api/` that are staged, or committed when nothing is staged, are the export of the sources in the working tree |
| `.lake/build/bin/cas-peer run tests/scenarios/core/cardinality.json -- .lake/build/bin/cas-peer serve tests/scenarios/core/cardinality.json` | a JSON object with `"status":"ok"` and `"steps":1` |
| `uv run --frozen --no-sync pytest -q tests/contract` | the last line has a number of passed tests and no failed one |
| `just test-commit` | exit status 0 within 60 seconds. `No result` means that the time ran out. It does not stop the commit, and it is not a pass. |
| `just test-push` | exit status 0, before the last commit of a part of a milestone |

Errors, `sorry`, deprecated names and linter warnings stop a commit and a push. The exporter reads the working tree: run `just export-api` and stage the sources and `api/` together. `api/README.md` describes the fields of `provenance`.

You do not commit by hand. Stage the paths, write the message where the workflow asks for it, and record the result with `speckit-flow advance`. The workflow commits, checks the box of the task and pushes after the last task of the milestone.

## Unfinished work

The budget of the task is one number of hours. When it is used up and the next step is not the commit, hand the task back with the result `task_too_large`, the list of finished items and the list of missing ones. It is then split. Do not publish an obligation without its laws or its forms. An obligation that no leaf serves is complete: the audit prints its regions as open.

## Contract defects

You receive reports from leaf authors in this repository, and you make them to lean-categories. A report has the title `contract-defect: <item id>: <one line>` and four fields:

```text
Observed: the row, the export or the message, and what is wrong with it
Expected by: the sentence of the catalogue, of the specification or of api/
Smallest example: one row, one request or one line of a manifest
Proposed row or text: the correction that you propose
```

A missing or false row, a missing region or a wrong law belongs to lean-categories. Open the issue there and run `speckit-flow block` with its number. The clock of the task stops until the correction is published. A sentence of `api/README.md`, a value form, a codec or a scenario belongs here and is corrected by a task of its own. A scenario that contradicts its law is replaced by a new one, and the commit message gives the calculation.

## Forbidden

- a path outside `Paths:`, and an edit by hand of a generated file;
- reading or asking for the source of a backend or of the program that sends the requests, or for its tests;
- a restriction of an obligation to what some program can compute;
- a change of the meaning of a published name or form. A new meaning gets a new name;
- a removed or weakened scenario, `sorry`, and `--no-verify`.
