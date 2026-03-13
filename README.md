# pymmcore-monorepo

Personal dev monorepo for cross-package testing of pymmcore-plus packages.
Each submodule has two remotes: `origin` (personal fork) and `upstream` (org repo).

## Setup

```bash
gh repo clone pymmcore-monorepo
just init
```

## Workflow

```bash
cd packages/pymmcore-plus
git checkout -b my-branch
# ... edit, test with `uv run pytest` from monorepo root ...
git push -u origin HEAD
# open PR from fork to upstream
```

## Useful commands

run `just` to see all available commands.
