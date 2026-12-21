#!/usr/bin/env bash
# Compile the CV sources in myCV/ and publish the PDFs on the website.
#   ./build_cv.sh            -> builds both PDFs into assets/files/
# (\webversion is defined for the web builds: wrap anything in \ifdefined\webversion\else ... \fi to keep it out of the website PDFs.)
# myCV/ itself is git-ignored (it contains private details); only the PDFs are committed.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")" && pwd)"
SRC="$ROOT/myCV/A_Customised_CurVe_CV"
OUT="$ROOT/assets/files"
BUILD="$(mktemp -d)"
mkdir -p "$OUT"
# This machine has a custom zlib in /usr/local/lib that breaks TeX's format files:
# use the system zlib and a private TeX cache (built once), without touching the system install.
export LD_LIBRARY_PATH=/lib/x86_64-linux-gnu
export TEXMFVAR="$HOME/.cache/agdf-cv-texmf-var"
[ -f "$TEXMFVAR/web2c/pdftex/pdflatex.fmt" ] || fmtutil-user --byfmt pdflatex >/dev/null 2>&1
cd "$SRC"
export TEXINPUTS=".:..:${TEXINPUTS:-}"
export BIBINPUTS=".:${BIBINPUTS:-}"
build () {  # $1 = main .tex, $2 = output pdf name
  latexmk -pdf -interaction=nonstopmode -halt-on-error -outdir="$BUILD" \
    -usepretex='\def\webversion{1}' "$1" > "$BUILD/$2.log" 2>&1 \
    || { echo "LaTeX failed for $1, see $BUILD/$2.log"; tail -30 "$BUILD/$2.log"; exit 1; }
  cp "$BUILD/${1%.tex}.pdf" "$OUT/$2"
  echo "built $OUT/$2 ($(pdfinfo "$OUT/$2" | awk '/^Pages/{print $2}') pages)"
}
build cv-llt.tex              CV_Andrea_Giuseppe_Di_Francesco.pdf
build cv-one-page-MLE_CV.tex  Resume_Andrea_Giuseppe_Di_Francesco.pdf
