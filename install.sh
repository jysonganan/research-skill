#!/bin/sh
set -eu

usage() {
    echo "Usage: sh install.sh {codex|claude|opencode|all}"
}

case "${1:-}" in
    -h|--help) usage; exit 0 ;;
    codex|claude|opencode|all) ;;
    *) usage >&2; exit 2 ;;
esac
if [ "$#" -ne 1 ]; then
    usage >&2
    exit 2
fi

root=$(CDPATH= cd -P "$(dirname "$0")" && pwd)
skill=paper-deep-dive
: "${HOME:?Set HOME to your user directory}"

install_skill() {
    source_dir=$1/$skill
    parent=$2
    target=$parent/$skill
    if [ ! -f "$source_dir/SKILL.md" ]; then
        echo "Missing $source_dir/SKILL.md" >&2
        exit 1
    fi
    if [ -L "$target" ] && [ "$(readlink "$target")" = "$source_dir" ]; then
        echo "Already linked: $target"
        return
    fi
    if [ -e "$target" ] || [ -L "$target" ]; then
        echo "Existing path preserved: $target" >&2
        exit 1
    fi
    mkdir -p "$parent"
    ln -s "$source_dir" "$parent/"
    echo "Linked $target to $source_dir"
}

case "$1" in
    codex) install_skill "$root/.agents/skills" "$HOME/.agents/skills" ;;
    claude) install_skill "$root/.claude/skills" "$HOME/.claude/skills" ;;
    opencode) install_skill "$root/.agents/skills" "${XDG_CONFIG_HOME:-$HOME/.config}/opencode/skills" ;;
    all)
        install_skill "$root/.agents/skills" "$HOME/.agents/skills"
        install_skill "$root/.claude/skills" "$HOME/.claude/skills"
        # OpenCode also discovers both of these shared locations.
        ;;
esac
