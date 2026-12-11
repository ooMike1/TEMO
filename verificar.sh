#!/bin/bash
# Verifica toda la TEMO: compila el Lean con Lake, consulta los axiomas de cada raíz y ejecuta los
# modelos finitos en Python. Escribe en pantalla, con la carpeta personal abreviada como ~.
cd "$(dirname "$0")" || exit 1
export PATH="${ELAN_HOME:-$HOME/.elan}/bin:$PATH"
ordenes=("elan --version" "lean --version" "lake --version" "lake build"
  "git -C .lake/packages/mathlib rev-parse HEAD" "lean lean/TEMO_v04.lean" "lean lean/TEMO_v05.lean")
for f in lean/TEMO_v{06..30}.lean lean/TEMO.lean; do ordenes+=("lake env lean $f"); done
for f in versiones/TEMO_pruebas_v*.py; do ordenes+=("python3 $f"); done
echo "Verificación TEMO $(TZ=Europe/Madrid date -Iseconds)"
fallos=0
for orden in "${ordenes[@]}"; do
  printf '\n$ %s\n' "$orden"
  $orden 2>&1 | sed "s|$HOME|~|g"
  codigo=${PIPESTATUS[0]}
  printf '\nsalida = %s\n' "$codigo"
  [ "$codigo" -eq 0 ] || fallos=$((fallos + 1))
done
printf '\nÓrdenes con error: %s de %s\n' "$fallos" "${#ordenes[@]}"
[ "$fallos" -eq 0 ]
