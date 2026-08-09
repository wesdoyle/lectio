#!/bin/sh
# Open the preview files with lectio loaded from this working tree.
#   ./test/preview.sh          dark mode
#   ./test/preview.sh light    light mode
cd "$(dirname "$0")/.." || exit 1
bg="${1:-dark}"
# rtp is added via -c (after plugins load): lazy.nvim resets runtimepath
# during startup, which would discard a --cmd addition.
exec nvim \
  -c "set runtimepath+=$(pwd)" \
  -c "set background=$bg" \
  -c "colorscheme lectio" \
  test/preview/sample.lua test/preview/sample.py test/preview/sample.ts \
  test/preview/sample.md test/preview/sample.diff
