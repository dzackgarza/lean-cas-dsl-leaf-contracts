import json
import re

import pytest


def rejected_manifest(payload, fragment, run_peer, tmp_path):
    path = tmp_path / "manifest.json"
    path.write_text(json.dumps(payload), encoding="utf-8")
    result = run_peer("manifest", path)
    assert result.returncode != 0, result.stdout + result.stderr
    summary = json.loads(result.stdout)
    assert summary["status"] == "error" and summary["stratum"] == "malformed"
    assert summary["registrations"] == []
    assert fragment in summary["message"]


def test_documented_manifest(run_peer, root, tmp_path):
    document = (root / "api/manifest.md").read_text()
    example = re.search(r"```json\n(.*?)\n```", document, re.DOTALL)
    assert example is not None
    payload = json.loads(example.group(1))
    path = tmp_path / "documented-manifest.json"
    path.write_text(json.dumps(payload), encoding="utf-8")
    result = run_peer("manifest", path)
    assert result.returncode == 0, result.stdout + result.stderr
    summary = json.loads(result.stdout)
    assert summary["status"] == "ok" and summary["manifest"] == payload


def test_two_providers_have_no_parser_priority(run_peer, root, tmp_path):
    path = root / "tests/scenarios/two-providers.json"
    payload = json.loads(path.read_text())
    result = run_peer("manifest", path)
    assert result.returncode == 0, result.stdout + result.stderr
    summary = json.loads(result.stdout)
    assert summary["manifest"] == payload
    assert len(summary["manifest"]["registrations"]) == 2
    payload["registrations"].reverse()
    reversed_path = tmp_path / "reversed-manifest.json"
    reversed_path.write_text(json.dumps(payload), encoding="utf-8")
    reversed_result = run_peer("manifest", reversed_path)
    assert reversed_result.returncode == 0, reversed_result.stdout + reversed_result.stderr
    assert json.loads(reversed_result.stdout)["manifest"] == payload


@pytest.mark.parametrize(
    ("owner", "field"),
    [
        ("root", "backends"), ("root", "registrations"),
        ("backend", "args"), ("registration", "preferredRoutes"),
        ("registration", "category"), ("registration", "version"),
    ],
)
def test_required_arrays(owner, field, run_peer, root, tmp_path):
    payload = json.loads((root / "tests/scenarios/manifest-example.json").read_text())
    node = payload if owner == "root" else payload[
        "backends" if owner == "backend" else "registrations"
    ][0]
    del node[field]
    rejected_manifest(payload, field, run_peer, tmp_path)


@pytest.mark.parametrize("owner", ["root", "backend", "registration", "preference"])
def test_unknown_fields(owner, run_peer, root, tmp_path):
    payload = json.loads((root / "tests/scenarios/manifest-example.json").read_text())
    if owner == "root":
        node = payload
    elif owner == "backend":
        node = payload["backends"][0]
    elif owner == "registration":
        node = payload["registrations"][0]
    else:
        preference = {
            "name": "Units", "receiver": "cat.rings",
            "route": ["fun.rings.multiplicative_monoid"],
        }
        payload["registrations"][0]["preferredRoutes"] = [preference]
        node = preference
    node["priority"] = 0
    rejected_manifest(payload, "priority", run_peer, tmp_path)


def test_preference_requires_nonempty_route(run_peer, root, tmp_path):
    payload = json.loads((root / "tests/scenarios/manifest-example.json").read_text())
    payload["registrations"][0]["preferredRoutes"] = [
        {"name": "Units", "receiver": "cat.rings", "route": []}
    ]
    rejected_manifest(payload, "route", run_peer, tmp_path)


def test_backend_names_are_unique(run_peer, root, tmp_path):
    payload = json.loads((root / "tests/scenarios/two-providers.json").read_text())
    payload["backends"][1]["name"] = payload["backends"][0]["name"]
    rejected_manifest(payload, "backend", run_peer, tmp_path)


def test_registration_requires_declared_backend(run_peer, root, tmp_path):
    payload = json.loads((root / "tests/scenarios/manifest-example.json").read_text())
    payload["registrations"][0]["backend"] = "undeclared"
    rejected_manifest(payload, "backend", run_peer, tmp_path)


def test_bad_second_registration_admits_nothing(run_peer, root):
    result = run_peer("manifest", root / "tests/scenarios/manifest-invalid-second.json")
    assert result.returncode != 0, result.stdout + result.stderr
    summary = json.loads(result.stdout)
    assert summary["status"] == "error" and summary["stratum"] == "invalid"
    assert summary["registrations"] == []
    assert "registrations[1]" in summary["message"]


def test_valid_first_registration_admits_independently(run_peer, root):
    result = run_peer("manifest", root / "tests/scenarios/manifest-first-only.json")
    assert result.returncode == 0, result.stdout + result.stderr
    summary = json.loads(result.stdout)
    assert summary["status"] == "ok"
    assert len(summary["registrations"]) == 1
    assert summary["registrations"][0]["declaration"].endswith("setsCardinality")
    assert summary["registrations"][0]["inputDeclaration"].endswith("fin")


def test_preferred_route_that_survives_admits(run_peer, root):
    result = run_peer("manifest", root / "tests/scenarios/manifest-route.json")
    assert result.returncode == 0, result.stdout + result.stderr
    summary = json.loads(result.stdout)
    assert summary["status"] == "ok" and len(summary["registrations"]) == 1


def test_preferred_route_that_does_not_survive_rejects(run_peer, root):
    result = run_peer("manifest", root / "tests/scenarios/manifest-route-dead.json")
    assert result.returncode != 0, result.stdout + result.stderr
    summary = json.loads(result.stdout)
    assert summary["status"] == "error" and summary["stratum"] == "invalid"
    assert summary["registrations"] == []
    assert "registrations[0]" in summary["message"]
    assert "no surviving binding" in summary["message"]


def test_malformed_document_is_not_semantic(run_peer, tmp_path):
    path = tmp_path / "truncated.json"
    path.write_text('{"backends": [', encoding="utf-8")
    result = run_peer("manifest", path)
    assert result.returncode != 0, result.stdout + result.stderr
    summary = json.loads(result.stdout)
    assert summary["status"] == "error" and summary["stratum"] == "malformed"
    assert summary["registrations"] == []


@pytest.mark.parametrize(("field", "value"), [
    ("category", "cat.sets"),
    ("category", {"kind": "atom", "id": ""}),
    ("category", {"kind": "atom", "id": "cat.sets", "args": []}),
    ("category", {"kind": "familyApp", "id": "fam.modules", "args": [
        {"kind": "apply2", "id": "paramOp.tensor", "args": [
            {"kind": "variable", "id": "R"}]}]}),
    ("version", -1),
    ("version", "0"),
])
def test_structural_category_and_version_required(field, value, run_peer, root, tmp_path):
    payload = json.loads((root / "tests/scenarios/manifest-example.json").read_text())
    payload["registrations"][0][field] = value
    rejected_manifest(payload, field, run_peer, tmp_path)
