# Auditoría filosófica y formal · Estudio v0.14

El 10 de diciembre de 2026 se ejecutaron en el proyecto Lean 4.19.0, Lake 5.0.0 y elan 4.5.0. Mathlib sigue fijada al commit `c44e0c8ee63ca166450922a373c7409c5d26b00b`. Las fuentes de v0.4 a v0.13 se conservan. Se compilaron con Lake las nueve raíces y cada fuente nueva por separado. Los once programas Python terminaron correctamente. [Registro de la verificación](resultados_v14.txt)

## Inventario lógico

Se cotejó el nombre de cada teorema nuevo con la salida efectiva de `#print axioms`. Hay 8 teoremas nuevos, con lo que el total asciende a 339. `graveEj_transitiva` no depende de ningún axioma. `el_puente_de_las_muertes` y `privacionEj` dependen de `propext` y `Quot.sound`. Los otros cinco dependen además de `Classical.choice`. En `la_clase_contiene_todas_las_muertes` y `sin_unidad_minima` procede de la reducción al absurdo. En `alcance_de_la_clase_con_muertes` procede de distinguir casos según una muerte esté o no en la clase alta, y los dos ejemplos la heredan. `Muerte` importa el módulo `Gravedad` de la v0.10, del que reutiliza el argumento de los pequeños pasos, y el módulo `Clase` de la v0.11. `Ejemplo` importa `Muerte` y el módulo `Reparacion` de la v0.12.

Una hipótesis filosófica pasada como argumento de un teorema no aparece en la lista de axiomas. Por eso, antes de citar un resultado hay que leer junto a su enunciado las condiciones siguientes.

| Resultado y clase | Premisas o elecciones de representación | Qué muestra retirar o variar una condición |
|---|---|---|
| `el_puente_de_las_muertes`, teorema | Transitividad, gravedad, pasos entre muertes y una muerte o un daño más grave que ella | Sin los pasos, la v0.11 admite una clase de muertes que impide sumar; el ejemplo la construye. Sin transitividad, los pasos no se encadenan. |
| `la_clase_contiene_todas_las_muertes`, teorema | Las del puente, más la privación y la relevancia de clase | Sin privación, la clase podría contener una muerte y no las más largas. |
| `alcance_de_la_clase_con_muertes`, alcance exacto | Gravedad transitiva y privación | Sin los pasos entre muertes vale el alcance de la v0.11, que sólo exige separación. |
| `sin_unidad_minima`, corolario | Las del segundo teorema, más que cada daño sea una muerte considerada o más grave que alguna | Si algún daño no es más grave que ninguna muerte, puede quedar en la clase baja, como la molestia del ejemplo. |
| `graveEj_transitiva` y `privacionEj`, lemas del ejemplo | Gravedad dada por niveles naturales | — |
| `el_ejemplo_de_la_privacion`, ejemplo y contramodelo | Dolor intenso más grave que la muerte más corta y menos que las demás; medios de la v0.12 | Sin pasos entre muertes, la clase de las muertes que quitan dos unidades o más admite un régimen. Con pasos, no. |
| `el_ejemplo_de_la_interrupcion`, ejemplo | Toda muerte más grave que cualquier daño pasajero | Con esta gravedad se conservan la clase de las muertes y la compensación. |

## Circularidad, redundancia y alcance

1. **Posponer, no evitar.** El argumento a favor de la privación es filosófico y no se formaliza. Usa la concepción del bien del estudio y el hecho de que toda vida acaba.
2. **Privación.** Se formula sólo como un orden entre muertes: una muerte que quita más futuro es más grave. No supone ninguna medida del valor del futuro. Las muertes se indexan desde la más corta que se considera, y la unidad es libre.
3. **Pasos entre muertes.** Es una premisa examinada, no un teorema. El régimen de la demostración la cumple con una persona más en cada paso.
4. **Niveles del ejemplo.** Los niveles 1 para la molestia, 4 o 2 para el dolor intenso y 3 por unidad para las muertes son una representación del orden de gravedad. No son una medida que el estudio adopte, y la suma de niveles de Python es sólo un modelo.
5. **Régimen de la demostración.** Decide primero la clase y después el número. Sirve para probar la equivalencia y no se propone.
6. **Lectura de Harris.** El ejemplo de la interrupción representa con un orden de gravedad la pretensión de seguir vivo. Adoptarla exige aplicar la premisa de gravedad a esa pretensión y no a la gravedad para quien sufre.
7. **Compensación sobre lo que queda sin compensar.** El estudio la menciona como salida, pero no se formaliza.
8. **Registro.** La sección 8 del estudio añade 7 supuestos a los de la v0.9 a la v0.13. De ellos, 6 enlazan un resultado formal. Se comprobó que cada teorema enlazado existe en el archivo indicado.
9. **Enumeraciones.** Python recorrió 128 clases sobre siete daños, con cinco muertes y una ventana de 35 cargas, con las dos gravedades del ejemplo. Recorrió también los 4 límites posibles entre muertes, una suma de niveles para muertes de 1 a 10 unidades y 182 repartos de medios. Son comprobaciones finitas y no sustituyen a las pruebas.
10. **Citas.** El estudio no contiene citas literales. La paráfrasis de Harris se cotejó con el texto del capítulo reimpreso en la antología de Kuhse, Schüklenk y Singer. La de Epicuro y la tesis de Nagel se cotejaron con la entrada «Death» de Luper en la *Stanford Encyclopedia of Philosophy* y con los datos bibliográficos de Nagel, no con su artículo. La de McMahan se cotejó con la reseña de Lacewing, no con el libro. La sucesión de Norcross procede de la v0.10.
