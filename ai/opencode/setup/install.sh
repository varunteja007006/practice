#!/usr/bin/env bash
set -euo pipefail

root=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd -P)
config="$HOME/.config/opencode"
mkdir -p -- "$config"
names=(AGENTS.md opencode.jsonc agents instructions skills platform)
for name in "${names[@]}"; do
  case "$name" in
    skills) source_path="$(dirname "$root")/skills" ;;
    platform) source_path="$root/linux" ;;
    *) source_path="$root/$name" ;;
  esac
  target="$config/$name"
  if [[ ! -e "$source_path" ]]; then
    echo "Missing $source_path" >&2
    exit 1
  fi
  if [[ -L "$target" && "$target" -ef "$source_path" ]]; then
    continue
  fi
  if [[ -e "$target" || -L "$target" ]]; then
    echo "Move the conflicting entry aside and rerun: $target" >&2
    exit 1
  fi
  sources+=("$source_path")
  targets+=("$target")
done
for i in "${!sources[@]}"; do
  ln -sT -- "${sources[i]}" "${targets[i]}"
done
echo "OpenCode configured for Linux in $config"
