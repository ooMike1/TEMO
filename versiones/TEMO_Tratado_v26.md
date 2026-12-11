# TEMO v0.26 · ¿Es la intuición indicio de algo más grande?

¿Es posible que la intuición humana sea indicio de algo más grande que el propio individuo y de la objetividad de la conciencia y la moralidad? **Es posible, pero la intuición sola no lo muestra. De la propia conciencia sí es indicio: quien cree que siente lo sabe si creer exige sentir. Que una intuición se imponga contra el deseo muestra que no sale del deseo, pero no de dónde sale. Más allá de eso, una intuición sólo es indicio de una verdad si es más frecuente donde esa verdad se cumple. Si sale sólo de un origen evolutivo y cultural que no sigue a la verdad, no lo es, por muchos que coincidan: es el dilema de Sharon Street. Hay tres salidas: que el origen siga a la verdad, que la intuición responda a la verdad además de a su origen, o que muchas personas lleguen a lo mismo por caminos independientes. Ninguna se comprueba sólo con intuiciones, porque para medir esas frecuencias hay que saber por otra vía dónde está la verdad. Y el relato de una intuición vale para los demás, como mucho, lo que la intuición para quien la tiene, como sostuvo William James. La objetividad que reclama la TEMO, que los deberes no dependan de la aprobación de nadie en particular, no necesita algo mayor que la especie. Tampoco la prueba la intuición: se propone.** [Demostraciones en Lean](../lean/TEMO_v26.lean)

La [v0.25](TEMO_Tratado_v25.md) se conserva íntegra. Esta versión examina una pregunta planteada durante la revisión.

## 1. El problema

Durante la revisión se preguntó si la intuición humana puede ser indicio de algo más grande que el propio individuo y de la objetividad de la conciencia y la moral. «Algo más grande» admite tres lecturas. Puede ser algo que no elige quien juzga, como lo que se impone contra su deseo. Puede ser algo común a la especie o a una cultura, que va más allá de cada persona. O puede ser algo mayor que la especie: una verdad moral que no dependa de ningún ser humano, o una conciencia más amplia.

La TEMO ya tenía piezas para responder. La [v0.4](TEMO_Tratado_v04.md) definió la objetividad como «independencia de la aprobación particular del observador», y añadió que no es «independencia de toda conciencia posible». La [v0.18](TEMO_Tratado_v18.md#3-el-indicio) probó que una señal es indicio exactamente cuando es más frecuente donde se cumple lo que indica, y advirtió que medirlo exige saber por otra vía dónde se cumple. La [v0.7](TEMO_Tratado_v07.md) probó que un testimonio no basta para distinguir un deber que no depende de la aprobación de otro que sí depende de ella. Y la [v0.25](TEMO_Tratado_v25.md) separó aceptar una norma de saber que es verdadera.

**Modelo.** Se consideran varios casos posibles sin saber cuál es el real. En cada caso, una afirmación H es verdadera o falsa: por ejemplo, que un acto es malo con independencia de toda aprobación. Cada caso tiene un origen, la historia evolutiva y cultural que formó a quien juzga, y en cada caso se tiene o no la intuición de que H. La intuición es indicio de H si es más frecuente en los casos donde H es verdadera, como en la v0.18.

## 2. El dilema del origen

Sharon Street sostuvo en 2006 que la evolución ha influido mucho en el contenido de nuestras valoraciones. Quien defiende verdades morales independientes de nosotros tiene que explicar qué relación hay entre esa influencia y esas verdades. Si dice que no hay ninguna, la mayoría de nuestros juicios estarían desviados. Si dice que la selección favoreció a quienes captaban esas verdades, su explicación es, según Street, inaceptable para la ciencia. Así lo resume el propio artículo.

**Resultado.** Si la intuición sale sólo del origen y cada origen es igual de frecuente donde H es verdadera y donde no, la intuición es igual de frecuente en los dos casos: no es indicio a favor ni en contra. Si sale sólo del origen y es indicio, algún origen que la produce es más frecuente donde H es verdadera. En cambio, una intuición que responde a la verdad además de a su origen puede ser indicio aunque el origen no siga a la verdad. [El dilema del origen](../lean/TEMO_v26/Origen.lean)

**Lectura.** La primera parte es el primer cuerno de Street y la segunda, el segundo: si la intuición sale sólo de su origen, sólo indica la verdad si el origen la sigue. Las respuestas realistas que recoge la *Stanford Encyclopedia of Philosophy* se reparten entre las salidas. David Copp, David Enoch y Erik Wielenberg explican de distintos modos por qué el origen seguiría a la verdad. William FitzPatrick sostiene que muchas creencias morales salen de una reflexión que responde a la verdad moral, más allá de su origen. Es la tercera salida.

El límite de la v0.18 alcanza a todas. Para saber si un origen es más frecuente donde H es verdadera, o si la intuición responde a H, hay que saber dónde es verdadera H por una vía distinta de la intuición. Para la verdad moral no hay otra vía conocida. Las salidas son posibles, pero las intuiciones solas no deciden cuál se cumple.

## 3. El acuerdo

Henry Sidgwick puso cuatro condiciones para dar la mayor certeza posible a una proposición que parece evidente. La cuarta es el acuerdo: «Since it is implied in the very notion of Truth that it is essentially the same for all minds, the denial by another of a proposition that I have affirmed has a tendency to impair my confidence in its validity». Es decir, la verdad es la misma para todas las mentes, y por eso el desacuerdo de otro debilita la confianza propia. W. D. Ross trató las convicciones de las personas reflexivas como los datos de la ética, igual que las percepciones lo son de la ciencia natural («the moral convictions of thoughtful and well-educated people are the data of ethics»).

**Modelo.** Varias personas tienen la intuición en cada caso. O bien todas la sacan del mismo origen, o bien cada una la saca de manera independiente, con las mismas frecuencias.

**Resultado.** Con un origen común, que coincida cualquier número de personas es otra intuición que sale del origen: si el origen no sigue a la verdad, su acuerdo no es indicio. Con k personas independientes, el acuerdo tiene las frecuencias de una elevadas a k. Es indicio si y sólo si lo es la intuición de una, y si la de una no lo es, el acuerdo tampoco. [El acuerdo según el origen](../lean/TEMO_v26/Acuerdo.lean)

**Lectura.** El acuerdo refuerza el indicio sólo entre fuentes independientes, y nunca lo crea de la nada. Si una intuición aparece en dos tercios de los casos donde H es verdadera y en un tercio de los demás, es dos veces más frecuente donde H es verdadera. Que coincidan tres personas independientes es ocho veces más frecuente. Que coincidan tres que repiten un mismo origen sigue siendo dos veces más frecuente. Es la otra cara del error común de la [v0.21](TEMO_Tratado_v21.md#5-un-error-común): un error compartido no se descubre comparando opciones, ni contando cuántos coinciden. Los seres humanos comparten la evolución, y muchas culturas, una historia. Por eso el acuerdo que pedía Sidgwick cuenta más cuanto más independientes son quienes coinciden.

## 4. Lo que se impone

Kant escribió que la conciencia de la ley moral «sich für sich selbst uns aufdringt»: se nos impone por sí misma, como vio la v0.25. En la misma frase precisó que esa ley no se funda en ninguna intuición, ni pura ni empírica («auf keiner, weder reinen noch empirischen, Anschauung gegründet»). En Kant, «Anschauung» es la intuición en sentido técnico, sensible o pura: la frase dice que la ley moral no se conoce como se percibe algo.

**Modelo.** En cada caso, quien juzga tiene un deseo y una intuición.

**Resultado.** Si dos casos con el mismo deseo dan intuiciones distintas, la intuición no es función del deseo. Pero hay casos en que la intuición va contra el deseo y no es función de él, sale sólo del origen, el origen no sigue a la verdad y la intuición no es indicio. [Lo que se impone](../lean/TEMO_v26/Imponerse.lean)

**Lectura.** Sentirse obligado contra lo que uno quiere muestra que la intuición no la elige uno. No muestra de dónde viene: puede venir de la especie o de la cultura. La objetividad de la v0.4 es una propiedad de los deberes, no de las intuiciones. Una intuición que se impone es compatible con ella, pero no la prueba.

## 5. El relato

William James dijo de los estados místicos tres cosas. Tienen derecho a ser una autoridad absoluta para quien los vive («Mystical states, when well developed, usually are, and have the right to be, absolutely authoritative over the individuals to whom they come»). No obligan a los demás a aceptar sin crítica lo que revelan («No authority emanates from them which should make it a duty for those who stand outside of them to accept their revelations uncritically»). Y abren la posibilidad de otros órdenes de verdad («They open out the possibility of other orders of truth»).

**Modelo.** Quien tiene una experiencia la sabe, si creer que se tiene exige tenerla, como probó la v0.18. Los demás sólo oyen su relato. El relato depende de H sólo a través de la experiencia: se cuenta con una frecuencia si se tuvo y con otra si no.

**Resultado.** Un relato que se haría igual sin la experiencia no es indicio. Si la experiencia no es indicio de H, el relato tampoco. Si se cuenta más con la experiencia que sin ella, el relato es indicio si y sólo si lo es la experiencia. Y si la experiencia no es más frecuente donde H es falsa, el cociente de frecuencias del relato no supera el de la experiencia. [El relato no vale más que la experiencia](../lean/TEMO_v26/Relato.lean)

**Lectura.** La TEMO coincide con la segunda tesis de James y precisa la primera. Quien vive la experiencia la sabe, pero lo que la experiencia indica más allá de sí misma está sujeto al dilema del origen, también para él. Los demás reciben un relato, que vale como mucho lo mismo. La tercera tesis cabe como posibilidad: la v0.18 admitió que lo que no se sabe puede guiar la acción, y la v0.25, que puede aceptarse como premisa sin saberse.

## 6. La conciencia

La pregunta habla también de la objetividad de la conciencia. Aquí la intuición está en su mejor caso. La v0.4 separó el hecho de la experiencia de la valoración que otros hacen de ella. La [v0.18](TEMO_Tratado_v18.md#4-la-propia-conciencia) probó que quien cree que siente lo sabe si creer que se siente exige ya sentir. Esa intuición no necesita frecuencias, porque es parte de lo que indica. [`la_asimetria_de_la_conciencia`](../lean/TEMO_v18/Mentes.lean)

La conciencia de otros, o una conciencia mayor que la propia, ya no está en ese caso. La v0.18 mostró que atribuir conciencia a otro exige un puente que ningún experimento comprueba. La intuición de formar parte de algo más amplio, como la que describen los místicos de James, indica eso sólo en las condiciones de la sección 2.

## 7. Enumeraciones

`TEMO_pruebas_v26.py` repite los resultados por enumeración, con la biblioteca estándar de Python y fracciones exactas. [Enumeraciones](TEMO_pruebas_v26.py)

- De 676 poblaciones con 3 orígenes, en 40 el origen no sigue a la verdad, y allí ninguna intuición que salga sólo del origen es indicio. En 1.662 pares de población y regla la intuición es indicio, y siempre hay un origen que la produce y es más frecuente donde H es verdadera. Con reglas que miran la verdad, 817 pares son indicio aunque el origen no la siga.
- En 243 casos con hasta 3 personas, el acuerdo de personas independientes tiene las frecuencias de una elevadas al número de personas, y es indicio si y sólo si lo es la intuición de una. Si todas copian un mismo origen, coincidir no añade nada. Con 3 personas, el acuerdo refuerza el indicio en los 12 casos en que la intuición de una lo era sin ser segura.
- De 225 poblaciones, en 27 la intuición va contra el deseo, no es función de él, sale sólo de un origen que no sigue a la verdad y no es indicio.
- En 3.600 casos de relato se cumplen las cuatro partes del resultado. El cociente del relato es menor que el de la experiencia en 720.

## 8. Qué cambia en la TEMO

**La pregunta de la revisión.** Se responde con un alcance fijado. La intuición es indicio de la propia conciencia y de que algo no sale del deseo. De algo mayor que la especie sólo lo es si el origen sigue a la verdad, si la intuición responde a la verdad o si coinciden fuentes independientes, y las intuiciones solas no deciden cuál de esas condiciones se cumple. La tesis se conserva como hipótesis con ese alcance.

**La v0.18 y la v0.25.** El indicio de la v0.18 se aplica a la intuición, y su límite también: sin otra vía hacia la verdad moral, la intuición no se puede medir. Lo que sí puede hacerse es aceptar las intuiciones como premisas, en el sentido de la v0.25, sin tenerlas por indicio de algo mayor. Así las trata la TEMO cuando propone sus normas.

**Lo que queda abierto.** Si hay alguna vía distinta de la intuición para saber dónde está la verdad moral. Cuánto se parecen, de hecho, las fuentes de las intuiciones humanas. Y si hay intuiciones que van contra la ventaja evolutiva y resisten a la explicación por su origen.

## 9. Supuestos nuevos

Siguen vigentes el registro de la [v0.9](TEMO_Tratado_v09.md#7-registro-de-supuestos) y las filas que añadieron la [v0.10](TEMO_Tratado_v10.md#9-supuestos-nuevos), la [v0.11](TEMO_Tratado_v11.md#7-supuestos-nuevos), la [v0.12](TEMO_Tratado_v12.md#8-supuestos-nuevos), la [v0.13](TEMO_Tratado_v13.md#7-supuestos-nuevos), la [v0.14](TEMO_Tratado_v14.md#8-supuestos-nuevos), la [v0.15](TEMO_Tratado_v15.md#7-supuestos-nuevos), la [v0.16](TEMO_Tratado_v16.md#8-supuestos-nuevos), la [v0.17](TEMO_Tratado_v17.md#11-supuestos-nuevos), la [v0.18](TEMO_Tratado_v18.md#11-supuestos-nuevos), la [v0.19](TEMO_Tratado_v19.md#10-supuestos-nuevos), la [v0.20](TEMO_Tratado_v20.md#10-supuestos-nuevos), la [v0.21](TEMO_Tratado_v21.md#10-supuestos-nuevos), la [v0.22](TEMO_Tratado_v22.md#9-supuestos-nuevos), la [v0.23](TEMO_Tratado_v23.md#9-supuestos-nuevos), la [v0.24](TEMO_Tratado_v24.md#11-supuestos-nuevos) y la [v0.25](TEMO_Tratado_v25.md#10-supuestos-nuevos). Se añaden estas filas.

| Supuesto | Clase | Origen | Al retirarlo o variarlo |
|---|---|---|---|
| Casos posibles con una afirmación H, un origen y una intuición; es indicio la intuición más frecuente donde H es verdadera | Elección de representación, la de la v0.18 | [v0.26](../lean/TEMO_v26/Origen.lean) | Sin saber dónde es verdadera H, las frecuencias no se pueden medir. [`el_dilema_del_origen`](../lean/TEMO_v26/Origen.lean) |
| La intuición sale sólo del origen | Supuesto descriptivo, el de Street | [v0.26](../lean/TEMO_v26/Origen.lean) | Si responde también a la verdad, puede ser indicio aunque el origen no la siga. [`si_la_intuicion_responde_a_la_verdad`](../lean/TEMO_v26/Origen.lean) |
| El origen no sigue a la verdad | Supuesto descriptivo: primer cuerno de Street | [v0.26](../lean/TEMO_v26/Origen.lean) | Si la sigue, la intuición puede ser indicio: es el segundo cuerno. [`el_dilema_del_origen`](../lean/TEMO_v26/Origen.lean) |
| Quienes coinciden sacan la intuición de un origen común, o de manera independiente con las mismas frecuencias | Elección de representación | [v0.26](../lean/TEMO_v26/Acuerdo.lean) | Con independencia parcial, el acuerdo añade menos que con independencia plena; no se formaliza. [`el_acuerdo_segun_el_origen`](../lean/TEMO_v26/Acuerdo.lean) |
| El deseo y la intuición de quien juzga son rasgos distintos de cada caso | Elección de representación | [v0.26](../lean/TEMO_v26/Imponerse.lean) | Si la intuición fuera función del deseo, ninguna pareja de casos con el mismo deseo la separaría. [`lo_que_se_impone`](../lean/TEMO_v26/Imponerse.lean) |
| El relato depende de H sólo a través de la experiencia | Supuesto descriptivo | [v0.26](../lean/TEMO_v26/Relato.lean) | Si quien relata supiera algo más de H por otra vía, el relato podría valer más que la experiencia. [`el_relato_no_vale_mas_que_la_experiencia`](../lean/TEMO_v26/Relato.lean) |
| La intuición humana es indicio de algo más grande que el individuo y de la objetividad de la conciencia y la moral | Tesis de la revisión, conservada como hipótesis | [v0.26](TEMO_Tratado_v26.md) | Vale para la propia conciencia y para lo que no sale del deseo. Más allá exige una de tres condiciones que las intuiciones solas no comprueban. [`el_dilema_del_origen`](../lean/TEMO_v26/Origen.lean) |

## 10. Interlocutores

| Resultado de la TEMO | Interlocutor | Relación |
|---|---|---|
| El dilema del origen (v0.26) | Street 2006 | Su dilema da la forma de las dos primeras partes. La v0.26 lo expresa en frecuencias y añade la tercera salida. |
| El dilema del origen (v0.26) | Copp, Enoch, Wielenberg y FitzPatrick, según la *Stanford Encyclopedia of Philosophy* | Los tres primeros explican por qué el origen seguiría a la verdad; FitzPatrick, por qué la reflexión respondería a ella. La v0.26 muestra que ninguna salida se comprueba sólo con intuiciones. |
| El acuerdo según el origen (v0.26) | Sidgwick 1907 | Su cuarta condición pide acuerdo entre las mentes. La v0.26 precisa que sólo cuenta entre fuentes independientes. |
| El acuerdo según el origen (v0.26) | W. D. Ross 1930 | Trata las convicciones reflexivas como datos. La v0.26 las acepta como premisas, no como indicio de algo mayor, salvo en las condiciones de la sección 2. |
| Lo que se impone (v0.26) | Kant 1788 | La ley moral se impone por sí misma y no se funda en la intuición. La v0.26 coincide en que imponerse no prueba de dónde viene. |
| El relato no vale más que la experiencia (v0.26) | James 1902 | Las experiencias místicas tienen autoridad para quien las vive y no para los demás. La v0.26 lo prueba para el relato y limita la autoridad propia a lo vivido. |

## 11. Balance

La aportación principal es separar tres lecturas de «algo más grande» y fijar qué puede indicar la intuición en cada una. Indica la propia conciencia y lo que no sale del deseo. Lo mayor que la especie sólo lo indica en tres condiciones, y las intuiciones solas no deciden cuál se cumple. El acuerdo refuerza el indicio entre fuentes independientes, y el relato no vale más que la experiencia. La objetividad que reclama la TEMO no depende de que la intuición indique algo mayor que la especie.

Siguen abiertos una vía hacia la verdad moral distinta de la intuición, la independencia real de las fuentes humanas, las intuiciones que van contra la ventaja evolutiva y los puntos pendientes de las versiones anteriores.

## Fuentes

- James, W. (1902). *The Varieties of Religious Experience*, lecciones XVI y XVII, «Mysticism». [Project Gutenberg, libro 621](https://www.gutenberg.org/ebooks/621)
- Kant, I. (1788). *Kritik der praktischen Vernunft*. Akademie-Ausgabe V, 31. [korpora.org](https://korpora.org/kant/aa05/031.html)
- Ross, W. D. (1930). *The Right and the Good*. Oxford: Clarendon Press, 41. Citado a través de la *Stanford Encyclopedia of Philosophy*, [«Intuitionism in Ethics»](https://plato.stanford.edu/entries/intuitionism-ethics/), sección 1.
- Sidgwick, H. (1907). *The Methods of Ethics*, 7.ª ed., libro III, capítulo XI, § 2. [Project Gutenberg, libro 46743](https://www.gutenberg.org/ebooks/46743)
- *Stanford Encyclopedia of Philosophy*. [«Morality and Evolutionary Biology»](https://plato.stanford.edu/entries/morality-biology/), sección 4.1.
- Street, S. (2006). «A Darwinian Dilemma for Realist Theories of Value». *Philosophical Studies* 127 (1): 109–166. [DOI 10.1007/s11098-005-1726-6](https://doi.org/10.1007/s11098-005-1726-6). Resumen reproducido en [Diversity Reading List](https://diversityreadinglist.org/a-darwinian-dilemma-for-realist-theories-of-value).
