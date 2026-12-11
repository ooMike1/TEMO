# TEMO v0.29 · ¿Qué se sigue de que la verdad sea mejor?

¿Se obtiene algo nuevo tomando como axiomas que la verdad existe de forma objetiva y que la verdad objetiva es mejor? ¿Encaja Dios mejor como explicación tanto del bien como del mal objetivos? **El primer axioma ya era un teorema. El segundo no se sigue de él, y con los dos hay un bien objetivo: conocer la verdad es mejor que ignorarla, para cualquiera. Ese bien vale en sí, no en cada resultado. Saber algo verdadero puede empeorar lo que pasa en un caso concreto, aunque, para quien decide bien y no cree nada falso, nunca empeora lo que cabe esperar, como probó Good. Tampoco da por sí solo deberes ni derecho a imponer la verdad: sin una medida común entre el saber y la autonomía, imponerla no es mejor ni peor que respetar a quien no quiere saber, y ofrecerla nunca es peor que callarla. En cuanto a Dios, que haya un bien y un mal objetivos encaja mejor con Dios que con una teoría que niegue los valores, pero no mejor que con un realismo sin Dios, que también los afirma. El mal que se observa pesa contra un Dios bueno, frente a la hipótesis de la indiferencia, si ese Dios hace esperar menos mal. Si se le atribuyen razones para permitirlo, puede pesar a su favor, pero entonces un mundo sin mal habría pesado en contra. Ninguna hipótesis encaja mejor que otra con todo lo que podría pasar. Por eso Dios no encaja mejor que todas las alternativas a la vez: depende de con cuál se compare y de qué se le atribuya.** [Demostraciones en Lean](../lean/TEMO_v29.lean)

La [v0.28](TEMO_Tratado_v28.md) se conserva íntegra. Esta versión examina las dos preguntas que siguieron a ella.

## 1. El problema

Después de la v0.28 se propusieron dos axiomas: que «la verdad existe de forma objetiva» y que «la verdad objetiva es mejor». Se preguntó si con ellos se obtiene algo nuevo en Lean. Después se pidió evaluar si Dios encaja mejor como explicación tanto del bien como del mal objetivos.

«El bien y el mal objetivos» admite dos lecturas. Una es que haya valores objetivos: que algo sea bueno o malo con independencia de quien juzga. La otra es lo que de hecho pasa en el mundo: bienestar y sufrimiento, actos buenos y malos. La sección 5 examina la primera lectura, y la 6, la segunda.

La TEMO tenía varias piezas. La [v0.27](TEMO_Tratado_v27.md#7-negar-sin-contradecirse) probó que alguna verdad existe y que negar todo bien es coherente, salvo que conocer la verdad se tenga por un bien. Al tratar el mal dejó una pregunta abierta: «Si el mal hace a Dios improbable es otra pregunta, que esta versión no trata» ([v0.27](TEMO_Tratado_v27.md#2-el-mal)). La [v0.20](TEMO_Tratado_v20.md#3-una-verdad-suelta) mostró que una verdad suelta, entre creencias falsas, puede empeorar la elección de quien quiere el bien. La [v0.18](TEMO_Tratado_v18.md#3-el-indicio) definió cuándo una señal es indicio de algo: cuando es más frecuente donde ese algo se da que donde no. La [v0.10](TEMO_Tratado_v10.md#2-lo-que-ya-se-sigue) probó que, sin premisas que cambien una dimensión por otra, sólo se sigue la dominancia. Y la [v0.28](TEMO_Tratado_v28.md#7-del-bien-a-la-moral) mostró que del bien objetivo sólo sale una moral objetiva con un puente que también lo sea.

## 2. Los dos axiomas

**Modelo.** Cada frase es verdadera o no para cada perspectiva. Una verdad es objetiva si es verdadera para todos. Para cada perspectiva, unos estados son mejores que otros. Conocer una frase e ignorarla son dos estados.

**Resultado.** Si alguna frase es verdadera para todos y, para cualquiera, conocer una frase así es mejor que ignorarla, hay algo que es mejor que otra cosa para todos: un bien objetivo. Sin el segundo axioma, puede haber una verdad para todos y nada mejor que nada. Y si conocer una verdad para todos es mejor para alguien, pero no para todos, puede no haber ningún bien objetivo. [Los dos axiomas](../lean/TEMO_v29/Axiomas.lean)

**Lectura.** El primer axioma no añade nada: que alguna verdad exista es un teorema de la lógica, y que alguna valga para todos ya lo probó la v0.27. El segundo es un juicio de valor y no se sigue del primero, porque negar todo bien es coherente. Con los dos, la TEMO obtiene un bien objetivo que no estaba en su lista: conocer la verdad. La v0.27 ya vio que esta premisa refuta el nihilismo. Aquí se precisa de dónde sale la objetividad: no de que la verdad sea objetiva, sino de que el segundo axioma valga para todos. Es lo mismo que la v0.28 encontró entre el bien y el deber: la objetividad sólo pasa si el puente también es objetivo. Si, como se propuso en la v0.27, se llama Dios al bien objetivo, con los dos axiomas ese Dios existe. Pero es el bien de conocer la verdad, no alguien que conoce o quiere.

## 3. Qué significa «mejor»

Que la verdad sea mejor admite varias lecturas. Puede ser mejor en sí, como un bien. Puede ser que conocerla mejore siempre lo que pasa. O puede ser que lo mejore en promedio.

I. J. Good probó en 1967 que, para quien decide según lo que espera, observar algo gratis antes de decidir nunca reduce lo que espera. Joseph Kadane, Mark Schervish y Teddy Seidenfeld lo llaman «the standard Bayesian theorem about the non-negative expected worth of cost-free sample information». También señalan sus límites: «a Bayesian might pay not to receive cost-free information if the prior is improper or not countably additive». Y tres maneras de extender la idea a conjuntos de probabilidades permiten o exigen pagar por no recibir información.

**Modelo.** Cada mundo tiene un peso, su frecuencia verdadera, y cada acto tiene un valor en cada mundo. Lo que se espera de un acto es la suma de su valor por el peso de cada mundo. Lo que puede llegar a saberse divide los mundos en celdas: quien sabe, sabe en qué celda está el mundo real. Quien decide bien elige en cada celda un acto que ningún otro supera en ella.

**Resultado.** Quien sabe en qué celda está el mundo real y decide bien no espera menos, en total, que con cualquier acto elegido sin saberlo. Pero saber puede empeorar el resultado en un mundo concreto. Hay tres mundos de igual peso, un acto seguro que vale 2 en todos y otro que vale 5 en el segundo y 0 en los demás. Sin saber nada, lo mejor es el seguro, que da 6 en total. Si se llega a saber si el mundo es el tercero, se esperan 7, pero en el primer mundo se obtiene 0 en lugar de 2. [Saber no empeora en promedio](../lean/TEMO_v29/Promedio.lean)

**Lectura.** Las lecturas de «mejor» se separan así:

- **En sí.** Conocer la verdad es un bien. Es el segundo axioma, y es compatible con todo lo demás.
- **En cada caso.** Es falsa. Saber algo verdadero puede empeorar lo que pasa aunque quien decide no crea nada falso, como en el ejemplo. Con creencias falsas, la v0.20 ya mostró que una verdad suelta puede empeorar la elección, y que la verdad dicha a un agresor puede dañar a su víctima.
- **En promedio.** Es el teorema de Good, y no hace falta tomarla como axioma. Pero tiene condiciones: que los pesos sean las frecuencias verdaderas, que saber sea gratis, que se decida bien y que cuente lo que se espera.
- **Toda la verdad.** Si cada celda tiene un solo mundo, se elige lo mejor en cada mundo. Las enumeraciones comprueban además que saber más nunca espera menos que saber menos (sección 8).

William James advirtió otra ambigüedad: «Believe truth! Shun error!—these, we see, are two materially different laws». Buscar la verdad y evitar el error no son lo mismo: quien no cree nada evita todo error y no conoce nada. El segundo axioma, leído como «conocer la verdad es mejor», es la primera ley, y no dice cuánto riesgo de error vale la pena correr por ella.

## 4. Imponer la verdad

La [v0.28](TEMO_Tratado_v28.md#7-del-bien-a-la-moral) mostró que del bien no se pasa al deber sin una premisa. Para la verdad hay dos premisas clásicas. W. K. Clifford sostuvo en 1877: «it is wrong always, everywhere, and for anyone, to believe anything upon insufficient evidence». William James le respondió en 1896: «Our passional nature not only lawfully may, but must, decide an option between propositions, whenever it is a genuine option that cannot by its nature be decided on intellectual grounds». Según James, Clifford pone evitar el error por delante de buscar la verdad. Los dos pasan del valor de la verdad a una regla sobre qué creer, y el segundo axioma no decide entre ellos. La pregunta por Dios es un caso: según la [v0.27](TEMO_Tratado_v27.md#8-lo-que-decide-la-lógica), la lógica no la decide. Con la regla de Clifford, habría que suspender el juicio. Con la de James, si la opción es genuina, cabe decidir.

Otra cosa es imponer la verdad a otros. El Convenio de Oviedo, de 1997, reconoce el derecho a saber y también el de no saber: «Everyone is entitled to know any information collected about his or her health. However, the wishes of individuals not to be so informed shall be observed».

**Modelo.** La situación de una persona tiene dos niveles positivos: su autonomía y lo que sabe. Con lo mismo sabido, más autonomía es mejor. Con la misma autonomía, saber más es mejor. «Mejor» es transitivo. Callar deja a la persona con autonomía 2 y saber 1. Imponerle la verdad la deja con autonomía 1 y saber 2. Ofrecérsela la deja con 2 y 2 si la acepta, y como al callar si la rechaza.

**Resultado.** La v0.10 probó, pensando en daños, que con premisas de esta forma lo único que se sigue es la dominancia: ser al menos igual en todo y mejor en algo. Aplicado aquí, que imponer la verdad sea mejor que callar no se sigue, ni tampoco lo contrario. Que ofrecerla y que se acepte sea mejor que callar y que imponerla, sí. Si el saber cuenta antes que la autonomía, imponer es mejor que callar; si la autonomía cuenta antes, es peor. [Imponer la verdad](../lean/TEMO_v29/Imponer.lean)

**Lectura.** Que conocer la verdad sea mejor no da derecho a imponerla. Hace falta una premisa que ponga el saber por delante de la autonomía, y la TEMO no la tiene: no acepta una medida común entre sus bienes, y sostiene que el conocimiento no da por sí solo autoridad sobre otros. Ofrecer la verdad nunca es peor que callarla, y es mejor si se acepta. El modelo deja fuera que la oferta misma puede revelar algo, como que hay un resultado que conocer. Y deja fuera a terceros: la verdad dicha a un agresor puede dañar a su víctima ([v0.20](TEMO_Tratado_v20.md#5-la-verdad-al-agresor)).

## 5. El bien objetivo como indicio

Según la *Stanford Encyclopedia of Philosophy*, los argumentos morales teóricos a favor de Dios siguen este esquema: «There are objective moral facts. God provides the best explanation of the existence of objective moral facts. Therefore, (probably) God exists». La enciclopedia añade que el teísta puede apoyarse en quienes niegan la moral objetiva, como J. L. Mackie y Friedrich Nietzsche, para sostener que sin Dios no la habría. Erik Wielenberg defiende la alternativa: un realismo normativo sin Dios, para el que las verdades morales son «basic or fundamental in character, not derived from natural facts or any more fundamental metaphysical facts». La misma entrada observa que Mackie tenía por raros los valores objetivos, y que el reproche podría afectar más a Wielenberg que al teísmo, «since ethical truths may appear less odd in a universe that is ultimately grounded in a person».

**Modelo.** Como en la [v0.18](TEMO_Tratado_v18.md#3-el-indicio), una observación favorece una hipótesis frente a otra si es más frecuente, en proporción, entre los casos de la primera. Hay tres hipótesis: Dios, un realismo sin Dios y una teoría sin valores objetivos. En los casos de las dos primeras siempre hay valores objetivos; en los de la tercera, nunca.

**Resultado.** Que haya valores objetivos favorece a Dios frente a las otras dos hipótesis juntas exactamente cuando hay casos de Dios y de la teoría sin valores. Frente al realismo sin Dios solo, no lo favorece nunca. [El bien y el mal como indicios](../lean/TEMO_v29/Explicar.lean)

**Lectura.** El bien objetivo refuta a quien niega los valores, no a quien los afirma sin Dios. Frente a Mackie, favorece a Dios tanto como al realismo de Wielenberg, porque los dos lo hacen esperar siempre. Frente a Wielenberg, no decide nada. La diferencia está en el punto de partida, que toda explicación necesita según la [v0.28](TEMO_Tratado_v28.md#5-las-primeras-premisas): la naturaleza de Dios o los valores mismos. Que los valores resulten menos raros en un universo fundado en una persona es un juicio sobre lo creíble que es cada hipótesis antes de observar nada, no algo que la observación decida. El [Eutifrón](TEMO_Tratado_v27.md#6-dios-como-bien) añade un dilema. Si Dios explica el bien aprobándolo, el bien depende de una aprobación. Si lo explica su naturaleza, la explicación termina en esa naturaleza, como la del realista termina en los valores. Y si se llama Dios al bien objetivo, como en la revisión, Dios no explica el bien: lo es.

## 6. El mal como indicio

En los *Diálogos sobre la religión natural* de Hume, Filón considera cuatro hipótesis sobre las primeras causas del universo: «that they are endowed with perfect goodness; that they have perfect malice; that they are opposite, and have both goodness and malice; that they have neither goodness nor malice». Y concluye: «Mixed phenomena can never prove the two former unmixed principles; and the uniformity and steadiness of general laws seem to oppose the third. The fourth, therefore, seems by far the most probable». Paul Draper desarrolló esta idea en 1989 con la hipótesis de la indiferencia: «neither the nature nor the condition of sentient beings on earth is the result of benevolent or malevolent actions performed by nonhuman persons». Según la *Stanford Encyclopedia of Philosophy*, Draper sostuvo que lo que se sabe del placer y el dolor es más probable con esa hipótesis que con el teísmo. De ahí se sigue, si el teísmo no es de entrada más probable que ella, que es más probable que el teísmo sea falso que verdadero.

Las respuestas teístas siguen dos caminos. Las teodiceas atribuyen a Dios razones para permitir el mal. Agustín escribió que Dios «would never permit the existence of anything evil among His works, if He were not so omnipotent and good that He can bring good even out of evil». El teísmo escéptico niega que podamos juzgarlo. Según la *Internet Encyclopedia of Philosophy*, sostiene que, «given our cognitive limitations, we are in no position to judge as improbable the statement that there are goods beyond our ken secured by God's permission of many of the evils we find in the world».

**Modelo.** Pueden darse tres mundos: sólo bueno, con bien y mal mezclados y sólo malo. Cada hipótesis los hace más o menos frecuentes. Con la indiferencia, la mezcla es lo más frecuente: pesos 1, 2 y 1. Un Dios bueno hace sobre todo mundos sólo buenos y nunca uno sólo malo: 3, 1 y 0. Un Dios con razones para permitir el mal hace mundos mezclados: 0, 1 y 0. Los números sólo ilustran.

**Resultado.** Ninguna hipótesis encaja mejor que otra con todo lo que podría pasar. Si cada resultado es al menos tan frecuente, en proporción, con una hipótesis como con otra, lo es igual en todos; y si algún resultado favorece a una, otro favorece a la otra. [Ninguna explica todo mejor](../lean/TEMO_v29/Promedio.lean) En el modelo, un mundo mezclado favorece a la indiferencia frente al Dios bueno, y uno sólo bueno favorece al Dios bueno. Un mundo mezclado favorece al Dios con razones frente a la indiferencia, y uno sólo bueno favorece a la indiferencia. [El bien y el mal como indicios](../lean/TEMO_v29/Explicar.lean)

**Lectura.** El mundo real es uno solo, y en él hay bien y mal mezclados. Si Dios hace esperar menos mal, ese mundo pesa contra él frente a la indiferencia, como sostienen Hume y Draper. Si se le atribuyen razones para permitirlo, puede pesar a su favor, pero entonces un mundo sin mal habría pesado en su contra: lo que una explicación gana con unos mundos lo pierde con otros. Si sus razones no pueden conocerse, como sostiene el teísmo escéptico, no se sabe qué mundos hace esperar. Entonces el mundo observado no puede contarse a su favor ni en su contra: dos maneras de concretar esas razones dan veredictos opuestos sobre el mismo mundo.

La respuesta de Agustín tiene otra parte: «For what is that which we call evil but the absence of good?». Que el mal sea ausencia de bien es una definición. Explica qué es el mal, no por qué hay tanto, y ninguna observación la confirma ni la refuta. La [v0.27](TEMO_Tratado_v27.md#2-el-mal) mostró que el mal no hace imposible a Dios. Esta versión muestra de qué depende que lo haga improbable.

## 7. ¿Encaja mejor Dios?

La pregunta de la revisión puede contestarse por partes.

- **Que haya un bien y un mal objetivos.** Encaja mejor con Dios que con una teoría que niegue los valores, pero igual de bien con un realismo sin Dios. Entre estos dos decide lo creíble que sea cada uno de entrada, y eso no lo fijan la lógica ni la observación.
- **El bien y el mal que pasan.** Depende de lo que se atribuya a Dios. Un Dios bueno que hace esperar menos mal encaja peor que la indiferencia con un mundo mezclado. Un Dios con razones para permitir el mal puede encajar mejor con él, a costa de encajar peor con otros mundos. Y si no se sabe qué haría esperar, nada de lo observado lo apoya ni lo desmiente.
- **Las dos cosas a la vez.** Ninguna hipótesis encaja mejor que otra con todo lo que podría pasar. Una explicación que hiciera esperar cualquier mezcla de bien y mal igual que su rival no ganaría apoyo con ninguna.

Por eso Dios no encaja mejor que todas las alternativas a la vez. Encaja mejor que unas y no mejor que otras, según lo que se le atribuya. Hasta aquí llegan la lógica y la observación. Lo demás depende de lo creíble que se tenga cada hipótesis de entrada; el propio argumento de Draper necesita que el teísmo no sea de entrada más probable que la indiferencia. La TEMO sigue sin afirmar ni negar a Dios.

## 8. Enumeraciones

`TEMO_pruebas_v29.py` repite los resultados por enumeración, con la biblioteca estándar de Python. [Enumeraciones](TEMO_pruebas_v29.py)

- De 65.536 modelos con dos perspectivas, dos frases y tres estados, en 28.672 hay una verdad para todos. En 6.400 vale además el segundo axioma, y en todos ellos hay un bien objetivo. En 5.103 hay una verdad para todos y ningún bien objetivo; en 3.564 de ellos, conocer esa verdad es mejor para alguien.
- En 98.415 problemas con tres mundos, dos actos y cinco maneras de saber, saber nunca baja lo que se espera, y saber más nunca espera menos que saber menos. En 13.104 sube lo esperado. En 978, saber empeora el resultado en algún mundo posible.
- En 9 situaciones, lo que se sigue de las dos premisas y la transitividad es exactamente la dominancia, 27 pares, y no compara imponer la verdad con callar. Con 16 regímenes de pesos, imponer es mejor en 6, peor en 6 e igual en 4. Ofrecer la verdad y que se acepte es mejor que las dos cosas en todos.
- En 4.096 pares de hipótesis sobre tres resultados, ninguna encaja mejor que otra con todos; en los 3.864 en que algún resultado favorece a una, otro favorece a la otra. En 216 repartos de casos, que haya valores objetivos favorece a Dios frente a una teoría sin valores exactamente cuando hay casos de los dos, y nunca frente a un realismo sin Dios. De 63 maneras de repartir los mundos de Dios, el mundo mezclado lo favorece frente a la indiferencia en 10 y lo desfavorece en 44. En esas 10, otro mundo lo desfavorece; en 2 de ellas, un mundo sólo bueno también lo favorece, a costa de uno sólo malo.

## 9. Qué cambia en la TEMO

**Las tesis de la revisión.** Se conservan así:

- Que la verdad existe de forma objetiva: es un teorema de la v0.27.
- Que la verdad objetiva es mejor: se conserva como axioma, en la lectura «conocer la verdad es mejor que ignorarla, para cualquiera». Leída como «saber mejora siempre lo que pasa», es falsa. Leída como «saber nunca empeora lo que cabe esperar», es un teorema con condiciones.
- Que Dios encaja mejor como explicación del bien y del mal objetivos: encaja mejor que una teoría sin valores, no mejor que un realismo sin Dios. Con el bien y el mal que pasan, depende de lo que se le atribuya, y ninguna hipótesis encaja mejor con todo.

**Un bien nuevo.** Conocer la verdad entra en la TEMO como hipótesis, junto a la continuidad de la experiencia consciente, el bienestar, la autonomía y la integridad, y sin medida común con ellos.

**Las normas N1 a N5.** No cambian. Un deber de buscar la verdad o de compartirla exigiría una norma explícita, y no daría derecho a imponerla.

**Lo que queda abierto.** Qué hace esperar cada hipótesis sobre el bien y el mal del mundo real, y lo creíble que sea cada una de entrada. Y si conocer la verdad es un bien propio o una parte de la autonomía y la integridad.

## 10. Supuestos nuevos

Siguen vigentes el registro de la [v0.9](TEMO_Tratado_v09.md#7-registro-de-supuestos) y las filas que añadieron la [v0.10](TEMO_Tratado_v10.md#9-supuestos-nuevos), la [v0.11](TEMO_Tratado_v11.md#7-supuestos-nuevos), la [v0.12](TEMO_Tratado_v12.md#8-supuestos-nuevos), la [v0.13](TEMO_Tratado_v13.md#7-supuestos-nuevos), la [v0.14](TEMO_Tratado_v14.md#8-supuestos-nuevos), la [v0.15](TEMO_Tratado_v15.md#7-supuestos-nuevos), la [v0.16](TEMO_Tratado_v16.md#8-supuestos-nuevos), la [v0.17](TEMO_Tratado_v17.md#11-supuestos-nuevos), la [v0.18](TEMO_Tratado_v18.md#11-supuestos-nuevos), la [v0.19](TEMO_Tratado_v19.md#10-supuestos-nuevos), la [v0.20](TEMO_Tratado_v20.md#10-supuestos-nuevos), la [v0.21](TEMO_Tratado_v21.md#10-supuestos-nuevos), la [v0.22](TEMO_Tratado_v22.md#9-supuestos-nuevos), la [v0.23](TEMO_Tratado_v23.md#9-supuestos-nuevos), la [v0.24](TEMO_Tratado_v24.md#11-supuestos-nuevos), la [v0.25](TEMO_Tratado_v25.md#10-supuestos-nuevos), la [v0.26](TEMO_Tratado_v26.md#9-supuestos-nuevos), la [v0.27](TEMO_Tratado_v27.md#11-supuestos-nuevos) y la [v0.28](TEMO_Tratado_v28.md#10-supuestos-nuevos). Se añaden estas filas.

| Supuesto | Clase | Origen | Al retirarlo o variarlo |
|---|---|---|---|
| Conocer una verdad para todos es mejor que ignorarla, para cualquiera | Axioma de la revisión; premisa de valor | [v0.29](../lean/TEMO_v29/Axiomas.lean) | Sin él, puede haber una verdad para todos y ningún bien. Si vale sólo para alguien, puede no haber ningún bien objetivo. [`axiomas_de_la_verdad`](../lean/TEMO_v29/Axiomas.lean) |
| Los pesos de los mundos son sus frecuencias verdaderas, saber es gratis y se elige en cada celda lo que más se espera | Elección de representación, la de Good | [v0.29](../lean/TEMO_v29/Promedio.lean) | Con creencias falsas, una verdad suelta puede empeorar la elección (v0.20). Aun sin ellas, saber puede empeorar el resultado en un mundo concreto. [`saber_no_empeora_en_promedio`](../lean/TEMO_v29/Promedio.lean) |
| La situación de una persona tiene dos bienes, autonomía y saber, sin medida común | Supuesto de la TEMO, sin medida escalar universal, aplicado al saber | [v0.29](../lean/TEMO_v29/Imponer.lean) | Si el saber cuenta antes, imponer la verdad es mejor que callar; si la autonomía cuenta antes, es peor. [`imponer_la_verdad`](../lean/TEMO_v29/Imponer.lean) |
| Una observación favorece una hipótesis si es más frecuente, en proporción, con ella que con otra | Elección de representación; el indicio de la v0.18 | [v0.29](../lean/TEMO_v29/Promedio.lean) | Ninguna hipótesis encaja mejor que otra con todo lo que podría pasar. [`ninguna_explica_todo_mejor`](../lean/TEMO_v29/Promedio.lean) |
| Dios y un realismo sin Dios hacen esperar siempre valores objetivos, y una teoría sin valores nunca | Supuesto descriptivo sobre las hipótesis | [v0.29](../lean/TEMO_v29/Explicar.lean) | Si una de las dos primeras los hiciera menos frecuentes, el bien objetivo la desfavorecería frente a la otra. [`el_bien_y_el_mal_como_indicios`](../lean/TEMO_v29/Explicar.lean) |
| Lo que hacen esperar la indiferencia, un Dios bueno y un Dios con razones para permitir el mal | Supuesto descriptivo; los números sólo ilustran | [v0.29](../lean/TEMO_v29/Explicar.lean) | Si Dios hace esperar menos mal, la mezcla lo desfavorece; si tiene razones para permitirlo, lo favorece, y un mundo sólo bueno lo desfavorece. [`el_bien_y_el_mal_como_indicios`](../lean/TEMO_v29/Explicar.lean) |

## 11. Interlocutores

| Resultado de la TEMO | Interlocutor | Relación |
|---|---|---|
| Los dos axiomas (v0.29) | v0.27 y v0.28 | El segundo axioma refuta el nihilismo y la lógica sola no. La objetividad del bien sale de que el axioma valga para todos. |
| Saber no empeora en promedio (v0.29) | Good 1967; Kadane, Schervish y Seidenfeld 2008; James 1896 | Coincide con Good: saber gratis nunca baja lo que se espera. No vale en cada caso, ni sin sus condiciones. James separa conocer la verdad de evitar el error. |
| Imponer la verdad (v0.29) | Clifford 1877, James 1896, el Convenio de Oviedo y la v0.10 | Sin medida común, imponer la verdad no es mejor que respetar a quien no quiere saber; el Convenio protege ese deseo. |
| El bien objetivo como indicio (v0.29) | El argumento moral, Mackie, Nietzsche y Wielenberg | El bien objetivo favorece a Dios frente a quien niega los valores, no frente al realismo sin Dios. |
| El mal como indicio (v0.29) | Hume, *Diálogos*, parte XI; Draper 1989; el teísmo escéptico y Agustín | Coincide con Hume y Draper si Dios hace esperar menos mal. Con razones para permitirlo, el mal puede favorecerlo, pero otro mundo lo desfavorecería. Si sus razones no se conocen, nada de lo observado decide. |

## 12. Balance

La aportación principal es separar lo que dan los dos axiomas de lo que no dan, y lo que gana una explicación de lo que pierde. Con los dos axiomas hay un bien objetivo, conocer la verdad. Vale en sí y, con condiciones, en promedio, pero no en cada caso, y no da derecho a imponerse. Que haya un bien y un mal objetivos encaja mejor con Dios que con una teoría sin valores, pero no mejor que con un realismo sin Dios. Con el bien y el mal que pasan, ninguna hipótesis encaja mejor con todo: lo que gana con unos mundos lo pierde con otros.

Siguen abiertos lo que cada hipótesis hace esperar del mundo real, lo creíble que sea cada una de entrada y los puntos pendientes de las versiones anteriores.

## Fuentes

- Agustín de Hipona. *Enchiridion*, cap. 11. Trad. de J. F. Shaw, en P. Schaff (ed.), *Nicene and Post-Nicene Fathers*, primera serie, vol. 3. Buffalo, Christian Literature Publishing Co., 1887. [New Advent](https://www.newadvent.org/fathers/1302.htm)
- Clifford, W. K. (1877). «The Ethics of Belief». *Contemporary Review*. Reimpreso en *Lectures and Essays* (1879), vol. 2, pp. 177–211. [Wikisource](https://en.wikisource.org/wiki/The_Ethics_of_Belief)
- Consejo de Europa (1997). *Convention for the Protection of Human Rights and Dignity of the Human Being with regard to the Application of Biology and Medicine* (Convenio de Oviedo), ETS n.º 164, art. 10. [Texto](https://rm.coe.int/168007cf98)
- Draper, P. (1989). «Pain and Pleasure: An Evidential Problem for Theists». *Noûs* 23 (3): 331–350. [DOI 10.2307/2215486](https://doi.org/10.2307/2215486). Citado según la *Stanford Encyclopedia of Philosophy*, [«The Problem of Evil»](https://plato.stanford.edu/entries/evil/).
- Good, I. J. (1967). «On the Principle of Total Evidence». *The British Journal for the Philosophy of Science* 17 (4): 319–321. [DOI 10.1093/bjps/17.4.319](https://doi.org/10.1093/bjps/17.4.319)
- Hume, D. (1779). *Dialogues Concerning Natural Religion*, parte XI. [Project Gutenberg, libro 4583](https://www.gutenberg.org/ebooks/4583)
- *Internet Encyclopedia of Philosophy*. [«The Evidential Problem of Evil»](https://iep.utm.edu/evil-evi/).
- James, W. (1896). «The Will to Believe». *The New World*, junio de 1896. Reimpreso en *The Will to Believe, and Other Essays in Popular Philosophy*. [Project Gutenberg, libro 26659](https://www.gutenberg.org/ebooks/26659)
- Kadane, J. B., Schervish, M. y Seidenfeld, T. (2008). «Is Ignorance Bliss?». *The Journal of Philosophy* 105 (1): 5–36. [JSTOR](https://www.jstor.org/stable/20620069)
- *Stanford Encyclopedia of Philosophy*. [«Moral Arguments for the Existence of God»](https://plato.stanford.edu/entries/moral-arguments-god/) y [«The Problem of Evil»](https://plato.stanford.edu/entries/evil/).
