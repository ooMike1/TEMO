# Auditoría filosófica y formal · Estudio v0.32

El 11 de diciembre de 2026 se ejecutaron en el proyecto Lean 4.19.0, Lake 5.0.0 y elan 4.5.0. Mathlib sigue fijada al commit `c44e0c8ee63ca166450922a373c7409c5d26b00b`. Las fuentes de v0.4 a v0.31 se conservan. Se compilaron con Lake las veintisiete raíces, la entrada común `lean/Estudio.lean` y cada fuente nueva por separado. Los veintinueve programas Python terminaron correctamente. [Registro de la verificación](resultados_v32.txt)

## Inventario lógico

Se cotejó el nombre de cada teorema nuevo con la salida efectiva de `#print axioms`. Hay 3 teoremas nuevos, con lo que el total asciende a 471. Ninguno depende de ningún axioma: `mejor_bien_conocido`, `el_menos_malo` y `objetivo_y_conocido`.

La quinta parte de `mejor_bien_conocido` y la cuarta de `el_menos_malo` usan la segunda de `sin_bien_supremo`, de la v0.30, que tampoco depende de axiomas. La tercera parte de `mejor_bien_conocido` y la décima y la undécima de `el_menos_malo` dividen casos según si algo es bueno. Para no usar la lógica clásica, piden que «bueno» sea decidible. La novena parte de `el_menos_malo` concluye una doble negación: no puede ser que lo mejor conocido no sea bueno. Las partes con números concretos se comprueban con `decide`, y la pertenencia a una lista se prueba con sus constructores. La última parte de `objetivo_y_conocido` usa `Nat.lt_irrefl`, `Nat.lt_trans`, `Nat.lt_succ_self` y `Nat.succ_ne_self`, que no dependen de axiomas.

`BienConocido` importa `Supremo`, de la v0.30, y `Gravedad`, de la v0.10, por la dominancia. `MenosMalo` importa `BienConocido` y `Absoluto`, de la v0.31, por «bueno es mejor que malo» y por la lectura estricta de lo mejor. `Objetivo` importa `MenosMalo`. Sólo se usa un teorema importado, `sin_bien_supremo`, que no depende de axiomas. El estudio cita resultados de la v0.10, la v0.22, la v0.28, la v0.29, la v0.30 y la v0.31.

Una hipótesis filosófica pasada como argumento de un teorema no aparece en la lista de axiomas. Por eso, antes de citar un resultado, hay que leer junto a su enunciado las condiciones de la tabla siguiente.

| Resultado y clase | Premisas o elecciones de representación | Qué muestra retirar o variar una condición |
|---|---|---|
| `mejor_bien_conocido`, teorema en (1), (2), (3) y (5) y modelos en (4), (6) y (7) | La definición propuesta: un bien conocido mejor que todos los demás bienes conocidos; «bueno es mejor» como en la v0.30; «bueno» decidible en (3); bienes conocidos en una lista finita y «mejor» transitivo, irreflexivo y decidible en (5); sin medida común, la dominancia con (1, 1) como punto neutro | Sin «bueno es mejor», el mejor bien conocido puede no superar algo neutro. Con empates o sin medida común entre bienes, puede no existir. Python: de 703 combinaciones con algún bien conocido y órdenes sin círculos, falta en 73; sin medida común, de 448 conjuntos con algún bien, falta en 64, y en otros 64 no supera algo que no es bueno. |
| `el_menos_malo`, teorema en (1) a (4) y (8) a (11) y modelos en (5) a (7) | Lo mejor conocido como lo que nada de lo conocido supera; el menos malo como un mal conocido que ningún otro mal conocido supera; la lectura estricta como la de la v0.31 con «malo» vacío; «bueno es mejor que malo» como en la v0.31; asimetría en (10); «bueno» decidible en (10) y (11); de dos bienes distintos, uno mejor que el otro, en (11) | Con la lectura estricta, el puesto se pierde sin conocer nada mejor. Si lo mejor conocido tuviera que ser bueno, el menos malo sería bueno y malo. Si no se conoce ningún bien, un mal puede compartir el puesto con algo que no es malo. Si los bienes no se pueden ordenar, lo mejor conocido y el mejor bien conocido pueden diferir. Python: de 152 combinaciones de órdenes y conocimientos, hay varios mejores conocidos en 31, y la lectura estricta pierde el puesto en 54 casos; de 1.216 con males, un mal comparte el puesto con algo que no es malo en 126; con «bueno es mejor», un bien conocido y bienes sin ordenar, los dos «mejores» difieren en 37 de 109. |
| `objetivo_y_conocido`, teorema en (1), (3) y (4) y modelo en (2) | Perspectivas con «bueno» y «mejor» iguales para todas; lo conocido como predicado que varía de una persona a otra o como todo lo que puede conocerse; bienes que valen números naturales, mejores cuanto mayores | La parte (1) necesita que «bueno» y «mejor» sean iguales para todas las perspectivas. Si lo conocido varía, lo mejor cambia aunque el juicio sea igual. Si cuenta todo lo que puede conocerse y hay infinitos bienes cada vez mejores, no hay mejor bien. Python: de 225 pares de conocimientos, en 140 cambia el mejor bien conocido. |

## Circularidad, redundancia y alcance

1. **Definiciones.** Varias partes son casi inmediatas:
    - las dos primeras de `mejor_bien_conocido`, que aplican la definición;
    - las tres primeras, la octava y la novena de `el_menos_malo`;
    - la primera y la tercera de `objetivo_y_conocido`.

    Lo sustantivo está en la separación de los dos «mejores», en los contramodelos y en la comparación de las lecturas: el bien que no supera a algo neutro, la falta de un mejor bien entre bienes sin medida común, el mal que comparte el puesto con algo neutro, la pérdida del puesto en la lectura estricta y la falta de un mejor bien entre infinitos. El estudio lo dice.
2. **Representación.** «Bueno» y «malo» son predicados que no comparan, y «mejor», una relación. Lo conocido es un predicado. «Hasta que se conozca algo mejor» se representa con la definición de lo mejor conocido, no con un tiempo: lo conocido después incluye lo conocido antes. Las perspectivas sólo aparecen en `objetivo_y_conocido`. Sin medida común, «mejor» es la dominancia y el punto neutro es (1, 1).
3. **Premisas.** La versión no cambia las normas N1 a N5. Las dos propuestas entran como definiciones, y sus lecturas, como hipótesis alternativas. La asimetría, la transitividad, la decidibilidad y la finitud entran como hipótesis de los teoremas. «Lo mejor en términos objetivos es el mejor bien conocido» se lee como «un bien conocido mejor que todos los demás bienes conocidos». «El menos malo es objetivamente el mejor conocido hasta que se conozca algo objetivamente mejor» se lee como «lo mejor conocido es lo que nada de lo conocido supera», y el menos malo es su caso cuando sólo se conocen males.
4. **Lecturas de los autores.** La lectura comparativa del mal menor se atribuye a Aristóteles y a Leibniz por los pasajes citados en la v0.30. La elección de lo que nada supera se toma de la entrada «Preferences» de la *Stanford Encyclopedia of Philosophy*, citada en la v0.31. Lo de Kolodny y MacFarlane procede de la v0.22.
5. **Versiones anteriores.** La v0.32 arregla la definición de la v0.31 y precisa el problema de la v0.30: entre bienes sin medida común o infinitos puede no haber un mejor bien. Reutiliza el resultado sobre lo que nada supera de la v0.30, la lectura estricta y «bueno es mejor que malo» de la v0.31 y la dominancia de la v0.10.
6. **Registro.** La sección 7 del estudio añade 4 supuestos a los de la v0.9 a la v0.31, y todos enlazan un resultado formal. Se comprobó que cada teorema enlazado existe en el archivo indicado y que existen las anclas de los estudios anteriores.
7. **Enumeraciones.** Python recorrió:
    - 4.096 combinaciones de «mejor», bienes y conocimientos, 1.216 con órdenes sin círculos y 511 conjuntos de situaciones sin medida común;
    - 152 combinaciones de órdenes y conocimientos, 1.216 con males, 1.216 con bienes, 9.728 con bienes y males, y los mismos 511 conjuntos;
    - 225 pares de conocimientos, 1.216 combinaciones de órdenes, bienes y conocimientos, y 59 listas de bienes cada vez mejores.

    Son comprobaciones finitas y no sustituyen a las pruebas.
8. **Citas.** La versión no añade citas literales.
