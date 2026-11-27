#!/usr/bin/env bash
# run_tests.sh — offline checks for the sabzlearn frontend repository
#   1. page inventory
#   2. JS syntax (node --check when node exists)
#   3. no leftover placeholders
#   4. asset references resolve

set -u
cd "$(dirname "$0")/.."

PASS=0; FAIL=0
ok()  { PASS=$(( PASS + 1 )); printf '  \033[1;32mPASS\033[0m %s\n' "$1"; }
bad() { FAIL=$(( FAIL + 1 )); printf '  \033[1;31mFAIL\033[0m %s\n' "$1"; }

# 1) inventory ----------------------------------------------------------------
pages="$(ls project/*.html 2>/dev/null | wc -l)"
if (( pages >= 15 )); then ok "page inventory ($pages pages)"; else bad "page inventory ($pages pages)"; fi

# 2) JS syntax -----------------------------------------------------------------
if command -v node > /dev/null 2>&1; then
  jsfail=0
  while IFS= read -r f; do
    node --check "$f" 2>/tmp/zk_jserr || { jsfail=1; bad "node --check $f — $(head -1 /tmp/zk_jserr)"; }
  done < <(find project/js -name '*.js' 2>/dev/null)
  (( jsfail == 0 )) && ok "JS syntax (all modules)"
else
  printf '  \033[1;33mSKIP\033[0m node not installed — JS syntax not checked\n'
fi

# 3) placeholders ----------------------------------------------------------------
if ! grep -rn "TODO\|FIXME" project/js project/css project/*.html > /dev/null 2>&1; then
  ok "no leftover placeholders"
else
  bad "leftover placeholders found"
fi

# 4) asset references ------------------------------------------------------------
missing=0
while IFS= read -r ref; do
  p="project/${ref#*/project/}"
  [[ -f "$p" ]] || { missing=1; echo "  missing asset: $ref"; }
done < <(grep -rhoE '(src|href)="[^"]*\.(js|css|png|jpg|svg|woff2?)"' project/*.html 2>/dev/null | sed -E 's/^(src|href)="//; s/"$//; s#^/##' | sort -u | grep -v "^http")
if (( missing == 0 )); then ok "local asset references resolve"
else bad "local asset references resolve"; fi

printf '  pass: %s   fail: %s\n' "$PASS" "$FAIL"
(( FAIL == 0 )) && { printf '  \033[1;32mall tests passed\033[0m\n'; exit 0; }
exit 1
