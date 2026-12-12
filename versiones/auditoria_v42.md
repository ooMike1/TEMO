# Auditoría filosófica y formal · Estudio v0.42

El 12 de diciembre de 2026 se ejecutó `./verificar.sh` en el proyecto con Lean 4.19.0, Lake 5.0.0 y elan 4.5.0. Mathlib sigue fijada al commit `c44e0c8ee63ca166450922a373c7409c5d26b00b`. Las fuentes de v0.4 a v0.41 se conservan. Se compilaron con Lake las treinta y siete bibliotecas (`Estudio_v06` a `Estudio_v42`) y la entrada común `lean/Estudio.lean`, se comprobaron `Estudio_v04.lean` y `Estudio_v05.lean`, y los treinta y nueve programas Python terminaron sin error (84 órdenes, 0 errores). [Registro de la verificación](resultados_v42.txt)

## Inventario lógico

Se cotejó el nombre de cada teorema nuevo con la salida efectiva de `#print axioms`. Hay 4 teoremas públicos nuevos, con lo que el total alcanza exactamente **516**. Los cuatro (`consistencia_unificada`, `independencia_de_pilares`, `pluralidad_y_fronteras` y `mapa_de_las_tres_zonas`) dependen únicamente de `propext` y `Quot.sound` (heredados de los módulos importados de v0.34, v0.39 y v0.40); ninguno usa `Classical.choice` ni importa Mathlib.

`Mundo` importa directamente los módulos de v0.34, v0.36, v0.37, v0.38, v0.39, v0.40 y v0.41. `Independencia` importa además `Estudio_v35.Choque`. `Tensiones` importa `Mundo` y `MapaFrontera` importa `Tensiones`.

Una hipótesis filosófica pasada como argumento de un teorema no aparece en la lista de axiomas. Por eso, antes de citar un resultado, hay que leer junto a su enunciado las condiciones de la tabla siguiente.

| Resultado y clase | Premisas o elecciones de representación | Qué muestra retirar o variar una condición |
|---|---|---|
| `consistencia_unificada`, modelo constructivo unificado | `SociedadModelo`, `CumpleMarco` reuniendo las definiciones importadas de v0.33 a v0.41, y testigo no vacío `sociedadBase` | Demuestra que exigir simultáneamente los siete pilares (con deberes no vacíos y sin sumas interpersonales coercitivas) no genera ninguna contradicción oculta. No demuestra que el estudio sea verdadera, sino que es conjuntamente consistente. Python: 180 de 5376 sociedades candidatas cumplen los pilares a la vez. |
| `independencia_de_pilares`, teorema de caracterización (`↔`) sobre `PerfilPilares` | Siete interruptores booleanos enlazados cada uno con el teorema sano y el contramodelo roto de v0.34, v0.35, v0.37, v0.38, v0.39, v0.40 y v0.41 | Retirar cualquiera de los siete pilares de forma aislada hace fallar su prueba correspondiente; exactamente 1 de 128 perfiles (`todosActivos`) supera todas las pruebas a la vez, descartando redundancia o vacuidad. Python: confirma el reparto exacto `1` válida, `7` fallos unitarios y `127` inválidas de `128`. |
| `pluralidad_y_fronteras`, modelos constructivos y comparación | `sociedadBase`, `sociedadAlternativa` (`umbralUrgencia = 3`, `cuotaFondo = 3`), `casoIntermedio`, `moralVacia` y `empateSimetrico` | Muestra tres límites reales: la lógica sola sigue admitiendo la moral vacía; dos sociedades válidas pueden discrepar legítimamente en la zona de solapamiento (pluralismo razonable); y los empates simétricos siguen bloqueando la coacción. Python: las 180 sociedades válidas se dividen en 72 y 108 en `casoIntermedio`. |
| `mapa_de_las_tres_zonas`, cuantificación universal sobre `CumpleMarco` + testigos | Cuantificación sobre toda `s : SociedadModelo` con `CumpleMarco s`, contraste `sociedadBase`/`sociedadAlternativa` y `opcionPrivada` | Prueba que transparencia y revocación (`s.transparente = true ∧ s.revocable = true`), separación culpa/reparación, muro N3 y rechazo del nepotismo son invariantes objetivos; que el umbral de urgencia pertenece al solapamiento; y que las opciones privadas sin daño son simultáneamente admisibles dentro de una misma sociedad. Python: 0 excepciones objetivas en las 180 sociedades válidas y libertad privada en las 180. |

## Circularidad, redundancia y alcance

1. **Alcance de la prueba unificada.** Una prueba de consistencia mediante modelo concreto (`sociedadBase`) demuestra que las exigencias reunidas en `CumpleMarco` no son mutuamente incompatibles; no prueba su verdad ni cubre escenarios fuera de las representaciones formalizadas en v0.33–v0.41.
2. **Acoplamiento real.** Varias condiciones de `CumpleMarco` comparten los mismos parámetros de `SociedadModelo` (`transparente` y `revocable` afectan a la vez al suelo subsidiario de v0.37 y al juego de colusión de v0.40; `cuotaFondo` afecta al fondo de actividad y al respeto a ajenos de v0.39; `umbralUrgencia` afecta a los dos polos de v0.41), de modo que `mapa_de_las_tres_zonas` deduce teoremas genuinos sobre todos los miembros válidos de `SociedadModelo` (como `s.transparente = true ∧ s.revocable = true`).
3. **Premisas.** La v0.42 no añade ningún axioma ni norma ética nueva; consolida las entregas anteriores.
4. **Lecturas de los autores.** Tarski (1936) se cita según «Model Theory» de Wilfrid Hodges en la *Stanford Encyclopedia of Philosophy* (revisión del 16 de octubre de 2020). El pluralismo razonable de Rawls (1993) se cita según «John Rawls» de Leif Wenar en la SEP (revisión del 3 de septiembre de 2025).
5. **Versiones anteriores.** Importa directamente módulos de v0.34, v0.35, v0.36, v0.37, v0.38, v0.39, v0.40 y v0.41 (transitivamente también v0.10, v0.32 y v0.33).
6. **Registro.** No añade filas nuevas al registro de supuestos (se conservan íntegras las de v0.9 a v0.41).
7. **Enumeraciones.** Python recorrió:
    - una rejilla de `5376` sociedades paramétricas candidatas (`180` válidas, `0` violaciones objetivas, reparto `72`/`108` en el caso intermedio y `180` con libertad privada);
    - las `128` configuraciones (`2⁷`) de independencia de pilares (`1` válida, `7` fallos de un solo pilar, `127` inválidas).

    Son comprobaciones finitas independientes y no sustituyen a las pruebas de Lean.
8. **Citas.** Todas las citas literales se cotejaron en las entradas citadas de la *Stanford Encyclopedia of Philosophy*.
