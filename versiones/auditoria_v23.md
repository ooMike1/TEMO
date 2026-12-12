# Auditoría filosófica y formal · Estudio v0.23

El 11 de diciembre de 2026 se ejecutaron en el proyecto Lean 4.19.0, Lake 5.0.0 y elan 4.5.0. Mathlib sigue fijada al commit `c44e0c8ee63ca166450922a373c7409c5d26b00b`. Las fuentes de v0.4 a v0.22 se conservan. Se compilaron con Lake las dieciocho raíces y cada fuente nueva por separado. Los veinte programas Python terminaron correctamente. [Registro de la verificación](resultados_v23.txt)

## Inventario lógico

Se cotejó el nombre de cada teorema nuevo con la salida efectiva de `#print axioms`. Hay 13 teoremas nuevos, con lo que el total asciende a 412. Uno es un lema auxiliar: `par_dentro`. Ninguno depende de axiomas distintos de los lógicos estándar:

- `con_el_menu_siempre_hay_mejor`, que es definicional, no depende de ningún axioma;
- `no_desperdiciar_a_medias` y `lo_que_se_lee_sin_saber` dependen de `propext` y `Quot.sound`, que introducen las instancias de decisión de la biblioteca básica y la aritmética `omega`;
- los demás dependen sólo de `propext`, que introducen los lemas de la biblioteca básica sobre listas y, en algunos, la simplificación.

Ninguno usa `Classical.choice`.

`Revelado` no importa nada. `Reglas` importa `Revelado` y los módulos `Suma` y `Mineros` de la v0.22. `SinMejor` importa `Revelado` y el módulo `Menu` de la v0.16. `no_desperdiciar_a_medias` usa `siempre_se_puede_no_desperdiciar`, de la v0.22; `sin_mejor_detras` usa `sin_maximo_no_hay_eleccion`, y `la_prioridad_no_deja_mejor`, `el_precio_de_la_prioridad`, ambos de la v0.16. El estudio cita `lo_debido_no_es_lo_mejor`, de la v0.22; está en el módulo `Mineros`, que `Reglas` importa, pero ningún teorema nuevo lo usa.

Una hipótesis filosófica pasada como argumento de un teorema no aparece en la lista de axiomas. Por eso, antes de citar un resultado, hay que leer junto a su enunciado las condiciones de la tabla siguiente.

| Resultado y clase | Premisas o elecciones de representación | Qué muestra retirar o variar una condición |
|---|---|---|
| `par_dentro`, lema auxiliar | — | — |
| `hay_mejor_si_alfa_y_gamma`, teorema | Menús como listas finitas; sólo cumplen el deber opciones del menú; gamma en su forma para pares | Sin alfa o sin gamma, ningún «mejor» explica el deber. No hace falta que el deber pueda cumplirse. Python comprueba la equivalencia en los 4.096 deberes de tres opciones. |
| `el_mejor_es_el_revelado`, teorema | El deber puede cumplirse | Sin esa condición, el «mejor» puede no ser único: Python encuentra 61 deberes de tres opciones con más de uno. |
| `lo_mejor_sale_de_lo_debido`, teorema | Las del anterior y que sólo cumplan el deber opciones del menú; el «mejor» se pide transitivo | Es el resultado de Arrow (1959) y Sen (1971) para listas finitas. Sin beta, ningún «mejor» transitivo explica el deber; la regla de no desperdiciar es un caso. |
| `lo_debido_sale_de_lo_mejor`, teorema | «Mejor» total y transitivo; menús finitos | En un menú infinito puede no haber ninguna opción al menos tan buena como todas. Sin totalidad, el deber puede no poder cumplirse. |
| `con_el_menu_siempre_hay_mejor`, teorema definicional | Cada opción se describe junto con su menú | El «mejor» que da es el propio deber con otro nombre. Lo que muestra es que la existencia de un «mejor» depende de la descripción de las opciones. |
| `maximizar_es_coherente`, teorema | Valoración entera de cada opción | Que el «mejor» leído sea la valoración se sigue del teorema anterior y de la unicidad. |
| `la_suma_y_la_garantia_se_leen`, teorema | Las reglas de la v0.22 | Son casos del anterior; lo nuevo es la lectura en la dirección inversa. |
| `no_desperdiciar_a_medias`, teorema con ejemplo | Opciones con dos niveles enteros; la regla de la v0.22 | Que «la otra no la supera» explique la regla es definicional. Lo sustantivo es que falla beta: en un menú con (1, 0) y (0, 5), añadir (2, 0) quita a (1, 0) y no a (0, 5). Python encuentra 888 pares de menús en que falla. |
| `lo_que_se_lee_sin_saber`, teorema sobre un ejemplo | Los mineros de la v0.22; dos estados; probabilidad k/n | Con otro número N de mineros, Python comprueba que la frontera de la media es (N − 1)/N. Con la garantía no hay frontera: nunca coincide. |
| `sin_mejor_detras`, teorema | El deber respeta los pares; en un menú toda opción es superada por otra; el deber puede cumplirse en ese menú | Si alguna opción del menú no es superada, el teorema no dice nada. |
| `la_prioridad_no_deja_mejor`, teorema | Las premisas de `el_precio_de_la_prioridad`, de la v0.16 | Sin la prioridad, el menú de la v0.16 no existe y el teorema no se aplica. |
| `la_cortesia_no_tiene_mejor`, teorema con ejemplo | Dos peras y dos manzanas; la norma de no tomar la última fruta de su clase, salvo que todas lo sean; descripción por si la fruta es la última | Sin la salvedad, la norma no podría cumplirse en una bandeja con una pera y una manzana. Python comprueba que ninguna de las 65.536 relaciones entre las cuatro frutas la explica. |

## Circularidad, redundancia y alcance

1. **Definiciones.** Son definicionales `con_el_menu_siempre_hay_mejor` y que «la otra no la supera» explique la regla de no desperdiciar. `maximizar_es_coherente` y `la_suma_y_la_garantia_se_leen` se siguen de los teoremas generales; lo nuevo es aplicarlos a las reglas de la v0.22. El estudio lo dice.
2. **Representación.** Los menús son listas finitas, y un «mejor» explica un deber por las opciones al menos tan buenas como todas. Explicar por las opciones no superadas es un caso, con el «mejor» «la otra no la supera». Python repite los resultados con conjuntos en lugar de listas.
3. **Condiciones.** Alfa, beta y gamma son condiciones que un deber puede cumplir o no; el estudio no las adopta como premisas. Que el deber pueda cumplirse sí se exige para la unicidad y para el resultado de Arrow y Sen.
4. **Prioridad.** La correspondencia uno a uno entre deberes coherentes y «mejores» totales y transitivos no dice cuál explica al otro. El estudio no lo decide y lo deja abierto.
5. **Premisas.** La tesis de la revisión se conserva como hipótesis, con el alcance que dice el estudio. La lectura de Kant se limita al pasaje citado; la v0.23 no examina el resto de su argumento.
6. **Registro.** La sección 9 del estudio añade 6 supuestos a los de la v0.9 a la v0.22, y todos enlazan un resultado formal o el propio estudio. Se comprobó que cada teorema enlazado existe en el archivo indicado, y que existen las anclas de los estudios anteriores.
7. **Enumeraciones.** Python recorrió los 4.096 deberes y las 512 relaciones de tres opciones, los deberes coherentes de cuatro y cinco opciones, 511 menús de las tres reglas, 56.650 casos de mineros, las 15 bandejas de la cortesía con 65.536 relaciones y el ciclo de la v0.10. Son comprobaciones finitas y no sustituyen a las pruebas.
8. **Citas.** La única cita literal es la de Kant, «nach demselben und durch dasselbe», y se cotejó con el texto de la edición de la Academia en Korpora, vol. V, páginas 62 y 63. Las paráfrasis se cotejaron así:
    - la de Kant, con las mismas páginas;
    - el ejemplo de la bandeja de Sen y su conclusión, con el borrador de Bhattacharyya, Pattanaik y Xu, páginas 7 a 9, no con el artículo de Sen;
    - la pregunta de esos autores sobre redescribir las opciones, con las páginas 4 y 9 del mismo borrador;
    - que alfa y gamma equivalen a poder explicar la elección con una relación, con el resumen de Brandt y Harrenstein;
    - que alfa y beta equivalen al axioma débil de la preferencia revelada cuando la elección está definida en todos los menús de hasta tres opciones, con el suplemento de la *Stanford Encyclopedia of Philosophy*, que cita a Sen 1971;
    - que Arrow mostró que ese axioma equivale a poder explicar la elección con una relación total y transitiva, con resúmenes de búsqueda de trabajos que lo citan, no con su artículo.

    El volumen y las páginas de Arrow, Sen 1971 y Sen 1993 proceden de fichas y resúmenes de búsqueda, no de las revistas. Para Arrow, una fuente da las páginas 121–127 y otra 121–129.
