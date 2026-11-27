#!/usr/bin/env bash
THEMES="$HOME/.config/hypr/themes"
theme="$1"
FILE="$2"
[ -f "$FILE" ] || exit 1
[ -d "$THEMES/$theme" ] || exit 1

DEST="$THEMES/$theme/wallpapers"
mkdir -p "$DEST"
cp -n -- "$FILE" "$DEST/"
img="$DEST/$(basename "$FILE")"

# set it right away if that theme is the active one
if [ "$theme" = "$(cat "$THEMES/current")" ]; then
  echo "$img" > "$THEMES/$theme/current-wallpaper"
  awww img "$img" --transition-type center --transition-duration 1.5 --transition-fps 60
fi
