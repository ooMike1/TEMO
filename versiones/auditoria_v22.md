# Auditoría filosófica y formal · Estudio v0.22

El 11 de diciembre de 2026 se ejecutaron en el proyecto Lean 4.19.0, Lake 5.0.0 y elan 4.5.0. Mathlib sigue fijada al commit `c44e0c8ee63ca166450922a373c7409c5d26b00b`. Las fuentes de v0.4 a v0.21 se conservan. Se compilaron con Lake las diecisiete raíces y cada fuente nueva por separado. Los diecinueve programas Python terminaron correctamente. [Registro de la verificación](resultados_v22.txt)

## Inventario lógico

Se cotejó el nombre de cada teorema nuevo con la salida efectiva de `#print axioms`. Hay 9 teoremas nuevos, con lo que el total asciende a 399. Dos son lemas auxiliares: `hay_maximo` y `mem_ayuda`. Ninguno depende de axiomas distintos de los lógicos estándar:

- `no_desperdiciar_no_decide_los_mineros`, que se prueba sólo con `decide`, no depende de ningún axioma;
- `mem_ayuda` depende sólo de `propext`, que introduce la simplificación;
- los demás dependen de `propext` y `Quot.sound`, que introducen las instancias de decisión de la biblioteca básica, las tácticas de simplificación y la aritmética `omega`.

Ninguno usa `Classical.choice`.

`Mineros` y `Desperdicio` no importan nada; `Suma` importa `Desperdicio`, y `Estanque`, `Suma`. La v0.22 no importa módulos de versiones anteriores. `la_suma_no_deja_merito` usa `siempre_se_puede_no_desperdiciar`; `el_estanque_y_la_granada` y `tres_reglas_una_familia` usan `cuando_obliga_ayudar`. El estudio cita sin importarlos `omision_informada_con_y_sin_deber` y `toda_reparacion_factible_puede_ser_incompatible`, de la v0.7.

Una hipótesis filosófica pasada como argumento de un teorema no aparece en la lista de axiomas. Por eso, antes de citar un resultado, hay que leer junto a su enunciado las condiciones de la tabla siguiente.

| Resultado y clase | Premisas o elecciones de representación | Qué muestra retirar o variar una condición |
|---|---|---|
| `lo_debido_no_es_lo_mejor`, teorema sobre un ejemplo | Diez mineros y dos estados; cada acto se describe por los que salva en cada estado; lo que se garantiza es el mínimo de los dos, y la media pondera los estados con una probabilidad k/n | Que no tapar ninguno no sea lo mejor en ningún estado se mantiene mientras salve a menos que tapar el pozo acertado. Con otra regla para actuar sin saber cambia lo debido: la media deja de preferir no tapar ninguno fuera del margen de 1/10 a 9/10. Con otros números, Python comprueba que no tapar ninguno gana en la media para alguna probabilidad si y sólo si salva a más de la mitad. |
| `no_desperdiciar_no_decide_los_mineros`, comprobación por cálculo | Dos personas representativas, el minero de más abajo y uno de los otros nueve; 1 si vive y 0 si muere; la comparación recorre los dos estados | Con los diez mineros por separado, sea o no el mismo el de más abajo en cada pozo, la regla sigue permitiendo los tres actos: Python lo comprueba. Si un acto fuera mejor para alguien en algún estado y no peor para nadie en ninguno, la regla sí decidiría. |
| `hay_maximo`, lema auxiliar | Lista finita no vacía; cualquier valoración entera | — |
| `siempre_se_puede_no_desperdiciar`, teorema | Opciones con dos niveles enteros; menú finito | La suma sólo se usa en la prueba: la regla puede cumplirse sin comparar a unas personas con otras. Con tres personas, Python lo comprueba. En un menú infinito en el que cada opción da más a todos que la anterior, ninguna opción estaría permitida. |
| `mem_ayuda`, lema auxiliar | — | — |
| `cuando_obliga_ayudar`, teorema | Dos opciones, no ayudar y ayudar; ayudar cuesta k, no negativo, a quien ayuda y da b al otro | Si ayudar beneficiara a quien ayuda, la regla de no desperdiciar obligaría siempre que el otro no pierda, y la suma, también si el otro pierde menos de lo que gana quien ayuda: Python lo comprueba. |
| `la_suma_no_deja_merito`, teorema con una parte definicional | Las del anterior; el deber según la suma se mide con la suma de los dos niveles | Que todo lo que permite la suma valga lo mismo es definicional. Lo sustantivo es la comparación: lo que pide la suma lo permite la regla de no desperdiciar, y no al revés. En 5.348 de 16.275 menús, la regla permite opciones que suman distinto. |
| `el_estanque_y_la_granada`, teorema con ejemplo | Clases de gravedad con valores naturales y monótonas; `clase3` con límites en 0 y en 5; mojarse cuesta 1 y una muerte pesa 100; los tres salvados de la granada cuentan como un solo otro con 300 | Sin monotonía, la regla de clases podría obligar donde la suma no. Si no perder nada no es de una clase más baja que todo daño, puede no obligar donde obliga la regla de no desperdiciar. Con los tres salvados como personas distintas, nada cambia: Python lo comprueba. Con otros límites, el estanque y la granada dependen de la clase en que caiga cada daño. |
| `tres_reglas_una_familia`, teorema | El menú de ayudar; k no negativo; dos clases, no perder nada y perder algo, y una clase para cada cantidad | La identidad vale en este menú. Con más opciones, la regla de clases no está definida y la comparación no se aplica. |

## Circularidad, redundancia y alcance

1. **Definiciones.** Es definicional la primera parte de `la_suma_no_deja_merito`: lo debido según la suma es lo que más suma, así que todo lo debido suma lo mismo. `tres_reglas_una_familia` se sigue directamente de `cuando_obliga_ayudar`; lo nuevo es la lectura, que pone las tres reglas en una sola familia. El estudio lo dice.
2. **Representación.** Cada opción da un nivel a quien elige y otro a una persona distinta. En la granada, los tres salvados cuentan como uno solo. En los mineros, dos personas representan a los diez. Python comprueba con más personas que nada de esto cambia los resultados citados.
3. **Sin saber.** Lo que se garantiza y la media son dos criterios alternativos. Que no tapar ninguno sea lo debido es obvio para Kolodny y MacFarlane; en el modelo vale siempre con el primero y, con el segundo, sólo con una probabilidad entre 1/10 y 9/10.
4. **El principio de Singer.** Las dos lecturas de «comparable», «igual o mayor» y «de la misma clase», son interpretaciones de la v0.22, no de Singer. La primera concuerda con su admisión de que podría haber que dar hasta igualar el sufrimiento propio y el evitado, que él mismo presenta sólo como posible.
5. **Premisas.** Que lo debido se juzgue con lo que se sabe es una premisa normativa propuesta. Las tres reglas de deber son hipótesis alternativas, y el estudio no adopta ninguna. La tesis de la revisión se conserva como hipótesis, con el alcance que dice el estudio.
6. **Registro.** La sección 9 del estudio añade 7 supuestos a los de la v0.9 a la v0.21, y todos enlazan un resultado formal o el propio estudio. Se comprobó que cada teorema enlazado existe en el archivo indicado, y que existen las anclas de los estudios anteriores.
7. **Enumeraciones.** Python recorrió 5.150 probabilidades y 90 variantes de los mineros, los tres actos sin saber con dos y con diez mineros, 36.714 menús de no desperdiciar, 60 casos de ayuda y otros con beneficio para quien ayuda, 16.275 menús de mérito y 1.056 casos de reglas de clases, además del estanque, la granada, el límite entre clases y las dos clasificaciones extremas. Son comprobaciones finitas y no sustituyen a las pruebas.
8. **Citas.** La única cita literal es de la v0.7, y se cotejó con su desarrollo. Las paráfrasis se cotejaron así:
    - el caso de los mineros, con la versión de los autores de «Ifs and Oughts», del 2 de julio de 2010, páginas 1 y 2 y notas 1 y 2;
    - las de Singer, con la reproducción del artículo en Giving What We Can, no con la revista;
    - la de Urmson, con la entrada «Supererogation» de la *Stanford Encyclopedia of Philosophy*, sección 2, no con su texto.

    El volumen y las páginas de Kolodny y MacFarlane y de Singer proceden de resúmenes de búsqueda, no de las revistas. La referencia de Regan es la que dan Kolodny y MacFarlane, y la de Urmson, la de la bibliografía de la *Stanford Encyclopedia of Philosophy*.
