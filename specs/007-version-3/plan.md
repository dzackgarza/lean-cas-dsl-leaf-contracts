# Plan of version 3: contract of algebras, presented groups, commutative algebra, topology, geometry

## Order

Use the [shared delivery order](https://github.com/dzackgarza/cas-dsl/blob/main/specs/003-version-3/plan.md#order).
Use the worked result and checks in [tasks.md](tasks.md). A backend author must be able to construct the requests, identify the admitted inputs and compare the replies with the examples in the public contract. Keep the export and its scenarios together. CAS seals the examples independently before the backend work and publishes them with the integrated calculation.

## Roles

| Work | Role | Milestones | Procedure |
| --- | --- | --- | --- |
| formal revision and export | integration | `v3.N` | [docs/roles/integration.md](https://github.com/dzackgarza/cas-dsl/blob/main/docs/roles/integration.md) of cas-dsl |
| value forms, scenarios, correction of the exported text | contract | `v3.N` | [docs/roles/contract.md](../../docs/roles/contract.md) |

One task is one commit by one agent in one role. A task names the files that it may change, a budget of at most 4 hours and the commands that show that it is done. When the budget is used up, the task is handed back and divided along its items; the budget is not raised. A milestone has at most 48 planned hours over all repositories. Each repository publishes its accepted contribution as a whole.

## Where the tasks come from

The [structured plan](plan.json) owns the outcomes, tasks, budgets and
prerequisites. The [task list](tasks.md) shows the resulting order and the
completed work supported by Git evidence. The [roadmap](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/roadmap.md#rule-that-turns-catalogue-items-into-tasks)
describes how to derive the units from each worked example. When the
assignment changes, update the [delivery assignments](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/plan/deliveries.tsv)
and the [outcome order](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/plan/outcomes.tsv) with the plan. Regenerate into a fresh directory
and run `python3 scripts/plan_versions.py check --repos ..` from cas-dsl.

## When something is missing

A value form that cannot carry the values of an obligation is replaced by a new form with a new name; the published form stays. A row without a law or an example is reported to lean-categories, and the export of the milestone waits for the corrected revision.
