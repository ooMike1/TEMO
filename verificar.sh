#!/bin/bash
# Verifies the entire study: compiles Lean with Lake, checks axioms in each root file,
# and runs the finite Python models. Prints to stdout with the home directory abbreviated as ~.
cd "$(dirname "$0")" || exit 1
export PATH="${ELAN_HOME:-$HOME/.elan}/bin:$PATH"
ordenes=("elan --version" "lean --version" "lake --version" "lake build"
  "git -C .lake/packages/mathlib rev-parse HEAD")
for f in lean/Estudio_v*.lean lean/Estudio.lean; do  # v0.4 and v0.5 do not need Lake
  case $f in *_v0[45].lean) ordenes+=("lean $f") ;; *) ordenes+=("lake env lean $f") ;; esac
done
for f in versiones/pruebas_v*.py; do ordenes+=("python3 $f"); done
echo "Study verification $(TZ=Europe/Madrid date -Iseconds)"
fallos=0
for orden in "${ordenes[@]}"; do
  printf '\n$ %s\n' "$orden"
  $orden 2>&1 | sed "s|$HOME|~|g"
  codigo=${PIPESTATUS[0]}
  printf '\nexit = %s\n' "$codigo"
  [ "$codigo" -eq 0 ] || fallos=$((fallos + 1))
done
printf '\nFailed commands: %s of %s\n' "$fallos" "${#ordenes[@]}"
[ "$fallos" -eq 0 ]
