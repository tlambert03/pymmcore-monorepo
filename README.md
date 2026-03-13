# pymmcore-monorepo

Personal dev monorepo for cross-package testing of pymmcore-plus packages.
Each submodule has two remotes: `origin` (personal fork) and `upstream` (org repo).

## Setup

```bash
gh repo clone pymmcore-monorepo
just init  # or just setup-remotes if submodules already cloned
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

| Command | Description |
|---------|-------------|
| `just init` | Init submodules + configure remotes (origin=fork, upstream=org) |
| `just status` | Show branch/commit for all packages |
| `just remotes` | Show fetch/push URLs |
| `just fetch` | Fetch from both remotes for all packages |
| `just sync` | Reset all packages to upstream main |
