# Auditoría filosófica y formal · Estudio v0.24

El 11 de diciembre de 2026 se ejecutaron en el proyecto Lean 4.19.0, Lake 5.0.0 y elan 4.5.0. Mathlib sigue fijada al commit `c44e0c8ee63ca166450922a373c7409c5d26b00b`. Las fuentes de v0.4 a v0.23 se conservan. Se compilaron con Lake las diecinueve raíces y cada fuente nueva por separado. Los veintiún programas Python terminaron correctamente. [Registro de la verificación](resultados_v24.txt)

## Inventario lógico

Se cotejó el nombre de cada teorema nuevo con la salida efectiva de `#print axioms`. Hay 9 teoremas nuevos, con lo que el total asciende a 421. Ninguno depende de axiomas distintos de los lógicos estándar:

- `exigir_lo_que_se_ve` depende sólo de `propext`, que introduce `Int.le_trans`, de la biblioteca básica;
- los demás dependen de `propext` y `Quot.sound`, que introduce la aritmética `omega`.

Ninguno usa `Classical.choice`. En una primera versión, `el_deber_va_antes` lo usaba porque `omega` trabajaba con una hipótesis sobre una decisión booleana; se sustituyó ese paso por `Int.lt_of_le_of_lt`.

`Exigir` no importa nada. `Reglas` importa el módulo `Compromiso` de la v0.21 y el módulo `Suma` de la v0.22. `Dependencia` importa `Exigir`, `Reglas` y el módulo `Mineros` de la v0.22. `las_reglas_no_ven_la_devolucion` y `el_deber_va_antes` usan `romper_pagando`, de la v0.21; `la_urgencia_segun_lo_sabido` usa las definiciones `media` y `garantia`, de la v0.22. El estudio cita `la_voluntad_no_se_ve`, de la v0.20, y los módulos `Silencio` y `Urgencia` de la v0.8; ningún módulo nuevo los importa.

Una hipótesis filosófica pasada como argumento de un teorema no aparece en la lista de axiomas. Por eso, antes de citar un resultado, hay que leer junto a su enunciado las condiciones de la tabla siguiente.

| Resultado y clase | Premisas o elecciones de representación | Qué muestra retirar o variar una condición |
|---|---|---|
| `las_reglas_no_ven_la_devolucion`, teorema; la parte de la vía personal es un corolario de la v0.21 | Cantidades enteras; la devolución es un traspaso y cada opción de quien recibe es (v − r, r − x); x ≥ 0 y v > 0; reglas de la v0.19 y de la v0.22 | Que todas las devoluciones sumen lo mismo es aritmética. La parte de la vía personal es `romper_pagando` con v, x y r en lugar de g, l y c. Si devolver costara y diera cantidades distintas, la suma sí distinguiría la devolución; no se formaliza. Python lo comprueba en 255 pares. |
| `exigir_lo_que_se_ve`, teorema | Las exigencias se calculan con lo que se ve; hay un piso compatible con lo visible que acota toda ganancia compatible | Si el piso no fuera una ganancia compatible, lo exigible sin imponer llegaría hasta la menor ganancia compatible, no hasta el piso. Python comprueba la equivalencia con el mínimo en 504 casos. |
| `en_especie_y_en_dinero`, teorema con dos casos | En especie, cualquier ganancia desde 0 es compatible con lo visible; en dinero, lo recibido es el triple de lo enviado y se ve | Son casos del anterior. Si en especie se supiera que se ganó al menos una cantidad, podría exigirse hasta ella. Python: 81 de 1.296 exigencias no imponen en especie, y 1.944 de 20.736 en dinero. |
| `la_exigencia_callada`, teorema | Cuidar es devolver lo adelantado hasta donde alcance lo ganado; el piso de lo visible | La primera parte es aritmética. La segunda caracteriza ese cuidado como el mayor deber que no impone ni hace ganar a quien confió. La tercera se sigue de `exigir_lo_que_se_ve` y vale igual para cualquier otra cuantía mayor que el piso. |
| `aceptar_revela`, teorema | La oferta es positiva; quien recibe acepta si y sólo si no le deja peor; la oferta y la respuesta se ven | Con una oferta nula todos aceptan, y lo que se pida a quien rechaza no llega a aplicarse; Python lo comprueba. Si se acepta sin saber, la respuesta ya no revela lo ganado: véase el siguiente. Python: 90 de 405 exigencias no imponen. |
| `aprovechar_sabiendo_el_precio`, teorema | Usar obliga a pagar r; quien sabe el precio usa si le compensa; quien no lo sabe, si gana algo | Sin saber el precio, el pago impone exactamente cuando lo ganado es positivo y menor que r. Python: 10 de 54 casos. |
| `el_deber_va_antes`, teorema | Quien recibe sólo cumple lo exigible; x > 0 y v > 0; cantidades enteras; lo ganado no se ve; la vía personal de la v0.19 | Con cantidades divisibles, basta v > x para que una promesa haga ganar a los dos; la condición x + 1 < v se debe a usar enteros, y Python lo comprueba con fracciones. Con quien cumple la exigencia callada, confiar no hace perder, pero tampoco ganar. |
| `cumplir_o_avisar`, teorema por análisis de casos | Tres salidas; avisar a tiempo devuelve la alternativa y tarde no; lo cumplido vale al menos la alternativa; la regla de la dependencia | Si lo cumplido valiera menos que la alternativa, pasado el plazo ninguna salida cumpliría la regla; Python lo comprueba. Con la fidelidad de Scanlon, avisar no bastaría. Python: 72 casos. |
| `la_urgencia_segun_lo_sabido`, teorema | El dueño reembolsa x en todo caso; L ≥ 0 y x > 0; media y garantía de la v0.22 | Con la media, el resultado depende de k/n; la garantía no mira probabilidades y siempre da un desenlace peor. Python: 192 de 504 casos no dejan peor con la media, y en 88 de ellos puede salir mal. |

## Circularidad, redundancia y alcance

1. **Definiciones.** Todos los teoremas son sencillos. Son aritméticas la parte de la suma de `las_reglas_no_ven_la_devolucion` y la primera de `la_exigencia_callada`. `en_especie_y_en_dinero` aplica `exigir_lo_que_se_ve`, y `cumplir_o_avisar` recorre los casos de la regla. Lo que aportan está en el modelo y en lo que separan: lo que se debe, calculado con lo que sabe quien debe, y lo que puede exigirse, calculado con lo que ven los demás. El estudio lo dice.
2. **Representación.** Las cantidades son enteras, la devolución es un traspaso e imponer se mide frente a no haber confiado. Ese criterio es de bienestar: no recoge la autonomía, y el estudio deja abierta la diferencia en el juego del dinero.
3. **Premisas.** La regla de la dependencia es una premisa normativa propuesta. El cuidado como devolución hasta donde alcance lo ganado es una lectura mínima de Løgstrup, elegida como representación. El reembolso de urgencia juzgado con la media es una hipótesis alternativa. La pregunta de la revisión se responde con el alcance que dice el estudio.
4. **Conducta.** Que quien recibe sólo cumpla lo exigible es un supuesto descriptivo. El estudio no supone que las personas sean así. Es el caso en que se aplica el argumento de Hume, y el estudio dice qué cambia sin él.
5. **Versiones anteriores.** La v0.24 no contradice la premisa de respeto a la confianza de la v0.7, el silencio y el consentimiento presunto de la v0.8, el consentimiento real de la v0.13 ni el compromiso de la v0.21. El reembolso de urgencia extiende al pago el consentimiento presunto de la v0.8, que sólo vale cuando no puede preguntarse; la v0.13 trataba casos en que sí podía.
6. **Registro.** La sección 11 del estudio añade 9 supuestos a los de la v0.9 a la v0.23, y todos enlazan un resultado formal o el propio estudio. Se comprobó que cada teorema enlazado existe en el archivo indicado, y que existen las anclas de los estudios anteriores.
7. **Enumeraciones.** Python recorrió 255 pares de caso y devolución, 504 conjuntos de ganancias, 1.296 exigencias en especie y 20.736 en dinero, 49 casos de cuidado, 405 exigencias que usan la respuesta, 54 casos de aprovechamiento, 40 de los granjeros, 72 de dependencia y 504 de urgencia. Son comprobaciones finitas y no sustituyen a las pruebas.
8. **Citas.** Se cotejaron las citas literales así:
    - las de Hume, con el texto del *Tratado*, 3.2.5.7–8, en davidhume.org;
    - las de Løgstrup, con el capítulo 1 de la traducción inglesa de 2020, en una copia en PDF de las páginas 9 a 26 de esa edición;
    - las del Código Civil, con los artículos 1888 y 1893 del texto consolidado del BOE;
    - la respuesta de Nozick, «surely not», con la entrada «Political Obligation» de la *Stanford Encyclopedia of Philosophy*, sección 4.2, no con el libro. Que «The Principle of Fairness» empieza en la página 90 se cotejó con el índice de una copia del libro.

    El principio de fidelidad de Scanlon se parafrasea a partir de la entrada «Promises» de la misma enciclopedia, sección 3.1, que lo transcribe con la página 304. El diseño del juego de la confianza, con 10 dólares por participante y lo enviado triplicado, procede de descripciones de otros autores, no del artículo. Los traductores y la editorial de Løgstrup proceden de resúmenes de búsqueda.

    En una respuesta previa a esta versión se dijo que la exigencia de Løgstrup no da al otro derecho a reclamarla. Esa fórmula venía de un resumen de otro autor. El texto cotejado dice que la exigencia es callada y que el otro no está en condiciones de decir en qué consiste. El estudio sólo usa el texto cotejado.
