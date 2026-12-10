#!/bin/bash
# One-click rebuild of the thesis PDF (double-click me in Finder).
# Needs MacTeX; uses LuaLaTeX because the thesis is set in the system fonts Georgia and Verdana.
# Two passes so that the table of contents and PDF bookmarks are up to date.
cd "$(dirname "$0")"
export PATH="/Library/TeX/texbin:$PATH"
set -e
lualatex -interaction=nonstopmode persons_and_value
lualatex -interaction=nonstopmode persons_and_value
echo
echo "Done: persons_and_value.pdf rebuilt."
