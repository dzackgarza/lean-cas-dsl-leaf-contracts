from __future__ import annotations

import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[2] / "python"))

from cas_port import JsonValue, serve


def echo(arguments: JsonValue) -> JsonValue:
    return arguments


if __name__ == "__main__":
    serve("SDK immediate ℤ😀", "0", {"meth.cardinality": echo})
