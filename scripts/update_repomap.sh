#!/usr/bin/env bash
# Строит компактные карты кода: сводную по воркспейсу и по каждому репозиторию.
set -euo pipefail

WORKSPACE="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
ROOT="$(dirname "$WORKSPACE")"
OUT="$WORKSPACE/.opencode/state/REPO_MAP.md"
REPOS=(spc-core spc-attribute spc-rl-design)

# Сигнатуры Python/R и разделы LaTeX из каталога $1.
collect_signatures() {
    local dir="$1"
    if [[ -d "$dir/src" ]]; then
        rg -n --sort path --no-heading "^(def |class |[a-zA-Z0-9_.]+ <- function)" \
            "$dir/src" --glob '!*.egg-info/**' 2>/dev/null | sed "s|^$ROOT/||" || true
    fi
}

collect_latex() {
    local dir="$1"
    if [[ -d "$dir/paper" ]]; then
        rg -n --sort path --no-heading "\\\\(section|subsection|label)\{" \
            "$dir/paper" 2>/dev/null | sed "s|^$ROOT/||" || true
    fi
}

build_workspace_map() {
    mkdir -p -- "$WORKSPACE/.opencode/state"
    {
        echo "# Auto-generated Repo Map"
        echo
        echo "Сводная карта воркспейса. Подробности по репозиториям —"
        echo "в \`<repo>/.opencode/state/REPO_MAP.md\`."
        echo
        for repo in "${REPOS[@]}"; do
            [[ -d "$ROOT/$repo/src" ]] || continue
            echo "## $repo"
            echo
            echo "### Python & R Signatures"
            echo '```'
            collect_signatures "$ROOT/$repo"
            echo '```'
            local latex
            latex="$(collect_latex "$ROOT/$repo")"
            if [[ -n "$latex" ]]; then
                echo
                echo "### LaTeX Sections & Labels"
                echo '```'
                echo "$latex"
                echo '```'
            fi
            echo
        done
    } >"$OUT"
    echo "REPO_MAP обновлён: $OUT"
}

build_repo_map() {
    local repo="$1"
    local dir="$ROOT/$repo"
    local out="$dir/.opencode/state/REPO_MAP.md"
    [[ -d "$dir/src" ]] || return 0
    mkdir -p -- "$(dirname -- "$out")"
    {
        echo "# Auto-generated Repo Map: $repo"
        echo
        echo "## Python & R Signatures"
        echo '```'
        collect_signatures "$dir"
        echo '```'
        local latex
        latex="$(collect_latex "$dir")"
        if [[ -n "$latex" ]]; then
            echo
            echo "## LaTeX Sections & Labels"
            echo '```'
            echo "$latex"
            echo '```'
        fi
    } >"$out"
    echo "REPO_MAP обновлён: $out"
}

build_workspace_map
for repo in "${REPOS[@]}"; do
    build_repo_map "$repo"
done
