#!/usr/bin/env sh
# Installs the Tintero skills into the folder an agent reads skills from.
#
#   ./install.sh claude              ~/.claude/skills (every project)
#   ./install.sh claude --project .  ./.claude/skills (this project only)
#   ./install.sh codex               ~/.codex/skills
#   ./install.sh cursor --project .  ./.cursor/skills
#   ./install.sh --dir PATH          any folder
#
# Options:
#   --link          symlink instead of copy, so `git pull` updates them
#   --experimental  also install the skills in experimental/
#   --uninstall     remove the skills this script installs from that folder
#
# For Claude Code the plugin is simpler (see README.md):
#   /plugin marketplace add fnadalrod/tintero-skills
#   /plugin install tintero-skills@tintero
set -eu

ROOT=$(cd "$(dirname "$0")" && pwd)
agent=""
project=""
target=""
link=0
experimental=0
uninstall=0

usage() {
  sed -n '2,17p' "$0" | sed 's/^# \{0,1\}//'
  exit "${1:-0}"
}

while [ $# -gt 0 ]; do
  case "$1" in
    claude|codex|cursor) agent=$1 ;;
    --project) project=${2:?--project needs a folder}; shift ;;
    --dir) target=${2:?--dir needs a folder}; shift ;;
    --link) link=1 ;;
    --experimental) experimental=1 ;;
    --uninstall) uninstall=1 ;;
    -h|--help) usage 0 ;;
    *) echo "Unknown option: $1" >&2; usage 1 ;;
  esac
  shift
done

if [ -z "$target" ]; then
  case "$agent" in
    claude) base=.claude ;;
    codex) base=.codex ;;
    cursor) base=.cursor ;;
    *) echo "Say which agent (claude, codex, cursor) or give --dir." >&2; usage 1 ;;
  esac
  if [ -n "$project" ]; then
    target="$project/$base/skills"
  else
    target="$HOME/$base/skills"
  fi
fi

sources="$ROOT/skills"
if [ "$experimental" -eq 1 ]; then
  sources="$sources $ROOT/experimental"
fi

mkdir -p "$target"
count=0
for source in $sources; do
  for skill in "$source"/*/; do
    [ -f "$skill/SKILL.md" ] || continue
    name=$(basename "$skill")
    destination="$target/$name"
    rm -rf "$destination"
    count=$((count + 1))
    [ "$uninstall" -eq 1 ] && continue
    if [ "$link" -eq 1 ]; then
      ln -s "${skill%/}" "$destination"
    else
      cp -R "${skill%/}" "$destination"
    fi
  done
done

if [ "$uninstall" -eq 1 ]; then
  echo "Removed $count skills from $target"
else
  echo "Installed $count skills in $target"
  echo "Restart the agent so it picks them up. Tintero must be open with its MCP server on (Settings > Advanced > MCP)."
fi
