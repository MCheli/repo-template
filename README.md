# <name>

<!-- One paragraph: what this is and who it's for. -->

## Setup

```bash
make setup   # install everything (uv sync and/or pnpm install)
make test    # run the tests (uv run pytest and/or pnpm test)
```

## Run it

```bash
# run commands
```

## Tooling standard

- **Python uses uv**: `pyproject.toml` (dependencies, plus a `dev` dependency group for
  test and lint tools), a committed `uv.lock`, and `.python-version` with the exact Python
  the image and CI use. Install with `uv sync`; run tools with `uv run ...`. No
  `requirements.txt`.
- **Node uses pnpm**: `"packageManager": "pnpm@10.x.y"` (exact) in `package.json`, a
  committed `pnpm-lock.yaml`, and `.nvmrc` with the exact Node the image uses. Install with
  `pnpm install`; no `package-lock.json`.
- **Current majors, never versions from memory**: Never create a project or write a
  dependency version from memory. Scaffold with the framework's official create command at
  @latest (e.g. `pnpm create nuxt@latest`), add packages with `pnpm add <pkg>` / `uv add <pkg>`
  without a version, and when a version must be written, look it up first at the source
  (`pnpm view <pkg> version`, `uv pip index versions <pkg>` or
  https://pypi.org/pypi/<pkg>/json, the framework's current docs) and say where it came from.
  If an existing project is behind a major, say so and plan the migration.
- **One command**: `make setup` and `make test` (the template's `Makefile` picks uv and/or
  pnpm from the lockfiles present). CI's `test` job does the same and switches on by itself
  once `uv.lock` or `pnpm-lock.yaml` is committed.

## Security scans

`.github/workflows/security.yml` runs the shared MCheli scans
([details](https://github.com/MCheli/.github#security-scans)) on every PR and push to main:

- `security / secrets`: gitleaks over the PR's commits; fails on any secret, plain passwords
  included (htpasswd lines, `user:pass@` URLs, basic-auth headers, password assignments).
- `security / deps`: OSV-Scanner over the lockfiles; fails only on HIGH/CRITICAL the PR adds.
- `security / sast`: Semgrep CE; fails only on new ERROR findings.
- `security / majors`: report only, never fails a PR and isn't required: a dependency the PR
  adds at a range that excludes its latest major gets a warning annotation and a row in the
  job summary (exemptions with a reason: `.majors-allow`).

Weekly (Saturday, UTC) and on manual dispatch it scans the whole history, checks with TruffleHog
which leaked keys are still live, and scans the published images. False positives: a
`gitleaks:allow` / `nosemgrep: <rule>` comment on the line, or the fingerprint in
`.gitleaksignore` with a comment saying why.

Copilot code review stays off here (only RigReady uses it; repo standard).

## Starting from this template

1. **Use this template** on GitHub, then clone.
2. Replace `<name>`, set up the project per the tooling standard above (scaffold with the
   framework's create command at `@latest`, add packages with `pnpm add` / `uv add`, and run
   `python3 <MCheli/.github clone>/scripts/check-majors.py report` before the first PR: it
   should list nothing behind), uncomment the Dependabot ecosystems you use in
   `.github/dependabot.yml` (`uv`, `npm`, `docker`), and check the `test` job in
   `.github/workflows/ci.yml` runs your tests (uncomment the `image`/`release` jobs for a
   container app). For a container app also list its published
   image under `images:` in `.github/workflows/security.yml` (e.g. `ghcr.io/mcheli/<name>:latest`,
   plus `packages: read` in its `permissions`), so the weekly scan checks it.
3. Add the repo to [MCheli/.github](https://github.com/MCheli/.github) `standard.json`
   (with `test`, and `image` if used, as required checks) and run
   `python3 scripts/repo-standard.py apply --repo <name>` there: squash-only merges,
   Dependabot, secret scanning, CodeQL and the `main-standard` ruleset (PRs only, signed commits,
   and the four `security / ...` checks required, since the caller is already on main).
