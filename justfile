GITHUB_USER := "tlambert03"
UPSTREAM_ORG := "pymmcore-plus"

@_default:
    @just --list

# Initialize submodules and add upstream remote
init:
    git submodule update --init --recursive
    @for dir in packages/*/; do \
        name=$(basename "$dir"); \
        git -C "$dir" remote add upstream "https://github.com/{{ UPSTREAM_ORG }}/$name.git" 2>/dev/null || true; \
        echo "  $name: origin={{ GITHUB_USER }} upstream={{ UPSTREAM_ORG }}"; \
    done

# Show status of all submodules (branch, dirty, etc.)
status:
    @for dir in packages/*/; do \
        name=$(basename "$dir"); \
        branch=$(git -C "$dir" branch --show-current); \
        echo "  $name: ${branch:-detached} $(git -C "$dir" describe --always --dirty)"; \
    done

# Fetch from both remotes for all submodules
fetch: init
    @for dir in packages/*/; do \
        name=$(basename "$dir"); \
        echo "fetching $name..."; \
        git -C "$dir" fetch origin; \
        git -C "$dir" fetch upstream; \
    done

# Sync all submodules to latest upstream main
sync-main: init
    @for dir in packages/*/; do \
        name=$(basename "$dir"); \
        echo "syncing $name to upstream/main..."; \
        git -C "$dir" checkout main && git -C "$dir" pull upstream main; \
    done
