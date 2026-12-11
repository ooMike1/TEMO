# Auditoría filosófica y formal · TEMO v0.13

El 9 de diciembre de 2026 se ejecutaron en el proyecto Lean 4.19.0, Lake 5.0.0 y elan 4.5.0. Mathlib sigue fijada al commit `c44e0c8ee63ca166450922a373c7409c5d26b00b`. Las fuentes de v0.4 a v0.12 se conservan. Se compilaron con Lake las ocho raíces y cada fuente nueva por separado. Los diez programas Python terminaron correctamente. [Registro de la verificación](TEMO_resultados_v13.txt)

## Inventario lógico

Se cotejó el nombre de cada teorema nuevo con la salida efectiva de `#print axioms`. Hay 4 teoremas nuevos, con lo que el total asciende a 331. `unanimidad_finita` sólo depende de `propext`. `la_mas_reacia_fija_el_numero` depende de `propext` y `Quot.sound`. `pareto_ex_ante_y_clase` depende además de `Classical.choice`, porque obtiene por reducción al absurdo una actitud que nunca prefiere A; `el_ejemplo_del_riesgo` hereda esa dependencia. `Riesgo` importa el módulo `Clase` de la v0.11. `Ejemplo` importa `Riesgo` y el módulo `Ejemplo` de la v0.11, del que toma los cuatro daños y la gravedad completa.

Una hipótesis filosófica pasada como argumento de un teorema no aparece en la lista de axiomas. Por eso, antes de citar un resultado hay que leer junto a su enunciado las condiciones siguientes.

| Resultado y clase | Premisas o elecciones de representación | Qué muestra retirar o variar una condición |
|---|---|---|
| `unanimidad_finita`, lema | Una lista finita de actitudes y preferencias que crecen con el número | Con infinitas actitudes de umbral creciente, cada una preferiría A a partir de algún número y no habría un número común. |
| `pareto_ex_ante_y_clase`, alcance exacto | Gravedad transitiva, clases separadas, un daño alto y otro bajo, actitudes finitas y crecientes | Sin separación, la relevancia de clase no tiene régimen. Sin finitud o sin crecimiento, puede no haber un número común aunque nadie rechace siempre el riesgo. |
| `la_mas_reacia_fija_el_numero`, caracterización | Actitudes descritas por un umbral y un número positivo | Con cero personas, la equivalencia fallaría en una población sin actitudes; por eso se exige un número positivo. |
| `el_ejemplo_del_riesgo`, ejemplo y contramodelo | Los cuatro daños de la v0.11, la muerte como clase alta, el dolor intenso como daño menor y umbrales 10 y 1000 | Si se añade una víctima conocida sin umbral, el criterio no se pronuncia y la clase vuelve a ser posible. |

## Circularidad, redundancia y alcance

1. **Desplazamiento.** La sección 2 del tratado no añade teoremas. Aplica `alcance_de_la_reparacion` de la v0.12 a lo que pierden los pagadores y `relevancia_monotona` de la v0.11 para comparar la premisa desplazada con la original. Comparar los planes por lo que dejan sin compensar es una elección de representación.
2. **Pareto antes del daño.** Se formula sólo para la elección entre las políticas A y B. Es un esquema de premisa para ese par, no el principio general.
3. **Modelo de riesgo.** La población es grande y fija, y las posiciones se reparten al azar con iguales probabilidades. La preferencia de cada actitud es abstracta; sólo se supone que crece con el número. Los umbrales del ejemplo corresponden a valorar los riesgos con la propia escala de cada persona, y Python lo comprueba con fracciones exactas.
4. **Unanimidad.** El criterio exige que todas las actitudes presentes prefieran A. No se modelan criterios de mayoría.
5. **Víctima conocida.** Se representa como una actitud sin umbral. En rigor, quien sabe que morirá ya no está antes del daño; el modelo recoge que nunca preferirá A.
6. **Consentimiento real.** Es una propuesta normativa que el tratado apoya en `necesidad_y_veto` de la v0.6 y en el consentimiento presunto de la v0.8. La v0.13 no la formaliza.
7. **Tercera salida.** Restringir el juicio previo a lo que admite compensación es compatible con la clase por definición: con capacidad nula para la muerte, el criterio restringido nunca se aplica a la política A. No se formaliza.
8. **Registro.** La sección 7 del tratado añade 9 supuestos a los de la v0.9 a la v0.12. De ellos, 8 enlazan un resultado formal. Se comprobó que cada teorema enlazado existe en el archivo indicado.
9. **Enumeraciones.** Python comprobó la representación por umbrales en 39.780 combinaciones de población, número y umbral, y la unanimidad y el criterio en 119 poblaciones con hasta tres actitudes. Comprobó también el ejemplo y que, con un número fijo de pagadores, la parte de cada uno crece con el número compensado. Son comprobaciones finitas y no sustituyen a las pruebas.
10. **Citas.** El tratado no contiene citas literales. La paráfrasis de Harsanyi se cotejó con los datos bibliográficos y con resúmenes de exposiciones secundarias de su teorema de agregación, no con el artículo. La de Frick se cotejó con los datos bibliográficos y con descripciones secundarias de su contractualismo antes del daño, no con el artículo. La de Fleurbaey y Voorhoeve se cotejó con la ficha del repositorio de la LSE y con resúmenes de su versión de trabajo, no con el capítulo.
