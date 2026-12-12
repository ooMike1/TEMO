# Auditoría filosófica y formal · Estudio v0.31

El 11 de diciembre de 2026 se ejecutaron en el proyecto Lean 4.19.0, Lake 5.0.0 y elan 4.5.0. Mathlib sigue fijada al commit `c44e0c8ee63ca166450922a373c7409c5d26b00b`. Las fuentes de v0.4 a v0.30 se conservan, ahora en las carpetas `lean/` y `versiones/`. Se compilaron con Lake las veintiséis raíces, la entrada común `lean/Estudio.lean` y cada fuente nueva por separado. Los veintiocho programas Python terminaron correctamente. [Registro de la verificación](resultados_v31.txt)

## Inventario lógico

Se cotejó el nombre de cada teorema nuevo con la salida efectiva de `#print axioms`. Hay 4 teoremas nuevos, con lo que el total asciende a 468. Ninguno depende de ningún axioma: `lo_mejor_es_bueno`, `bueno_mejor_que_malo`, `lo_mejor_absoluto` y `limites_de_lo_mejor_absoluto`.

La primera parte de `lo_mejor_absoluto` usa la segunda de `sin_bien_supremo`, de la v0.30, que tampoco depende de axiomas. Toma algo que nada supera en la lista de lo conocido y, como de dos cosas distintas comparables una es mejor, concluye que es mejor que todo lo demás comparable. La quinta parte de `lo_mejor_es_bueno` y la cuarta de `lo_mejor_absoluto` concluyen una doble negación: no puede ser que lo mejor no sea bueno. Con la lógica clásica eso equivale a que sea bueno, pero la prueba no la usa. Las partes con números concretos se comprueban con `decide`. La pertenencia a una lista se prueba con sus constructores, porque decidirla con `decide` introduce `propext` y `Quot.sound`.

`LoMejor` importa `Bueno`, de la v0.30, por la definición de «bueno es mejor». `BuenoMalo` importa `Ausencia`, de la v0.30, por los días de Brogan, y `Gravedad`, de la v0.10, por la dominancia. `Absoluto` importa `BuenoMalo` y `Supremo`, de la v0.30. Sólo `Absoluto` usa un teorema importado, `sin_bien_supremo`, que no depende de axiomas. El estudio cita resultados de la v0.10, la v0.22, la v0.27, la v0.29 y la v0.30.

Una hipótesis filosófica pasada como argumento de un teorema no aparece en la lista de axiomas. Por eso, antes de citar un resultado, hay que leer junto a su enunciado las condiciones de la tabla siguiente.

| Resultado y clase | Premisas o elecciones de representación | Qué muestra retirar o variar una condición |
|---|---|---|
| `lo_mejor_es_bueno`, teorema en sus cinco partes | «Bueno» sin comparación y «mejor» como relación; los axiomas de la v0.29 como en `axiomas_de_la_verdad`; los menús admitidos como parámetro; «bueno es mejor» como en la v0.30 | La primera lectura hace buena la verdad y no deja mal menor. Con menús de una opción, todo es bueno. Sin algo bueno, la quinta parte no dice nada. Python: de 512 modelos, la primera lectura vale en 125, sin mal menor en ninguno; hay mal menor en 207 de los demás. |
| `bueno_mejor_que_malo`, teorema en (1) a (3) y modelos en (4) a (6) | «Malo» como predicado aparte; el punto neutro fijado de antemano, como en Chisholm y Sosa; sin medida común, la dominancia de la v0.10 con (1, 1) como punto neutro; los días de la v0.30, con «malo» como peor que su ausencia | Sin irreflexividad, algo podría ser bueno y malo a la vez. Con un punto neutro el axioma se sigue de las definiciones; sin él, es una premisa. Con Brogan, falla. Python: de 4.096 modelos, el axioma vale en 1.248, y en 384 de ellos sin «bueno es mejor»; en 128, conocer la verdad es mejor, es malo y nada es bueno; con Brogan falla en 40 de 256 valoraciones. |
| `lo_mejor_absoluto`, teorema en (1), (3) y (4) y modelo en (2) | La definición propuesta, leída literalmente; lo conocido como lista finita o como predicado fijado; «comparable» como relación dada; sin empates entre cosas comparables; «mejor» transitivo, irreflexivo y decidible; las muertes como números naturales | Con empates, puede no haber nada mejor en términos absolutos. Sin algo bueno comparable conocido, «lo mejor es bueno» no se sigue de «bueno es mejor». Python: de 77.824 combinaciones, hay algo mejor en términos absolutos en las 38.080 que conocen algo y no tienen empates; con empates, falta en 1.976. |
| `limites_de_lo_mejor_absoluto`, teorema en (1) y modelos en (2) a (4) | Lo conocido como parámetro que varía en (1) y fijado en los modelos; las muertes, los empates y la dominancia como en la fila anterior; la variante sin la cláusula «malo» como «malo» vacío | Si el axioma vale para todo lo que pueda conocerse, todo es bueno. Si sólo se conocen males, el mayor es lo mejor; sin la cláusula «malo», lo es el menor. Si todo cuenta como comparable, puede no haber nada mejor; si sólo cuenta lo comparable, puede serlo algo malo. Python: «lo mejor es bueno» falla en 9.918 combinaciones, siempre sin algo bueno comparable conocido. Sin medida común, de 511 conjuntos, falta lo mejor en 160 si todo cuenta y, si sólo cuenta lo comparable, en 127 lo mejor no es bueno y en 15 es malo. |

## Circularidad, redundancia y alcance

1. **Definiciones.** Varias partes son casi inmediatas:
    - las tres primeras de `lo_mejor_es_bueno`, que aplican el axioma;
    - las tres primeras de `bueno_mejor_que_malo`;
    - la tercera de `lo_mejor_absoluto` y la primera de `limites_de_lo_mejor_absoluto`, que aplican la definición.

    Lo sustantivo está en los contramodelos y en la división de los casos: todo bueno con menús de una opción, el modelo sin medida común en que vale «bueno es mejor que malo» y falla «bueno es mejor», el fallo con Brogan, y los modelos en que lo mejor en términos absolutos es el mal mayor o algo malo que no se puede comparar. El estudio lo dice.
2. **Representación.** «Bueno» y «malo» son predicados que no comparan, y «mejor», una relación sin perspectivas. Sólo la primera parte de `lo_mejor_es_bueno` y la quinta de `bueno_mejor_que_malo` usan perspectivas, las de la v0.29. Lo conocido es un predicado, y «comparable», una relación dada. Las muertes son números naturales, y que mueran menos es mejor. Un empate son dos cosas comparables sin que ninguna sea mejor que la otra. Sin medida común, «mejor» es la dominancia y el punto neutro es (1, 1).
3. **Premisas.** La versión no cambia las normas N1 a N5. Los dos axiomas propuestos y la definición entran como hipótesis de los teoremas, igual que la asimetría, la transitividad, la decidibilidad y la falta de empates. La definición se toma literalmente: «todo lo conocido comparable es malo o peor» se lee como «todo lo demás que se conoce y se puede comparar con ello es malo o peor que ello». Las variantes, como quitar «malo» o exigir que lo mejor no sea malo, se examinan como alternativas sin cambiar la definición.
4. **Lecturas de los autores.** La lectura comparativa del mal menor se atribuye a Aristóteles y a Leibniz por los pasajes citados en la v0.30. Las definiciones de Brogan y de Chisholm y Sosa se toman de la v0.30. Lo que se dice de Anselmo procede de la v0.27, y lo de Kolodny y MacFarlane, de la v0.22.
5. **Versiones anteriores.** La v0.31 completa la v0.30: examina la inversa de su axioma y un axioma más débil. Reutiliza la definición de «bueno es mejor», los días de Brogan y el resultado sobre lo que nada supera de la v0.30, y la dominancia de la v0.10. Relaciona la definición propuesta con la relatividad a lo que se sabe de la v0.22.
6. **Registro.** La sección 7 del estudio añade 6 supuestos a los de la v0.9 a la v0.30, y todos enlazan un resultado formal. Se comprobó que cada teorema enlazado existe en el archivo indicado y que existen las anclas de los estudios anteriores.
7. **Enumeraciones.** Python recorrió:
    - 512 modelos de «lo mejor es bueno»;
    - 4.096 modelos de «bueno es mejor que malo», 57 pares de orden transitivo y punto neutro, 9 puntos neutros sin medida común y 256 valoraciones de Brogan;
    - 77.824 combinaciones para lo mejor en términos absolutos, 27 valoraciones con medida común y 511 conjuntos de situaciones sin ella.

    Son comprobaciones finitas y no sustituyen a las pruebas.
8. **Citas.** Las dos citas literales de la *Stanford Encyclopedia of Philosophy* se cotejaron con la entrada «Preferences», revisada en 2022, en la copia descargada para la v0.30.
