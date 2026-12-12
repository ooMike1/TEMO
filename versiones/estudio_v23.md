# Estudio v0.23 · ¿Sale lo mejor de lo debido?

¿Puede el deber ir antes que lo mejor, de modo que lo mejor se lea en lo que se debe? **Sí, si lo que se debe es coherente al quitar y al añadir opciones. Entonces de él sale un único «mejor», y ese «mejor» devuelve el mismo deber: los dos se definen el uno por el otro, y la lógica no dice cuál va primero. En la suma y en lo que se garantiza, de la v0.22, se lee la valoración de la que partían. En la regla de no desperdiciar sólo se lee un «mejor» a medias, que no es transitivo. Sin saber, se lee lo mejor según lo que se sabe: con lo que se garantiza, nunca coincide con lo mejor de hecho; con la media, sólo cuando lo que se sabe casi decide. Hay deberes sin ningún «mejor» detrás, como la prioridad de la v0.16 o la cortesía de no tomar la última fruta, pero todos cambian al quitar o al juntar opciones. Y si cada opción se describe junto con su menú, todo deber tiene un «mejor» detrás, aunque puede no decir nada que no diga el deber.** [Demostraciones en Lean](../lean/Estudio_v23.lean)

La [v0.22](estudio_v22.md) se conserva íntegra. Esta versión examina una tesis propuesta durante la revisión.

## 1. El problema

Durante la revisión se propuso esta tesis: lo debido es anterior a lo mejor y, por tanto, el deber moral es anterior al juicio moral. La v0.22 ya muestra dos sentidos en que vale. El deber no espera a saber qué saldrá mejor: en el caso de los mineros, se fija con lo que se sabe. Y el juicio sobre quien actúa sigue al deber: quien no tapa ningún pozo obra bien, aunque sabe que no es lo mejor. [Lo debido no es lo mejor](../lean/Estudio_v22/Mineros.lean)

Queda la versión fuerte: que el deber vaya antes también en el fundamento. Kant la defendió en la *Crítica de la razón práctica* con el nombre de paradoja del método. El concepto del bien y del mal no debe determinarse antes de la ley moral, sino «nach demselben und durch dasselbe»: después de ella y por medio de ella. Su razón es ésta. Si se partiera del concepto del bien para derivar las leyes de la voluntad, la piedra de toque del bien y del mal sólo podría ser la concordancia con el sentimiento de placer o desagrado. Eso sólo lo enseña la experiencia, y no habría leyes prácticas a priori. [Kant, AA V 62–63](https://korpora.org/kant/aa05/063.html)

La v0.22 no puede decidir esta versión, porque sus modelos parten de lo que gana o pierde cada uno y calculan el deber. Esta versión invierte la dirección. Parte de lo que se debe en cada menú y pregunta si de ahí puede leerse qué es mejor.

## 2. Del deber a lo mejor

**Modelo.** Un deber dice, para cada menú, qué opciones lo cumplen. Los menús son listas finitas. Un «mejor» es una relación: «x es al menos tan buena como y». Lo explica si en cada menú cumplen el deber exactamente las opciones al menos tan buenas como todas las del menú. Lo que el deber dice en los pares, «x cumple el deber frente a y», es el «mejor» revelado. [Revelado](../lean/Estudio_v23/Revelado.lean)

Se usan cuatro condiciones sobre el deber. Las tres primeras son de Amartya Sen; la tercera, en una forma para pares.

- *Alfa*: lo que cumple el deber en un menú lo sigue cumpliendo si se quitan otras opciones.
- *Beta*: si dos opciones cumplen el deber en un menú, al añadir opciones lo cumplen las dos o ninguna.
- *Gamma*: lo que cumple el deber frente a cada otra opción, por separado, lo cumple frente a todas juntas.
- *Puede cumplirse*: en todo menú alguna opción lo cumple.

**Resultado.** Algún «mejor» explica el deber si y sólo si el deber cumple alfa y gamma. [Algún mejor lo explica](../lean/Estudio_v23/Revelado.lean) Si el deber puede cumplirse, ese «mejor» es único: es el revelado. [El mejor es el revelado](../lean/Estudio_v23/Revelado.lean) Un «mejor» transitivo explica un deber que puede cumplirse si y sólo si el deber cumple alfa y beta, y entonces el revelado es total y transitivo. [Lo mejor sale de lo debido](../lean/Estudio_v23/Revelado.lean) Al revés, todo «mejor» total y transitivo da, en menús finitos, un deber que puede cumplirse y cumple alfa y beta, y el revelado de ese deber es el mismo «mejor». [Lo debido sale de lo mejor](../lean/Estudio_v23/Revelado.lean)

**Lectura.** Es el resultado clásico de Kenneth Arrow (1959) y de Sen (1971) sobre la elección, aplicado al deber y probado para listas finitas. Dice dos cosas sobre la tesis. Primera: la dirección de Kant es posible. Si el deber es coherente, de él sale un «mejor» total y transitivo, y sólo uno. Segunda: el camino de vuelta también existe, y ese «mejor» devuelve exactamente el mismo deber. Los deberes coherentes que pueden cumplirse y los «mejores» totales y transitivos se corresponden uno a uno. Ninguno añade nada al otro, así que la lógica no dice cuál va primero. Decidirlo es decidir qué explica qué, no qué se debe.

## 3. Las reglas de la v0.22

**Resultado.** Maximizar una valoración da un deber que puede cumplirse y cumple alfa y beta, y el único «mejor» que se lee en él es la propia valoración. [Maximizar es coherente](../lean/Estudio_v23/Reglas.lean) Lo que más suma y lo que más se garantiza, de la v0.22, son dos casos. [La suma y la garantía se leen](../lean/Estudio_v23/Reglas.lean)

La regla de no desperdiciar cumple alfa y gamma, pero no beta. Sólo la explica un «mejor»: «la otra opción no la supera», que no es transitivo. Con él, (1, 0) vale tanto como (0, 5), y (0, 5) tanto como (2, 0), pero (2, 0) supera a (1, 0). Ningún «mejor» transitivo la explica. [No desperdiciar, a medias](../lean/Estudio_v23/Reglas.lean)

**Lectura.** En las reglas que la v0.22 construía desde una valoración, leer el deber devuelve esa valoración, como prevé la sección 2. No desperdiciar es distinto: dice qué queda fuera, pero no ordena lo que queda dentro. Su «mejor» deja pares sin comparar, como (1, 0) y (0, 5), y al tratarlos como empatados deja de ser transitivo.

## 4. Sin saber

**Resultado.** En el caso de los mineros, lo que se lee en el deber de elegir lo que más se garantiza no coincide con lo mejor si están en A ni con lo mejor si están en B. Lo que se lee en el deber de elegir lo que más vale en la media coincide con lo mejor si están en A si y sólo si la probabilidad de A pasa de 9/10. Coincide con lo mejor si están en B si y sólo si esa probabilidad no llega a 1/10. [Lo que se lee sin saber](../lean/Estudio_v23/Reglas.lean)

**Lectura.** Del deber sale lo mejor según lo que se sabe, no lo mejor de hecho. El deber es el mismo en los dos estados, porque quien decide no sabe en cuál está, y lo mejor de hecho cambia de uno a otro. Con la media, coinciden sólo si lo que se sabe casi decide el estado. Python comprueba que, con N mineros, la frontera es (N − 1)/N (sección 7). Si el deber va primero, el «mejor» que funda es el de quien decide con lo que sabe.

## 5. Deberes sin «mejor»

**Resultado.** Si en un menú toda opción es superada por otra del mismo menú, ningún «mejor» explica un deber que respete los pares y pueda cumplirse en ese menú. [Sin mejor detrás](../lean/Estudio_v23/SinMejor.lean) Es el caso de la prioridad de la [v0.16](estudio_v16.md): si una muerte larga debe evitarse antes que cualquier número de daños más graves que una muerte corta, hay un menú así. [La prioridad no deja mejor](../lean/Estudio_v23/SinMejor.lean) Es también el caso del ciclo de la [v0.10](estudio_v10.md); Python lo comprueba.

**Modelo.** Sen describió en 1993 a un invitado ante una bandeja con varias peras y una sola manzana. Toma una pera, y habría tomado una manzana si hubiera habido otra. Sigue una norma de cortesía: no tomar la última fruta de su clase. La v0.23 lo modela con dos peras y dos manzanas. Si todas las frutas de la bandeja son la última de su clase, cualquiera vale. [Cortesía](../lean/Estudio_v23/SinMejor.lean)

**Resultado.** La cortesía siempre puede cumplirse y no cumple alfa: con dos manzanas en la bandeja se puede tomar una, y si se quita la otra, ya no. Ningún «mejor» entre frutas la explica. Si cada fruta se describe por si es la última de su clase en la bandeja, la explica un «mejor» total y transitivo: no tomar la última es mejor que tomarla. [La cortesía no tiene mejor](../lean/Estudio_v23/SinMejor.lean)

**Lectura.** La versión fuerte de la tesis, un deber que no descansa en ningún «mejor», es posible. Pero tiene un precio, y es el mismo en todos los casos: lo debido cambia al quitar o al juntar opciones, porque falla alfa o gamma (sección 2). En la cortesía, el precio parece razonable. Sen usó ejemplos así para sostener que la coherencia de una elección no puede juzgarse sin mirar sus motivos. En la prioridad de la v0.16, el precio es el que ya señaló aquella versión: lo que se debe en el menú depende de qué otras opciones contiene.

## 6. Describir con el menú

**Resultado.** Si cada opción se describe junto con el menú en que se ofrece, todo deber tiene un «mejor» transitivo detrás: «x en M es al menos tan buena como y en M» si x cumple el deber en M. Es definicional. [Con el menú siempre hay mejor](../lean/Estudio_v23/Revelado.lean)

**Lectura.** Que un deber tenga o no un «mejor» detrás depende de cómo se describan las opciones. Con descripciones bastante finas, siempre lo tiene, pero ese «mejor» puede ser el deber con otro nombre. Es la dirección de Kant en su forma más barata: siempre puede definirse un bien a partir del deber, aunque así definido no explique nada. La cortesía queda en medio: su «mejor» menciona la bandeja, pero dice algo propio, que tomar la última es peor. Aditi Bhattacharyya, Prasanta Pattanaik y Yongsheng Xu se preguntan si los ejemplos de Sen se acomodan redescribiendo las opciones. Sostienen que, aunque se pueda, eso no resta fuerza a su argumento: la coherencia de una elección no se juzga sin sus motivos.

## 7. Enumeraciones

Con tres opciones, Python recorre los 4.096 deberes posibles y las 512 relaciones entre opciones. Comprueba que 125 deberes tienen algún «mejor» detrás, justo los que cumplen alfa y gamma. De los 189 que pueden cumplirse, 13 tienen un «mejor» transitivo, justo los que cumplen alfa y beta, y ese «mejor» es único y es el revelado. Entre los que no pueden cumplirse, 61 tienen más de un «mejor». Con cuatro y cinco opciones, una búsqueda independiente encuentra 75 y 541 deberes coherentes que pueden cumplirse, los mismos que dan los preórdenes totales.

En los 511 menús de opciones con dos niveles entre 0 y 2, la suma y lo que se garantiza cumplen alfa y beta, y en sus pares se lee la propia valoración. No desperdiciar cumple alfa y gamma; beta falla en 888 pares de menús, y «la otra opción no la supera» falla la transitividad en 14 ternas. En 56.650 casos de mineros, con 2 a 12 mineros y probabilidades k/n con n hasta 100, lo que se lee de la media coincide con lo mejor en A si y sólo si la probabilidad de A pasa de (N − 1)/N, y con lo mejor en B si y sólo si no llega a 1/N; lo que se garantiza nunca coincide. La cortesía no cumple alfa en 4 pares de bandejas, y ninguna de las 65.536 relaciones entre las cuatro frutas la explica. En el ciclo de la v0.10, los 7 deberes que respetan los pares y pueden cumplirse incumplen alfa, y ningún «mejor» los explica. [Enumeración independiente](pruebas_v23.py)

## 8. Qué cambia en el estudio

**La tesis de la revisión.** Se conserva como hipótesis, con su alcance. Vale en tres sentidos. El deber no espera a saber qué saldrá mejor. El juicio sobre quien actúa sigue al deber. Y si el deber es coherente, de él puede leerse un «mejor», como quería Kant. Pero entonces ese «mejor» devuelve el mismo deber, de modo que la prioridad no está en lo que se debe, sino en qué explica qué. Un deber que no descansa en ningún «mejor» es posible, pero sólo si lo debido cambia al quitar o al juntar opciones.

**Kant y la Estudio.** El argumento de Kant tiene una premisa: un bien anterior a la ley sólo podría conocerse por el placer o el desagrado. El estudio no la asume, porque su bien no se reduce al placer: incluye la continuidad de la experiencia consciente, el bienestar, la autonomía y la integridad. Tampoco reclama leyes a priori: según la [v0.18](estudio_v18.md), sus teoremas son un saber condicional y sus normas se proponen. La v0.23 no decide entre Kant y quien parte del bien. Muestra qué cuesta cada camino.

**Lo que queda abierto.** Qué explica qué, cuando deber y «mejor» se definen el uno por el otro. Si la dependencia del menú de la cortesía es una razón o un error. Y qué descripciones de las opciones son legítimas, para que el «mejor» no se vacíe.

## 9. Supuestos nuevos

Siguen vigentes el registro de la [v0.9](estudio_v09.md#7-registro-de-supuestos) y las filas que añadieron la [v0.10](estudio_v10.md#9-supuestos-nuevos), la [v0.11](estudio_v11.md#7-supuestos-nuevos), la [v0.12](estudio_v12.md#8-supuestos-nuevos), la [v0.13](estudio_v13.md#7-supuestos-nuevos), la [v0.14](estudio_v14.md#8-supuestos-nuevos), la [v0.15](estudio_v15.md#7-supuestos-nuevos), la [v0.16](estudio_v16.md#8-supuestos-nuevos), la [v0.17](estudio_v17.md#11-supuestos-nuevos), la [v0.18](estudio_v18.md#11-supuestos-nuevos), la [v0.19](estudio_v19.md#10-supuestos-nuevos), la [v0.20](estudio_v20.md#10-supuestos-nuevos), la [v0.21](estudio_v21.md#10-supuestos-nuevos) y la [v0.22](estudio_v22.md#9-supuestos-nuevos). Se añaden estas filas.

| Supuesto | Clase | Origen | Al retirarlo o variarlo |
|---|---|---|---|
| Un deber dice qué opciones lo cumplen en cada menú finito; un «mejor» lo explica si lo cumplen las opciones al menos tan buenas como todas | Elección de representación | [v0.23](../lean/Estudio_v23/Revelado.lean) | En un menú infinito, un «mejor» total y transitivo puede no dejar ninguna opción que cumpla el deber. Explicar por las opciones no superadas es un caso: basta tomar como «mejor» «la otra no la supera», como en no desperdiciar. [`lo_debido_sale_de_lo_mejor`](../lean/Estudio_v23/Revelado.lean) |
| El deber puede cumplirse en todo menú | Condición sobre el deber | [v0.23](../lean/Estudio_v23/Revelado.lean) | Sin ella, un deber puede tener más de un «mejor» detrás: Python encuentra 61 con tres opciones. [`el_mejor_es_el_revelado`](../lean/Estudio_v23/Revelado.lean) |
| Alfa, beta y gamma | Condiciones de coherencia, no premisas del estudio | [v0.23](../lean/Estudio_v23/Revelado.lean) | Sin alfa o sin gamma, ningún «mejor» explica el deber; sin beta, ninguno transitivo. [`hay_mejor_si_alfa_y_gamma`](../lean/Estudio_v23/Revelado.lean) · [`lo_mejor_sale_de_lo_debido`](../lean/Estudio_v23/Revelado.lean) |
| Cada opción se describe sin mencionar el menú | Elección de representación | [v0.23](../lean/Estudio_v23/Revelado.lean) | Con el menú en la descripción, todo deber tiene un «mejor» detrás, que puede no decir nada que no diga el deber. [`con_el_menu_siempre_hay_mejor`](../lean/Estudio_v23/Revelado.lean) |
| Cortesía: no tomar la última fruta de su clase, salvo que todas lo sean | Ejemplo de norma, tomado de Sen | [v0.23](../lean/Estudio_v23/SinMejor.lean) | Sin la salvedad, en una bandeja con una pera y una manzana no podría cumplirse. [`la_cortesia_no_tiene_mejor`](../lean/Estudio_v23/SinMejor.lean) |
| Lo debido es anterior a lo mejor, y el deber moral, al juicio moral | Hipótesis propuesta en la revisión | [v0.23](estudio_v23.md) | Vale antes de saber qué saldrá mejor y en el juicio sobre quien actúa. En el fundamento, un deber coherente y su «mejor» se definen el uno por el otro; un deber sin «mejor» detrás cambia al quitar o al juntar opciones. [`lo_mejor_sale_de_lo_debido`](../lean/Estudio_v23/Revelado.lean) · [`la_cortesia_no_tiene_mejor`](../lean/Estudio_v23/SinMejor.lean) |

## 10. Interlocutores

| Resultado del estudio | Interlocutor | Relación |
|---|---|---|
| Del deber a lo mejor (v0.23) | Kant 1788 | Kant sostiene que el bien y el mal se determinan después de la ley moral y por medio de ella. La v0.23 muestra que, con un deber coherente, un «mejor» puede determinarse así, y que entonces el camino de vuelta también existe. |
| Del deber a lo mejor (v0.23) | Arrow 1959; Sen 1971 | Es su resultado sobre la elección, aplicado al deber: hay un «mejor» transitivo detrás si y sólo si se cumplen alfa y beta, y alguno si y sólo si se cumplen alfa y gamma. |
| Deberes sin «mejor» (v0.23, v0.16, v0.10) | Sen 1993 | Sen usó la bandeja de fruta para sostener que la coherencia de la elección no se juzga sin sus motivos. La v0.23 lo aplica al deber: la cortesía es una norma razonable sin «mejor» entre frutas. |
| Describir con el menú (v0.23) | Bhattacharyya, Pattanaik y Xu 2009 | Se preguntan si los ejemplos de Sen se acomodan redescribiendo las opciones. La v0.23 muestra que siempre puede hacerse, y que el «mejor» que resulta puede no decir nada que no diga el deber. |

## 11. Balance

La aportación principal es dar forma precisa a la tesis de que el deber va antes que lo mejor. En el tiempo y en el juicio sobre quien actúa, vale. En el fundamento, la lógica no la decide: de un deber coherente sale un único «mejor», y ese «mejor» devuelve el mismo deber. Las reglas de la v0.22 lo confirman, salvo no desperdiciar, que sólo deja leer un «mejor» a medias. Sin saber, lo que se lee es lo mejor según lo que se sabe. Un deber sin ningún «mejor» detrás, como la cortesía o la prioridad de la v0.16, es posible a costa de depender del menú. Y con el menú en la descripción, todo deber tiene un «mejor», que puede no explicar nada.

Siguen abiertos qué explica qué, qué descripciones son legítimas y los puntos pendientes de las versiones anteriores.

## Fuentes

- Arrow, K. J. (1959). «Rational Choice Functions and Orderings». *Economica*, nueva serie, 26: 121–127. [Ficha de la Cowles Foundation](https://cowles.yale.edu/node/142469)
- Bhattacharyya, A., Pattanaik, P. K. y Xu, Y. (2009). «Choice, internal consistency, and rationality». Borrador del 5 de octubre de 2009. [PDF](https://webarchive.ucr.edu/economics.ucr.edu/wp-content/uploads/2019/10/Prasantas-paper-for-10-26-09.pdf)
- Brandt, F. y Harrenstein, P. «Set-Rationalizable Choice and Self-Stability». [arXiv:0910.3580](https://arxiv.org/abs/0910.3580)
- Kant, I. (1788). *Kritik der praktischen Vernunft*. Edición de la Academia, vol. V, 62–63. [Página 62](https://korpora.org/kant/aa05/062.html) · [Página 63](https://korpora.org/kant/aa05/063.html)
- Sen, A. (1971). «Choice Functions and Revealed Preference». *Review of Economic Studies* 38: 307–317.
- Sen, A. (1993). «Internal Consistency of Choice». *Econometrica* 61: 495–521. [Ficha de la Econometric Society](https://econometricsociety.org/publications/econometrica/1993/05/01/internal-consistency-choice)
- *Stanford Encyclopedia of Philosophy*: [«Preferences», suplemento sobre la preferencia revelada](https://plato.stanford.edu/entries/preferences/revealed-preference.html).
