#!/usr/bin/env bash
# Управление git worktree: один агент — один worktree.
set -euo pipefail

DEFAULT_WORKTREE_DIR=".lane/trees"
REPO=""
MODE=""
BRANCH=""
BASE=""
REMOVE_FORCE=0

log_info() { printf '==> %s\n' "$*"; }
log_ok() { printf 'OK: %s\n' "$*"; }
log_warn() { printf 'WARN: %s\n' "$*" >&2; }
die() {
    printf 'ERROR: %s\n' "$*" >&2
    exit 1
}

usage() {
    cat <<'EOF'
Управление git worktree для параллельных задач.

Использование: scripts/worktree.sh [--repo <путь>] <команда> [аргументы]

Команды:
  new <branch> [--base <ref>]    Создать ветку и worktree от <ref> (по умолчанию HEAD)
  list                           Показать существующие worktree
  merge <branch> [--base <ref>]  Ребейз на актуальный base, проверки и fast-forward merge
  remove <branch> [--force]      Удалить worktree ветки
  -h, --help                     Показать эту справку

Опции:
  --repo <путь>  Целевой репозиторий (по умолчанию корень текущего git-репозитория)

Worktree создаются в .lane/trees/<branch> (или в worktree.directory из
opencode.jsonc целевого репозитория). Каталог worktree добавляется в .gitignore.
EOF
}

while [[ $# -gt 0 ]]; do
    case "$1" in
        new|list|merge|remove)
            [[ -z "$MODE" ]] || die "Укажите одну команду."
            MODE="$1"
            shift
            ;;
        --repo)
            [[ $# -ge 2 ]] || die "После --repo нужен путь."
            REPO="$2"
            shift 2
            ;;
        --base)
            [[ $# -ge 2 ]] || die "После --base нужен ref."
            BASE="$2"
            shift 2
            ;;
        --force)
            REMOVE_FORCE=1
            shift
            ;;
        -h|--help)
            usage
            exit 0
            ;;
        -*)
            die "Неизвестный аргумент: $1 (см. --help)"
            ;;
        *)
            [[ -z "$BRANCH" ]] || die "Указано больше одного аргумента."
            BRANCH="$1"
            shift
            ;;
    esac
done

[[ -n "$MODE" ]] || {
    usage
    exit 1
}

command -v git >/dev/null 2>&1 || die "Не найдена команда 'git'."

if [[ -z "$REPO" ]]; then
    REPO="$(git rev-parse --show-toplevel 2>/dev/null)" || die "Текущий каталог не git-репозиторий."
fi
[[ -d "$REPO" ]] || die "Нет каталога репозитория: $REPO"
REPO="$(cd -- "$REPO" && git rev-parse --show-toplevel 2>/dev/null)" || die "Не git-репозиторий: $REPO"

worktree_dir() {
    local configured=""
    local config_file
    for config_file in "$REPO/opencode.jsonc" "$REPO/.opencode/opencode.jsonc"; do
        [[ -f "$config_file" ]] || continue
        if command -v jq >/dev/null 2>&1; then
            configured="$(grep -v '^[[:space:]]*//' "$config_file" |
                jq -r '.worktree.directory // empty' 2>/dev/null || true)"
        else
            configured="$(sed -n 's/.*"directory"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p' "$config_file" | head -n 1)"
        fi
        [[ -n "$configured" ]] && break
    done
    if [[ -n "$configured" ]]; then
        if [[ "$configured" == /* ]]; then
            printf '%s\n' "$configured"
        else
            printf '%s\n' "$REPO/$configured"
        fi
    else
        printf '%s\n' "$REPO/$DEFAULT_WORKTREE_DIR"
    fi
}

ensure_gitignore() {
    local dir="$1"
    local rel
    rel="${dir#"$REPO"/}"
    rel="${rel%%/}"

    local gitignore="$REPO/.gitignore"
    if [[ -f "$gitignore" ]] && grep -qxF "$rel/" "$gitignore"; then
        return 0
    fi

    printf '%s/\n' "$rel" >>"$gitignore"
    log_warn "В .gitignore добавлен каталог worktree: $rel/"
}

branch_worktree_path() {
    local branch="$1"
    local dir
    dir="$(worktree_dir)"
    printf '%s/%s\n' "$dir" "${branch//\//-}"
}

default_base_ref() {
    if [[ -n "$BASE" ]]; then
        printf '%s\n' "$BASE"
    elif git -C "$REPO" show-ref --verify --quiet refs/heads/main; then
        printf 'main\n'
    else
        printf 'master\n'
    fi
}

run_checks() {
    if [[ -x "$REPO/scripts/check.sh" ]]; then
        log_info "Проверки проекта: scripts/check.sh"
        "$REPO/scripts/check.sh"
        return 0
    fi
    if [[ -f "$REPO/Makefile" ]] && grep -q '^check:' "$REPO/Makefile"; then
        log_info "Проверки проекта: make check"
        make -C "$REPO" check
        return 0
    fi
    log_warn "Проверки проекта не найдены — пропуск."
}

cmd_new() {
    [[ -n "$BRANCH" ]] || die "Укажите имя ветки: scripts/worktree.sh new <branch>"
    local dir path
    dir="$(worktree_dir)"
    path="$(branch_worktree_path "$BRANCH")"

    ensure_gitignore "$dir"
    mkdir -p -- "$dir"

    if [[ -e "$path" ]]; then
        die "Каталог worktree уже существует: $path"
    fi

    local base_ref="${BASE:-HEAD}"
    git -C "$REPO" worktree add -b "$BRANCH" "$path" "$base_ref"
    log_ok "Создан worktree: $path (ветка $BRANCH от $base_ref)"
    log_info "Работайте только в $path; зависимости и .env поднимите отдельно."
}

cmd_list() {
    git -C "$REPO" worktree list
}

cmd_merge() {
    [[ -n "$BRANCH" ]] || die "Укажите имя ветки: scripts/worktree.sh merge <branch>"
    local base_ref path
    base_ref="$(default_base_ref)"
    path="$(branch_worktree_path "$BRANCH")"
    [[ -d "$path" ]] || die "Worktree ветки не найден: $path"

    log_info "Ребейз $BRANCH на $base_ref"
    git -C "$path" rebase "$base_ref" || die "Ребейз не удался; разрешите конфликты вручную."

    run_checks || die "Проверки не прошли; слияние остановлено."

    git -C "$REPO" merge --ff-only "$BRANCH"
    log_ok "Ветка $BRANCH влита в $base_ref."
}

cmd_remove() {
    [[ -n "$BRANCH" ]] || die "Укажите имя ветки: scripts/worktree.sh remove <branch>"
    local path
    path="$(branch_worktree_path "$BRANCH")"

    if [[ "$REMOVE_FORCE" -eq 1 ]]; then
        git -C "$REPO" worktree remove --force "$path"
    else
        git -C "$REPO" worktree remove "$path"
    fi
    log_ok "Worktree удалён: $path"
}

case "$MODE" in
    new) cmd_new ;;
    list) cmd_list ;;
    merge) cmd_merge ;;
    remove) cmd_remove ;;
esac
