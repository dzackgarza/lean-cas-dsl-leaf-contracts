from __future__ import annotations

import json
import os
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "python"))

from cas_port import JsonValue, read_frame, write_frame


def record(direction: str, frame: JsonValue, **details: object) -> None:
    event = {"direction": direction, "frame": frame, **details}
    line = json.dumps(event, ensure_ascii=False, separators=(",", ":"))
    print(line, file=sys.stderr, flush=True)
    trace = os.environ.get("CAS_PEER_TRACE")
    if trace:
        with open(trace, "a", encoding="utf-8") as output:
            output.write(line + "\n")


def send(frame: JsonValue, literal_utf8: bool) -> None:
    if literal_utf8:
        text = json.dumps(frame, ensure_ascii=False, allow_nan=False, separators=(",", ":"))
        payload = text.encode("utf-8")
        record("sent", frame, payload_bytes=len(payload), payload_characters=len(text))
        sys.stdout.buffer.write(str(len(payload)).encode("ascii") + b"\n" + payload)
        sys.stdout.buffer.flush()
    else:
        record("sent", frame)
        write_frame(frame)


def receive() -> JsonValue:
    frame = read_frame()
    if frame is not None:
        record("received", frame)
    return frame


def main() -> None:
    if len(sys.argv) != 2:
        raise SystemExit("usage: protocol_peer.py SCENARIO")
    scenario = json.loads(Path(sys.argv[1]).read_text(encoding="utf-8"))
    ready = scenario.get("ready", {
        "op": "ready", "protocol": 2, "contract": "cas-computation/2",
        "features": ["scoped-values/2", "deferred/2", "suspend-resume/2", "export-capture-frames/2"],
        "backend": "scenario peer ℤ😀", "backend_version": "0",
    })
    literal_utf8 = scenario.get("literal_utf8", False)
    send(ready, literal_utf8)
    hello = receive()
    if hello is None:
        return
    expected_hello = {"op": "hello", "protocol": 2, "contract": "cas-computation/2"}
    if "routine-observations/1" in ready.get("features", []):
        expected_hello["routine_observations"] = True
    if hello != expected_hello:
        raise ValueError(f"unexpected hello: {hello!r}")
    send(scenario.get("ack", {**expected_hello, "status": "ok"}), literal_utf8)
    for index, step in enumerate(scenario["steps"]):
        request = receive()
        if request != step["request"]:
            raise ValueError(f"scenario step {index}: expected {step['request']!r}, received {request!r}")
        send(step["reply"], literal_utf8)
    extra = receive()
    if extra is not None:
        raise ValueError(f"unexpected frame after the scenario: {extra!r}")


if __name__ == "__main__":
    main()
