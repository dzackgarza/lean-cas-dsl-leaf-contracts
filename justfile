default:
    @just --list

setup:
    #!/usr/bin/env bash
    set -euo pipefail
    if [[ ! -f /.dockerenv ]]; then
      exec env DOCKER_HOST="${DOCKER_HOST:-unix:///run/user/$(id -u)/docker.sock}" "$HOME/bin/docker" exec -i -w "{{justfile_directory()}}" sage-research just setup
    fi
    uv sync --frozen
    lake build cas-peer

test:
    #!/usr/bin/env bash
    set -euo pipefail
    if [[ ! -f /.dockerenv ]]; then
      exec env DOCKER_HOST="${DOCKER_HOST:-unix:///run/user/$(id -u)/docker.sock}" "$HOME/bin/docker" exec -i -w "{{justfile_directory()}}" sage-research just test
    fi
    uv run --frozen --no-sync pytest tests/contract

test-commit:
    @just -f ~/ai-review-ci/justfiles/lean.just -d . test-commit

test-push:
    @just -f ~/ai-review-ci/justfiles/lean.just -d . test-push
    @just test

test-ci:
    @just -f ~/ai-review-ci/justfiles/lean.just -d . test-ci

[private]
_lean-axiom-audit:
    @lake build AxiomAudit

export-api kernel:
    @python3 tools/export_api.py "{{kernel}}"
