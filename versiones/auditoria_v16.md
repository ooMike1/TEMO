# Auditoría filosófica y formal · Estudio v0.16

El 10 de diciembre de 2026 se ejecutaron en el proyecto Lean 4.19.0, Lake 5.0.0 y elan 4.5.0. Mathlib sigue fijada al commit `c44e0c8ee63ca166450922a373c7409c5d26b00b`. Las fuentes de v0.4 a v0.15 se conservan. Se compilaron con Lake las once raíces y cada fuente nueva por separado. Los trece programas Python terminaron correctamente. [Registro de la verificación](resultados_v16.txt)

## Inventario lógico

Se cotejó el nombre de cada teorema nuevo con la salida efectiva de `#print axioms`. Hay 6 teoremas nuevos, con lo que el total asciende a 355. Ninguno depende de axiomas distintos de los lógicos estándar:

- `sin_maximo_no_hay_eleccion` no depende de ningún axioma.
- `el_precio_de_la_prioridad` depende sólo de `propext`, que procede de las reglas de pertenencia a una lista.
- Los otros cuatro dependen de `propext`, `Classical.choice` y `Quot.sound`:
  - en `la_clase_sin_transitividad` y `alcance_sin_transitividad`, `Classical.choice` procede de razonar por reducción al absurdo sobre la pertenencia a la clase;
  - en `el_ejemplo_local`, de distinguir si dos daños son cercanos;
  - en `la_prima_contra_quien_puede_ser_el_ultimo`, de distinguir si un ser es o no el señalado.

`Menu` importa el módulo `Muerte` de la v0.14 y, a través de él, `Clase` de la v0.11 y `Gravedad` de la v0.10. `Ejemplo` importa `Menu` y el módulo `Ejemplo` de la v0.15, del que reutiliza la suma de niveles y sus propiedades; a través de él usa los daños y los niveles de la v0.14. `Probabilidad` no importa nada.

Una hipótesis filosófica pasada como argumento de un teorema no aparece en la lista de axiomas. Por eso, antes de citar un resultado, hay que leer junto a su enunciado las condiciones de la tabla siguiente.

| Resultado y clase | Premisas o elecciones de representación | Qué muestra retirar o variar una condición |
|---|---|---|
| `la_clase_sin_transitividad`, teorema | Gravedad, privación, pasos entre muertes y relevancia de clase; sin transitividad | La transitividad era redundante en `la_clase_contiene_todas_las_muertes` y `sin_unidad_minima` de la v0.14. Sin pasos entre muertes, la frontera de la clase puede caer entre dos muertes, como en el primer apartado del ejemplo de la privación de la v0.14. |
| `alcance_sin_transitividad`, teorema | Gravedad transitiva y privación | La dirección que construye el régimen es la de la v0.14 y da un régimen transitivo. Exigir o no la transitividad no cambia qué clases admiten un régimen. |
| `sin_maximo_no_hay_eleccion`, teorema | Elección binaria; alfa sólo para pares | Generaliza `ciclo_sin_eleccion_consistente` de la v0.10 a cualquier menú sin opción máxima. Sin alfa, la regla al estilo de Voorhoeve elige algo en todos los menús enumerados. |
| `el_precio_de_la_prioridad`, teorema | Gravedad en un par; pasos entre muertes; un daño más grave que una muerte; prioridad de una muerte más larga sobre cualquier número de ese daño | Sin la prioridad, la relevancia sólo bloquea y no fuerza ningún ciclo: `alcance_de_la_relevancia` de la v0.10. Si el daño no es más grave que ninguna muerte, la prioridad puede cumplirse sin ciclos: en el ejemplo, ningún ciclo de tres cargas pasa por la molestia. |
| `el_ejemplo_local`, ejemplo y contramodelo | Daños y niveles de la v0.14 con el dolor intenso en el nivel 4; cercanía con el factor 2; suma de niveles entre daños cercanos | Es un modelo de coherencia, no una propuesta. Es contramodelo de `el_puente_de_las_muertes` sin transitividad: cumple la gravedad y los pasos entre muertes, y ningún número de dolores intensos supera a una muerte de tres unidades. |
| `la_prima_contra_quien_puede_ser_el_ultimo`, teorema | Prima en riesgo sin límite, en su forma más débil; dos opciones que sólo difieren en un ser; un escenario en que ese ser sería el único consciente | Con un solo escenario es `la_prima_contra_el_ultimo` de la v0.15. Si otro ser sigue en todos los escenarios, la prima no se pronuncia, como comprueba Python. Con una prima con límite, el conflicto sólo aparece si la prima multiplicada por la probabilidad de ser el último pesa más que la agonía para quien la sufre; no se prueba. |

## Circularidad, redundancia y alcance

1. **Redundancia en la v0.14.** La transitividad sobraba en `la_clase_contiene_todas_las_muertes` y en `sin_unidad_minima`. Los enunciados de la v0.14 siguen siendo verdaderos; la v0.16 prueba versiones con menos premisas. `el_puente_de_las_muertes` y el cuarto apartado de `el_ejemplo_de_la_privacion` sí necesitan la transitividad, como muestra `el_ejemplo_local`.
2. **Relevancia local.** El factor 2 y la suma de niveles entre daños cercanos son elecciones de representación, no una medida que el estudio adopte. El resultado general, `el_precio_de_la_prioridad`, no depende de ellas.
3. **Prioridad.** Es la forma positiva del segundo juicio de Voorhoeve. La relevancia de la v0.10 sólo dice que ningún número de daños menores es peor que la muerte. La prioridad dice además que la muerte es peor. Sin ella no se sigue ningún ciclo.
4. **Alfa.** Se usa sólo para pares, una forma más débil que la de Sen; el resultado vale, por tanto, con la de Sen.
5. **Lecturas.** La objeción de imparcialidad contra la regla al estilo de Voorhoeve y la comparación con la dependencia de ajenos de la v0.15 no se formalizan.
6. **Probabilidad.** Que el aumento de la probabilidad de que no quede nadie sea la probabilidad de ser el último es un resultado definicional; sólo se comprueba en Python. La prima en riesgo sólo se formaliza sin límite y con inclusión de escenarios. Las cifras con seres independientes que siguen con probabilidad de un medio son ilustraciones, no estimaciones.
7. **Registro.** La sección 8 del estudio añade 7 supuestos a los de la v0.9 a la v0.15. Los 7 enlazan un resultado formal. Se comprobó que cada teorema enlazado existe en el archivo indicado.
8. **Enumeraciones.** Python recorrió 128 clases de una ventana con la molestia, el dolor intenso y cinco muertes; el ejemplo local con hasta diez personas y siete muertes, con dos asignaciones de niveles; 7140 menús de tres opciones con 36 cargas, y 512 modelos de tres seres y tres escenarios. Son comprobaciones finitas y no sustituyen a las pruebas.
9. **Citas.** El estudio sólo cita literalmente a el propio estudio, y la cita se cotejó con el estudio v0.10. Las paráfrasis se cotejaron así:
    - la de Voorhoeve y la de Sen, como en la v0.10 y la v0.11;
    - la de Temkin, con la reseña de Richard Kraut en *Notre Dame Philosophical Reviews*, no con el libro;
    - la de Horton, con el resumen indexado por un buscador. El texto completo no fue accesible: el repositorio de UCL respondió 403 y 500, y la revista, 403;
    - la de Parfit, con resúmenes de fuentes secundarias indexados por un buscador. Las páginas proceden de esas fuentes; no se cotejó el libro;
    - la de Wilkinson, con el texto publicado en la versión del Global Priorities Institute, que lleva la paginación de *Ethics*.

    Los enlaces DOI de Horton y Parfit responden 403 al acceso automático y redirigen a las páginas de la revista y de la editorial.
