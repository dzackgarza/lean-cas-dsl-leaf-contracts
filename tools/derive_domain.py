#!/usr/bin/env python3
"""Derive the published category-local version domains from the pinned specification.

Reads the byte-exact pinned specification, verifies its digest, and writes the
generated Lean module that the port supplier imports. The version of each form is
the lowest section of the specification that names it; a form absent from every
section is an error rather than a default.
"""
from __future__ import annotations

import hashlib
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
SOURCE = ROOT / "tools/domain/001-sets.spec.md"
TARGET = ROOT / "CasContract/DomainVersions.lean"
DIGEST = "e4cf27f9a12620ce0162b27f384347a4a034fb60e5d5641168a2e22a75b20c8a"
REVISION = "dzackgarza/lean-cas-dsl-leaves@d6917c522bec6891d055cbc07401836c00b7af5b"
# The initial finite release publishes every version through this one
# (`data-model.md`, "The initial finite category release ... version domains").
PUBLISHED_THROUGH = 2

FORMS = (
    ("obj.sets.fin", "CasCatalogue.Foundation.Objects.fin", "Fin(n)"),
    ("obj.sets.integers", "CasCatalogue.Foundation.Objects.integers", "integers"),
)


def sections(text: str) -> list[tuple[int, str]]:
    found: list[tuple[int, str]] = []
    current: int | None = None
    body: list[str] = []
    for line in text.splitlines():
        heading = re.match(r"## Version (\d+)", line)
        if heading:
            if current is not None:
                found.append((current, "\n".join(body)))
            current, body = int(heading.group(1)), []
        elif current is not None:
            body.append(line)
    if current is not None:
        found.append((current, "\n".join(body)))
    return found


def main() -> int:
    data = SOURCE.read_bytes()
    actual = hashlib.sha256(data).hexdigest()
    if actual != DIGEST:
        raise SystemExit(f"pinned specification digest is {actual}, expected {DIGEST}")
    text = data.decode("utf-8")
    versioned = sections(text)
    if not versioned:
        raise SystemExit("the pinned specification has no version sections")
    tagged: list[tuple[int, str]] = []
    for line in text.splitlines():
        tag = re.match(r"\| @(\d+) \|", line)
        if tag:
            tagged.append((int(tag.group(1)), line))
    rows = []
    for form, declaration, keyword in FORMS:
        pattern = re.compile(r"(?<![A-Za-z0-9_.])" + re.escape(form) + r"(?![A-Za-z0-9_])")
        tags = [version for version, line in tagged if pattern.search(line)]
        if not tags:
            raise SystemExit(f"no tagged API row names {form}")
        version = max(tags)
        body = [text for number, text in versioned if number == version]
        if not body:
            raise SystemExit(f"the pinned specification has no Version {version} section")
        if keyword not in body[0]:
            raise SystemExit(
                f"Version {version} does not extend {keyword} as {form} requires"
            )
        heading = body[0].strip().splitlines()[0] if body[0].strip() else ""
        if "countable" in heading:
            domain_class = "countable"
        elif "finite" in heading:
            domain_class = "finite"
        else:
            raise SystemExit(
                f"Version {version} heading does not class {form}: {heading!r}"
            )
        # A version extends every earlier one, so an accepted form stays supported at each later
        # version of the initial finite release; the class of each port is that version's class.
        for later in range(version, PUBLISHED_THROUGH + 1):
            body_later = [text for number, text in versioned if number == later]
            if not body_later:
                raise SystemExit(f"the specification has no Version {later} section")
            heading = body_later[0].strip().splitlines()[0] if body_later[0].strip() else ""
            if "countable" in heading:
                later_class = "countable"
            elif "finite" in heading:
                later_class = "finite"
            else:
                raise SystemExit(
                    f"Version {later} heading does not class {form}: {heading!r}"
                )
            rows.append((form, declaration, later, later_class))
    lines = [
        "module",
        "",
        "public import CasContract.Registration",
        "",
        "public section",
        "",
        "open Lean",
        "",
        "namespace CasCatalogue",
        "",
        "/-- A published input form and the category-local version that supports it. -/",
        "structure DomainEntry where",
        "  form : String",
        "  declaration : Name",
        "  version : Nat",
        "  domainClass : String",
        "  deriving Repr, DecidableEq",
        "",
        f"/-- The pinned source is {REVISION}:specs/001-sets/spec.md,",
        f"    SHA-256 {DIGEST}, read by `tools/derive_domain.py`. -/",
        "def domainEntries : Array DomainEntry := #[",
        ",\n".join(
            f'  {{ form := "{form}", declaration := "{declaration}".toName, '
            f'version := {version}, domainClass := "{domain_class}" }}'
            for form, declaration, version, domain_class in rows
        ),
        "]",
        "",
        "end CasCatalogue",
        "",
    ]
    TARGET.write_text("\n".join(lines))
    print(f"wrote {TARGET.relative_to(ROOT)}: "
          + ", ".join(f"{f}@{v} {c}" for f, _, v, c in rows))
    return 0


if __name__ == "__main__":
    sys.exit(main())
