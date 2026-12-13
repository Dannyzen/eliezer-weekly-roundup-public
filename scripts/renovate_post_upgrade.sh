#!/usr/bin/env bash
#
# Renovate postUpgradeTask for eliezer-weekly-roundup:
# 1. Refreshes shac-src / shac-mcp-src in flake.lock when flake.nix changes.
# 2. Refreshes uv.lock when pyproject.toml updates.
# 3. Enforces shac test + diff-scoped automated_pr=true checks.

set -euo pipefail

if [[ -n "${NIX_CONFIG:-}" ]]; then
  NIX_CONFIG="$(printf '%s\nexperimental-features = nix-command flakes' "${NIX_CONFIG}")"
  export NIX_CONFIG
else
  export NIX_CONFIG="experimental-features = nix-command flakes"
fi

if ! git diff --quiet -- flake.nix; then
  nix flake update shac-src shac-mcp-src
  nix develop -c nixfmt flake.nix nix/shac.nix
fi

if ! git diff --quiet -- pyproject.toml && command -v uv >/dev/null 2>&1; then
  uv lock
fi

SHAC_OUT="$(nix build .#shac --no-link --print-out-paths)"
nix build .#shac-mcp --no-link >/dev/null
"${SHAC_OUT}/bin/shac" test
"${SHAC_OUT}/bin/shac" check --diff-base=HEAD --var=automated_pr=true
nix develop -c shac check --all --var=check_ruff=true
