#!/data/data/com.termux/files/usr/bin/bash
set -e
THEME="${1:-green}"

case "$THEME" in
  green)
    cat > ~/.termux/colors.properties <<'COLORS'
background=#07120a
foreground=#4af626
cursor=#7dff63
color0=#07120a
color1=#c46b5a
color2=#26b814
color3=#9be522
color4=#1f8a70
color5=#52b788
color6=#38d996
color7=#9ef09c
color8=#16361e
color9=#e07a5f
color10=#4af626
color11=#b8f236
color12=#2ec4b6
color13=#74c69d
color14=#64dfdf
color15=#d8f3dc
COLORS
    ;;
  8bit)
    cat > ~/.termux/colors.properties <<'COLORS'
background=#14101d
foreground=#f4e8c1
cursor=#ffcc00
color0=#14101d
color1=#d9534f
color2=#5cb85c
color3=#f0ad4e
color4=#4a90e2
color5=#c06c84
color6=#5bc0de
color7=#f4e8c1
color8=#3b3355
color9=#ff6b6b
color10=#7bed9f
color11=#ffe66d
color12=#70a1ff
color13=#f8a5c2
color14=#7ef9ff
color15=#fffdf7
COLORS
    ;;
  tron)
    cat > ~/.termux/colors.properties <<'COLORS'
background=#040b14
foreground=#6ef3ff
cursor=#ffffff
color0=#040b14
color1=#ff5c8a
color2=#00e5a8
color3=#ffd166
color4=#1d8cf8
color5=#b565ff
color6=#00f5d4
color7=#b8f7ff
color8=#0d2238
color9=#ff7aa2
color10=#38f2af
color11=#ffe082
color12=#4da6ff
color13=#cf9eff
color14=#6ef3ff
color15=#e6ffff
COLORS
    ;;
  *)
    echo "Usage: $0 [green|8bit|tron]"
    exit 1
    ;;
esac

termux-reload-settings
echo "Applied theme: $THEME"
