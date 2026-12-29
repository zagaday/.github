#!/usr/bin/env bash
# Points this clone at the hooks in .githooks/. Run once after cloning.
# The pre-push hook runs scripts/check.sh, so nothing is pushed without its checks.
set -euo pipefail

cd "$(git rev-parse --show-toplevel)"
git config core.hooksPath .githooks
chmod +x .githooks/* scripts/*.sh
echo "Hooks installed: $(git config core.hooksPath)"
