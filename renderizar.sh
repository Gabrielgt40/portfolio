#!/usr/bin/env bash
cd "$(dirname "$0")"
QUARTO="$(command -v quarto || echo /Applications/RStudio.app/Contents/Resources/app/quarto/bin/quarto)"
"$QUARTO" render
echo "Pronto! Abra _site/index.html ou rode ./visualizar.sh"
