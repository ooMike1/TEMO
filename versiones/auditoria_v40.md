# Auditoría filosófica y formal · Estudio v0.40

El 12 de diciembre de 2026 se ejecutó `./verificar.sh` en el proyecto con Lean 4.19.0, Lake 5.0.0 y elan 4.5.0. Mathlib sigue fijada al commit `c44e0c8ee63ca166450922a373c7409c5d26b00b`. Las fuentes de v0.4 a v0.39 se conservan. Se compilaron con Lake las treinta y cinco bibliotecas (`Estudio_v06` a `Estudio_v40`) y la entrada común `lean/Estudio.lean`, se comprobaron `Estudio_v04.lean` y `Estudio_v05.lean`, y los treinta y siete programas Python terminaron sin error (80 órdenes, 0 errores). [Registro de la verificación](resultados_v40.txt)

## Inventario lógico

Se cotejó el nombre de cada teorema nuevo con la salida efectiva de `#print axioms`. Hay 4 teoremas públicos nuevos, con lo que el total alcanza exactamente **508**.

- `nadie_juez_en_propia_causa`, `contrapesos_y_colusion` y `reciprocidad_en_subsidiariedad` no dependen de ningún axioma lógico.
- `jerarquia_exige_reciprocidad` depende únicamente de `propext` y `Quot.sound` (usa el lema auxiliar privado `existe_cima_aux` sobre `Fin (n + 1)`).

`Reciprocidad` importa `Estudio_v37.Subsidiariedad` (`Arquitectura`, `centralUniforme`, `descentralSinSuelo`, `subsidiaria`, `subsidiariaCorrupta` y `subsidiariedad_supera_extremos`) y `Estudio_v40.Contrapesos`. `Jerarquia`, `JuezPropio` y `Contrapesos` son completamente autocontenidos. Ningún módulo nuevo importa Mathlib.

Una hipótesis filosófica pasada como argumento de un teorema no aparece en la lista de axiomas. Por eso, antes de citar un resultado, hay que leer junto a su enunciado las condiciones de la tabla siguiente.

| Resultado y clase | Premisas o elecciones de representación | Qué muestra retirar o variar una condición |
|---|---|---|
| `jerarquia_exige_reciprocidad`, teoremas generales para todo `n : Nat` | Relación decidible `vigila : Fin (n + 1) → Fin (n + 1) → Bool`, irreflexividad (`vigila i i = false`), transitividad y anillo `vigilaReciproco` en `Fin (n + 2)` | Retirar la transitividad (admitiendo ciclos recíprocos) permite vigilar a todos sin que nadie se juzgue a sí mismo a partir de 2 posiciones; mantener irreflexividad y transitividad en cualquier grupo finito garantiza al menos una cima sin vigilante. Retirar la irreflexividad permitiría autojuicio (descartado en `JuezPropio`). Python: sobre los 64 grafos sin autojuicio de 3 nodos y los 4096 de 4 nodos, 0 de las 19 y 219 jerarquías estrictas vigilan a todos, y las 27 y 2401 redes que vigilan a todos contienen ciclo. |
| `nadie_juez_en_propia_causa`, teoremas generales para todo `g, s : Nat` y todo régimen `r` | `Rol`, `Decision`, `EsReciproco`, `regimenAsimetrico`, `regimenReciproco` y comparaciones netas sin resta truncada | Retirar la reciprocidad (`regimenAsimetrico`) incentiva al árbitro a abusar para todo `g > 0` mientras exige cumplir al ciudadano; mantener `EsReciproco` impide eximir al árbitro sin eximir también al ciudadano y alinea el cumplimiento de ambos cuando `g < s`. Python: verificado en los 44 pares `0 < g < s` y los 81 regímenes finitos (9 recíprocos, 0 con impunidad selectiva del árbitro). |
| `contrapesos_y_colusion`, modelo y juego finito | `pagoUnico`, `pagoA`, `pagoB` parametrizados por `transparente` y `revocable`, y `EsEquilibrioPago` | Sin contrapesos el árbitro único abusa (`2 < 6`). Con dos órganos recíprocos se frena el abuso unilateral, pero retirar transparencia, revocación o ambas deja vivo el equilibrio de colusión `(corrupto, corrupto)` con pago `4 > 2`. Sólo reuniendo ambas piezas queda `(honesto, honesto)` como único equilibrio. Python: verificado en las 4 combinaciones de diseño (3 admiten colusión, 1 deja honestidad única). |
| `reciprocidad_en_subsidiariedad`, teoremas generales en (2)–(3) y conexión con v0.37 en (1) | `arquitecturaConControl`, `subsidiariedad_supera_extremos` de v0.37 y `perdidaSocial d c capas` | Si falta transparencia o revocación, la subsidiariedad cae a `subsidiariaCorrupta` y pierde su superioridad sobre los extremos; cerrar el circuito restaura `subsidiaria`. Con `c < d`, 1 capa mejora frente a no vigilar, pero para todo `d` y todo `c > 0`, apilar `d + 1` capas cuesta estrictamente más que la corrupción evitada. Python: confirmado en los 4 diseños y 50 escenarios de coste y corrupción. |

## Circularidad, redundancia y alcance

1. **Definiciones.** Son inmediatas o cortas:
    - la tercera parte de `nadie_juez_en_propia_causa` (sustitución directa de `EsReciproco`);
    - la primera y segunda partes de `reciprocidad_en_subsidiariedad` (reducción directa a `subsidiariedad_supera_extremos` de la v0.37).

    Lo sustantivo está en: (a) la prueba por inducción sobre `Fin (n + 1)` de que toda jerarquía estricta finita deja una cima impune frente al anillo recíproco sin autojuicio; (b) la comparación de incentivos entre juez en propia causa y reciprocidad formal; (c) el juego de contrapesos donde la colusión sobrevive hasta reunir a la vez transparencia y revocación ciudadana; y (d) la prueba aritmética general del límite de la burocracia (`d < (d + 1) * c`).
2. **Representación.** El juego de `Contrapesos.lean` usa pagos concretos (`1, 2, 4, 6`) para aislar las dos amenazas reales (abuso unilateral y colusión conjunta); en la práctica, la eficacia de la transparencia y la revocación depende también de que los ciudadanos puedan informarse y coordinarse sin coste prohibitivo.
3. **Premisas.** La v0.40 mantiene intacto el núcleo lógico de la v0.33–v0.34 y cierra el principal flanco abierto por la subsidiariedad de la v0.37 y el fondo filtrado de la v0.39.
4. **Lecturas de los autores.** Locke (1689, *Second Treatise of Government*, § 13) y Madison (1788, *The Federalist*, n.º 51) se cotejaron directamente en sus ediciones de Project Gutenberg. Montesquieu (1748, *De l'esprit des lois*, libro XI, cap. 4) se cita según «Baron de Montesquieu, Charles-Louis de Secondat» de Hilary Bok en la *Stanford Encyclopedia of Philosophy* (revisión del 2 de abril de 2014). La rendición de cuentas de la autoridad bajo la ley se cita según «The Rule of Law» de Kristen Rundle en la SEP (revisión del 17 de junio de 2026).
5. **Versiones anteriores.** Reutiliza directamente `Estudio_v37.Subsidiariedad` y refuerza las condiciones de imparcialidad del árbitro asumidas en la v0.37, la v0.38 y la v0.39.
6. **Registro.** La sección 8 del estudio añade 4 supuestos al registro acumulado (v0.9 a v0.39), todos enlazados a resultados formales.
7. **Enumeraciones.** Python recorrió:
    - los 64 grafos irreflexivos de 3 nodos y los 4096 grafos irreflexivos de 4 nodos;
    - 44 pares `0 < g < s` y los 81 regímenes de responsabilidad finitos;
    - los 4 diseños de contrapesos (transparencia × revocación) con sus 4 perfiles de conducta;
    - los 4 diseños sobre la arquitectura de subsidiariedad y 50 escenarios de coste burocrático frente a corrupción.

    Son comprobaciones finitas independientes y no sustituyen a las pruebas de Lean.
8. **Citas.** Todas las citas literales del estudio se cotejaron en los textos de Project Gutenberg y en las entradas citadas de la *Stanford Encyclopedia of Philosophy*.
