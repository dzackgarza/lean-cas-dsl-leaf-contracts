# Enumerated sets, coordinates and reuse of returned values

**Status:** required implementation. **Priority:** version 1.
**Owners:** the contract role of this repository; mathematics by lean-categories feature 011.
**Authority:** the published declarations of lean-categories; [feature 002](../002-core-functorial-transport/spec.md) for the protocol.

A backend can enumerate ℤⁿ, a finite power of a finite set, or a module with a chosen basis only if both sides of a request agree on how an integer, a position and a tuple are written, and on which bijection is meant. This feature fixes both. It adds typed requests to the existing protocol. It adds no second protocol, no mathematical definition and no computation.

## Mathematics

An **enumerated set** is a set `X` with a chosen bijection from `{k ∈ ℕ | k < N}` to `X`, where `N` is a natural number or `∞`. The element at the number `k` is `nth(X, k)`, and the number of the element `x` is `index_of(X, x)`. A set that is countable has some such bijection and no chosen one, so it is not an input of these requests.

A **based module** is a module with a chosen basis `b_0, …, b_{n-1}`. Its coordinate map is the bijection `Σ a_i b_i ↦ (a_0, …, a_{n-1})` to a set of tuples. An enumeration of a based module is the composite of the coordinate map with the enumeration of the set of tuples. It is not a request of its own.

The definitions, with proofs, are in the [interface document](https://github.com/dzackgarza/lean-categories/blob/main/specs/011-rankings-and-frames/interface.md) of lean-categories.

## User Scenarios & Testing

### User Story 1 — Write a backend for enumerated sets (Priority: P1)

A backend author reads the exported port list, the wire examples and the scenarios of this repository and writes a backend that computes `nth` and `index_of`, without reading another repository.

**Why this priority:** the traversal of a finite power is the first algorithm with one owner; every enumeration of a module uses it.
**Independent test:** `cas-peer run` with the scenarios in `tests/scenarios/rankings/` against the backend.
**Acceptance scenarios:**
1. Given the integers in the order 0, −1, 1, −2, 2, …, when the element at position 4 of their second power is requested, then the reply is the tuple (−1, −1).
2. Given an implementation that lists pairs in another order, then a scenario fails, although the two operations of that implementation are inverse to each other.

### User Story 2 — Write a backend for coordinates (Priority: P1)

An author of a module backend implements the coordinate map of a chosen basis and its inverse. No request that this backend receives mentions a position in an enumeration.

**Why this priority:** it separates the two owners, enumerated sets and modules.
**Independent test:** the scenarios in `tests/scenarios/frames/`.
**Acceptance scenario:** for the basis `b_i = e_{σ(i)}` of ℤ³ with σ = (1, 2, 0) the coordinates (5, 6, 7) give the vector (7, 5, 6).

### User Story 3 — Extend the values without a new protocol (Priority: P2)

Rational numbers as elements of an enumerated set, and functions of finite support, are added as further elements of the same two requests.

**Independent test:** `git diff` between the releases v1.8 and v1.17 shows no change in the frames of the protocol.

### User Story 4 — Reuse a result in a later request (Priority: P1)

A caller can send the coefficients returned for a polynomial as the input of another request. When the result is a map kept by a backend, the caller can apply it later on the same connection or reconstruct it elsewhere by its public values.

**Independent test:** The finite-support scenarios round-trip the coefficient lists. In `test_transfer_map`, the receiving backend sees the graph of the map and returns the composite 0 ↦ 1, 1 ↦ 0. A failed request exposes no partial result. A stale or foreign reference fails before the caller sends a frame.

## Requirements

- **FR-001** Every exact value has exactly one wire form. Two values of one object are equal exactly when their forms are equal. A form that is not normal is refused as `malformed` and is not corrected by the reader.
- **FR-002** Numbers are decimal strings of any length. No value is written as a JSON number, because a JSON reader may round it.
- **FR-003** The requests `op.enumerated_sets.ranked.nth` and `op.enumerated_sets.ranked.index_of` have as input an enumerated object that is described by its published constructor and parameters. An enumerated object can be a parameter of another one.
- **FR-004** The equations of a request are given by the published theorems of lean-categories. They include both inverse laws and the closed formula for the position. Each scenario value is proved in Lean in this repository from those definitions.
- **FR-005** A number that is not a position, a tuple of the wrong length and an element outside the object are refused. No default value is returned.
- **FR-006** The requests for coordinates and ring operations contain no position, no rank and no enumeration. The input of the coordinate requests is an object with a chosen basis, not a free module.
- **FR-007** The export describes each request in ordinary mathematics that a backend author can implement without the Lean sources.
- **FR-008** The frames, the negotiation and the failure classes of feature 002 are unchanged. Existing requests keep the value forms that they have.
- **FR-010** A module that is given by an action is sent with the action as a parameter. The conditions under which the parameter is an action are hypotheses of the published declaration; a family that violates them is refused.
- **FR-009** An infinite basis is described by functions of finite support. A tuple of length `n` is not used for it.
- **FR-101** This feature carries [002 CT-02](../002-core-functorial-transport/spec.md#functional-requirements) for T021's public calls and returned references.
- **FR-102** This feature carries [002 CT-05](../002-core-functorial-transport/spec.md#functional-requirements) for T021's retained-value lifetime and atomic failure.
- **FR-103** This feature carries [002 CT-08](../002-core-functorial-transport/spec.md#functional-requirements) for T021's public transfer between backends.

## Success Criteria

- **SC-001** Every scenario of this feature passes between `cas-peer run` and `cas-peer serve` and against the backends of lean-cas-dsl-leaves 091.
- **SC-002** For each request a changed reply value makes `cas-peer run` fail.
- **SC-003** The scenarios for the second power of ℤ fail for the lexicographic order of ranks in a box, for the antidiagonal order with the first coordinate decreasing, and for an order by the sum of absolute values.
- **SC-004** No file below `CasContract/Ports/` for modules or rings contains a request of enumerated sets.

## Tasks and milestones

| Task | Content | Milestone |
| --- | --- | --- |
| T012 | The pinned revision of lean-categories for v1.6 | v1.6 |
| T001 | Exact values and requests with a described input | v1.6 |
| T002 | Element at a position and position of an element | v1.6 |
| T013 | The pinned revision of lean-categories for v1.8 | v1.8 |
| T003 | Coordinates in a chosen basis, ring operations (FR-006) | v1.8 |
| T014 | Scalar multiplication of a module that is given by an action | v1.8 |
| T020 | Published enumeration, placement and answer for the module of an algebra | v1.14 |
| T011 | Polynomial values, coordinates and finite-support traversal (FR-001, FR-003 to FR-005, FR-009) | v1.14 |
| T021 | Reuse, lifetime and transfer of results (FR-101 to FR-103, originally 002 T003) | v1.14 |
| 002 T039 (original T004) | Rational numbers | v1.17 |
