#!/usr/bin/env bash
# Check every proof (or the ones named) against formal-conjectures at the pinned commit.
#   ./check.sh /path/to/formal-conjectures [proofs/<Source>/<id>/Proof.lean ...]
# The formal-conjectures checkout must be at FC_COMMIT with its Mathlib cache (lake exe cache get).
# A proof passes when Lean compiles it without errors and OMA.solution (or OMA.disproof) depends only on
# propext, Classical.choice and Quot.sound.
set -euo pipefail
FC_COMMIT=9097e2f90e66d2f6244209cb1c07f7120d17ec53
FC=${1:?usage: ./check.sh /path/to/formal-conjectures [proofs/<Source>/<id>/Proof.lean ...]}; shift
HERE="$(cd "$(dirname "$0")" && pwd)"
[ "$(git -C "$FC" rev-parse HEAD)" = "$FC_COMMIT" ] || { echo "formal-conjectures must be at $FC_COMMIT"; exit 2; }
[ $# -gt 0 ] || set -- "$HERE"/proofs/*/*/Proof.lean
fail=0
for f in "$@"; do
  f="$(cd "$(dirname "$f")" && pwd)/$(basename "$f")"
  thm=$(grep -oE '^theorem OMA\.(solution|disproof)' "$f" | head -1 | cut -d' ' -f2)
  [ -n "$thm" ] || { echo "FAIL $(basename "$(dirname "$f")"): no OMA.solution / OMA.disproof"; fail=1; continue; }
  mod=$(sed -n '1s/^import //p' "$f")
  (cd "$FC" && lake build "$mod" >/dev/null)
  tmp="$FC/.check_$$.lean"; { cat "$f"; printf '\n#print axioms %s\n' "$thm"; } > "$tmp"
  log=$(cd "$FC" && lake env lean "$tmp" 2>&1) && rc=0 || rc=$?; rm -f "$tmp"
  ax=$(printf '%s\n' "$log" | tr '\n' ' ' | grep -oE "'$thm' depends on axioms: \[[^]]*\]" || true)
  if [ $rc -eq 0 ] && ! printf '%s\n' "$log" | grep -qE ':[0-9]+:[0-9]+: error' \
     && [ -n "$ax" ] && [ -z "$(printf '%s' "$ax" | sed 's/.*\[//; s/\]//' | tr ',' '\n' | tr -d ' ' | grep -vxE 'propext|Classical.choice|Quot.sound|' || true)" ]; then
    echo "OK   $(basename "$(dirname "$f")")  ($ax)"
  else
    echo "FAIL $(basename "$(dirname "$f")")"; printf '%s\n' "$log" | tail -n 20; fail=1
  fi
done
exit $fail
