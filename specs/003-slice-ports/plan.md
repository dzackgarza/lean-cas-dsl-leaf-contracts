# Plan: ports for enumerated sets, coordinates and ring operations

## Summary

A caller can enumerate a set in its chosen order, recover vectors from a chosen basis and reuse results across requests. The value codec, exported ports and scenarios give a backend author the forms and equations for each request. The contract distinguishes inline values from references to resources a backend keeps. The mathematics comes from lean-categories.

## Technical context

- The Lean toolchain and the Mathlib revision of the lean-categories revision that `lakefile.lean` names (002, CT-10), Python 3.11 or later, pytest.
- Protocol `cas-computation/3` as implemented by feature 002. The driver is `cas-peer` with the subcommands `manifest`, `run` and `serve`.
- T012, T013 and T020 pin the published formal declarations for enumeration, scalar actions and finite support respectively.

## Constitution check

| Principle | How it is met |
| --- | --- |
| RC1–RC4 mathematical ownership, generated interfaces | A port refers to a published declaration and its type is read from there. The repository states no new definition of an enumeration. |
| RC5–RC6 selection independent of providers | A request names an operation and an object. It names no engine. |
| RC7–RC8 distinct failures, one protocol | A value that is not normal is `malformed`; an object form that a backend does not implement is answered with `unsupported`. The frames are those of feature 002. |
| RC9–RC11 public authoring, joint release | Export, examples and scenarios suffice to write a backend. Each milestone publishes them in one commit series. |
| RC12–RC16 real processes | Every scenario runs between two processes. |
| RC17–RC19 diagnostics, timing | The driver names the step and the differing value. The existing timing records cover the new tests. |

## Decisions

- **One form for each value.** Equality of elements can then be decided by comparison of forms, and a cache or a transcript can use the form as a key. A reader that accepts `2/4` would need a request for equality.
- **Decimal strings.** Positions grow like the n-th power of the total; a position in ℤ³ at total 10⁶ exceeds 10¹⁷ and is not represented exactly by a double-precision number.
- **Tagged forms.** The integer 1, the natural number 1 and the truth value differ in the form itself. The object of the request determines which one is expected, and a wrong tag is an error.
- **The input is the described object.** In the requests of feature 002 the field `input` is an identifier and the object is in the field `args`. For an object with parameters that are themselves enumerated objects or rings, the described object `{"ctor": …, "args": […]}` is the input.
- **Two operations for all powers.** `nth` and `index_of` of `Eⁿ` are the same requests as those of `E`, with another input. A backend may compute the power through its own functions for the factor.
- **Closed formulas in the description.** Two inverse laws are satisfied by every bijection. The formulas determine the bijection.

## What the scenarios establish

- **v1.6** covers both directions of one chosen bijection. Encoding, rejection and the exact order of a finite power have to agree for an independent implementation to return the same element at the same position.
- **v1.8** fixes the basis and the scalar action separately. A permutation can change the coordinates of a vector. Two actions on the same additive group can give different products. The examples exercise both choices and their ring operations independently of enumeration.
- **v1.14** fixes what a caller can send again after a response. The public enumeration and placement rules determine the exact form of a coefficient list. A later request can send the list itself. A finite map is a reference, so only its owner can use the token. A different backend needs the public graph. The transfer tests cover this distinction, atomic failure and resource loss.

## Files and order

| Task | Files |
| --- | --- |
| T012, T013, T020 | `lean-toolchain`, `lakefile.lean`, `lake-manifest.json` and the generated interface. T020 also updates the answer and refusal scenarios for the published route. |
| T001 | `CasContract/Value.lean`, `CasContract/ValueTests.lean`, `CasContract/Port.lean`, `python/cas_value.py`, `python/cas_session.py`, `peer/Driver.lean`, `tests/scenarios/values/`, `tests/contract/test_values.py` |
| T002 | `CasContract/Ports/Rankings.lean`, `CasContract/Ports/RankingsTests.lean`, `tests/scenarios/rankings/`, `tests/contract/test_rankings.py` |
| T003 | `CasContract/Ports/Frames.lean`, `CasContract/Ports/RingOps.lean`, `tests/scenarios/frames/`, `tests/contract/test_frames.py` |
| T014 | `CasContract/Ports/ModuleAction.lean`, `CasContract/Ports/ModuleActionTests.lean`, `tests/scenarios/frames/module-action.json`, `tests/contract/test_frames.py` |
| T011 | `CasContract/Value.lean`, `CasContract/Ports/Frames.lean`, `CasContract/Ports/Rankings.lean` and their tests |
| T021 | `CasContract/Managed.lean`, `CasContract/Transfer.lean`, `python/cas_session.py`, `tests/contract/test_core_transport.py`, `tests/scenarios/core/` and `api/README.md` |
| 002 T039 (original T004) | `CasContract/Ports/Rankings.lean` and its tests |

T012, T001 and T002 implement the enumeration contract. T013, T003 and T014 then supply the coordinate, ring and action requests. T020 consumes the published answer from 004 T009 and the mathematics of lean-categories 013 T016. T011 supplies finite support before [T021](../002-core-functorial-transport/records/v1.15.md) checks returned values against 002 T002, T007 and T010. The [rational scenarios](records/v1.17.md) follow in 002 T039 on the same formal revision as 002 T005.
