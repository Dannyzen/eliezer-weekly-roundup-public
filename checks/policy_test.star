# Unit tests for eliezer-weekly-roundup shac checks (`shac test`).

load(
    "//checks/policy.star",
    "automated_pr_blast_radius",
    "no_hermes_md",
    "no_private_host_or_pii_leaks",
    "no_secrets_in_workflow_if_conditionals",
    "no_secrets_or_env_files",
    "no_tracked_beads",
    "no_unpinned_github_actions",
    "ruff_format",
    "ruff_lint",
)

def test_ruff_format():
    skipped = testing.run(ruff_format, files = {"src/a.py": "x=1\n"})
    asserts.eq(skipped.findings, ())

    fixed = testing.run(
        ruff_format,
        files = {"src/a.py": "x=1\n"},
        vars = {"check_ruff": "true"},
        exec_mocks = [
            testing.exec_mock(
                cmd = ["ruff", "format", "--no-cache", "--quiet", "--stdin-filename", "src/a.py", "-"],
                stdout = "x = 1\n",
            ),
        ],
    )
    asserts.eq(fixed.files["src/a.py"], "x = 1\n")

def test_ruff_lint():
    skipped = testing.run(ruff_lint, files = {"src/a.py": "import os\n"})
    asserts.eq(skipped.findings, ())

    out = json.encode([{
        "code": "F401",
        "message": "`os` imported but unused",
        "filename": "src/a.py",
        "location": {"row": 1, "column": 8},
    }])
    flagged = testing.run(
        ruff_lint,
        files = {"src/a.py": "import os\n"},
        vars = {"check_ruff": "true"},
        exec_mocks = [
            testing.exec_mock(
                cmd = ["ruff", "check", "--no-cache", "--output-format=json", "src/a.py"],
                retcode = 1,
                stdout = out,
            ),
        ],
    )
    asserts.eq(len(flagged.findings), 1)

def test_no_secrets_or_env_files():
    bad = testing.run(no_secrets_or_env_files, files = {
        ".env": "SECRET=1\n",
        ".env.production": "SECRET=2\n",
        "auth.json": "{}\n",
        "storage_state.json": "{}\n",
        "keys/priv.pem": "pem\n",
    })
    asserts.eq(len(bad.findings), 5)

    tok = "gh" + "p_" + ("b" * 30)
    bad_tok = testing.run(no_secrets_or_env_files, files = {
        "roundups/2026-12-12.md": "leaked " + tok + "\n",
    })
    asserts.eq(len(bad_tok.findings), 1)

    good = testing.run(no_secrets_or_env_files, files = {
        ".env.example": "NOTEBOOKLM_PROFILE=\n",
        "roundups/2026-12-12.md": "# Daily Roundup: task-specific-global-policy benchmark\n",
    })
    asserts.eq(good.findings, ())

def test_no_private_host_or_pii_leaks():
    bad = testing.run(no_private_host_or_pii_leaks, files = {
        ".notebooklm-sync.json": "{}\n",
        "roundups/2026-12-12.md": "Loaded from /home/operator/.notebooklm/cookies\n",
        "cookies.json": "[]\n",
    })
    asserts.eq(len(bad.findings), 3)

    good = testing.run(no_private_host_or_pii_leaks, files = {
        "roundups/2026-12-12.md": "# Evidence-backed agentic control plane\n",
    })
    asserts.eq(good.findings, ())

def test_no_tracked_beads():
    bad = testing.run(no_tracked_beads, files = {".beads/issues.jsonl": "{}\n"})
    asserts.eq(len(bad.findings), 1)

    good = testing.run(no_tracked_beads, files = {"README.md": "# Roundup\n"})
    asserts.eq(good.findings, ())

def test_no_hermes_md():
    bad = testing.run(no_hermes_md, files = {"HERMES.md": "# bad\n"})
    asserts.eq(len(bad.findings), 1)

    good = testing.run(no_hermes_md, files = {"AGENTS.md": "# ok\n"})
    asserts.eq(good.findings, ())

def test_no_unpinned_github_actions():
    bad = testing.run(no_unpinned_github_actions, files = {
        ".github/workflows/ci.yml": "steps:\n  - uses: actions/checkout@v4\n",
    })
    asserts.eq(len(bad.findings), 1)

    good = testing.run(no_unpinned_github_actions, files = {
        ".github/workflows/ci.yml": "steps:\n  - uses: actions/checkout@3d3c42e5aac5ba805825da76410c181273ba90b1\n",
    })
    asserts.eq(good.findings, ())

def test_no_secrets_in_workflow_if_conditionals():
    bad = testing.run(no_secrets_in_workflow_if_conditionals, files = {
        ".github/workflows/renovate.yml": "steps:\n  - if: secrets.RENOVATE_TOKEN != ''\n",
    })
    asserts.eq(len(bad.findings), 1)

    good = testing.run(no_secrets_in_workflow_if_conditionals, files = {
        ".github/workflows/renovate.yml": "steps:\n  - if: vars.UPDATER_APP_ID != ''\n",
    })
    asserts.eq(good.findings, ())

def test_automated_pr_blast_radius():
    blocked = testing.run(
        automated_pr_blast_radius,
        files = {
            ".github/workflows/ci.yml": "name: CI\n",
            "AGENTS.md": "# edited\n",
            "AgenticAI/2026-12-11/reasoning.md": "# edited\n",
            "Strategy/2026-12-11/sovereignty.md": "# edited\n",
            "checks/policy.star": "# edited\n",
            "roundups/2026-12-11.md": "# edited\n",
            "uv.lock": "version = 1\n",
        },
        vars = {"automated_pr": "true"},
    )
    asserts.eq(
        sorted([f.filepath for f in blocked.findings]),
        [
            ".github/workflows/ci.yml",
            "AGENTS.md",
            "AgenticAI/2026-12-11/reasoning.md",
            "Strategy/2026-12-11/sovereignty.md",
            "checks/policy.star",
            "roundups/2026-12-11.md",
        ],
    )

    allowed = testing.run(
        automated_pr_blast_radius,
        files = {"pyproject.toml": "[project]\n", "uv.lock": "version = 1\n"},
        vars = {"automated_pr": "true"},
    )
    asserts.eq(allowed.findings, ())
