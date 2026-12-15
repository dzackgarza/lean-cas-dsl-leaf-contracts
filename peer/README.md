# Protocol conformance peers

The Lean `cas-peer` executable runs this repository's published codec against a
real child process. The Python peers use the published SDK framing functions;
`tests/leaves/immediate.py` also uses `cas_port.serve` for the complete session.
The scenarios test wire structure and opaque payload transport. Their echoed
payloads make no assertion about a mathematical answer. The checked-in
executable currently speaks `cas-computation/2`; the planned sole
`cas-computation/3` migration, including the peer and its scenario updates, is
feature 002 T007 (with real conformance in T002/T003 and release in T006). The
protocol version is release data fixed by the active feature and plan, not a
constitutional constant.

## Setup and focused runs

Run `just setup` once after changing the toolchain or dependencies. It installs
the locked Python environment and builds `cas-peer`. Then run `just test` for
the contract tier, or select a file:

```sh
uv run --frozen pytest tests/contract/test_negotiation.py
uv run --frozen pytest tests/contract/test_manifest.py
```

The test command performs no build, dependency installation, or download. It
fails if the peer executable is absent. `CAS_PEER_BIN` can select an already
built peer executable.

To run the two peers directly from the repository root:

```sh
.lake/build/bin/cas-peer run tests/scenarios/sdk-immediate.json -- .venv/bin/python tests/leaves/immediate.py
.lake/build/bin/cas-peer run tests/scenarios/peer-roundtrip.json -- .venv/bin/python peer/protocol_peer.py tests/scenarios/peer-roundtrip.json
.lake/build/bin/cas-peer manifest tests/scenarios/two-providers.json
```

`peer/leaves.json` is the scenario peer's example manifest. Its script and
scenario arguments are relative to the directory containing that manifest.
The manifest command parses the complete document and runs `Manifest.admit`
against the checked publication and registered route relation; it does not
start providers or assign precedence to their registrations.

## Scenario format

A successful session has `"negotiation": null` and an ordered `steps` array:

```json
{
  "negotiation": null,
  "steps": [
    {
      "request": {
        "protocol": 2,
        "request_id": 0,
        "op": "meth.cardinality",
        "input": "obj.sets.fin",
        "args": {"text": "opaque input"},
        "scope_id": "scope-0"
      },
      "reply": {
        "request_id": 0,
        "status": "ok",
        "value": {"text": "opaque input"},
        "exports": []
      }
    }
  ]
}
```

A rejected negotiation sets `negotiation` to an object with the expected
`stratum` and a required diagnostic substring `contains`. It has no request
steps. The scenario peer accepts optional `ready` and `ack` objects to emit
precisely controlled frames, including malformed controls. The optional
`literal_utf8` flag writes JSON with literal multibyte characters and a length
prefix measured in UTF-8 bytes.

The driver sends each request exactly as written. It checks complete control
replies after validating and separating negotiated routine observations; the
raw reply remains in the transcript. The scenario peer requires the exact
hello, checks each request, and requires end of input after its last reply.
The driver closes its input pipe and requires a successful child exit.

For the SDK's version-dependent validation diagnostics, a step may provide
`message_contains`, an array of nonempty required substrings. The driver
requires a string `message` containing each fragment, removes that field only,
and compares all remaining reply fields exactly against `reply`. The request
grammar cases use this for unknown and missing fields; the request-order case
checks the complete diagnostic for duplicate and decreasing identifiers.

## Results and traces

The driver writes a single JSON summary to standard output and the frame
transcript to standard error. A matched scenario exits zero, including a
scenario whose expected result is a rejected negotiation:

```json
{"status":"ok","steps":1,"negotiation":{"stratum":null,"message":""}}
```

An expected rejection records its actual stratum and diagnostic in
`negotiation`, with `steps` equal to zero. An unexpected outcome, mismatched
reply, or failed child exits nonzero.

A successful manifest result contains `status: "ok"` and the complete parsed
`manifest`. A rejected manifest exits nonzero with `status: "error"`,
`registrations: []`, and a `message` naming the faulty field or row. A
document/wire parsing failure reports `stratum: "malformed"`; a well-formed
manifest rejected by semantic admission reports `stratum: "invalid"`. Neither
parsing nor admission exposes an earlier valid row when a later row is invalid.

Set `CAS_PEER_TRACE` to a path to retain the Python scenario peer's JSONL
transcript independently of the driver's stderr. Each entry records its
direction and full frame. Literal UTF-8 writes also record byte and character
counts. Negotiation tests inspect that trace to establish that no ordinary
request followed a rejected ready or acknowledgement.

## Durable test records

Each pytest run writes `tests/logs/<UTC>-<revision>.log`, containing input
documents, invoked commands, raw subprocess output, peer traces, failures,
and completion records. It appends one record for every test to
`tests/timing/records.jsonl`. Records identify the revision, working-tree
state, environment, source and input hashes, result, and log path.

The per-test clock begins before fixture setup and ends after teardown. The
record includes separate setup, call, and teardown durations and the complete
elapsed time; child-process work remains inside those intervals. Explicit
`just setup` work is kept outside the five-minute contract-test tier.
