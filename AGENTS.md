## Mandatory shared Spec Kit workflow

Every authorized repository assignment follows the current [shared Spec Kit workflow runbook](https://github.com/dzackgarza/ai/blob/main/spec-kit/workflows/README.md) and canonical `~/ai/AGENTS.global.md`. Read both before starting or continuing work. Provision or refresh the existing shared installation as they direct, and execute the native workflow through the globally installed `speckit-flow` in the assignment's actual workspace. The shared runbook governs workflow selection, stage order, required skills, hooks, reviews and succession of existing runs.

Preserve the original acceptance, exact assigned tasks, approved planning authority and allocation, task order and prerequisites, owner pauses, existing work, and saved run evidence. Use itree for issue-owned work under the repository's existing selection authority. The issue retains original requirements and evidence; its linked approved Spec Kit feature owns executable tasks and completion. Separately assigned findings-only work does not authorize repairs to the reviewed artifact.

Use the domain research-contract for mathematical contracts and their actual consumers; research-infrastructure for environment work.

> **Planning migration — Spec Kit and itree**
>
> Select the next eligible unchecked task in the owning Spec Kit feature, respecting its prerequisites; locate the owning issue with itree. The separately authorized planner maintains the governing artifacts. The execution worker implements only the assigned task from the approved plan.
> When a feature has `plan.json`, it defines the work and order. Render `tasks.md` from that plan with the workflow’s recorded task states and evidence. Otherwise use the feature’s task document directly. The issue body has the outcome, the requirements and the acceptance, and the comments have the reviews and the evidence.
> Earlier instructions that assign this work to vault cards or a separate task list
> identify records to migrate. Match each obligation to its owning issue. Preserve
> task IDs, order, prerequisites, acceptance criteria and evidence. Verify the transfer
> on the issue before retiring the old tracker. An open obligation stays open.

# Typed computational contract

Read this repository's [constitution](.specify/memory/constitution.md) and the
[cas-dsl kernel constitution](https://github.com/dzackgarza/cas-dsl/blob/main/.specify/memory/constitution.md).
They govern every feature and implementation plan. INTENT.md is historical
source material, not a competing specification.

## Owner requirements

The [register of owner requirements](https://github.com/dzackgarza/cas-dsl/blob/main/docs/owner-requirements.md) in cas-dsl states what the project owner requires of this repository and of the other three cas-dsl repositories. Read it before you plan, specify or review work here. An owner requirement ranks above a specification clause, and a clause that contradicts one is corrected.

## Purpose

This repository publishes the language-neutral typed boundary between the
one generic Lean kernel and the implementations of computations. A **leaf** is a
backend program together with a manifest of **claims**. A claim names one
obligation and the region of its category on which the program answers: a
published condition on objects and a published class of maps between them. A leaf
may cover a small part of a category, and one program may serve many categories.
lean-categories owns all mathematical declarations and their meanings. cas-dsl owns generic
selection, checked execution and independent acceptance. This repository
owns the concrete invocation, data, failure and lifetime protocol. The
published interface must suffice to write a leaf without reading the kernel, the
formal library or the test suite.

Cross-repository specification ownership is explicit. The common cas-dsl
constitution establishes programme-wide architecture, mathematical purity,
separate authorship and acceptance; this repository's constitution owns local
durable interface principles; feature and API documents own the concrete wire
grammar, protocol version, codecs, handles, lifetime/failure behavior and
release qualification. lean-categories owns actual mathematical definitions and
comparisons in its constitution, FOUNDATIONS.md, specifications and checked
declarations; leaf category specifications state the required mathematical
domains and producer conformance without defining an incompatible meaning.
Local policy cannot amend another owner's mathematics, the common architecture
or independent acceptance. Generated interfaces project accepted formal
declarations faithfully and never invent or narrow mathematics. A concrete
protocol version is release data chosen and qualified by the active feature
and approved plan, not constitutional law.

## Build the interface a leaf author uses

- Generate the interface of every obligation from the registry rows of the pinned
  revision of lean-categories: its complete inputs and results, its laws, its
  regions and its wire forms, under the identifier of its catalogue item.
- Supply reusable language bindings for the real engines being integrated.
  A binding decodes arguments, resolves live handles, dispatches registered
  handlers, encodes complete results, and manages invocation and release.
  Reuse the existing Python binding for Sage; provide other bindings where
  actual integrations need them. Keep the normative contract typed and the
  implementation languages of leaves independent.
- A leaf author should supply the existing CAS routines and only the
  necessary conversions. Improve shared codecs, invocation and handle support
  whenever ordinary engine calls require redundant glue.
- Carry the exact selected operation/input form, arguments and realization;
  preserve the actual maps, parameters, handles and outcomes. The Lean kernel
  supplies mathematical selection and composition.
- Establish and freeze the contract with actual first-category execution,
  including continued use of results. Exercise real codecs and connections
  in the contract tests, and leave mathematical acceptance to the independent
  kernel consumer.

Use the [shared research container](https://github.com/dzackgarza/ai-review-ci/blob/main/SAGE-CONTAINER.md#use-the-image),
compatible published dependencies, the active Spec Kit work order and
[CONTRIBUTING.md](CONTRIBUTING.md). Publish a tested compatible
contract revision; consumers pin it. No new orchestration or approval
machinery is required.

## Role, inputs and order of work

**Roles.** The contract role works here. The integration role updates the pin of lean-categories, before the tasks that use each new mathematical declaration, and it may change tooling and documents outside `CasContract/`. A task that moves the Lean toolchain has the contract role, because the sources of `CasContract/` change with it; that task also changes the pin, the generators of `tools/` and the CI steps that its record names. No other role writes here.

**What you may read.** This repository, the registry rows of the pinned lean-categories revision, which arrive as a Lake dependency, and the item files of the [interface catalogue](https://github.com/dzackgarza/lean-categories/tree/main/specs/012-category-interfaces). Of lean-categories you also read the documents that explain the rows: [obligations.md](https://github.com/dzackgarza/lean-categories/blob/main/specs/013-obligations-and-routes/obligations.md) and the interface documents that a record links. Of cas-dsl you read the owner requirements, the constitution, the roadmap, the published protocol documents and [residual.md](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/architecture/residual.md), which defines the residual that `cas-peer audit` computes. You do not read the kernel, the tests, or a leaf. The contract is not adapted to what a kernel function or an engine happens to do.

**What you hand over.** A pushed revision with

- `api/obligations/<item id>.md`: one file for each obligation. It begins with the statement of the catalogue in plain words. Then follow its source category, the class of maps on which it is natural, its laws, its regions with an example inside and outside, and its wire forms. The Lean name is in the last line, for reference;
- `api/regions/<category>.txt`: the regions of a category, its classes of maps, and the conditions under which a constructor lies in a region;
- `api/routes/<category>.txt`: every pair of parallel routes from a category, with the published answer or with the three possible answers and what each needs;
- [docs/claims.md](docs/claims.md) and `api/manifest-3.schema.json`: the meaning and the schema of `leaves.json`;
- the program `cas-peer`: `cas-peer audit leaves.json` checks a manifest and prints for every obligation what is covered, `cas-peer run` executes conformance scenarios against a backend;
- the scenarios in `tests/scenarios/`: one for each law and each example.

In `api/` the files `declared-ports.json` and `extension-ports.json` and the directories `obligations/`, `regions/` and `routes/` are generated by `just export-api` and are never edited by hand. The other files of `api/`, which describe the protocol, the manifest and the Python helpers, are written by the tasks that name them in `Paths:`. A leaf author must be able to write a leaf from `api/` and `docs/claims.md` alone. If this is not possible, the defect is here. The kernel uses the Lean library `CasContract` of the same revision, so that both sides read one definition of the manifest, the protocol and the residual.

**Partial implementations.** A manifest of format 3 has the eight fields `version`, `backends`, `claims`, `inProgress`, `extensions`, `routes`, `answers` and `registrations`; [docs/claims.md](docs/claims.md) defines them. A manifest of format 2 is still admitted and makes no claims. A manifest is admitted when it is well formed: obligations, regions and maps exist, and there is a way to decide whether an object lies in the claimed region. A claim is admitted without any test of the implementation. What no claim covers is computed from the manifest and the registry rows. It is printed as residual, and it is not an error.

**Parallel routes.** A leaf that offers a category answers in `answers` every pair of parallel routes from it that has no published answer. The contract shows the pair and refuses a manifest without the answer (E13). It never chooses an answer itself.

**Trust.** Conformance means that messages have the right form and that the examples of the contract behave as stated. It does not mean that a leaf computes correct mathematics. Trust in a leaf comes only from the sealed test suite of cas-dsl. Nobody inspects the code of a leaf to establish it, and no field of the manifest can express it.

**Functors.** A functor uses only the public operations of its source category to produce the inputs of the constructors of its target category. The contract carries these typed arguments and results. It carries no inheritance, no history of construction and no packet of transport data. Handles manage native resources; they are not mathematical transport.

**Order of work.** The [roadmap](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/roadmap.md) coordinates the repositories. For each milestone, first name what a caller, leaf author or maintainer can do and give a concrete example that distinguishes correct behaviour. Derive the work from that example and the feature requirements. Keep the pins, declarations, scenarios and checks for the same result together. Follow the task links to their full records, including those carried by another feature.

| Version | Feature directories in this repository | Milestones |
| --- | --- | --- |
| 1 | [002-core-functorial-transport](specs/002-core-functorial-transport/) covers the pinned authoring environment, finite and pointed sets, two backends, new constructions and ranked rationals, the core release and its independent extension | v1.2, v1.3, v1.16, v1.17, v1.18a, v1.18b |
| 1 | [003-slice-ports](specs/003-slice-ports/) covers enumeration, coordinates and scalar actions, finite support and reuse of returned values across requests | v1.6, v1.8, v1.14 |
| 1 | [004-claims](specs/004-claims/): manifest format 3, the residual, the audit command, the exported obligations, regions and routes, the answers of a leaf for parallel routes | v1.11, v1.12 |
| 1 | [005-closing-category](specs/005-closing-category/): the export of sets with injective maps | v1.19 |
| 2 | [001-released-contract-v2](specs/001-released-contract-v2/) covers reproducible builds and timing history (T022, T037, T038, T036, T600, T606, T035), request execution and diagnostics (T008, T603, T604, T601, T009, T010, T605, T011, T012), and implementing a category from the release (T013, T602, T014 to T016, T020) | v2.13, v2.14, v2.15 |
| 2 to 5 | one directory for each version, with generated tasks: the value forms, exports and scenarios of each category | v2.16 and later |

Feature [000-feedback-loop](specs/000-feedback-loop/) states the requirements for the timing records; its tasks are those of v2.13 in [001-released-contract-v2](specs/001-released-contract-v2/). No mathematical task depends on them.

**Size of the work.** A task is one commit and at most 4 hours. Its record states a budget. If the work does not fit, hand the task back as too large; it is split, and its budget does not grow. A milestone has at most 48 hours. For three or fewer tasks, check whether the result stands on its own or completes a neighbouring capability. Count only work the result requires. Run the local acceptance checks on the whole outcome and push its commits together. Verify any required hosted results on that same revision before qualifying it for consumers. The commands are `just test-file FILE` while you work, `just test-commit` before a commit and `just test-push` before a push. A run that ends with `No result` reached its time limit and is not evidence.

## Reporting a defect

If you cannot finish a task with what you were given, because a statement is false, a row is missing, or a value has no form in the contract, do not work around it and do not read the other repositories to find out what was meant. Open one issue in the repository that owns the defect. Its title is `contract-defect: <item id>: <one line>`. Its body has four fields:

- `Observed`: what happened, with the command and its output;
- `Expected by`: the sentence of the specification, the catalogue item or the published interface that is violated;
- `Smallest example`: one statement, one manifest line or one declaration;
- `Proposed row or text`: the correction that you propose.

The integration role turns the issue into a task in the owning repository, before the task that reported it. The time of the reporting task does not run while the issue is open. Continue with another task that is ready.
