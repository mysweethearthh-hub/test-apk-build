#!/usr/bin/env bash
# Notes app ke launcher icons dobara banao:
#   icon-source/app-icon.png (1024x1024, poori square image)
#     -> res/mipmap-*/ic_launcher.png + ic_launcher_round.png
#   icon-source/app-icon-foreground.png (432x432, transparent glyph, optional)
#     -> res/mipmap-*/ic_launcher_foreground.png (adaptive icon)
#
# Chahiye: ImageMagick (`convert`). GitHub runner (ubuntu-latest) par
# pehle se hota hai. Local install: sudo apt install imagemagick
set -euo pipefail

SRC="icon-source/app-icon.png"
FG_SRC="icon-source/app-icon-foreground.png"
RES="app/src/main/res"

if ! command -v convert >/dev/null 2>&1; then
  echo "ERROR: ImageMagick 'convert' nahi mila." >&2
  echo "Install karo: sudo apt install imagemagick" >&2
  exit 1
fi
if [ ! -f "$SRC" ]; then
  echo "ERROR: $SRC nahi mila — pehle apni 1024x1024 PNG wahan rakho." >&2
  exit 1
fi

# Source square honi chahiye (identify ho to check karo, warna warning).
if command -v identify >/dev/null 2>&1; then
  dims="$(identify -format "%wx%h" "$SRC")"
  if [ "$dims" != "1024x1024" ]; then
    echo "WARNING: source $dims hai, 1024x1024 honi chahiye (phir bhi bana raha hoon)." >&2
  fi
fi

for spec in "mdpi:48" "hdpi:72" "xhdpi:96" "xxhdpi:144" "xxxhdpi:192"; do
  dens="${spec%%:*}"
  px="${spec##*:}"
  half=$((px / 2))
  mkdir -p "$RES/mipmap-$dens"
  convert "$SRC" -resize "${px}x${px}!" "$RES/mipmap-$dens/ic_launcher.png"
  # Round icon: gol mask se kaato.
  convert "$SRC" -resize "${px}x${px}!" \
    \( -size "${px}x${px}" xc:none -fill white \
       -draw "circle $half,$half $half,0" \) \
    -compose dst-in -composite "$RES/mipmap-$dens/ic_launcher_round.png"
  # Adaptive foreground (sirf agar transparent glyph maujood ho).
  case "$dens" in
    mdpi) fgpx=108;; hdpi) fgpx=162;; xhdpi) fgpx=216;; xxhdpi) fgpx=324;; xxxhdpi) fgpx=432;;
  esac
  if [ -f "$FG_SRC" ]; then
    convert "$FG_SRC" -resize "${fgpx}x${fgpx}!" "$RES/mipmap-$dens/ic_launcher_foreground.png"
  else
    echo "NOTE: $FG_SRC nahi mila — purani foreground waisi hi rahegi." >&2
  fi
done

# Self-check: har file bani aur khaali nahi; round icon ke kone transparent hon.
for dens in mdpi hdpi xhdpi xxhdpi xxxhdpi; do
  for f in "$RES/mipmap-$dens/ic_launcher.png" "$RES/mipmap-$dens/ic_launcher_round.png"; do
    [ -s "$f" ] || { echo "ERROR: $f nahi bani." >&2; exit 1; }
  done
  if command -v identify >/dev/null 2>&1; then
    corner="$(identify -format "%[pixel:p{0,0}]" "$RES/mipmap-$dens/ic_launcher_round.png")"
    case "$corner" in
      *",0)"|*"none"*) : ;;  # alpha 0 = transparent, theek hai
      *) echo "ERROR: $dens round icon ka kona transparent nahi ($corner)." >&2; exit 1;;
    esac
  fi
done
echo "OK: saare icons ban gaye ($RES/mipmap-*/)."
