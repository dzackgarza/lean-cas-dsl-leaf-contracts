"""Export public API documentation from an already built source combination.

The export never updates, fetches, or builds dependencies. See api/README.md for
prerequisites and use --help for explicit checkout/toolchain selection.
"""

import argparse
import hashlib
import json
import os
import re
from pathlib import Path
import subprocess
import tempfile


def revision(path: Path) -> str:
    return subprocess.check_output(
        ["git", "-C", str(path), "rev-parse", "HEAD"], text=True
    ).strip()


def digest(path: Path) -> str:
    return hashlib.sha256(path.read_bytes()).hexdigest()


def source_revision(path: Path, target: Path) -> str:
    """A commit identifies the input only when its working source is clean."""
    source = revision(path)
    paths = ["."]
    if target.is_relative_to(path):
        paths.append(f":(exclude){target.relative_to(path)}")
    changes = subprocess.check_output(
        ["git", "-C", str(path), "status", "--porcelain=v1",
         "--untracked-files=all", "--", *paths], text=True
    )
    if changes:
        raise RuntimeError(
            f"source checkout has uncommitted changes: {path}; "
            "commit the selected sources and build them before exporting"
        )
    return source


def package_selection(workspace: Path, packages: Path | None):
    """Resolve existing directories; never ask Lake to materialize Git inputs."""
    manifest_path = workspace / "lake-manifest.json"
    configuration = {}

    def read_configuration(path: Path):
        content = path.read_bytes()
        configuration[path] = hashlib.sha256(content).hexdigest()
        return json.loads(content)

    manifest = read_configuration(manifest_path)
    entries = {entry["name"]: entry for entry in manifest["packages"]}
    implicit = workspace / manifest.get("lakeDir", ".lake") / "package-overrides.json"
    for override in [implicit, packages]:
        if override is None or (override == implicit and not override.exists()):
            continue
        entries.update({entry["name"]: entry
                        for entry in read_configuration(override)["packages"]})
    directories = {}
    local_entries = []
    for name, entry in entries.items():
        if entry["type"] == "path":
            directory = workspace / entry["dir"]
        elif entry["type"] == "git":
            packages_dir = manifest.get("packagesDir")
            if not packages_dir:
                raise RuntimeError(
                    "manifest has no packagesDir; select existing directories "
                    "with --packages"
                )
            git_directory = workspace / packages_dir / name.removeprefix("«").removesuffix("»")
            if revision(git_directory) != entry["rev"]:
                raise RuntimeError(
                    f"{name} is not at its manifest revision; select the built "
                    "checkout with a path entry in --packages"
                )
            directory = git_directory / (entry.get("subDir") or "")
        else:
            raise RuntimeError(f"unsupported Lake package source: {entry['type']}")
        directory = directory.resolve(strict=True)
        if not directory.is_dir():
            raise RuntimeError(f"package is not a directory: {directory}")
        directories[name] = directory
        local_entries.append({
            key: value for key, value in entry.items()
            if key not in {"url", "rev", "inputRev", "subDir", "dir", "type"}
        } | {"type": "path", "dir": str(directory)})
    return directories, configuration, local_entries


def executable(value: str) -> str:
    return str(Path(value).resolve(strict=True)) if os.sep in value else value


def validate_addresses(document: dict, *, admitted: bool) -> None:
    """Group actual catalogue owners and, when supplied, checked ports."""
    if document.get("categoryInterfaceVersion") != 1:
        raise ValueError("missing category-interface format version")
    groups = {}

    def group(expression: dict) -> dict:
        if not isinstance(expression, dict):
            raise ValueError("a category identity must be structural")
        key = json.dumps(expression, sort_keys=True)
        return groups.setdefault(key, {"expression": expression, "versions": [], "entries": []})

    seen_categories = set()
    seen_ports = set()
    for interface in document["categoryInterfaces"]:
        expression = interface["expression"]
        key = json.dumps(expression, sort_keys=True)
        if key in seen_categories:
            raise ValueError(f"duplicate published category: {key}")
        seen_categories.add(key)
        versions = group(expression)["versions"]
        seen_versions = set()
        for version in interface["versions"]:
            number = version["version"]
            if type(number) is not int or number < 0 or number in seen_versions:
                raise ValueError("invalid or duplicate category version")
            seen_versions.add(number)
            if not version["ports"]:
                raise ValueError("a published computational version must contain ports")
            versions.append(version)
            for port in version["ports"]:
                operation, input_form = port["operation"], port["input"]
                if not all(isinstance(x, str) and x for x in (operation, input_form)):
                    raise ValueError("invalid operation/input address")
                address = (key, number, operation, input_form)
                if address in seen_ports:
                    raise ValueError(f"duplicate published port: {address}")
                seen_ports.add(address)
                signature = port["signature"]
                if not isinstance(signature, dict) or not signature:
                    raise ValueError(f"missing checked port signature: {address}")
    if admitted and not seen_ports:
        raise ValueError("the checked computational interface has no published ports")
    if not admitted and seen_ports:
        raise ValueError("declaration-only export contains computational ports")

    for entry in document["entries"]:
        owners = {json.dumps(owner["expression"], sort_keys=True): owner["expression"]
                  for owner in entry["owners"]}
        for expression in owners.values():
            group(expression)["entries"].append(entry)
    document["categoryInterfaces"] = [groups[key] for key in sorted(groups)]
    document["operations"] = [{"operation": name} for name in sorted({key[2] for key in seen_ports})]
    document["inputForms"] = [{"input": name} for name in sorted({key[3] for key in seen_ports})]
    document["genericEntries"] = [entry for entry in document["entries"] if not entry["owners"]]


def main(workspace: Path, *, admission_probe: Path | None = None, mathematics: Path | None = None,
         packages: Path | None = None, lake: str = "lake", lean: str = "lean",
         additional_imports: tuple[str, ...] = (), output: Path | None = None) -> None:
    contract = Path(__file__).resolve().parent.parent
    target = output or contract / "api/declared-ports.json"
    additional_imports = tuple(dict.fromkeys(additional_imports))
    for module in additional_imports:
        if re.fullmatch(r"[A-Za-z_][A-Za-z0-9_']*(?:\.[A-Za-z_][A-Za-z0-9_']*)*", module) is None:
            raise ValueError(f"invalid additional dotted module name: {module}")
    declarations = contract / "tools/export_declared_ports.lean"
    addresses = admission_probe.resolve(strict=True) if admission_probe else None
    if addresses is not None and (
        not addresses.is_relative_to(workspace) or addresses.suffix != ".lean"
    ):
        raise ValueError("the admission probe must be a Lean source in the selected workspace")
    selected, configuration, local_entries = package_selection(workspace, packages)
    selected_mathematics = selected["lean_categories"]
    if mathematics is not None and mathematics != selected_mathematics:
        raise RuntimeError(
            "--mathematics does not match lean_categories in the selected Lake "
            "packages; supply a matching --packages path entry"
        )
    mathematics = selected_mathematics
    protocol = contract if workspace == contract else selected["cas_leaf_contracts"]
    sources = {path: source_revision(path, target)
               for path in {workspace, contract, *selected.values()}}
    if sources[protocol] != sources[contract]:
        raise RuntimeError(
            "selected cas_leaf_contracts revision differs from this exporter "
            "checkout; supply the matching built contract with --packages"
        )
    source_digests = {declarations: digest(declarations)}
    if addresses is not None:
        source_digests[addresses] = digest(addresses)
    with tempfile.TemporaryDirectory(prefix="cas-declared-api-") as directory:
        scratch = Path(directory)
        declaration_probe = scratch / declarations.name
        address_probe = scratch / "admission.lean"
        generated_digests = {}
        probes = [(declarations, declaration_probe)]
        if addresses is not None:
            probes.append((addresses, address_probe))
        for source, probe in probes:
            content = source.read_text(encoding="utf-8")
            if additional_imports:
                if not content.startswith("module\n"):
                    raise RuntimeError(f"exporter has no module header: {source}")
                imports = "".join(f"import {module}\n" for module in additional_imports)
                content = "module\n" + imports + content.removeprefix("module\n")
            probe.write_text(content, encoding="utf-8")
            generated_digests[probe] = digest(probe)
        local_packages = scratch / "packages.json"
        local_packages.write_text(json.dumps({"version": "1.2.0", "packages": local_entries}))
        command = [lake, f"--packages={local_packages}", "env", lean]
        provenance = {
            "mathematicsRevision": sources[mathematics],
            "protocolRevision": sources[protocol],
            "exporterSha256": source_digests[declarations],
        }
        subprocess.run([*command, "-DElab.inServer=true", str(declaration_probe)], cwd=workspace,
                       env={**os.environ,
                            "CAS_DECLARED_PORTS_MATH_REVISION": provenance["mathematicsRevision"],
                            "CAS_DECLARED_PORTS_PROTOCOL_REVISION": provenance["protocolRevision"],
                            "CAS_DECLARED_PORTS_EXPORTER_SHA256": provenance["exporterSha256"],
                            "CAS_DECLARED_PORTS_OUTPUT": str(scratch / "declarations.json")},
                       check=True)
        result = json.loads((scratch / "declarations.json").read_text())
        if result["provenance"] != provenance:
            raise RuntimeError("declaration export did not preserve the selected provenance")
        if addresses is None:
            result.update({"categoryInterfaceVersion": 1, "categoryInterfaces": []})
        else:
            subprocess.run([*command, str(address_probe)], cwd=workspace,
                           env={**os.environ, "CAS_ADMISSION_ADDRESSES_OUTPUT":
                                str(scratch / "addresses.json")}, check=True)
            admission = json.loads((scratch / "addresses.json").read_text())
            if set(admission) != {"categoryInterfaceVersion", "categoryInterfaces"}:
                raise ValueError("expected only the checked category-interface publication")
            result.update(admission)
            result["provenance"].update({
                "admissionSource": str(addresses.relative_to(workspace)),
                "admissionSourceSha256": source_digests[addresses],
                "addressExporterSha256": source_digests[addresses],
            })
        validate_addresses(result, admitted=addresses is not None)
        result["provenance"].update({
            "publicationKind": "declarations" if addresses is None else "checked-ports",
            "workspaceRevision": sources[workspace],
            "toolchain": subprocess.check_output(
                [*command, "--version"], cwd=workspace, text=True).strip(),
            "dependencies": {name: sources[path] for name, path in selected.items()},
        })
        if additional_imports:
            result["provenance"].update({
                "additionalImports": list(additional_imports),
                "declarationProbeSha256": generated_digests[declaration_probe],
            })
            if addresses is not None:
                result["provenance"]["addressProbeSha256"] = generated_digests[address_probe]
        for path, expected in (configuration | source_digests).items():
            if digest(path) != expected:
                raise RuntimeError(f"input changed during export: {path}; rerun export")
        if any(digest(path) != expected for path, expected in generated_digests.items()):
            raise RuntimeError("generated exporter source changed during export; rerun export")
        for path, expected in sources.items():
            if source_revision(path, target) != expected:
                raise RuntimeError(f"source revision changed during export: {path}; rerun export")
        target.parent.mkdir(parents=True, exist_ok=True)
        with tempfile.NamedTemporaryFile(mode="w", encoding="utf-8", dir=target.parent,
                                         prefix=".declared-ports-", delete=False) as output:
            temporary_target = Path(output.name)
            try:
                output.write(json.dumps(result, ensure_ascii=False, indent=2) + "\n")
                output.close()
                temporary_target.replace(target)
            finally:
                temporary_target.unlink(missing_ok=True)
        print(target)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("workspace", nargs="?", type=Path, default=Path(__file__).resolve().parent.parent,
                        help="built contract checkout (default), or a compatible consumer")
    parser.add_argument("--admission-probe", type=Path,
                        help="optional committed Lean export of the shared checked ports")
    parser.add_argument("--mathematics", type=Path,
                        help="existing checkout matching the selected lean_categories package")
    parser.add_argument("--packages", type=Path, help="external Lake package override JSON file")
    parser.add_argument("--import", dest="additional_imports", action="append", default=[],
                        help="already built additional catalogue module; repeat for several modules")
    parser.add_argument("--output", type=Path,
                        help="output snapshot; defaults to this contract's api/declared-ports.json")
    parser.add_argument("--lake", default="lake", help="Lake executable (default: lake)")
    parser.add_argument("--lean", default="lean", help="Lean executable (default: lean in Lake's environment)")
    args = parser.parse_args()
    try:
        main(args.workspace.resolve(strict=True),
             admission_probe=args.admission_probe.resolve(strict=True) if args.admission_probe else None,
             mathematics=args.mathematics.resolve(strict=True) if args.mathematics else None,
             packages=args.packages.resolve(strict=True) if args.packages else None,
             lake=executable(args.lake), lean=executable(args.lean),
             additional_imports=tuple(args.additional_imports),
             output=args.output.resolve() if args.output else None)
    except (OSError, KeyError, ValueError, RuntimeError, subprocess.CalledProcessError) as error:
        parser.exit(1, f"export_api.py: {error}\n")
