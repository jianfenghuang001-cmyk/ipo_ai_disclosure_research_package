#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
rm -f main.aux main.log main.out main.toc
xelatex -interaction=nonstopmode main.tex
xelatex -interaction=nonstopmode main.tex
