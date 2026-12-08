import json
import re

import pytest

ROOT = __import__("pathlib").Path(__file__).resolve().parents[2]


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
    assert summary["message"].startswith("registrations[1]: ")


def test_valid_first_registration_admits_independently(run_peer, root):
    result = run_peer("manifest", root / "tests/scenarios/manifest-first-only.json")
    assert result.returncode == 0, result.stdout + result.stderr
    summary = json.loads(result.stdout)
    assert summary["status"] == "ok"
    assert len(summary["registrations"]) == 1
    assert summary["registrations"][0]["callable"].endswith("setsCardinality")
    assert summary["registrations"][0]["inputDeclaration"].endswith(".fin")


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
    assert summary["message"].startswith("registrations[0]: ")
    assert ("no surviving binding" in summary["message"]
            or "unknown receiver identifier" in summary["message"]
            or "no registered structural edge labelled" in summary["message"])


def test_two_providers_admit_both_payloads_in_either_order(run_peer, root, tmp_path):
    path = root / "tests/scenarios/two-providers.json"
    forward = json.loads(run_peer("manifest", path).stdout)
    assert forward["status"] == "ok"
    rows = forward["registrations"]
    assert len(rows) == 2
    assert {row["backend"] for row in rows} == {"first", "second"}
    for row in rows:
        assert row["operation"] == "cardinality"
        assert row["input"] == "obj.sets.fin"
        assert row["version"] == 1
        assert row["surface"] == "cardinality"
        assert row["method"] == "meth.cardinality"
        assert row["shape"] == "isoInvariant"
        assert row["callable"].endswith("setsCardinality")
        assert row["realization"].endswith("setsCardinalityRealization")
        assert json.loads(row["domain"]) == {
            "kind": "construct", "id": "ctor.core",
            "args": [{"kind": "category", "value": {"kind": "atom", "id": "cat.sets"}}]}
        assert json.loads(row["result"]) == {"kind": "atom", "id": "cat.cardinals"}
        assert row["inputCategory"] == "cat.sets"
        assert row["domainClass"] == "finite"
        assert row["inputDeclaration"].endswith(".fin")
    assert [row["backend"] for row in rows] == ["first", "second"]
    payload = json.loads(path.read_text())
    payload["registrations"].reverse()
    reversed_path = tmp_path / "two-providers-reversed.json"
    reversed_path.write_text(json.dumps(payload), encoding="utf-8")
    reversed_rows = json.loads(run_peer("manifest", reversed_path).stdout)["registrations"]
    assert [row["backend"] for row in reversed_rows] == ["second", "first"]
    assert {row["backend"]: row for row in rows} == {row["backend"]: row for row in reversed_rows}


@pytest.mark.parametrize(
    ("scenario", "fragment"),
    [
        ("manifest-unsupported-version.json", "version 5"),
        ("manifest-inconsistent-category.json", "version 1"),
        ("manifest-mismatched-address.json", "obj.sets.integers"),
    ],
)
def test_semantic_address_negatives_reject_the_second_row(scenario, fragment, run_peer, root):
    result = run_peer("manifest", root / "tests/scenarios" / scenario)
    assert result.returncode != 0, result.stdout + result.stderr
    summary = json.loads(result.stdout)
    assert summary["status"] == "error" and summary["stratum"] == "invalid"
    assert summary["registrations"] == []
    assert summary["message"].startswith("registrations[1]: ")
    assert fragment in summary["message"]


@pytest.mark.parametrize(("scenario", "fragment"), [
    ("manifest-route-unknown-receiver.json", "registrations[0]: unknown receiver identifier"),
    ("manifest-route-unknown-classifier.json", "registrations[0]: unknown receiver identifier"),
    ("manifest-route-unknown-label.json", "registrations[0]: no registered structural edge labelled"),
    ("manifest-route-unknown-constructor.json", "registrations[0]: no registered structural edge labelled"),
    ("manifest-route-wrong-source.json", "registrations[0]: no registered structural edge labelled"),
    ("manifest-route-known-but-not-binding.json", "registrations[0]: no registered structural edge labelled"),
    ("manifest-route-classifier-bare.json", "registrations[0]: no registered structural edge labelled"),
    ("manifest-route-constructor-bare.json", "registrations[0]: no registered structural edge labelled"),
])
def test_route_identity_is_resolved_at_its_own_stage(scenario, fragment, run_peer, root):
    result = run_peer("manifest", root / "tests/scenarios" / scenario)
    assert result.returncode != 0, result.stdout + result.stderr
    summary = json.loads(result.stdout)
    assert summary["status"] == "error" and summary["stratum"] == "invalid"
    assert summary["registrations"] == []
    assert summary["message"].startswith(fragment)


@pytest.mark.parametrize(("scenario", "fragment"), [
    ("manifest-route-constructor-canonical.json", "registrations[0]: no surviving binding"),
    ("manifest-route-dead.json", "registrations[0]: no surviving binding"),
])
def test_canonical_typed_identity_reaches_the_relation(scenario, fragment, run_peer, root):
    """A canonical typed label resolves to a real edge, so rejection comes from the relation."""
    result = run_peer("manifest", root / "tests/scenarios" / scenario)
    assert result.returncode != 0, result.stdout + result.stderr
    summary = json.loads(result.stdout)
    assert summary["stratum"] == "invalid" and summary["registrations"] == []
    assert summary["message"].startswith(fragment)


def test_canonical_classifier_edge_survives(run_peer, root):
    """`forget[clf.magmas.associative]` is a surviving binding of `·` on cat.semigroups."""
    result = run_peer("manifest", root / "tests/scenarios/manifest-route-classifier-canonical.json")
    assert result.returncode == 0, result.stdout + result.stderr
    summary = json.loads(result.stdout)
    assert summary["status"] == "ok" and len(summary["registrations"]) == 1
    assert summary["registrations"][0]["surface"] == "cardinality"


def test_two_providers_admit_both_payloads_in_either_order(run_peer, root, tmp_path):
    path = root / "tests/scenarios/two-providers.json"
    forward = json.loads(run_peer("manifest", path).stdout)
    assert forward["status"] == "ok"
    rows = forward["registrations"]
    assert len(rows) == 2
    assert {row["backend"] for row in rows} == {"first", "second"}
    for row in rows:
        assert row["operation"] == "cardinality"
        assert row["input"] == "obj.sets.fin"
        assert row["version"] == 1
        assert row["surface"] == "cardinality"
        assert row["method"] == "meth.cardinality"
        assert row["shape"] == "isoInvariant"
        assert row["callable"].endswith("setsCardinality")
        assert row["realization"].endswith("setsCardinalityRealization")
        assert json.loads(row["domain"]) == {
            "kind": "construct", "id": "ctor.core",
            "args": [{"kind": "category", "value": {"kind": "atom", "id": "cat.sets"}}]}
        assert json.loads(row["result"]) == {"kind": "atom", "id": "cat.cardinals"}
        assert row["inputCategory"] == "cat.sets"
        assert row["domainClass"] == "finite"
        assert row["inputDeclaration"].endswith(".fin")
    assert [row["backend"] for row in rows] == ["first", "second"]
    payload = json.loads(path.read_text())
    payload["registrations"].reverse()
    reversed_path = tmp_path / "two-providers-reversed.json"
    reversed_path.write_text(json.dumps(payload), encoding="utf-8")
    reversed_rows = json.loads(run_peer("manifest", reversed_path).stdout)["registrations"]
    assert [row["backend"] for row in reversed_rows] == ["second", "first"]
    assert {row["backend"]: row for row in rows} == {row["backend"]: row for row in reversed_rows}


@pytest.mark.parametrize(
    ("scenario", "fragment"),
    [
        ("manifest-unsupported-version.json", "version 5"),
        ("manifest-inconsistent-category.json", "version 1"),
        ("manifest-mismatched-address.json", "obj.sets.integers"),
    ],
)
def test_semantic_address_negatives_reject_the_second_row(scenario, fragment, run_peer, root):
    result = run_peer("manifest", root / "tests/scenarios" / scenario)
    assert result.returncode != 0, result.stdout + result.stderr
    summary = json.loads(result.stdout)
    assert summary["status"] == "error" and summary["stratum"] == "invalid"
    assert summary["registrations"] == []
    assert summary["message"].startswith("registrations[1]: ")
    assert fragment in summary["message"]


@pytest.mark.parametrize("scenario", [
    "manifest-route-unknown-receiver.json",
    "manifest-route-unknown-label.json",
    "manifest-route-unknown-constructor.json",
])
def test_route_identity_that_is_not_an_edge_is_rejected(scenario, run_peer, root):
    result = run_peer("manifest", root / "tests/scenarios" / scenario)
    assert result.returncode != 0, result.stdout + result.stderr
    summary = json.loads(result.stdout)
    assert summary["status"] == "error" and summary["stratum"] == "invalid"
    assert summary["registrations"] == []
    assert "registrations[0]" in summary["message"]
    assert summary["message"].startswith("registrations[0]: ")
    assert ("no surviving binding" in summary["message"]
            or "unknown receiver identifier" in summary["message"]
            or "no registered structural edge labelled" in summary["message"])


def test_integers_admit_at_their_own_version(run_peer, root):
    result = run_peer("manifest", root / "tests/scenarios/manifest-integers.json")
    assert result.returncode == 0, result.stdout + result.stderr
    summary = json.loads(result.stdout)
    assert summary["status"] == "ok" and len(summary["registrations"]) == 1
    row = summary["registrations"][0]
    assert row["inputForm"] == "obj.sets.integers" and row["version"] == 2
    assert row["domainClass"] == "countable"
    assert json.loads(row["result"]) == {"kind": "atom", "id": "cat.cardinals"}


def test_retained_version_admits_at_the_later_version(run_peer, root):
    """A version extends every earlier one: fin stays supported at version 2."""
    result = run_peer("manifest", root / "tests/scenarios/manifest-fin-at-2.json")
    assert result.returncode == 0, result.stdout + result.stderr
    summary = json.loads(result.stdout)
    assert summary["status"] == "ok" and len(summary["registrations"]) == 1
    assert summary["registrations"][0]["inputForm"] == "obj.sets.fin"
    assert summary["registrations"][0]["version"] == 2
    assert summary["registrations"][0]["domainClass"] == "countable"


def test_version_before_introduction_is_rejected(run_peer, root):
    result = run_peer("manifest", root / "tests/scenarios/manifest-inconsistent-category.json")
    assert result.returncode != 0, result.stdout + result.stderr
    summary = json.loads(result.stdout)
    assert summary["stratum"] == "invalid" and summary["registrations"] == []
    assert summary["message"].startswith("registrations[1]: ")


def test_unknown_category_is_rejected_by_admission(run_peer, root):
    result = run_peer("manifest", root / "tests/scenarios/manifest-unknown-category.json")
    assert result.returncode != 0, result.stdout + result.stderr
    summary = json.loads(result.stdout)
    assert summary["status"] == "error" and summary["stratum"] == "invalid"
    assert summary["registrations"] == []
    assert "registrations[0]" in summary["message"]
    assert "no published port" in summary["message"]


def test_wrong_operation_is_rejected_at_its_row(run_peer, root):
    result = run_peer("manifest", root / "tests/scenarios/manifest-wrong-operation.json")
    assert result.returncode != 0, result.stdout + result.stderr
    summary = json.loads(result.stdout)
    assert summary["status"] == "error" and summary["stratum"] == "invalid"
    assert summary["registrations"] == []
    assert summary["message"].startswith("registrations[1]: ")


def test_functor_address_as_operation_is_rejected(run_peer, root):
    result = run_peer("manifest", root / "tests/scenarios/manifest-configured-wrong-operation.json")
    assert result.returncode != 0, result.stdout + result.stderr
    summary = json.loads(result.stdout)
    assert summary["status"] == "error" and summary["stratum"] == "invalid"
    assert summary["registrations"] == []
    assert "registrations[0]" in summary["message"]


def test_published_domains_come_from_the_pinned_source():
    import hashlib
    source = ROOT / "tools/domain/001-sets.spec.md"
    assert hashlib.sha256(source.read_bytes()).hexdigest() ==         "e4cf27f9a12620ce0162b27f384347a4a034fb60e5d5641168a2e22a75b20c8a"
    text = source.read_text(encoding="utf-8")
    version_one = text.split("## Version 1", 1)[1].split("## Version 2", 1)[0]
    version_two = text.split("## Version 2", 1)[1].split("## Version 3", 1)[0]
    assert "Fin(n)" in version_one
    assert "integers" in version_two
    assert "obj.sets.integers_mod" not in version_two


@pytest.mark.parametrize(("scenario", "fragment"), [
    ("manifest-route-unknown-classifier.json", "unknown receiver identifier"),
    ("manifest-route-wrong-source.json", "no registered structural edge labelled"),
    ("manifest-route-known-but-not-binding.json", "no registered structural edge labelled"),
])
def test_typed_route_identity_diagnostics(scenario, fragment, run_peer, root):
    result = run_peer("manifest", root / "tests/scenarios" / scenario)
    assert result.returncode != 0, result.stdout + result.stderr
    summary = json.loads(result.stdout)
    assert summary["status"] == "error" and summary["stratum"] == "invalid"
    assert summary["registrations"] == []
    assert summary["message"].startswith("registrations[0]: ")
    assert fragment in summary["message"]


def test_multi_edge_surviving_route_admits(run_peer, root, tmp_path):
    payload = json.loads((root / "tests/scenarios/manifest-first-only.json").read_text())
    payload["registrations"][0]["preferredRoutes"] = [
        {"name": "·", "receiver": "cat.commutative_rings",
         "route": ["fun.commutative_rings.multiplicative_commutative_monoid",
                   "fun.commutative_monoids.monoid"]}
    ]
    path = tmp_path / "multi-edge.json"
    path.write_text(json.dumps(payload), encoding="utf-8")
    result = run_peer("manifest", path)
    assert result.returncode == 0, result.stdout + result.stderr
    summary = json.loads(result.stdout)
    assert summary["status"] == "ok" and len(summary["registrations"]) == 1
    assert summary["registrations"][0]["surface"] == "cardinality"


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
