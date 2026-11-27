#!/usr/bin/env bash
THEMES="$HOME/.config/hypr/themes"
OUT="$HOME/.local/share/kio/servicemenus/set-wallpaper.desktop"
SCRIPT="$HOME/.config/hypr/scripts/add-wallpaper.sh"
mkdir -p "$(dirname "$OUT")"

themes=$(find "$THEMES" -mindepth 1 -maxdepth 1 -type d -printf '%f\n' | sort)

ids=""
for t in $themes; do ids+="wp_${t//[^A-Za-z0-9]/_};"; done

{
  echo "[Desktop Entry]"
  echo "Type=Service"
  echo "MimeType=image/jpeg;image/png;image/webp;image/gif;"
  echo "X-KDE-Submenu=Set as wallpaper"
  echo "Icon=preferences-desktop-wallpaper"
  echo "Actions=$ids"
  for t in $themes; do
    echo
    echo "[Desktop Action wp_${t//[^A-Za-z0-9]/_}]"
    echo "Name=$t"
    echo "Exec=$SCRIPT $t %f"
  done
} > "$OUT"
chmod +x "$OUT"
