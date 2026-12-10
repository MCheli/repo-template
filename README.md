# <name>

<!-- One paragraph: what this is and who it's for. -->

## Run it

```bash
# install / run / test commands
```

## Starting from this template

1. **Use this template** on GitHub, then clone.
2. Replace `<name>`, uncomment the Dependabot ecosystems you use in `.github/dependabot.yml`,
   and fill in the `test` job in `.github/workflows/ci.yml` (uncomment the `image`/`release`
   jobs for a container app).
3. Add the repo to [MCheli/.github](https://github.com/MCheli/.github) `standard.json`
   (with `test`, and `image` if used, as required checks) and run
   `python3 scripts/repo-standard.py apply --repo <name>` there: squash-only merges,
   Dependabot, secret scanning, CodeQL and the `main-standard` ruleset (PRs only, signed commits).
