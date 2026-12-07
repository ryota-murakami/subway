#!/usr/bin/env bash
# Verify the 7 Japanese typography properties are present in the shipped CSS.
set -euo pipefail
f="${1:-assets/style.css}"
fail=0
for p in 'text-autospace: normal' 'text-spacing-trim: trim-start' 'line-break: strict' 'overflow-wrap: anywhere' 'text-wrap: balance' 'word-break: auto-phrase' 'text-box: trim-both text' 'text-autospace: no-autospace' 'text-spacing-trim: space-all'; do
  if grep -qF "$p" "$f"; then echo "ok   $p"; else echo "MISS $p"; fail=1; fi
done
grep -q 'transition: all' "$f" && { echo "MISS no transition: all"; fail=1; } || echo "ok   no transition: all"
exit $fail
