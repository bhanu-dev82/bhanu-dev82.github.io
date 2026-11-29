#!/usr/bin/env bash
# Compile the canonical one-page résumé with Tectonic (not a local
# pdflatex fallback that breaks fi/fl ligatures).
set -euo pipefail
ROOT="$(cd "$(dirname "$0")" && pwd)"
TECTONIC="${TECTONIC:-$HOME/.local/bin/tectonic}"
if [[ ! -x "$TECTONIC" ]]; then
  if command -v tectonic >/dev/null 2>&1; then
    TECTONIC="$(command -v tectonic)"
  else
    echo "Install Tectonic first: https://tectonic-typesetting.github.io/" >&2
    echo "Example: curl the linux x86_64 release into ~/.local/bin/tectonic" >&2
    exit 1
  fi
fi
cd "$ROOT"
mkdir -p resumes

compile_one() {
  local src="$1"
  local dest="$2"
  "$TECTONIC" -X compile "$src"
  local pdf="${src%.tex}.pdf"
  cp -f "$pdf" "$dest"
  echo "Wrote $ROOT/$pdf"
  echo "Copied to $dest"
}

compile_one resume.tex resumes/Bhanu_Nagpure_Resume.pdf
compile_one resume_kimi_ambassador.tex resumes/Bhanu_Nagpure_Kimi_Ambassador.pdf
