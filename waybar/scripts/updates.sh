#!/bin/bash
pac=$(checkupdates 2>/dev/null | wc -l)
aur=$(yay -Qua 2>/dev/null | wc -l)
fp=$(flatpak remote-ls --updates 2>/dev/null | wc -l)
total=$((pac + aur + fp))

if [ "$total" -eq 0 ]; then
  echo '{"text":"","tooltip":"System is up to date","class":"updated"}'
else
  printf '{"text":"\\udb82\\udfaf %s","tooltip":"Pacman: %s\\nAUR: %s\\nFlatpak: %s","class":"has-updates"}\n' "$total" "$pac" "$aur" "$fp"
fi
