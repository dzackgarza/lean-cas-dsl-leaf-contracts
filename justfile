
[private]
default:
    @just --list

[private]
test-commit:
    @just -f ~/ai-review-ci/justfiles/lean.just -d . test-commit

[private]
test-push:
    @just -f ~/ai-review-ci/justfiles/lean.just -d . test-push

[private]
test-ci:
    @QC_ENFORCEMENT="${QC_ENFORCEMENT:-correctness}" just -f ~/ai-review-ci/justfiles/lean.just -d . test-ci

[doc("Regenerate the category-local version domains from the pinned source.")]
[private]
generate-domains:
    python3 tools/derive_domain.py

[doc("Prepare the contract's focused test loop: the Python dev environment and the peer.")]
[private]
setup:
    #!/usr/bin/env bash
    set -euo pipefail
    uv sync --frozen
    lake build cas-peer

[doc("Run the tier-1 contract tests through the real peer.")]
[private]
test:
    #!/usr/bin/env bash
    set -euo pipefail
    uv run --frozen --no-sync pytest tests/contract

[private]
_prepare-python:
    @uv sync --frozen

[doc("Run the tests of one Python file or just its exact CASE.")]
test-file file case="":
    #!/usr/bin/env bash
    set -eu
    file={{ quote(file) }} name={{ quote(case) }}
    [[ -f "$file" && -s "$file" ]] || { echo "test-file: $file is missing or empty" >&2; exit 2; }
    [[ "$(realpath -s -- "$file")" == "$(pwd -P)/tests/"*.py && "$(realpath -e -- "$file")" == "$(pwd -P)/tests/"*.py ]] || {
        echo "test-file: no check for $file" >&2
        exit 2
    }
    exec .venv/bin/python "$HOME/ai-review-ci/scripts/test-focus.py" --runner pytest --python .venv/bin/python \
        --file "$file" ${name:+--case "$name"}

[private]
_lean-axiom-audit:
    @lake build AxiomAudit

[private]
export-api *args:
    @python3 tools/export_api.py {{args}}

[doc("Install or refresh the OpenMath OS worker tools.")]
[private]
setup-openmath-os:
    #!/usr/bin/env bash
    set -euo pipefail
    if [[ ! -e "$HOME/ai/.git" ]]; then
        git clone --depth 1 --single-branch --branch main https://github.com/dzackgarza/ai.git "$HOME/ai"
    else
        git -C "$HOME/ai" pull --ff-only
    fi
    REPO="$HOME/ai" just -f "$HOME/ai/justfile" setup-openmath-os
