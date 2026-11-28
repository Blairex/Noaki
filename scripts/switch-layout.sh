#!/usr/bin/env bash
dir="$HOME/.config/waybar"
state="${XDG_STATE_HOME:-$HOME/.local/state}/waybar-layout"
mkdir -p "${state%/*}"

mapfile -t layouts < <(find "$dir/layouts" -name '*.jsonc' | sort)
n=${#layouts[@]}
((n)) || {
  echo "no layouts found"
  exit 1
}

cur=$(cat "$state" 2>/dev/null || echo 0)
case "$1" in
prev) cur=$(((cur - 1 + n) % n)) ;;
*) cur=$(((cur + 1) % n)) ;;
esac
echo "$cur" >"$state"

layout="${layouts[$cur]}"
ln -sf "$layout" "$dir/config.jsonc"
ln -sf "${layout%.jsonc}.css" "$dir/style.css"

pkill -x waybar
sleep 0.2
setsid waybar >/dev/null 2>&1 &
