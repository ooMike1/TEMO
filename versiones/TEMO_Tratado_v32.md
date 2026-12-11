# TEMO v0.32 · ¿Qué es lo mejor en términos objetivos?

¿Qué es lo mejor en términos objetivos, si sólo puede juzgarse desde lo que se conoce? Después de la v0.31 se propusieron dos ideas: lo mejor en términos objetivos es el mejor bien conocido, y el menos malo es objetivamente el mejor conocido hasta que se conozca algo objetivamente mejor. **La primera arregla lo que fallaba en la v0.31: sólo compiten los bienes, así que ni un mal ni algo neutro pueden ser lo mejor, y sin bienes conocidos no hay nada mejor en términos objetivos. A cambio, «lo mejor es bueno» se cumple por definición y deja de ser un axioma. La segunda separa dos «mejores»: lo mejor conocido, lo que nada de lo conocido supera, puede ser un mal, el menos malo; lo mejor en términos objetivos siempre es bueno. Con «bueno es mejor», si se conoce algún bien y los bienes se pueden ordenar, coinciden. Así hay un «mejor» en una elección trágica sin llamar bueno al mal menor. «Hasta que se conozca algo mejor» fija una lectura de «mejor»: lo que nada supera. Con ella siempre hay algo mejor conocido entre opciones finitas, pero puede haber varios. «Objetivo» y «conocido» se concilian si la comparación es igual para todos: cambia lo que cada uno conoce, no el juicio. Si «conocido» es lo que puede conocerse, lo mejor es igual para todos, pero puede no existir.** [Demostraciones en Lean](../lean/TEMO_v32.lean)

La [v0.31](TEMO_Tratado_v31.md) se conserva íntegra. Esta versión examina las dos propuestas que siguieron a ella.

## 1. El problema

La [v0.31](TEMO_Tratado_v31.md#4-lo-mejor-en-términos-absolutos) examinó una definición: lo mejor en términos absolutos es aquello frente a lo cual todo lo conocido comparable es malo o peor. Con ella, «lo mejor es bueno» puede hacer bueno el mal mayor, si sólo se conocen males, o lo que no se puede comparar con nada conocido. Después se propusieron dos ideas:

- lo mejor en términos objetivos es el mejor bien conocido;
- el menos malo es objetivamente el mejor conocido hasta que se conozca algo objetivamente mejor.

La primera reserva «lo mejor» para los bienes. La segunda da un «mejor» también cuando sólo se conocen males, sin llamarlo bueno, y lo hace provisional.

La TEMO ya tenía varias piezas:

- La [v0.29](TEMO_Tratado_v29.md#2-los-dos-axiomas) llama objetiva a una verdad que es verdadera para todos.
- La [v0.22](TEMO_Tratado_v22.md#2-lo-mejor-y-lo-que-se-sabe) distinguió lo mejor de verdad de lo mejor según lo que se sabe.
- La [v0.30](TEMO_Tratado_v30.md#5-el-bien-supremo) mostró que entre infinitas opciones puede no haber ninguna que nada supere y que, sin medida común, puede no haber ninguna mejor que todas.
- La [v0.31](TEMO_Tratado_v31.md#4-lo-mejor-en-términos-absolutos) citó la alternativa de la teoría de la elección para cuando las comparaciones no son completas: elegir lo que nada supera.
- La [v0.10](TEMO_Tratado_v10.md#2-lo-que-ya-se-sigue) compara sin medida común mediante la dominancia.

## 2. El mejor bien conocido

**Modelo.** Unas cosas se conocen, unas son buenas y unas son mejores que otras. El mejor bien conocido es un bien conocido que es mejor que todos los demás bienes conocidos. Sin medida común, «mejor» es la dominancia entre autonomía y saber, y es bueno lo que supera al punto neutro con autonomía 1 y saber 1.

**Resultado.**

- Lo mejor en términos objetivos es bueno por definición.
- Si no se conoce nada bueno, no hay nada mejor en términos objetivos.
- Con «bueno es mejor», el mejor bien conocido es mejor que todo lo demás que se conoce.
- Sin medida común, entre una situación con autonomía 2 y saber 2, que es buena, y otra con 0 y 3, que no es buena ni mala, la primera es el mejor bien conocido y no es mejor que la segunda.
- Hay un mejor bien conocido si se conoce algún bien, los bienes conocidos son finitos, «mejor» es transitivo, nada es mejor que sí mismo y, de dos bienes distintos, uno es mejor que el otro.
- No lo hay entre las situaciones con 1 y 2 y con 2 y 1, dos bienes sin medida común, ni entre dos bienes igual de buenos.

[El mejor bien conocido](../lean/TEMO_v32/BienConocido.lean)

**Lectura.** La definición arregla lo que fallaba en la v0.31. Sólo compiten los bienes, así que ni el mal mayor ni lo que no se puede comparar con nada pueden ser lo mejor. Si sólo se conocen males, no hay nada mejor en términos objetivos: queda el mal menor, que es mejor sin ser bueno, como en la [v0.30](TEMO_Tratado_v30.md#3-lo-mejor-no-es-siempre-bueno).

El precio es que «lo mejor es bueno» se cumple por definición. Deja de ser un axioma, no añade nada y, a diferencia del axioma de la [v0.31](TEMO_Tratado_v31.md#2-lo-mejor-es-bueno), no hace buena la verdad. Con «bueno es mejor», el mejor bien conocido es además lo mejor de todo lo conocido. Sin ese axioma, puede no superar algo neutro. Y, como todo lo que debe ser mejor que todo lo demás, puede no existir entre bienes que empatan o que no se pueden comparar.

## 3. El menos malo

**Modelo.** El de la sección 2, con una clase más: lo malo. Lo mejor conocido es lo que nada de lo conocido supera. El menos malo es un mal conocido que ningún otro mal conocido supera. La cláusula «hasta que se conozca algo mejor» se lee así: algo deja de ser lo mejor conocido justo cuando se conoce algo mejor que ello.

**Resultado.**

- Si sólo se conocen males, el menos malo es lo mejor conocido.
- Deja de serlo en cuanto se conoce algo mejor y, si no se olvida nada, no vuelve a serlo.
- Con «bueno es mejor que malo», basta conocer un bien para que ningún mal sea lo mejor conocido.
- Si se conoce algo, lo conocido es finito, «mejor» es transitivo y nada es mejor que sí mismo, siempre hay algo mejor conocido, aunque haya empates o falte una medida común.
- Pero puede haber varios, como las situaciones con 1 y 2 y con 2 y 1. Y un mal puede compartir el puesto con algo neutro que no se puede comparar con él: la situación con 1 y 0, que es mala, y la de 0 y 3.
- Si «lo mejor conocido» se leyera como «mejor que todo lo conocido», el puesto se perdería sin conocer nada mejor: bastaría conocer algo con lo que no se puede comparar.
- Si lo mejor conocido tuviera que ser bueno, con sólo males conocidos sería bueno y malo a la vez.
- Con «bueno es mejor»:
  - si se conoce algún bien, no puede ser que lo mejor conocido no sea bueno;
  - si «mejor» no va en los dos sentidos, el mejor bien conocido es lo mejor conocido;
  - si se conoce algún bien y, de dos bienes distintos, uno es mejor que el otro, lo mejor conocido es el mejor bien conocido.

[El menos malo](../lean/TEMO_v32/MenosMalo.lean)

**Lectura.** La propuesta separa dos «mejores». Lo mejor conocido es lo que nada de lo conocido supera, y puede ser un mal. Lo mejor en términos objetivos es el mejor bien conocido, y siempre es bueno. Con «bueno es mejor», si se conoce algún bien y los bienes se pueden ordenar, coinciden. Si no se pueden ordenar, el mejor bien conocido puede faltar y lo mejor conocido sigue siendo bueno. Así hay un «mejor» también en una elección trágica, sin llamar bueno al mal menor. Aristóteles y Leibniz, citados en la [v0.30](TEMO_Tratado_v30.md#3-lo-mejor-no-es-siempre-bueno), llamaban bien al mal menor. La propuesta lo llama lo mejor conocido, que es otra cosa.

Hay que mantener separados los dos «mejores». Si lo mejor conocido tuviera que ser bueno, el menos malo sería bueno y malo a la vez, y volvería el problema de la v0.31.

La cláusula «hasta que se conozca algo mejor» no es un añadido vacío: fija la lectura de «mejor». Con ella, lo mejor conocido es lo que nada supera, que es la alternativa de la teoría de la elección que citó la v0.31. Por eso siempre existe entre opciones finitas. A cambio, puede haber varios, y entonces hace falta otro criterio para elegir entre ellos. Con la lectura «mejor que todo lo conocido», la cláusula sería falsa.

Ser lo mejor conocido no obliga a elegirlo ni da derecho a imponerlo. Para eso hace falta un puente entre lo mejor y lo debido, como mostraron la [v0.22](TEMO_Tratado_v22.md) y la [v0.28](TEMO_Tratado_v28.md).

## 4. Objetivo y conocido

**Modelo.** Una perspectiva es la de alguien que juzga. Como en la v0.29, algo es objetivo si vale igual para todos. «Conocido» admite dos lecturas: lo que sabe cada uno, o lo que puede llegar a conocerse, que es lo mismo para todos. En un ejemplo, los bienes valen 1 y 2, y cuanto más valen, mejores son.

**Resultado.**

- Si «bueno» y «mejor» son iguales para todos, también lo son el mejor bien de lo que se conoce y lo mejor conocido.
- Si cada uno juzga desde lo que sabe, cambian de una persona a otra: quien sólo conoce el bien que vale 1 lo tiene por lo mejor en términos objetivos, y quien conoce los dos, no.
- El mejor bien, si se conoce, es el mejor bien conocido. Y si «mejor» no va en los dos sentidos, conocer un bien mejor le quita el puesto al que lo tenía.
- Si cuenta todo lo que puede conocerse, el mejor bien conocido es el mejor bien sin más, y puede no existir: entre infinitos bienes, cada uno mejor que el anterior, no hay ninguno.

[Objetivo y conocido](../lean/TEMO_v32/Objetivo.lean)

**Lectura.** «Objetivamente el mejor conocido» concilia las dos palabras. La comparación es objetiva si es igual para todos. Lo que cambia de una persona a otra es lo que cada uno conoce, no el juicio. Que algo sea el mejor bien de lo que sabe una persona es igual de cierto para cualquiera que lo juzgue. Es lo mejor según lo que se sabe, de la [v0.22](TEMO_Tratado_v22.md#2-lo-mejor-y-lo-que-se-sabe): lo que guía a quien actúa con lo que sabe.

Con la segunda lectura, lo mejor es igual para todos, pero puede no existir, como el bien supremo de la [v0.30](TEMO_Tratado_v30.md#5-el-bien-supremo). Las dos lecturas se relacionan. Si el mejor bien llega a conocerse, es el mejor bien conocido. Mientras no se conozca, el mejor bien conocido hace de aproximación, y cede el puesto en cuanto se conoce un bien mejor.

## 5. Enumeraciones

`TEMO_pruebas_v32.py` repite los resultados por enumeración, con la biblioteca estándar de Python. [Enumeraciones](TEMO_pruebas_v32.py)

- **El mejor bien conocido.** En 4.096 combinaciones de «mejor», bienes y conocimientos sobre tres cosas, lo mejor en términos objetivos siempre es bueno. No existe si no se conoce ningún bien y, con «bueno es mejor», supera a todo lo demás conocido. Con órdenes sin círculos, hay 703 combinaciones con algún bien conocido. El mejor bien conocido existe siempre que los bienes conocidos se puedan ordenar, y falta en 73. Sin medida común, de 511 conjuntos de situaciones conocidas, 448 tienen algún bien. En 64 no hay un mejor bien conocido, y en otros 64 hay uno que no supera a algo conocido que no es bueno.
- **El menos malo.** En 152 combinaciones de órdenes sin círculos y conocimientos sobre tres cosas, siempre hay algo mejor conocido si se conoce algo. Lo que deja de serlo al conocer algo mejor no vuelve a serlo al saber más. Hay varios en 31. Con la lectura «mejor que todo lo conocido», hay 54 casos en que el puesto se pierde al conocer algo que no se puede comparar. Al añadir los males, en 1.216 combinaciones, si sólo se conocen males, el menos malo es lo mejor conocido, y un mal comparte el puesto con algo que no es malo en 126. Al añadir los bienes, en otras 1.216, si vale «bueno es mejor» y se conoce algún bien, lo mejor conocido es bueno y el mejor bien conocido está entre lo mejor conocido. Si además los bienes se pueden ordenar, coinciden; si no, difieren en 37 de 109. Con bienes y males, en 9.728 combinaciones, «bueno es mejor que malo» y un bien conocido bastan para que ningún mal sea lo mejor conocido. Sin medida común, los 511 conjuntos de situaciones conocidas tienen algo mejor conocido. En 170 hay varios, y en 8 un mal comparte el puesto con algo que no es malo.
- **Objetivo y conocido.** De 225 pares de conocimientos sobre bienes que valen 1, 2 y 3, en 140 el mejor bien conocido cambia de uno a otro. El mejor bien, si se conoce, es siempre el mejor bien conocido, y conocer un bien mejor le quita el puesto al que lo tenía. Con bienes cada vez mejores, lo mejor conocido es siempre el último que se conoce.

Las cifras sin medida común usan situaciones con autonomía y saber de 0 a 2.

## 6. Qué cambia en la TEMO

**La tesis de la revisión.** Se conservan como definiciones propuestas:

- lo mejor en términos objetivos es el mejor bien conocido;
- lo mejor conocido es lo que nada de lo conocido supera; si sólo se conocen males, es el menos malo, hasta que se conozca algo mejor.

Con ellas, «lo mejor es bueno» se cumple por definición y deja de ser un axioma. Los dos «mejores» deben mantenerse separados. «Conocido» se conserva con sus dos lecturas, como hipótesis alternativas.

**Las normas N1 a N5.** No cambian. Ser lo mejor conocido no obliga ni da derecho a imponer nada.

**Lo que queda abierto.** Queda por elegir la lectura de «conocido», un criterio para elegir entre varias cosas que nada supera y el puente entre lo mejor y lo debido.

## 7. Supuestos nuevos

Siguen vigentes el registro de la [v0.9](TEMO_Tratado_v09.md#7-registro-de-supuestos) y las filas que añadieron la [v0.10](TEMO_Tratado_v10.md#9-supuestos-nuevos), la [v0.11](TEMO_Tratado_v11.md#7-supuestos-nuevos), la [v0.12](TEMO_Tratado_v12.md#8-supuestos-nuevos), la [v0.13](TEMO_Tratado_v13.md#7-supuestos-nuevos), la [v0.14](TEMO_Tratado_v14.md#8-supuestos-nuevos), la [v0.15](TEMO_Tratado_v15.md#7-supuestos-nuevos), la [v0.16](TEMO_Tratado_v16.md#8-supuestos-nuevos), la [v0.17](TEMO_Tratado_v17.md#11-supuestos-nuevos), la [v0.18](TEMO_Tratado_v18.md#11-supuestos-nuevos), la [v0.19](TEMO_Tratado_v19.md#10-supuestos-nuevos), la [v0.20](TEMO_Tratado_v20.md#10-supuestos-nuevos), la [v0.21](TEMO_Tratado_v21.md#10-supuestos-nuevos), la [v0.22](TEMO_Tratado_v22.md#9-supuestos-nuevos), la [v0.23](TEMO_Tratado_v23.md#9-supuestos-nuevos), la [v0.24](TEMO_Tratado_v24.md#11-supuestos-nuevos), la [v0.25](TEMO_Tratado_v25.md#10-supuestos-nuevos), la [v0.26](TEMO_Tratado_v26.md#9-supuestos-nuevos), la [v0.27](TEMO_Tratado_v27.md#11-supuestos-nuevos), la [v0.28](TEMO_Tratado_v28.md#10-supuestos-nuevos), la [v0.29](TEMO_Tratado_v29.md#10-supuestos-nuevos), la [v0.30](TEMO_Tratado_v30.md#8-supuestos-nuevos) y la [v0.31](TEMO_Tratado_v31.md#7-supuestos-nuevos). Se añaden estas filas.

| Supuesto | Clase | Origen | Al retirarlo o variarlo |
|---|---|---|---|
| Lo mejor en términos objetivos es el mejor bien conocido | Definición propuesta | [v0.32](../lean/TEMO_v32/BienConocido.lean) | «Lo mejor es bueno» se cumple por definición. Sin bienes conocidos, no hay nada mejor en términos objetivos. Puede no existir con empates o sin medida común, y, sin «bueno es mejor», puede no superar algo neutro. [`mejor_bien_conocido`](../lean/TEMO_v32/BienConocido.lean) |
| Lo mejor conocido es lo que nada de lo conocido supera; si sólo se conocen males, es el menos malo hasta que se conozca algo mejor | Definición propuesta | [v0.32](../lean/TEMO_v32/MenosMalo.lean) | Siempre existe entre opciones finitas, pero puede haber varios. Leído como «mejor que todo lo conocido», la cláusula falla. Si lo mejor conocido tuviera que ser bueno, el menos malo sería bueno y malo. [`el_menos_malo`](../lean/TEMO_v32/MenosMalo.lean) |
| Lo conocido es lo que sabe cada uno, o lo que puede llegar a conocerse | Dos lecturas alternativas | [v0.32](../lean/TEMO_v32/Objetivo.lean) | Con la primera, lo mejor cambia de una persona a otra, aunque el juicio sea igual para todos. Con la segunda, es igual para todos, pero puede no existir. [`objetivo_y_conocido`](../lean/TEMO_v32/Objetivo.lean) |
| De cada cosa puede decidirse si es buena | Supuesto técnico, para dividir casos sin la lógica clásica | [v0.32](../lean/TEMO_v32/BienConocido.lean) | Con la lógica clásica se cumple siempre; la versión lo pide para no usarla. [`mejor_bien_conocido`](../lean/TEMO_v32/BienConocido.lean), [`el_menos_malo`](../lean/TEMO_v32/MenosMalo.lean) |

## 8. Interlocutores

| Resultado de la TEMO | Interlocutor | Relación |
|---|---|---|
| El mejor bien conocido (v0.32) | v0.31 | Arregla los fallos de la definición de la v0.31 a costa de que «lo mejor es bueno» se cumpla por definición. |
| El menos malo (v0.32) | Aristóteles, *Ética a Nicómaco*, libro V; Leibniz, *Teodicea*, § 8 (v0.30) | Llaman bien al mal menor en comparación con el mayor. La propuesta lo llama lo mejor conocido, sin llamarlo bueno. |
| Lo mejor conocido (v0.32) | Hansson y Grüne-Yanoff, «Preferences», *Stanford Encyclopedia of Philosophy* (v0.31) | «Hasta que se conozca algo mejor» elige lo que nada supera, la alternativa que esa entrada presenta para cuando las comparaciones no son completas. |
| Objetivo y conocido (v0.32) | Kolodny y MacFarlane 2010 (v0.22) | Lo mejor según lo que se sabe: la comparación es objetiva; lo comparado depende de lo que se sabe. |

## 9. Balance

La aportación principal es un vocabulario coherente para «lo mejor». Lo mejor en términos objetivos es el mejor bien conocido, y siempre es bueno. Lo mejor conocido es lo que nada de lo conocido supera, y puede ser el menos malo. Con «bueno es mejor», si se conoce algún bien y los bienes se pueden ordenar, coinciden. Con esta separación desaparecen los fallos de la v0.31: ningún mal pasa por bueno, y una elección trágica tiene un «mejor» sin llamarlo bueno. El precio es que «lo mejor es bueno» deja de decir algo sobre el mundo, porque se cumple por definición. «Objetivo» y «conocido» se concilian si la comparación es igual para todos y lo conocido es lo que varía.

Siguen abiertos qué cuenta como conocido, cómo elegir entre varias cosas que nada supera, cómo pasar de lo mejor a lo debido y los puntos pendientes de las versiones anteriores.

## Fuentes

- Hansson, S. O. y Grüne-Yanoff, T. (2022). «Preferences». *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/preferences/)

Las demás obras citadas figuran en las fuentes de la [v0.22](TEMO_Tratado_v22.md#fuentes) y la [v0.30](TEMO_Tratado_v30.md#fuentes).
