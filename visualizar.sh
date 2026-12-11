#!/usr/bin/env bash
cd "$(dirname "$0")"
QUARTO="$(command -v quarto || echo /Applications/RStudio.app/Contents/Resources/app/quarto/bin/quarto)"
"$QUARTO" preview --port 4200
