# Plan: ports for enumerated sets, coordinates and ring operations

## Summary

The feature adds a value codec (`CasContract/Value.lean`, `python/cas_value.py`), three files of port declarations below `CasContract/Ports/`, scenarios with proved values, and one section of `api/wire-examples.md` for each group of requests. The mathematics is imported from lean-categories 011.

## Technical context

- The Lean toolchain and the Mathlib revision of the lean-categories revision that `lakefile.lean` names (002, CT-10), Python 3.11 or later, pytest.
- Protocol `cas-computation/3` as implemented by feature 002. The driver is `cas-peer` with the subcommands `manifest`, `run` and `serve`.
- The revision of lean-categories is changed by T012 and T013, and by the first task of each later milestone, each time to the publication that the record names.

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

## Files and order

| Task | Files |
| --- | --- |
| T001 | `CasContract/Value.lean`, `CasContract/ValueTests.lean`, `CasContract/Port.lean`, `python/cas_value.py`, `python/cas_session.py`, `peer/Driver.lean`, `tests/scenarios/values/`, `tests/contract/test_values.py` |
| T002 | `CasContract/Ports/Rankings.lean`, `CasContract/Ports/RankingsTests.lean`, `tests/scenarios/rankings/`, `tests/contract/test_rankings.py` |
| T003 | `CasContract/Ports/Frames.lean`, `CasContract/Ports/RingOps.lean`, `tests/scenarios/frames/`, `tests/contract/test_frames.py` |
| T014 | `CasContract/Ports/ModuleAction.lean`, `CasContract/Ports/ModuleActionTests.lean`, `tests/scenarios/frames/module-action.json`, `tests/contract/test_frames.py` |
| T011 | `CasContract/Value.lean`, `CasContract/Ports/Frames.lean`, `CasContract/Ports/Rankings.lean` and their tests |
| T004 | `CasContract/Ports/Rankings.lean` and its tests |

The order is T012, T001, T002, T013, T003, T014, T011, T004.
