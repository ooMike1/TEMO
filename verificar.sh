#!/bin/bash
# Verifica todo el estudio: compila el Lean con Lake, consulta los axiomas de cada raíz y ejecuta los
# modelos finitos en Python. Escribe en pantalla, con la carpeta personal abreviada como ~.
cd "$(dirname "$0")" || exit 1
export PATH="${ELAN_HOME:-$HOME/.elan}/bin:$PATH"
ordenes=("elan --version" "lean --version" "lake --version" "lake build"
  "git -C .lake/packages/mathlib rev-parse HEAD")
for f in lean/Estudio_v*.lean lean/Estudio.lean; do  # v0.4 y v0.5 no necesitan Lake
  case $f in *_v0[45].lean) ordenes+=("lean $f") ;; *) ordenes+=("lake env lean $f") ;; esac
done
for f in versiones/pruebas_v*.py; do ordenes+=("python3 $f"); done
echo "Verificación del estudio $(TZ=Europe/Madrid date -Iseconds)"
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
