GITHUB_USER := "tlambert03"
UPSTREAM_ORG := "pymmcore-plus"

@_default:
    @just --list

# Configure remotes: origin=fork, upstream=org
setup-remotes:
    @for dir in packages/*/; do \
        name=$(basename "$dir"); \
        git -C "$dir" remote set-url origin "https://github.com/{{ GITHUB_USER }}/$name.git" 2>/dev/null \
            || git -C "$dir" remote add origin "https://github.com/{{ GITHUB_USER }}/$name.git"; \
        git -C "$dir" remote set-url upstream "https://github.com/{{ UPSTREAM_ORG }}/$name.git" 2>/dev/null \
            || git -C "$dir" remote add upstream "https://github.com/{{ UPSTREAM_ORG }}/$name.git"; \
        echo "  $name: origin={{ GITHUB_USER }} upstream={{ UPSTREAM_ORG }}"; \
    done

# Initialize submodules and configure remotes
init:
    git submodule update --init --recursive
    @for dir in packages/*/; do \
        name=$(basename "$dir"); \
        git -C "$dir" remote rename origin upstream 2>/dev/null || true; \
        git -C "$dir" remote add origin "https://github.com/{{ GITHUB_USER }}/$name.git" 2>/dev/null || true; \
        echo "  $name: origin={{ GITHUB_USER }} upstream={{ UPSTREAM_ORG }}"; \
    done

# Show remotes for all submodules
remotes:
    @for dir in packages/*/; do \
        name=$(basename "$dir"); \
        echo "=== $name ==="; \
        git -C "$dir" remote -v; \
        echo; \
    done

# Show status of all submodules (branch, dirty, etc.)
status:
    @for dir in packages/*/; do \
        name=$(basename "$dir"); \
        branch=$(git -C "$dir" branch --show-current); \
        echo "  $name: ${branch:-detached} $(git -C "$dir" describe --always --dirty)"; \
    done

# Fetch from both remotes for all submodules
fetch:
    @for dir in packages/*/; do \
        name=$(basename "$dir"); \
        echo "fetching $name..."; \
        git -C "$dir" fetch origin; \
        git -C "$dir" fetch upstream; \
    done

# Sync all submodules to latest upstream main
sync:
    @for dir in packages/*/; do \
        name=$(basename "$dir"); \
        echo "syncing $name to upstream/main..."; \
        git -C "$dir" checkout main && git -C "$dir" pull upstream main; \
    done
