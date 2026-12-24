# Version 4: contract of forms, lattices and research computations

**Depends on:** version 3, [feature 007](../007-version-3/spec.md).

## Purpose

This feature exports the obligations of the following categories: forms, lattices and research computations. The exported text, the value forms and the scenarios are all that the author of an implementation needs.

## What the version delivers

| Milestones | Mathematics |
| --- | --- |
| v4.1–v4.11 | Bilinear, quadratic, sesquilinear and symplectic forms with values in a module; radicals, orthogonal sums, change of rings; forms relative to a chosen basis; sums of squares. |
| v4.31–v4.46 | Integral lattices, duals, discriminant groups with their forms, overlattices, isometries, genera and spinor genera, binary quadratic forms, definite and Lorentzian lattices. |

## Requirements

- **FR-001**: Each milestone sets the lean-categories revision to the one that the formal milestone of the same number published.
- **FR-002**: `api/obligations/`, `api/routes/` and `api/regions/` hold the exported text of every native item of the version. They are written by `just export-api` and never by hand.
- **FR-003**: Every value that an obligation takes or gives has a wire form with an encoder, a decoder and a round-trip check. Every law and every example of an obligation has a scenario in `tests/scenarios/laws/<item id>/`.
- **FR-004**: The manifest format, the message format and the published value forms do not change. A new value form is added beside the existing ones.

## Success criteria

- **SC-001**: `just export-api && git diff --exit-code api/` exits 0 at the end of every milestone.
- **SC-002**: The reference leaf passes every scenario of the version.
- **SC-003**: The text of an obligation defines each of its arguments, its result, its laws and its regions without a reference to a source file.

## Out of scope

The contract does not state which implementation computes an obligation, and it does not restrict an obligation to the inputs that some implementation covers.
