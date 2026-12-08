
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

[doc("Regenerate the published ports and the category-local version domains.")]
generate-publication:
    python3 tools/derive_domain.py
    lake env lean tools/generate_publication.lean

[doc("Prepare the contract's focused test loop: the Python dev environment and the peer.")]
setup:
    #!/usr/bin/env bash
    set -euo pipefail
    uv sync --frozen
    lake build cas-peer

[doc("Run the tier-1 contract tests through the real peer.")]
test:
    #!/usr/bin/env bash
    set -euo pipefail
    uv run --frozen --no-sync pytest tests/contract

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
