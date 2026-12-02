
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
    @just -f ~/ai-review-ci/justfiles/lean.just -d . test-ci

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
