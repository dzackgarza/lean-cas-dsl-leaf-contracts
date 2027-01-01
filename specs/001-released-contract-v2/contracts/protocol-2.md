# Contract: `cas-computation/3` frames

The file keeps its first name. It describes the only protocol, `cas-computation/3`
(implemented by T007 of [feature 002](../../002-core-functorial-transport/spec.md) and the
milestone v2.14 of this feature), and no compatibility with protocol 2. Every frame after the opening exchange has the
field `protocol` with the value 3, and a frame without it is malformed. Ready/hello/ack use the new
contract string; v1/v2 negotiation rejects as `unavailable` with
`incompatible_protocol`. The unchanged facility strings retain their `/2`
versions. Residual method-envelope execution and raw-receiver fallback are absent.

The protocol has no in-band cancellation frame. Cancellation, release and worker
loss follow feature 001 FR-030 and the data-model managed-state rules: success
publishes managed state atomically, failure/cancellation/close discards partial
state, owning-connection loss retires opaque values/exports/continuations, stale
or foreign references fail unavailable before native access, and no lost work
is replayed. External engine side effects are not assumed undone.

This file indexes the frames and the value constructors of
`api/python-sdk.md`, `api/kernel-service.md` and `CasContract/Port.lean`. The requirement in the
last column states the exact fields of each frame and each rule; a field that it does not list is
malformed (constitution RC8). The kernel's [runtime contract][KR] governs.

| Frame | Direction | Requirement |
| --- | --- | --- |
| ready | leaf → kernel | FR-002 |
| hello | kernel → leaf | FR-002, FR-013 |
| hello ack | leaf → kernel | FR-002, FR-013 |
| request | kernel → leaf | FR-003 |
| invoke export | kernel → leaf | FR-007 |
| resume | kernel → leaf | FR-010 |
| discard | kernel → leaf | FR-008 |
| ok | leaf → kernel | FR-006, FR-013 |
| suspended | leaf → kernel | FR-010, FR-013 |
| unsupported | leaf → kernel | FR-011 |
| error | leaf → kernel | FR-011 |
| disposed | leaf → kernel | FR-008 |

## Value constructors

| Constructor | Written by | Requirement |
| --- | --- | --- |
| `inputRef(path)` | leaf | FR-005 |
| `resultRef(index)` | leaf | FR-005 |
| `scopeRef(slot)` | kernel and leaf | FR-005, FR-010 |
| `opaqueData(token)` | leaf | FR-006, FR-007 |
| `deferredData(calls, template)` | leaf | FR-009 |
| `noImplementation(op, input)` | caller of a backend (the kernel or `cas-peer call`) | FR-010 |
| `some(true)`, `some(false)`, `none` | leaf | FR-012 |
| value forms of issue #14 | leaf and kernel | FR-025 |

[KR]: https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/contracts/execution.md
