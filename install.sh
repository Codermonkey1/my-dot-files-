#!/usr/bin/env bash
set -euo pipefail
cd -- "$(dirname -- "$0")"
mode=${1:---check}
case "$mode" in
  --check|--apply) ;;
  *) echo 'Usage: bash install.sh [--check|--apply]' >&2; exit 2 ;;
esac
src=${LYNE_DOTS:-"$HOME/.lyne-dots"}
[[ $src = /* ]] || { echo 'Use an absolute LYNE_DOTS path.' >&2; exit 2; }
missing=0
while IFS=$'\t' read -r dest target; do
  if [[ ! -e "$src/$target" ]]; then
    echo "Missing $src/$target"
    missing=1
  fi
done < links.tsv
if ((missing)); then
  echo 'Restore the missing Lyne Dots files first. No changes made.' >&2
  exit 1
fi
install_item() {
  local file=$1 dest="$HOME/$2" action=$3
  if [[ -e $dest || -L $dest ]]; then
    echo "Keeping $dest"
    return
  fi
  echo "$action $file -> $dest"
  if [[ $mode == --apply ]]; then
    mkdir -p -- "$(dirname -- "$dest")"
    if [[ $action == Link ]]; then
      ln -sT -- "$file" "$dest"
    else
      cp -nT -- "$file" "$dest"
    fi
  fi
}
while IFS=$'\t' read -r dest target; do
  install_item "$src/$target" "$dest" Link
done < links.tsv
install_item .icons/default/index.theme .icons/default/index.theme Copy
