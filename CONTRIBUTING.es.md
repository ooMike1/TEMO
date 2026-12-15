# Colaborar · Ética comprobable

[English](CONTRIBUTING.md) · **Español** · [Català](CONTRIBUTING.ca.md) · [中文](CONTRIBUTING.zh.md) · [Français](CONTRIBUTING.fr.md) · [Deutsch](CONTRIBUTING.de.md) · [日本語](CONTRIBUTING.ja.md)

Este repositorio es un estudio filosófico abierto comprobado por máquina: cada premisa queda a la vista y las conclusiones se comprueban con Lean 4 y modelos finitos en Python. La colaboración está abierta a cualquier persona. Este documento define el proceso que siguen quienes colaboran; el mantenedor ([ooMike1](https://github.com/ooMike1)) revisa cada cambio antes de que llegue a `main`.

## Qué colaboraciones se aceptan

1. **Objeciones y contraejemplos.** Crítica concreta que señala la premisa exacta que rechaza y, cuando es posible, aporta un contraejemplo que cumple las premisas que se conservan y hace falsa la conclusión.
2. **Estudios nuevos.** Propuestas de nuevas entregas. Abre primero una propuesta en un issue; las premisas se discuten antes de formalizar nada.
3. **Correcciones.** Erratas, enlaces rotos, citas erróneas, errores de compilación y arreglos de traducción. Estas pueden ir directamente a una pull request.
4. **Traducciones.** Los siete idiomas de los ficheros [README](README.es.md), [SYNTHESIS](SYNTHESIS.es.md) y [STATE](STATE.es.md). El contenido nuevo del estudio se escribe primero en inglés; las traducciones siguen después. La [portada](README.md) también está en portugués, ruso, hindi, indonesio, árabe, suajili, hausa y amárico, y la página sobre [ética y religión](RELIGION.es.md), en los quince idiomas; las revisiones de hablantes nativos son especialmente bienvenidas.
5. **Herramientas y verificación.** Scripts, CI, modelos finitos y todo lo que facilite ejecutar las comprobaciones.

## Reglas de fondo

El método del estudio es también el método de la colaboración:

- **Clasifica cada enunciado** como definición, supuesto descriptivo, premisa normativa, teorema, contraejemplo, comprobación finita o conjetura abierta. Distingue los resultados definicionales de los sustantivos.
- **Somete las afirmaciones a pruebas y contraejemplos** en vez de forzar demostraciones a cualquier precio: averigua bajo qué condiciones se sostiene una afirmación y dónde falla.
- **Un contraejemplo debe cumplir las premisas que se conservan y hacer falsa la conclusión.** Indica qué premisas conserva y cuáles abandona.
- **Busca premisas redundantes** abandonándolas y construyendo contraejemplos. No cambies significados en silencio.
- **N1–N5 son propuestas normativas explícitas, no verdades demostradas.** Los cambios filosóficos sustanciales se discuten primero con el mantenedor; cuando no se puede decidir entre dos lecturas, se conservan ambas como hipótesis alternativas.
- **Critica ideas, no personas.** Registro académico llano y frases cortas.

## Antes de empezar

- Lee el [README](README.es.md), la [SYNTHESIS](SYNTHESIS.es.md) y el [historial de entregas](versiones/README.md), junto con la última entrega y su auditoría.
- Abre primero un issue para cualquier cambio sustancial: una objeción, un contraejemplo, un estudio nuevo. Las correcciones menores pueden ir directamente a una pull request.
- Un tema por rama y por pull request.

## Entorno y verificación

- **Lean:** 4.19.0 desde [elan](https://lean-lang.org/install/manual/), fijado en [`lean-toolchain`](lean-toolchain); Mathlib queda fijado en `lake-manifest.json`. Importa solo lo necesario.
- **Python:** solo la biblioteca estándar. Las enumeraciones exhaustivas son comprobaciones independientes; no sustituyen al compilador.
- **Comprobaciones obligatorias.** Una colaboración está lista cuando `lake build` termina sin errores, cada fichero raíz pasa `lake env lean lean/Estudio_vX.lean`, todos los `python3 versiones/pruebas_v*.py` salen con código 0 y [`./verificar.sh`](verificar.sh) pasa.
- **Registros.** Los registros de verificación anotan los comandos realmente ejecutados, las versiones de las herramientas y los códigos de salida. Nunca fabriques números ni ejecuciones.

## Reglas estrictas del contenido formal

- Prohibido: `sorry`, `admit`, `axiom`, `native_decide`, `implemented_by`, `unsafe`, y redefiniciones que trivialicen una conclusión.
- Separa los axiomas lógicos estándar (`propext`, `Classical.choice`, `Quot.sound`) de las premisas filosóficas.
- Cada teorema nuevo lleva `#print axioms` en el fichero raíz.
- Las citas literales se comprueban contra la fuente original.

## Cómo llega una colaboración

1. **Correcciones menores** (erratas, enlaces, traducciones de texto existente): abre una pull request directamente.
2. **Objeciones, contraejemplos, comprobaciones finitas:** abre un issue con la plantilla; si la objeción se acepta, envía una pull request con la prueba en Lean o la comprobación en Python.
3. **Estudios y entregas nuevos:** abre un issue de propuesta; se discuten las premisas y los resultados esperados; luego sigue la lista de una entrega.
4. El mantenedor revisa cada cambio antes de que llegue a `main`.

## Lista de una entrega (v0.59 en adelante)

Cada entrega queda separada y conserva las anteriores. Una entrega contiene:

- [ ] Módulos en `lean/Estudio_vX/` y el fichero raíz `lean/Estudio_vX.lean` con `#print axioms` para cada teorema nuevo; la biblioteca queda registrada en [`lakefile.toml`](lakefile.toml) (`defaultTargets` y `[[lean_lib]]`).
- [ ] En `versiones/`: el estudio (`study_vX.md`, en inglés para las entregas nuevas), la auditoría (`audit_vX.md`), las comprobaciones en Python (`pruebas_vX.py`) y el registro de verificación (`results_vX.txt`).
- [ ] [`versiones/README.md`](versiones/README.md) actualizado, los siete README y los siete SYNTHESIS; los siete STATE cuando la entrega cambia la respuesta sobre el Estado; [`lean/Estudio.lean`](lean/Estudio.lean) cuando la entrega añade resultados principales.
- [ ] La auditoría inventaría los axiomas e incluye la tabla «resultado y clase · premisas o decisiones de representación · qué muestra abandonar o variar una condición».
- [ ] Listo solo cuando pasan todas las comprobaciones obligatorias de arriba.

No edites ficheros ya publicados salvo correcciones anunciadas en la auditoría.

## Estilo de escritura

- Registro académico llano y frases cortas. Cada resultado enlaza a su fichero Lean.
- El inglés es la lengua base del repositorio y de los contenidos nuevos; las entregas históricas v0.4–v0.54 se conservan en español.
- Conserva el contexto filosófico que el estudio ha establecido (consciencia, voluntad, el bien, justicia, N1–N5); véase el [README](README.es.md).

## Licencia

- Código (Lean, Python, scripts): [Apache 2.0](LICENSE). Textos: [CC BY 4.0](LICENSE-CC-BY-4.0.txt).
- Al contribuir, aceptas que tu contribución quede licenciada con los mismos términos.

## Conducta

Sé respetuoso y da por supuesta la buena fe. El desacuerdo es el método de este repositorio: se agradece cuando es concreto — la premisa exacta, el contraejemplo exacto, la cita exacta.
