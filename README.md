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
- **One command**: `make setup` and `make test` (the template's `Makefile` picks uv and/or
  pnpm from the lockfiles present). CI's `test` job does the same and switches on by itself
  once `uv.lock` or `pnpm-lock.yaml` is committed.

## Starting from this template

1. **Use this template** on GitHub, then clone.
2. Replace `<name>`, set up the project per the tooling standard above, uncomment the
   Dependabot ecosystems you use in `.github/dependabot.yml` (`uv`, `npm`, `docker`), and check
   the `test` job in `.github/workflows/ci.yml` runs your tests (uncomment the
   `image`/`release` jobs for a container app).
3. Add the repo to [MCheli/.github](https://github.com/MCheli/.github) `standard.json`
   (with `test`, and `image` if used, as required checks) and run
   `python3 scripts/repo-standard.py apply --repo <name>` there: squash-only merges,
   Dependabot, secret scanning, CodeQL and the `main-standard` ruleset (PRs only, signed commits).
