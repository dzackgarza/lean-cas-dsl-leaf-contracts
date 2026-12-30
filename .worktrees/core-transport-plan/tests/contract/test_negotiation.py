import json

import pytest


@pytest.mark.parametrize(
    ("name", "stratum", "hello_count"),
    [
        ("missing-feature", "unavailable", 0),
        ("extra-field", "malformed", 0),
        ("extra-ack-field", "malformed", 1),
        ("incompatible-major", "unavailable", 0),
        ("missing-field", "malformed", 0),
    ],
)
def test_rejected_negotiation_sends_no_request(
    name, stratum, hello_count, run_peer, root, leaf_python, tmp_path
):
    scenario = root / "tests/scenarios" / f"negotiation-{name}.json"
    trace = tmp_path / "peer.jsonl"
    result = run_peer(
        "run", scenario, "--", leaf_python, root / "peer/protocol_peer.py", scenario,
        env={"CAS_PEER_TRACE": str(trace)},
    )
    assert result.returncode == 0, result.stdout + result.stderr
    summary = json.loads(result.stdout)
    assert summary["status"] == "ok" and summary["steps"] == 0
    assert summary["negotiation"]["stratum"] == stratum
    assert json.loads(scenario.read_text())["negotiation"]["contains"] in summary["negotiation"]["message"]
    events = [json.loads(line) for line in trace.read_text().splitlines()]
    received = [event["frame"] for event in events if event["direction"] == "received"]
    assert len(received) == hello_count
    assert all(frame["op"] == "hello" for frame in received)
    assert events[0]["direction"] == "sent" and events[0]["frame"]["op"] == "ready"


def test_extra_feature_preserves_complete_negotiation(run_peer, root, leaf_python, tmp_path):
    scenario = root / "tests/scenarios/negotiation-extra-feature.json"
    trace = tmp_path / "peer.jsonl"
    result = run_peer(
        "run", scenario, "--", leaf_python, root / "peer/protocol_peer.py", scenario,
        env={"CAS_PEER_TRACE": str(trace)},
    )
    assert result.returncode == 0, result.stdout + result.stderr
    summary = json.loads(result.stdout)
    assert summary["status"] == "ok" and summary["steps"] == 1
    assert summary["negotiation"]["stratum"] is None
    events = [json.loads(line) for line in trace.read_text().splitlines()]
    assert [(event["direction"], event["frame"].get("op", event["frame"].get("status"))) for event in events] == [
        ("sent", "ready"), ("received", "hello"), ("sent", "hello"),
        ("received", "meth.cardinality"), ("sent", "ok"),
    ]


def test_utf8_byte_lengths_and_increasing_request_ids(run_peer, root, leaf_python, tmp_path):
    scenario = root / "tests/scenarios/peer-roundtrip.json"
    trace = tmp_path / "peer.jsonl"
    result = run_peer(
        "run", scenario, "--", leaf_python, root / "peer/protocol_peer.py", scenario,
        env={"CAS_PEER_TRACE": str(trace)},
    )
    assert result.returncode == 0, result.stdout + result.stderr
    assert json.loads(result.stdout)["steps"] == 2
    events = [json.loads(line) for line in trace.read_text().splitlines()]
    sent = [event for event in events if event["direction"] == "sent"]
    assert any(event["payload_bytes"] > event["payload_characters"] for event in sent)
    requests = [
        event["frame"] for event in events
        if event["direction"] == "received" and event["frame"]["op"] != "hello"
    ]
    assert [frame["request_id"] for frame in requests] == [0, 7]
    assert requests == [step["request"] for step in json.loads(scenario.read_text())["steps"]]


@pytest.mark.parametrize("name", ["request-order", "request-fields"])
def test_sdk_enforces_request_grammar(name, run_peer, root, leaf_python):
    scenario = root / "tests/scenarios" / f"negotiation-{name}.json"
    result = run_peer("run", scenario, "--", leaf_python, root / "tests/leaves/immediate.py")
    assert result.returncode == 0, result.stdout + result.stderr
    summary = json.loads(result.stdout)
    assert summary["status"] == "ok"
    assert summary["negotiation"]["stratum"] is None
    assert summary["steps"] == len(json.loads(scenario.read_text())["steps"])
