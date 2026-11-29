
default:
    @just --list

test-commit:
    @just -f ~/ai-review-ci/justfiles/lean.just -d . test-commit

test-push:
    @just -f ~/ai-review-ci/justfiles/lean.just -d . test-push

test-ci:
    @just -f ~/ai-review-ci/justfiles/lean.just -d . test-ci

[private]
_lean-axiom-audit:
    @lake build AxiomAudit

export-api *args:
    @python3 tools/export_api.py {{args}}
