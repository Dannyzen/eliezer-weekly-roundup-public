# eliezer-weekly-roundup secret, PII/auth-state, beads, and automated-PR policies for shac.

_FORBIDDEN_SECRET_FILENAMES = {
    ".env": True,
    "auth.json": True,
    "authorized_keys": True,
    "credentials.json": True,
    "id_ed25519": True,
    "id_rsa": True,
    "storage_state.json": True,
}

_ALLOWED_ENV_TEMPLATES = {
    ".env.example": True,
    ".env.sample": True,
    ".env.template": True,
}

_FORBIDDEN_PII_STATE_FILENAMES = {
    ".notebooklm-sync.json": True,
    "cookies.json": True,
    "notebooklm_cookies.json": True,
    "session.json": True,
}

_BINARY_SUFFIXES = (
    ".gif",
    ".gz",
    ".ico",
    ".jpeg",
    ".jpg",
    ".m4a",
    ".mp3",
    ".mp4",
    ".ogg",
    ".otf",
    ".pdf",
    ".png",
    ".pyc",
    ".ttf",
    ".wasm",
    ".wav",
    ".webp",
    ".woff",
    ".woff2",
    ".zip",
)

_LIVE_SECRET_REGEX = (
    r"(\b" +
    "gh" + r"[pousr]_[A-Za-z0-9_]{20,}\b|\b" +
    "github" + r"_pat_[A-Za-z0-9_]{20,}\b|\b" +
    "sk" + r"-(proj-[A-Za-z0-9_-]{32,}|[A-Za-z0-9]{32,})\b|\b" +
    "xox" + r"[baprs]-[A-Za-z0-9-]{16,}\b|\b" +
    "AK" + r"IA[0-9A-Z]{16}\b|\b" +
    "AI" + r"za[0-9A-Za-z_-]{35}\b|\b" +
    "sk_live" + r"_[0-9A-Za-z]{16,}\b|" +
    "-----BEGIN " + r"(RSA |EC |OPENSSH |DSA |)PRIVATE KEY-----)"
)

_PRIVATE_DOTDIR_PATH_REGEX = r"/(Users|home)/[A-Za-z0-9._-]+/\.(hermes|notebooklm|ssh|aws|gnupg)\b"

_PROTECTED_AUTOMATED_PR_EXACT_PATHS = {
    ".github/CODEOWNERS": True,
    "AGENTS.md": True,
    "SECURITY.md": True,
    "shac.star": True,
    "shac.textproto": True,
}

def ruff_format(ctx):
    """Enforce Python formatting with `ruff format` when `check_ruff=true` (`shac fmt` capable)."""
    if ctx.vars.get("check_ruff") != "true":
        return
    for path in ctx.scm.affected_files(glob = "*.py"):
        original = str(ctx.io.read_file(path))
        res = ctx.os.exec(
            ["ruff", "format", "--no-cache", "--quiet", "--stdin-filename", path, "-"],
            stdin = original,
            raise_on_failure = False,
        ).wait()
        if res.retcode != 0:
            ctx.emit.finding(
                level = "error",
                filepath = path,
                message = "ruff format failed: %s" % (res.stderr.strip() or res.stdout.strip())[:400],
            )
        elif res.stdout != original:
            ctx.emit.finding(
                level = "error",
                filepath = path,
                message = "Python file is not formatted with ruff. Run `shac fmt --var=check_ruff=true` or `uv run ruff format`.",
                replacements = [res.stdout],
            )

def ruff_lint(ctx):
    """Enforce Python lint rules with `ruff check` when `check_ruff=true`."""
    if ctx.vars.get("check_ruff") != "true":
        return
    files = list(ctx.scm.affected_files(glob = "*.py"))
    if not files:
        return
    res = ctx.os.exec(
        ["ruff", "check", "--no-cache", "--output-format=json"] + files,
        ok_retcodes = [0, 1],
    ).wait()
    root = ctx.scm.root + "/"
    for d in json.decode(res.stdout):
        fp = d["filename"]
        if fp.startswith(root):
            fp = fp[len(root):]
        ctx.emit.finding(
            level = "error",
            filepath = fp,
            line = d["location"]["row"],
            col = d["location"]["column"],
            message = "%s (%s)" % (d["message"], d["code"]),
        )

def no_secrets_or_env_files(ctx):
    """Ensure no `.env*`, `auth.json`, browser `storage_state.json`, keys, or API tokens are tracked."""
    for path in ctx.scm.all_files(include_symlinks = True):
        base = path.rpartition("/")[2]
        is_bad_env = base.startswith(".env.") and base not in _ALLOWED_ENV_TEMPLATES
        is_db = path.endswith(".db") or path.endswith(".sqlite") or path.endswith(".sqlite3")
        if base in _FORBIDDEN_SECRET_FILENAMES or is_bad_env or is_db or path.endswith(".pem") or path.endswith(".key"):
            ctx.emit.finding(
                level = "error",
                filepath = path,
                message = "Forbidden secret, session, or credential file '%s' must never be tracked in git." % path,
            )
    for path in ctx.scm.affected_files():
        if path.startswith("checks/"):
            continue
        is_bin = False
        for ext in _BINARY_SUFFIXES:
            if path.endswith(ext):
                is_bin = True
                break
        if is_bin:
            continue
        base = path.rpartition("/")[2]
        if (
            base in _FORBIDDEN_SECRET_FILENAMES or
            (base.startswith(".env.") and base not in _ALLOWED_ENV_TEMPLATES) or
            path.endswith(".db") or
            path.endswith(".sqlite") or
            path.endswith(".sqlite3") or
            path.endswith(".pem") or
            path.endswith(".key")
        ):
            continue
        raw = str(ctx.io.read_file(path))
        for idx, line in enumerate(raw.splitlines(), 1):
            if ctx.re.match(_LIVE_SECRET_REGEX, line):
                ctx.emit.finding(
                    level = "error",
                    filepath = path,
                    line = idx,
                    message = "Potential live credential or private key material detected in '%s'." % path,
                )

def no_private_host_or_pii_leaks(ctx):
    """Block `.notebooklm-sync.json`, cookie dumps, and private operator dotdir paths in public builds."""
    for path in ctx.scm.all_files(include_symlinks = True):
        base = path.rpartition("/")[2]
        if base in _FORBIDDEN_PII_STATE_FILENAMES:
            ctx.emit.finding(
                level = "error",
                filepath = path,
                message = "Forbidden browser cookie or session state file '%s' must never be tracked." % path,
            )
    for path in ctx.scm.affected_files():
        if path.startswith("checks/"):
            continue
        is_bin = False
        for ext in _BINARY_SUFFIXES:
            if path.endswith(ext):
                is_bin = True
                break
        if is_bin:
            continue
        base = path.rpartition("/")[2]
        if base in _FORBIDDEN_PII_STATE_FILENAMES:
            continue
        raw = str(ctx.io.read_file(path))
        for idx, line in enumerate(raw.splitlines(), 1):
            if ctx.re.match(_PRIVATE_DOTDIR_PATH_REGEX, line):
                ctx.emit.finding(
                    level = "error",
                    filepath = path,
                    line = idx,
                    message = "Private operator home-directory credential/profile path leaked in '%s'." % path,
                )

def no_tracked_beads(ctx):
    """Ensure local `.beads/` issue-tracker state is never committed to git."""
    for path in ctx.scm.all_files(include_symlinks = True):
        if path.startswith(".beads/") or path.startswith(".beads.") or "/.beads/" in path:
            ctx.emit.finding(
                level = "error",
                filepath = path,
                message = "Local beads directory (.beads/) must never be tracked in git.",
            )

def no_hermes_md(ctx):
    """Forbid `HERMES.md` and `.hermes.md` so `AGENTS.md` stays canonical."""
    for path in ctx.scm.all_files(include_symlinks = True):
        base = path.rpartition("/")[2]
        if base == "HERMES.md" or base == ".hermes.md":
            ctx.emit.finding(
                level = "error",
                filepath = path,
                message = "Use canonical AGENTS.md instead of '%s'." % path,
            )

def no_unpinned_github_actions(ctx):
    """Require every external `uses:` in `.github/workflows/*.yml` to pin a 40-char commit SHA."""
    for path in ctx.scm.affected_files():
        if not path.startswith(".github/workflows/") or not (path.endswith(".yml") or path.endswith(".yaml")):
            continue
        for idx, line in enumerate(str(ctx.io.read_file(path)).splitlines(), 1):
            m = ctx.re.match(r"^\s*-?\s*uses:\s*([^\s#]+)", line)
            if not m:
                continue
            ref = m.groups[1]
            if ref.startswith("./"):
                continue
            if not ctx.re.match(r"^[^@]+@[0-9a-f]{40}$", ref):
                ctx.emit.finding(
                    level = "error",
                    filepath = path,
                    line = idx,
                    message = "GitHub Action '%s' must be pinned to a full 40-character commit SHA." % ref,
                )

def no_secrets_in_workflow_if_conditionals(ctx):
    """Forbid `secrets.*` directly inside GitHub Actions `if:` expressions."""
    for path in ctx.scm.affected_files():
        if not path.startswith(".github/workflows/") or not (path.endswith(".yml") or path.endswith(".yaml")):
            continue
        for idx, line in enumerate(str(ctx.io.read_file(path)).splitlines(), 1):
            if ctx.re.match(r"^\s*-?\s*if:\s*.*\bsecrets\.[A-Za-z_]", line):
                ctx.emit.finding(
                    level = "error",
                    filepath = path,
                    line = idx,
                    message = "GitHub Actions forbids `secrets.*` directly in `if:` conditionals; gate on `vars.*` or step `env:` instead.",
                )

def automated_pr_blast_radius(ctx):
    """Block edits to workflows, research roundups, or Starlark policies when `automated_pr=true`."""
    if ctx.vars.get("automated_pr") != "true":
        return
    for path in ctx.scm.affected_files():
        if (
            path in _PROTECTED_AUTOMATED_PR_EXACT_PATHS or
            path.startswith(".github/workflows/") or
            path.startswith("AgenticAI/") or
            path.startswith("Strategy/") or
            path.startswith("checks/") or
            path.startswith("roundups/")
        ):
            ctx.emit.finding(
                level = "error",
                filepath = path,
                message = "Automated PRs (automated_pr=true) must not modify protected workflow, research roundup, governance, or policy file '%s'." % path,
            )

def register_policy_checks():
    shac.register_check(shac.check(ruff_format, formatter = True))
    for impl in [
        ruff_lint,
        no_secrets_or_env_files,
        no_private_host_or_pii_leaks,
        no_tracked_beads,
        no_hermes_md,
        no_unpinned_github_actions,
        no_secrets_in_workflow_if_conditionals,
        automated_pr_blast_radius,
    ]:
        shac.register_check(impl)
