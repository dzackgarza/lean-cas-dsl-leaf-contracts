from __future__ import annotations

import hashlib
import json
import os
import platform
import subprocess
import sys
import time
from datetime import datetime, timezone
from pathlib import Path

import pytest

ROOT = Path(__file__).resolve().parents[1]
SOURCE_PATHS = (
    "CasContract/Port.lean", "CasContract/Registration.lean", "CasContract/Failure.lean",
    "peer/Driver.lean", "peer/protocol_peer.py", "python/cas_port.py", "python/cas_session.py",
    "tests/conftest.py", "lean-toolchain", "lake-manifest.json", "pyproject.toml", "uv.lock",
)


def digest(path: Path) -> str:
    return hashlib.sha256(path.read_bytes()).hexdigest()


def log(config: pytest.Config, event: str, **fields: object) -> None:
    with config._contract_log.open("a", encoding="utf-8") as stream:
        stream.write(json.dumps({"event": event, **fields}, ensure_ascii=False) + "\n")


def pytest_configure(config: pytest.Config) -> None:
    revision = subprocess.run(
        ["git", "rev-parse", "HEAD"], cwd=ROOT, text=True, capture_output=True, check=True
    ).stdout.strip()
    dirty = bool(subprocess.run(
        ["git", "status", "--porcelain", "--untracked-files=normal"],
        cwd=ROOT, text=True, capture_output=True, check=True
    ).stdout.strip())
    start = datetime.now(timezone.utc).strftime("%Y%m%dT%H%M%S.%fZ")
    config._contract_run = f"{start}-{revision[:12]}"
    config._contract_log = ROOT / "tests/logs" / f"{config._contract_run}.log"
    config._contract_log.parent.mkdir(parents=True, exist_ok=True)
    config._contract_revision = revision
    config._contract_dirty = dirty
    config._contract_environment = {
        "python": sys.version, "executable": sys.executable, "platform": platform.platform(),
        "machine": platform.machine(), "hostname": platform.node(),
        "lean_toolchain": (ROOT / "lean-toolchain").read_text().strip(),
    }
    config._contract_sources = {
        name: digest(ROOT / name) for name in SOURCE_PATHS if (ROOT / name).is_file()
    }
    log(config, "run", run=config._contract_run, revision=revision, dirty=dirty,
        environment=config._contract_environment, sources=config._contract_sources)


@pytest.hookimpl(hookwrapper=True, tryfirst=True)
def pytest_runtest_protocol(item: pytest.Item, nextitem: pytest.Item | None):
    started = time.perf_counter()
    item._contract_reports = {}
    item._contract_inputs = {str(item.path.relative_to(ROOT)): digest(item.path)}
    log(item.config, "test_start", test=item.nodeid)
    try:
        yield
    finally:
        reports = item._contract_reports
        outcomes = [report.outcome for report in reports.values()]
        if "failed" in outcomes:
            status = "failed"
        elif "skipped" in outcomes:
            status = "skipped"
        elif set(reports) == {"setup", "call", "teardown"}:
            status = "passed"
        else:
            status = "interrupted"
        record = {
            "run": item.config._contract_run, "test": item.nodeid,
            "revision": item.config._contract_revision, "dirty": item.config._contract_dirty,
            "environment": item.config._contract_environment,
            "source": item.config._contract_sources, "input": item._contract_inputs,
            "setup_s": getattr(reports.get("setup"), "duration", 0.0),
            "call_s": getattr(reports.get("call"), "duration", 0.0),
            "teardown_s": getattr(reports.get("teardown"), "duration", 0.0),
            "seconds": time.perf_counter() - started, "status": status,
            "log": str(item.config._contract_log.relative_to(ROOT)),
        }
        timing = ROOT / "tests/timing/records.jsonl"
        timing.parent.mkdir(parents=True, exist_ok=True)
        with timing.open("a", encoding="utf-8") as stream:
            stream.write(json.dumps(record, ensure_ascii=False) + "\n")
        log(item.config, "test_end", **record)


@pytest.hookimpl(hookwrapper=True)
def pytest_runtest_makereport(item: pytest.Item, call: pytest.CallInfo):
    result = yield
    report = result.get_result()
    item._contract_reports[report.when] = report
    if report.failed:
        log(item.config, "failure", test=item.nodeid, phase=report.when, detail=report.longreprtext)


@pytest.fixture
def root() -> Path:
    return ROOT


@pytest.fixture
def leaf_python() -> str:
    return sys.executable


@pytest.fixture(scope="session")
def lean_path() -> str:
    """The Lean search path Lake gives the build, so the peer loads the catalogue."""
    result = subprocess.run(
        ["lake", "env", "printenv", "LEAN_PATH"], cwd=ROOT, text=True,
        capture_output=True, check=True,
    )
    return result.stdout.strip()


@pytest.fixture
def run_peer(request: pytest.FixtureRequest):
    def run(*arguments: str | Path, env: dict[str, str] | None = None, timeout: float = 20):
        executable = Path(os.environ.get("CAS_PEER_BIN", ROOT / ".lake/build/bin/cas-peer"))
        if not executable.is_file():
            pytest.fail("cas-peer is absent; run the explicit just setup command before contract tests")
        command = [str(executable), *(str(argument) for argument in arguments)]
        process_env = os.environ.copy()
        process_env["LEAN_PATH"] = request.getfixturevalue("lean_path")
        process_env["PYTHONPATH"] = str(ROOT / "python") + os.pathsep + process_env.get("PYTHONPATH", "")
        if env:
            process_env.update(env)
        for argument in arguments:
            path = Path(argument)
            if not path.is_absolute():
                path = ROOT / path
            if path.is_file() and path.suffix in {".json", ".py"}:
                label = str(path.relative_to(ROOT)) if path.is_relative_to(ROOT) else path.name
                request.node._contract_inputs[label] = digest(path)
                if path.suffix == ".json":
                    log(request.config, "input", test=request.node.nodeid, path=label,
                        sha256=digest(path), content=path.read_text(encoding="utf-8"))
        log(request.config, "command", test=request.node.nodeid, argv=command)
        try:
            result = subprocess.run(
                command, cwd=ROOT, env=process_env, text=True, encoding="utf-8",
                capture_output=True, timeout=timeout, check=False,
            )
        except subprocess.TimeoutExpired as error:
            log(request.config, "timeout", test=request.node.nodeid,
                stdout=str(error.stdout), stderr=str(error.stderr))
            raise
        log(request.config, "process", test=request.node.nodeid, returncode=result.returncode,
            stdout=result.stdout, stderr=result.stderr)
        trace = process_env.get("CAS_PEER_TRACE")
        if trace and Path(trace).is_file():
            log(request.config, "peer_trace", test=request.node.nodeid,
                content=Path(trace).read_text(encoding="utf-8"))
        return result

    return run
