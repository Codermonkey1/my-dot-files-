#!/usr/bin/env bash
set -euo pipefail
base=${LYNE_DOTS:-"$HOME/.lyne-dots"}
root=$(cd -- "$(dirname -- "$0")" && pwd -P)
packages=(.data fastfetch hyprland kitty local nvim quickshell theming zsh)
[[ -d "$base/.git" || -f "$base/.git" ]] && [[ -d "$base/.data/lyne-cli" ]] || {
  echo 'Set LYNE_DOTS to an existing Lyne Git checkout.' >&2
  exit 1
}
git -C "$base" rev-parse --verify HEAD
for package in "${packages[@]}"; do
  [[ -d "$root/$package" ]] || { echo "Missing $package" >&2; exit 1; }
done
case "${1:---check}" in
  --check) echo 'Source directories found. No files changed.'; exit 0 ;;
  --prepare) [[ $# == 2 ]] || { echo 'Supply a new directory.' >&2; exit 2; } ;;
  *) echo 'Usage: bash install.sh --check | --prepare NEW_DIRECTORY' >&2; exit 2 ;;
esac
dest=$(realpath -m -- "$2")
[[ "$dest" != "$root/"* ]] || { echo 'Choose a directory outside this snapshot.' >&2; exit 1; }
mkdir -- "$dest"
git -C "$base" archive HEAD | tar -xf - -C "$dest"
cd "$root"
for package in "${packages[@]}"; do
  if [[ -L "$dest/$package" ]] || [[ -n $(find "$dest/$package" -type l -print -quit 2>/dev/null || true) ]]; then
    echo "Review links in $dest/$package before merging. Stopped." >&2
    exit 1
  fi
  cp -a -- "$package" "$dest/"
done
echo "Prepared $dest. Your desktop links are unchanged."
