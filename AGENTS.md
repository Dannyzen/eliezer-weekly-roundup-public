# AGENTS.md — Agentic Engineering Guide for `eliezer-weekly-roundup`

> **Authority Invariant:** The agent may change its working environment. It may never change the authority governing that environment.

This file is the canonical instruction contract for agents operating in `eliezer-weekly-roundup`. (`HERMES.md` and `.hermes.md` are forbidden by `checks/policy.star`.)

## 1. Repository Map

- `roundups/`, `AgenticAI/`, `Strategy/` — Evidence-backed daily research analyses, Wednesday deep dives, Friday syntheses, and generated audio overviews.
- `src/eliezer_weekly_roundup/` — NotebookLM roundup podcast synchronization CLI (`cli.py`, `report_podcast.py`, `podcast_hook.py`).
- `tests/` — Unit tests and 24 Gherkin/BDD `.feature` specifications (`pytest-bdd`).
- `checks/policy.star` & `checks/policy_test.star` — Hermetic `shac` Starlark secret, PII/session-state, beads, and supply-chain checks with `testing.run(...)` unit tests.

## 2. Hard Invariants (Zero Secret / PII Leakage)

1. **Zero Secrets, Browser Session State, Private Dotdir Paths, or `.beads/` in Git:**
   - Never commit `.env*` secrets, `auth.json`, Playwright `storage_state.json`, `cookies.json`, `*.pem` / `*.key`, SQLite DBs, live API tokens, operator home-directory credential paths (`~/.hermes`, `~/.notebooklm`, `~/.ssh`, `~/.aws`), or `.beads/`.
   - Before publishing curated content to `eliezer-weekly-roundup-public`, ensure internal sync state (`.notebooklm-sync.json`) and private operator paths are stripped.
2. **Quality & Supply-Chain Gates:**
   - Every change must pass `uv run ruff check .`, `uv run ruff format --check .`, `uv run pytest -q`, `shac test`, and `shac check --all --var=check_ruff=true`.
   - Every GitHub Action in `.github/workflows/*.yml` must pin a full 40-character commit SHA with zero `secrets.*` in `if:` conditionals.
   - Automated dependency PRs (`renovate/*`, `auto/*`, `dependabot/*`) are restricted by `automated_pr=true` from modifying research notes (`roundups/*`, `AgenticAI/*`, `Strategy/*`), workflows, `AGENTS.md`, or Starlark policies.

## 3. Verification Gate

```bash
uv run ruff check .
uv run ruff format --check .
uv run pytest -q
shac test
shac check --all --var=check_ruff=true
```

<!-- BEGIN SHAC_RUNTIME_MAP -->

## Runtime Capability Map

- **Minimum `shac` version (`shac.textproto`):** `0.1.67` (`allow_network: false`)
- **Declared runtime `vars`:** `automated_pr`, `check_ruff`
- **Passthrough environment:** `NIX_STORE`
- **Registered Starlark checks:** 9 total (9 unit-tested in `checks/*_test.star`)

| Check | Source | Tested | Summary |
| --- | --- | --- | --- |
| `ruff_format` | `checks/policy.star` | yes | Enforce Python formatting with `ruff format` when `check_ruff=true` (`shac fmt` capable). |
| `ruff_lint` | `checks/policy.star` | yes | Enforce Python lint rules with `ruff check` when `check_ruff=true`. |
| `no_secrets_or_env_files` | `checks/policy.star` | yes | Ensure no `.env*`, `auth.json`, browser `storage_state.json`, keys, or API tokens are tracked. |
| `no_private_host_or_pii_leaks` | `checks/policy.star` | yes | Block browser cookie dumps and operator home-directory dotdir paths before publication. |
| `no_tracked_beads` | `checks/policy.star` | yes | Ensure local `.beads/` issue-tracker state is never committed to git. |
| `no_hermes_md` | `checks/policy.star` | yes | Forbid `HERMES.md` and `.hermes.md` so `AGENTS.md` stays canonical. |
| `no_unpinned_github_actions` | `checks/policy.star` | yes | Require every external `uses:` in `.github/workflows/*.yml` to pin a 40-char commit SHA. |
| `no_secrets_in_workflow_if_conditionals` | `checks/policy.star` | yes | Forbid `secrets.*` directly inside GitHub Actions `if:` expressions. |
| `automated_pr_blast_radius` | `checks/policy.star` | yes | Block edits to workflows, research roundups, or Starlark policies when `automated_pr=true`. |

<!-- END SHAC_RUNTIME_MAP -->
