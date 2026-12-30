## Mandatory shared Spec Kit workflow

Every authorized repository assignment, including research, review, diagnosis, bug fixes and small source edits, uses the shared [Spec Kit workflow runbook](https://github.com/dzackgarza/ai/blob/main/spec-kit/workflows/README.md). Before work, ensure the global `speckit-flow` command and native Spec Kit project are available; use the runbook to provision missing global tools once per host. For OpenMath-assigned research-programme work, the existing allocator binds the actual next ready task round from the repository's approved Spec Kit features, task order and prerequisites. A separately authorized planner uses `research-plan`; an execution worker uses `research-task` with the assigned feature, exact task IDs, approved planning revision, authority locator and authenticated allocation from the shared runbook. Use the domain research-contract for mathematical contracts and their actual consumers; research-infrastructure for environment work. The domain is a standard for planning and independent review, not a separate execution workflow. The executor follows the fixed-task implementation skill and does not select a new task, regenerate planning artifacts or change acceptance. A genuine planning defect returns to its authorized planner. Before a new run, fast-forward the shared `~/ai` checkout, preserving unrelated work. Continue a correct run with `speckit-flow next RUN_ID` in its actual workspace. Preserve retired run evidence and reassign only the same unfinished obligation; follow actual prerequisites before later work. Preserve the original acceptance, existing work order, and any owner pause. Use itree to select issue-owned work; execute every stage returned by the native workflow, with its required skills, global Frontier hooks, project hooks, convergence and contribution alignment, until verified delivery or a genuine recorded blocker. Do not manually select stages, start a substitute workflow, skip a stage, or copy the shared workflows or Frontier into this repository. Reuse the run and its work-unit identity on handoff. Separately assigned findings-only work has its own stable identity; it does not authorize repairs to the reviewed artifact. The existing constitution, mathematical requirements, work order and evidence obligations remain binding.

> **Planning migration — Spec Kit and itree**
>
> Select the next eligible unchecked task in the owning Spec Kit feature, respecting its prerequisites; locate the owning issue with itree. The separately authorized planner maintains the governing artifacts. The execution worker implements only the assigned task from the approved plan. In the protocol-2 feature, T002's constitution, public-specification and plan reconciliation belongs to planning after T001; any remaining implementation follows the approved reconciled plan. Keep T002 open until its full original acceptance is verified.
> The issue body and comments hold the current plan, tasks, progress and evidence.
> Earlier instructions that assign this work to vault cards or a separate task list
> identify records to migrate. Match each obligation to its owning issue. Preserve
> task IDs, order, prerequisites, acceptance criteria and evidence. Verify the transfer
> on the issue before retiring the old tracker. An open obligation stays open.

# Typed computational contract

Read this repository's [constitution](.specify/memory/constitution.md) and the
[cas-dsl kernel constitution](https://github.com/dzackgarza/cas-dsl/blob/main/.specify/memory/constitution.md).
The cas-dsl constitution governs the programme; the local constitution governs
this owner’s typed boundary, publication, binding and conformance duties.
They govern every feature and implementation plan. INTENT.md is historical
source material, not a competing specification.

## Purpose

This repository publishes the language-neutral typed boundary between the
one generic Lean kernel and computational category implementations. A leaf
**is a category implementation**; a registration is one of its ports, not a
leaf. An executable may implement multiple categories. lean-categories owns
all mathematical declarations and their meanings. cas-dsl owns generic
selection, checked execution and independent acceptance. This repository
owns the concrete invocation, data, failure and lifetime protocol. The
published interface must suffice to implement a category without reading
kernel source or its independent acceptance corpus.

## Build the interface a leaf author uses

- Generate the actual category-version interfaces from accepted typed
  mathematical declarations, with the complete inputs, results and registration
  addresses needed to bind their native engine calls.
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
[CONTRIBUTING.md](CONTRIBUTING.md). Follow the actual categorical and contract
dependencies, not a kernel-first waterfall. Publish a tested compatible
contract revision; consumers pin it. No new orchestration or approval
machinery is required.

## Core-first work order

[Core transport feature 002](specs/002-core-functorial-transport/spec.md) and its
[tasks](specs/002-core-functorial-transport/tasks.md) supply the first mandatory
boundary milestone. Establish constructor-bearing public-API composition with
the native finite witnesses and generic kernel before substantive category
expansion. Cas-dsl [T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md#core-transport-gate) is the release gate
for that expansion. The original protocol-2 feature retains task ownership;
feature 002 identifies its exact finite clauses and the coordinated migration
to sole `cas-computation/3`. This is required implementation, not a claim that
the current binding already negotiates that protocol.

A functor uses only the public operations guaranteed on its declared source
domain to produce the inputs of public target constructors. The contract
carries those actual typed arguments and results. It supplies no inheritance,
ancestral payload, retained initialization recipe or residual transport packet.
Scoped handles manage native resources; they are not mathematical transport.

The cas-dsl coordinator assigns a separate contract implementer in this repo,
a mathematical implementer in lean-categories, and a native implementer in
lean-cas-dsl-leaves. Use their linked owner-local tasks and exact revisions.
A cross-repository dependency is not complete merely because it was described
here or because a producer's documentation was updated.
