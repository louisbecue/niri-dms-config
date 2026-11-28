#!/usr/bin/env bash
set -euo pipefail

repo_dir="$(CDPATH= cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
config_dir="${XDG_CONFIG_HOME:-$HOME/.config}"

config_paths=(
    "alacritty"
    "dms"
    "fuzzel"
    "ghostty"
    "gtk-3.0"
    "gtk-4.0"
    "niri/config.kdl"
    "niri/dms"
    "dfiles"
)

for path in "${config_paths[@]}"; do
    source="$repo_dir/$path"
    destination="$config_dir/$path"

    if [[ ! -e "$source" && ! -L "$source" ]]; then
        printf '[MISSING] %s\n' "$path" >&2
        continue
    fi

    if [[ -d "$source" ]]; then
        mkdir -p "$destination"
        rsync -a "$source/" "$destination/"
    else
        mkdir -p "$(dirname -- "$destination")"
        rsync -a "$source" "$destination"
    fi
    printf '[OK] %s\n' "$destination"
done