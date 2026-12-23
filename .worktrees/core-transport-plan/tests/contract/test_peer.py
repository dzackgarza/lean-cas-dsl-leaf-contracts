import json


def test_sdk_leaf_immediate(run_peer, root, leaf_python):
    scenario = root / "tests/scenarios/sdk-immediate.json"
    result = run_peer("run", scenario, "--", leaf_python, root / "tests/leaves/immediate.py")
    assert result.returncode == 0, result.stdout + result.stderr
    summary = json.loads(result.stdout)
    assert summary["status"] == "ok"
    assert summary["steps"] == len(json.loads(scenario.read_text())["steps"])
    assert summary["negotiation"]["stratum"] is None


def test_scenario_leaf(run_peer, root, leaf_python, tmp_path):
    scenario = root / "tests/scenarios/peer-roundtrip.json"
    trace = tmp_path / "peer.jsonl"
    result = run_peer(
        "run", scenario, "--", leaf_python, root / "peer/protocol_peer.py", scenario,
        env={"CAS_PEER_TRACE": str(trace)},
    )
    assert result.returncode == 0, result.stdout + result.stderr
    summary = json.loads(result.stdout)
    assert summary["status"] == "ok" and summary["steps"] == 2
    events = [json.loads(line) for line in trace.read_text().splitlines()]
    received = [event["frame"] for event in events if event["direction"] == "received"]
    expected = json.loads(scenario.read_text())
    assert received[0] == {"op": "hello", "protocol": 2, "contract": "cas-computation/2"}
    assert received[1:] == [step["request"] for step in expected["steps"]]
