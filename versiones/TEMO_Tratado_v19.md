# TEMO v0.19 · ¿Más conciencia hace mejor el universo?

¿Es mejor un universo con más seres conscientes? **Por sí mismo, no. Más vidas lo hacen mejor cuando la cooperación voluntaria mejora la vida de quienes ya existen sin empeorar la de nadie, y las vidas nuevas merecen vivirse. Para concluirlo no hace falta sumar el bien de unos con el de otros, y la suma, si se admite, dice lo mismo. Pero esa vía tiene un límite: cuando más gente deja menos para cada uno, deja de aprobar que se crezca.** Desde ahí sólo la suma pide más vidas, y por pasos pequeños llega a la conclusión de Parfit: una población enorme de vidas que apenas merecen vivirse sería mejor que otra de vidas excelentes. La vía de la cooperación tampoco distingue a quien siente de una máquina que coopera, ni da valor por sí sola a quien no puede cooperar. Añadir a alguien que no cambia la vida de nadie no es mejor ni peor, y esa neutralidad no puede leerse como igualdad sin contradecirse. [Demostraciones en Lean](../lean/TEMO_v19.lean)

La [v0.18](TEMO_Tratado_v18.md) se conserva íntegra. Esta versión examina dos argumentos propuestos durante la revisión y la pregunta que dejó abierta la [v0.15](TEMO_Tratado_v15.md): si cuentan los seres que podrían llegar a existir.

## 1. El problema

Durante la revisión se propusieron dos argumentos. El primero: sin una conciencia capaz de percibirla y comprenderla, la moral no podría experimentarse; cuanta más conciencia contenga el universo, más experiencias habrá de la moral, y por eso es más probable que sea objetivamente mejor. El segundo: la cooperación voluntaria crea riqueza, y con más vidas aumentan las ocasiones de cooperar; por eso un universo con más vida es objetivamente mejor que otro con menos. Se precisó además que la cooperación tiene que ser voluntaria, y que la extorsión de un cártel o de una banda la anula.

La [v0.4](TEMO_Tratado_v04.md) advirtió que la continuidad de la experiencia «no debe confundirse con maximizar sin límite el número de conciencias o su duración». La v0.15 concluyó que la conciencia sólo vale a través de quienes la tienen, y dejó abierta la cuestión de fondo: si cuentan los seres que podrían llegar a existir.

## 2. Tres maneras de comparar poblaciones

**Modelo.** Un cambio de población lleva a cada ser que ya existe de un nivel de vida a otro, y trae seres nuevos. De cada uno se dice si siente y cuál es su nivel. El nivel 0 es el de una vida neutra; por encima, la vida merece vivirse. [Población](../lean/TEMO_v19/Poblacion.lean)

La *vía personal* aprueba un cambio si es mejor para alguien que ya existe, no es peor para nadie y quien llega sintiendo vive una vida que merece vivirse. Sólo usa la comparación que cada ser hace de su propia vida. Es la idea que la *Stanford Encyclopedia of Philosophy* atribuye, entre otros, a Jan Narveson: un resultado sólo es mejor que otro si es mejor para alguien. La condición sobre quien llega es una premisa más: que su llegada mejore la vida de otros no basta para crear una vida que no merece vivirse.

La *suma* aprueba un cambio si sube la suma de los niveles, y la *media*, si sube su media. Las dos comparan niveles de seres distintos, una comparación que la TEMO no da por justificada. Se examinan como hipótesis alternativas.

## 3. La cooperación

**Resultado.** Todo cambio que aprueba la vía personal lo aprueba también la suma. La media, en cambio, puede condenarlo: si quien ya existía pasa del nivel 10 al 11 y llega alguien al nivel 1, la media baja. Y la suma puede aprobar un cambio en el que los que ya existen pierden, si el nivel de quien llega compensa sus pérdidas. [La cooperación basta sin sumar](../lean/TEMO_v19/Poblacion.lean)

**Lectura.** Es el segundo argumento de la revisión en la forma en que mejor se sostiene. Si añadir vidas aumenta la cooperación, y eso mejora la vida de quienes ya existen sin empeorar la de nadie, añadirlas es mejor. No hace falta sumar el bien de unos con el de otros, y quien suma llega a lo mismo. Adam Smith tituló así un capítulo de *La riqueza de las naciones*: la división del trabajo está limitada por la extensión del mercado. En ese capítulo explica que el transporte por agua abre a cada industria un mercado más extenso que el terrestre. El mercado crece también cuando se conectan seres que ya existen, no sólo cuando nacen otros. Lo que la vía aprueba es más cooperación, y más vidas sólo en la medida en que la traen.

La vía exige además que la cooperación sea voluntaria para todos los afectados. El resultado sólo compara niveles: si los que llegan mejoran la vida de los demás porque se les obliga, la vía personal aprueba igual el cambio, siempre que su vida merezca vivirse. Por eso la evaluación no basta. Que un cambio sea mejor no da derecho a imponerlo. [Necesidad y veto](../lean/TEMO_v06/Justicia.lean)

## 4. Lo que la cooperación no ve

**Resultado.** Si los que llegan no sienten, como una máquina, la vía personal sólo mira lo que su llegada hace a los que ya existen. Si alguien pierde, no aprueba nada, sea cual sea la vida de quien llega. Así aprueba la llegada de una máquina que coopera, y no la de un ser que siente, vive bien y necesita cuidados que cuestan algo a otro; la suma aprueba esta última. Con la misma ganancia para quien ya existe, no aprueba crear una vida que no merece vivirse. [Lo que la cooperación no ve](../lean/TEMO_v19/Poblacion.lean)

**Resultado.** Si las vidas que ya existen merecen vivirse y no cambian, ninguno de los tres criterios aprueba añadir vidas que no lo merecen. Lean lo comprueba en un ejemplo, y Python en todos los casos enumerados (sección 8). Ninguno de los tres hace siempre mejor que haya más conciencia.

**Lectura.** La vía de la cooperación valora a quien coopera, no a quien siente. Un programa que coopera puede mejorar la vida de otros sienta o no, y la [v0.18](TEMO_Tratado_v18.md) mostró que ningún experimento decide si siente. Por eso esta vía no funda que más *conciencia* sea mejor. El primer argumento de la revisión tampoco lo funda. La conciencia es necesaria para que haya bien, pero también para que haya mal: sin ella nadie sufre ni padece una injusticia. Más conciencia trae más experiencias de la moral, también de su violación. Que algo sea necesario para el valor no hace mejor tener más. Cuánta conciencia hay, además, no se observa: contarla exige un puente (v0.18).

Que sea más probable que el universo sea mejor depende de cómo sean las vidas añadidas. Si cada vida es buena con una probabilidad fija, independiente de las demás, la probabilidad de que haya más vidas buenas que malas crece con el número de vidas si esa probabilidad es mayor que la mitad, y baja si es menor (sección 8). No decide el número, sino la proporción, que es una cuestión de hechos. Y contar vidas buenas y malas ya es una manera de sumar.

La vía tampoco da valor por sí sola a quien no puede cooperar, como un bebé, un enfermo grave o un animal. Eso no cambia cómo se trata a quien ya existe: la consideración imparcial de la TEMO no depende de lo que cada uno aporta. Sólo afecta a si es mejor que llegue. Pero obliga a elegir. La vía personal no aprueba la llegada de un ser feliz que cuesta algo a otros. La suma la aprueba si su vida compensa ese coste.

## 5. El límite

**Resultado.** En una población homogénea, cada ser vive a un nivel que depende de cuántos son. Crecer de uno en uno lo aprueba la vía personal si ya había alguien, el nivel sube y la vida del nuevo merece vivirse. Lo aprueba la suma si lo que pierde cada uno, multiplicado por el número de los que ya existían, es menor que el nivel del nuevo: cambia pérdidas de unos por la vida de otro. [Crecer de uno en uno](../lean/TEMO_v19/Limite.lean)

**Ejemplo.** En esta curva, el nivel sube mientras crecer permite repartir mejor el trabajo y baja cuando faltan recursos. La vía personal aprueba crecer hasta 3 seres, con nivel 9. La suma aprueba crecer hasta 6, donde cada uno vive al nivel 7. [La cooperación tiene un límite](../lean/TEMO_v19/Limite.lean)

| Seres | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 |
|---|---|---|---|---|---|---|---|---|---|---|
| Nivel de cada uno | 5 | 8 | 9 | 9 | 8 | 7 | 6 | 5 | 4 | 3 |
| Suma | 5 | 16 | 27 | 36 | 40 | 42 | 42 | 40 | 36 | 30 |

**Lectura.** Thomas Malthus escribió en 1798: «Population, when unchecked, increases in a geometrical ratio. Subsistence increases only in an arithmetical ratio». En traducción propia: la población, si nada la frena, crece en progresión geométrica; los medios de subsistencia sólo crecen en progresión aritmética. Smith y Malthus describen los dos tramos de la curva, y la tesis de la revisión vale en el primero. En qué tramo está una población es una cuestión de hechos, que la experiencia repetible puede decidir. Michael Kremer encontró que la larga historia de la población encaja con un modelo en el que una población mayor acelera el cambio técnico, porque una idea puede usarla cualquiera sin que se gaste. Entre sociedades sin contacto posible, las que empezaron con más población tuvieron un cambio técnico y un crecimiento más rápidos. Pero que el primer tramo haya durado no prueba que no haya un segundo.

## 6. La conclusión de Parfit

**Resultado.** La [v0.10](TEMO_Tratado_v10.md) puede leerse para poblaciones: una carga (n, k) son n seres que viven, cada uno, una vida de nivel k, y donde decía «peor» se lee «mejor». La suma cumple entonces los pequeños pasos entre niveles positivos: bastantes vidas de un nivel son mejores que cualquier número dado de vidas del nivel siguiente. Con su transitividad, el resultado de la v0.10 da que bastantes vidas de un nivel bajo son mejores que cualquier número dado de vidas de un nivel alto. La vía personal no da ninguno de esos pasos: en cada uno, los que ya existen bajan un nivel. [La suma llega a la conclusión de Parfit](../lean/TEMO_v19/Limite.lean) [Pequeños pasos](../lean/TEMO_v10/Gravedad.lean)

**Lectura.** Derek Parfit llamó a esto la conclusión repugnante: para cualquier población de al menos diez mil millones de personas con una calidad de vida muy alta, habría otra mucho mayor, de vidas que apenas merecen vivirse, cuya existencia sería mejor si lo demás es igual. La v0.10 muestra que no hace falta sumar para llegar a ella: bastan los pequeños pasos y la transitividad. Quien quiera evitarla y conservar la transitividad tiene que negar algún paso, es decir, admitir un escalón entre dos niveles vecinos, y las premisas no dicen dónde está. La vía personal la evita de otro modo: nunca cambia la pérdida de alguien por la vida de otros. Su precio es decidir poco: como en la v0.10 sin intercambios, sólo decide cuando no hay nada que compensar.

## 7. La neutralidad

**Resultado.** En A, tres seres viven al nivel 10. En B llega además un cuarto, que vivirá al nivel 10, y en C, al nivel 1. Si «igual de buena» es simétrica, transitiva y excluye «mejor», B y C no pueden ser las dos igual de buenas que A si B es mejor que C. La vía personal dice que B es mejor que C, porque entre ellas sólo cambia la vida del cuarto, y es mejor para él. Y no dice que B ni C sean mejores que A. [La neutralidad no es igualdad](../lean/TEMO_v19/Neutralidad.lean)

**Lectura.** El argumento es de John Broome. Muchos piensan que añadir a alguien con una vida aceptable no es mejor ni peor. Broome muestra que esa neutralidad no puede ser igualdad, por la transitividad. Busca el compromiso menos inverosímil, y llama *neutralidad codiciosa* al problema de que la neutralidad se extienda a demasiados casos. Wlodek Rabinowicz respondió que la intuición puede defenderse si se interpreta bien. Para no contradecirse, la TEMO lee esa neutralidad como incomparabilidad: A no es mejor que B, ni peor, ni igual de buena. Queda un precio que el modelo no formaliza. Ante dos poblaciones de personas distintas, nadie está mejor ni peor en una que en la otra, y la vía personal no dice cuál es mejor. Parfit lo llamó el problema de la no identidad.

## 8. Enumeraciones

Python recorre 209.281 cambios con hasta dos seres que ya existen y dos que llegan, con niveles de −2 a 3. La vía personal aprueba 38.220, y la suma los aprueba todos; la media condena 127 de ellos. La suma aprueba otros 65.373 en los que alguien pierde o nadie gana. Python comprueba también que, si los que llegan no sienten, la vía personal sólo mira a los que ya existen, que no aprueba nada si alguien pierde y que, en los 576 cambios en que las vidas que ya existen merecen vivirse y no cambian y llegan vidas que no lo merecen, ningún criterio aprueba.

En 16.807 curvas de nivel para poblaciones de uno a cinco seres, Python comprueba las condiciones de crecer de uno en uno, que todo crecimiento que aprueba la vía personal lo aprueba la suma y que, si el nivel más alto merece vivirse, la suma nunca prefiere una población menor que la primera que lo alcanza. En las 86 curvas que suben y después bajan con vidas que merecen vivirse, la vía personal se detiene en la cima. La suma sigue creciendo en 34, y en todas cada uno acaba viviendo peor.

Python comprueba los pasos de la suma con niveles de 1 a 8 y la neutralidad en las 912 parejas de relaciones sobre tres opciones que cumplen sus premisas. Calcula además, con fracciones exactas, la probabilidad de que haya más vidas buenas que malas: con números impares de vidas hasta 15, pasa de 0,75 a 0,98 si cada vida es buena con probabilidad 3/4, y de 0,25 a 0,02 si lo es con probabilidad 1/4. [Enumeración independiente](TEMO_pruebas_v19.py)

## 9. Qué cambia en la TEMO

**La pregunta de la v0.15.** Los seres que podrían llegar a existir cuentan a través de los que ya existen y, si llegan, a través de su propia vida. La vía personal no aprueba crear una vida que no merece vivirse, aunque beneficie a otros, y una vida que lo merece no hace mejor el universo por sí sola. Más vidas son mejores cuando la cooperación voluntaria hace que alguien gane y nadie pierda, y quien llega vive una vida que merece vivirse.

**La neutralidad.** Añadir a alguien que no cambia la vida de nadie no es mejor, ni peor, ni igual: es incomparable.

**La tesis de la revisión.** Se conserva como hipótesis, con su alcance: más vida es mejor mientras la cooperación voluntaria mejore la vida de los afectados sin empeorar la de nadie y las vidas nuevas merezcan vivirse. Si se cumple es una cuestión de hechos, que la experiencia repetible puede decidir (v0.18). La suma y la media se mantienen como hipótesis alternativas, con los costes que muestran los resultados.

**Lo que queda abierto.** Las poblaciones de personas distintas, el valor de quien no puede cooperar cuando su llegada cuesta algo a otros y cómo decidir sin saber en qué tramo de la curva se está.

## 10. Supuestos nuevos

El registro de la [v0.9](TEMO_Tratado_v09.md#7-registro-de-supuestos) y las filas de la [v0.10](TEMO_Tratado_v10.md#9-supuestos-nuevos), la [v0.11](TEMO_Tratado_v11.md#7-supuestos-nuevos), la [v0.12](TEMO_Tratado_v12.md#8-supuestos-nuevos), la [v0.13](TEMO_Tratado_v13.md#7-supuestos-nuevos), la [v0.14](TEMO_Tratado_v14.md#8-supuestos-nuevos), la [v0.15](TEMO_Tratado_v15.md#7-supuestos-nuevos), la [v0.16](TEMO_Tratado_v16.md#8-supuestos-nuevos), la [v0.17](TEMO_Tratado_v17.md#11-supuestos-nuevos) y la [v0.18](TEMO_Tratado_v18.md#11-supuestos-nuevos) siguen vigentes. Se añaden estas filas.

| Supuesto | Clase | Origen | Al retirarlo o variarlo |
|---|---|---|---|
| Niveles enteros, con 0 como vida neutra; un cambio da a cada ser que ya existe su nivel antes y después, y a cada ser que llega si siente y su nivel | Elección de representación | [v0.19](../lean/TEMO_v19/Poblacion.lean) | La vía personal sólo usa la comparación de cada ser consigo mismo; la suma y la media usan los números de seres distintos. [`la_cooperacion_basta_sin_sumar`](../lean/TEMO_v19/Poblacion.lean) |
| Vía personal: mejor para alguien que ya existe, peor para nadie, y quien llega sintiendo vive una vida que merece vivirse | Premisa normativa propuesta, a partir de la v0.15 | [v0.19](../lean/TEMO_v19/Poblacion.lean) | Sin la condición sobre quien llega, aprobaría crear una vida que no merece vivirse si mejora la de otro. [`la_cooperacion_no_ve_quien_siente`](../lean/TEMO_v19/Poblacion.lean) |
| La cooperación mejora la vida de los que ya existen | Supuesto descriptivo propuesto en la revisión (Smith, Kremer; Malthus en contra) | [v0.19](../lean/TEMO_v19/Limite.lean) | En una curva que sube y después baja, sólo vale hasta la cima. [`la_cooperacion_tiene_un_limite`](../lean/TEMO_v19/Limite.lean) |
| Cooperación voluntaria para todos los afectados | Premisa normativa propuesta en la revisión | [v0.19](TEMO_Tratado_v19.md) | La vía personal sólo compara niveles: sin esta premisa no distingue la cooperación forzada de la libre. — |
| Suma de niveles | Hipótesis alternativa | [v0.19](../lean/TEMO_v19/Limite.lean) | Aprueba todo lo que aprueba la vía personal y también cambios en los que los que ya existen pierden. Con su transitividad lleva a la conclusión de Parfit. [`la_suma_llega_a_la_conclusion_de_parfit`](../lean/TEMO_v19/Limite.lean) |
| Media de niveles | Hipótesis alternativa | [v0.19](../lean/TEMO_v19/Poblacion.lean) | Puede condenar un cambio en el que todos los que ya existen ganan. [`la_cooperacion_basta_sin_sumar`](../lean/TEMO_v19/Poblacion.lean) |
| Más conciencia hace más probable un universo mejor | Hipótesis propuesta en la revisión | [v0.19](TEMO_Tratado_v19.md) | Más conciencia puede ser peor según los tres criterios; la probabilidad depende de la proporción de vidas buenas, no de su número. [`la_cooperacion_no_ve_quien_siente`](../lean/TEMO_v19/Poblacion.lean) |
| Neutralidad como igualdad | Hipótesis examinada (Broome) | [v0.19](../lean/TEMO_v19/Neutralidad.lean) | Con la transitividad de «igual de buena», contradice lo que dice la vía personal. [`la_neutralidad_no_es_igualdad`](../lean/TEMO_v19/Neutralidad.lean) |
| Neutralidad como incomparabilidad | Lectura que exige la vía personal para no contradecirse | [v0.19](TEMO_Tratado_v19.md) | Deja sin comparar las poblaciones de personas distintas. — |

## 11. Interlocutores

| Resultado de la TEMO | Interlocutor | Relación |
|---|---|---|
| La cooperación basta sin sumar (v0.19) | Narveson 1967; Smith 1776 | Para Narveson, un resultado sólo es mejor si es mejor para alguien. Para Smith, la división del trabajo depende de la extensión del mercado. La v0.19 muestra que, si la cooperación hace que alguien gane y nadie pierda, más vidas son mejores sin sumar, y la suma está de acuerdo. |
| El límite (v0.19) | Malthus 1798; Kremer 1993 | Malthus sostiene que la población crece más deprisa que los medios de subsistencia; Kremer, que una población mayor acelera el cambio técnico. La v0.19 da la condición exacta en la que la suma aprueba crecer: que las pérdidas de los que ya existen sean menores que el nivel de quien llega. |
| La conclusión de Parfit (v0.19, v0.10) | Parfit 1984; Temkin 2012 | Parfit juzga repugnante la conclusión. La v0.10 muestra que bastan los pequeños pasos y la transitividad. La suma da los pasos y la vía personal no. Temkin sostiene que quizá haya que renunciar a la transitividad. |
| La neutralidad (v0.19) | Broome 2004; Rabinowicz 2009 | Broome muestra que la neutralidad como igualdad choca con la transitividad. Rabinowicz defiende la intuición bien interpretada. La TEMO la lee como incomparabilidad. |

## 12. Balance

La aportación principal es separar dos razones para querer más vidas. La primera dice que más conciencia es mejor por sí misma. No se observa, necesita sumar el bien de unos con el de otros y, por pasos pequeños, lleva a la conclusión de Parfit. La segunda es la de la revisión: más vidas son mejores porque la cooperación voluntaria mejora la vida de todos. No necesita sumar y puede comprobarse. Pero sólo vale hasta donde la cooperación compensa, valora a quien coopera y no a quien siente, y deja sin comparar la llegada de quien no cambia la vida de nadie.

Siguen abiertos la no identidad, el valor de quien no puede cooperar, cómo decidir sin saber en qué tramo se está y los puntos pendientes de las versiones anteriores.

## Fuentes

- Broome, J. (2004). *Weighing Lives*. Oxford: Oxford University Press. [Reseña de G. Cullity](https://ndpr.nd.edu/reviews/weighing-lives/)
- Kremer, M. (1993). «Population Growth and Technological Change: One Million B.C. to 1990». *The Quarterly Journal of Economics* 108(3): 681–716. [Ficha](https://ideas.repec.org/a/oup/qjecon/v108y1993i3p681-716..html)
- Malthus, T. R. (1798). *An Essay on the Principle of Population*. Londres: J. Johnson, cap. 1. [Project Gutenberg](https://www.gutenberg.org/ebooks/4239)
- Narveson, J. (1967). «Utilitarianism and New Generations». *Mind* 76: 62–72.
- Parfit, D. (1984). *Reasons and Persons*. Oxford: Clarendon Press, parte IV.
- Rabinowicz, W. (2009). «Broome and the Intuition of Neutrality». *Philosophical Issues* 19(1): 389–411. [Ficha](https://researchonline.lse.ac.uk/id/eprint/54521)
- Smith, A. (1776). *An Inquiry into the Nature and Causes of the Wealth of Nations*. Libro I, cap. III. [Project Gutenberg](https://www.gutenberg.org/ebooks/3300)
- Temkin, L. S. (2012). *Rethinking the Good: Moral Ideals and the Nature of Practical Reasoning*. Nueva York: Oxford University Press.
- *Stanford Encyclopedia of Philosophy*: [«The Repugnant Conclusion»](https://plato.stanford.edu/entries/repugnant-conclusion/).
