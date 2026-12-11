# TEMO v0.28 · ¿Qué conocimiento da deducir?

¿Puede considerarse lógico el razonamiento deductivo, y capaz de generar conocimiento válido? **Es lógico por definición, y da conocimiento con dos condiciones: que las premisas sean verdaderas y se sepan, y que se deduzca bien. «Válido» se dice del razonamiento, no de la conclusión, y un razonamiento válido con una premisa falsa puede concluir algo falso. Si saber es descartar todas las alternativas, quien sabe las premisas sabe lo que deduce de ellas, pero sabe muy poco. Con un saber más modesto, como el de Nozick y Dretske, quien ve una cebra sabe que es una cebra y no sabe que no es una mula disfrazada, aunque lo deduzca. Deducir no da información nueva sobre el mundo, pero sí saber nuevo sobre lo que se sigue de lo que se sabe. Las primeras premisas no se deducen, y la regla de deducir no puede convertirse en una premisa más. Por eso no poder negar algo no lo demuestra. La reducción al absurdo propuesta en la revisión, que concluía que Dios existe, necesita que toda verdad pueda demostrarse, y esa premisa se contradice si tampoco puede afirmarse a Dios. Si se admiten premisas verdaderas cualesquiera, el argumento da por supuesta su conclusión. Y del bien objetivo sólo sale una moral objetiva con una premisa que pase del bien al deber y que también sea objetiva.** [Demostraciones en Lean](../lean/TEMO_v28.lean)

La [v0.27](TEMO_Tratado_v27.md) se conserva íntegra. Esta versión examina las preguntas que siguieron a ella.

## 1. El problema

Después de la v0.27 se plantearon cinco preguntas. La primera, si el razonamiento deductivo es lógico y capaz de generar conocimiento válido. La segunda partía de dos axiomas: que «la verdad objetiva existe» y que «no se puede negar a Dios científicamente», entendiendo el razonamiento lógico como generador válido de conocimiento científico. Preguntaba si de ellos se deduce, por reducción al absurdo, que «Dios existe si el razonamiento lógico es verdad». La tercera, cómo podría demostrarse lógicamente que Dios no existe sin toparse con una contradicción que confirmara lo contrario. La cuarta, qué cambia si en las premisas se habla de razonamiento lógico y no sólo de lógica. La quinta dejaba a Dios aparte: si del axioma de que el bien es objetivo se desprende que también existe una moral objetiva.

Las cinco preguntan qué se sigue de unas premisas y qué no. La [v0.27](TEMO_Tratado_v27.md#8-lo-que-decide-la-lógica) separó lo que la lógica sola decide, lo que se cumple en todos los modelos, de lo que no decide. La [v0.18](TEMO_Tratado_v18.md#2-lo-no-refutado) separó lo no refutado de lo decidido. La [v0.4](TEMO_Tratado_v04.md#iii-el-bien-y-su-objetividad) advirtió que pasar de una mejora a una razón moral exige una premisa normativa, y la [v0.22](TEMO_Tratado_v22.md#6-el-estanque-y-la-granada) comprobó que cada premisa candidata deja algo fuera. Esta versión examina la deducción misma: qué garantiza, qué conocimiento da y qué no puede dar.

## 2. Válido no es verdadero

Aristóteles definió la deducción en los *Primeros analíticos*. En la traducción inglesa que reproduce la *Stanford Encyclopedia of Philosophy*: «A deduction is speech (logos) in which, certain things having been supposed, something different from those supposed results of necessity because of their being so». La enciclopedia añade que esto corresponde a la noción moderna de consecuencia lógica: una conclusión se sigue de unas premisas si es imposible que sea falsa cuando ellas son verdaderas.

**Modelo.** Un razonamiento es válido si su conclusión se cumple en todos los modelos en que se cumplen sus premisas. Es correcto si, además, sus premisas son verdaderas en el modelo real.

**Resultado.** Un razonamiento válido con premisas verdaderas tiene la conclusión verdadera. «Todos los peces vuelan; el atún es un pez; luego el atún vuela» es válido, y en el mundo real su primera premisa y su conclusión son falsas. «Si llueve, el suelo se moja; el suelo está mojado; luego llueve» tiene premisas y conclusión verdaderas cuando llueve, y no es válido: el suelo puede estar mojado sin que llueva. Sin premisas, sólo se deduce lo que se cumple en todos los modelos. [Válido no es verdadero](../lean/TEMO_v28/Validez.lean)

**Lectura.** La deducción es lógica por definición: es justo lo que la lógica estudia. Pero la validez garantiza que la verdad pasa de las premisas a la conclusión, no que haya verdad que pasar. Lo que se sabe por deducción es tan seguro como sus premisas, y no más. Que una conclusión sea verdadera tampoco muestra que el razonamiento sea válido.

## 3. Saber lo que se deduce

Según la *Stanford Encyclopedia of Philosophy*, aceptar que el saber pasa a lo que se deduce «is widely regarded as the default position». Una de sus formas, debida a Hawthorne, dice: «If you know P and competently deduce Q from P, thereby coming to believe Q, while retaining your knowledge of P throughout, then you know Q».

Nozick y Dretske lo negaron. Para Nozick, saber algo exige que, si fuera falso, uno no lo creería. Es la condición de sensibilidad, que suele leerse así: en los mundos más cercanos en que es falso, uno no lo cree. Dretske propuso el caso de la cebra. En el zoo, alguien ve una cebra y sabe que es una cebra: si no lo fuera, sería, por ejemplo, un rinoceronte, y no lo parecería. Que sea una cebra implica que no es una mula disfrazada para parecerlo. Pero si fuera una mula disfrazada, seguiría pareciendo una cebra. Según Dretske, quien la ve sabe lo primero y no lo segundo, aunque lo deduzca. La misma enciclopedia recoge que Dretske extendió en 2013 esta tesis a las grandes tesis filosóficas: «you can't learn "there are physical objects" by inference from "there are cookies in the jar"».

**Modelo.** En cada mundo se ve algo. Saber descartando es que algo se cumpla en todos los mundos que lo visto no distingue del real. Creer es que se cumpla en todos los mundos normales que lo visto no distingue. Saber de forma sensible es que algo sea verdad, que se crea y que, en los mundos más cercanos en que es falso, no se crea. En el zoo, el mundo real tiene una cebra. El más cercano sin cebra tiene un rinoceronte, y más lejos, fuera de lo normal, hay una mula disfrazada.

**Resultado.** El saber que descarta todas las alternativas pasa siempre a lo que se deduce. Pero con él no se sabe que el animal es una cebra, porque lo visto no descarta la mula. Con el saber sensible se sabe que es una cebra. Que lo sea implica que no es una mula disfrazada, y eso se cree, pero no se sabe. [Saber lo que se deduce](../lean/TEMO_v28/Cierre.lean)

**Lectura.** Hay que elegir. Si saber es descartar todas las alternativas, quien sabe las premisas y deduce bien sabe la conclusión, pero apenas se sabe nada del mundo. Si basta un saber más modesto, se sabe mucho más, pero no siempre se sabe lo que se deduce, sobre todo cuando la conclusión es una gran tesis. La TEMO no elige. Que quien sabe las premisas y deduce bien sabe la conclusión queda como un supuesto, el que se toma por defecto. Para el argumento sobre Dios, la lección es que de verdades corrientes no se pasa sin más, deduciendo, a saber una tesis grande.

## 4. Conocimiento nuevo

Mill admitió la objeción clásica contra el silogismo: «It must be granted that in every syllogism, considered as an argument to prove the conclusion, there is a petitio principii». Quien está seguro de que todos los hombres son mortales tiene que estarlo ya de que Sócrates lo es. La lógica epistémica moderna tiene una versión del mismo problema. Según la *Stanford Encyclopedia of Philosophy*, sus modelos hacen que quien sabe unas fórmulas sepa todo lo que se sigue de ellas. Es el problema de la omnisciencia lógica: «Whenever an agent c knows all of the formulas in a set Γ and A follows logically from Γ, then c also knows A».

Pero hay deducciones que enseñan. Fermat escribió hacia 1630, en el margen de su ejemplar de la *Aritmética* de Diofanto, que la ecuación xⁿ + yⁿ = zⁿ no tiene soluciones enteras no nulas cuando n es mayor que 2. Andrew Wiles lo demostró en un artículo publicado en 1995, después de trabajar con Richard Taylor para cerrar un hueco de su primera prueba. La conclusión se seguía de las matemáticas ya aceptadas, y nadie lo supo durante más de tres siglos.

**Modelo.** Lo que se sigue de unas premisas es lo que se cumple en todos sus modelos. Quien deduce sabe, en cada paso, las frases que ha obtenido hasta entonces.

**Resultado.** Lo que se sigue de lo que se sigue de unas premisas también se sigue de ellas: deducir no añade nada a lo que se sigue. Si cada frase deducida se sigue de las premisas, añadirla a lo sabido deja en pie los mismos modelos. Pero hay un modelo con frases de distinto significado, todas seguidas de las premisas desde el principio, en el que a cada paso se sabe una que en el paso anterior no se sabía. [Conocimiento nuevo](../lean/TEMO_v28/Nuevo.lean)

**Lectura.** Mill tiene razón en un sentido y no en otro. La deducción no da información nueva sobre el mundo: los modelos que quedan en pie son los mismos. Sí da saber nuevo sobre lo que se sigue de lo que se sabe. Para quien lo supiera todo de golpe, deducir no enseñaría nada. Para las voluntades reales, que conocen poco, enseña mucho, y a veces tarda siglos.

## 5. Las primeras premisas

Aristóteles planteó el problema en los *Segundos analíticos*. Según la *Stanford Encyclopedia of Philosophy*, algunos sostenían que la demostración es imposible. Si las premisas de una demostración tienen que saberse, tienen que demostrarse; entonces, o la cadena sigue sin fin y no hay primeras premisas, o se detiene en premisas que no se demuestran. Otros admitían demostraciones circulares. Aristóteles rechazó el círculo y respondió que hay otra forma de conocer las primeras premisas, y que ellas dan el punto de partida a las demostraciones.

Lewis Carroll mostró en 1895 otra cara del problema. La tortuga acepta A, B y «si A y B son verdaderas, Z tiene que serlo», pero no Z, y pide que cada nueva exigencia de Aquiles se escriba como una premisa más. Cuando ya ha aceptado cuatro, Aquiles insiste: «Then Logic would take you by the throat, and force you to do it!». La tortuga responde: «Whatever Logic is good enough to tell me is worth writing down», y añade otra. La lista crece sin fin.

**Modelo.** Una relación dice qué va antes de qué. En el caso de la tortuga, hay frases, premisas y una regla: si se acepta «si A, entonces B» y se acepta A, se acepta B. La tortuga empieza con A y «si A, entonces Z», y en cada paso añade «si todo lo anterior, entonces Z».

**Resultado.** Si lo anterior no retrocede sin fin y todo lo sabido se deduce de algo sabido anterior, no se sabe nada. Si todo lo sabido es una primera premisa o se deduce de algo sabido anterior, todo saber descansa en alguna primera premisa sabida. Un círculo, en el que cada cosa se deduce de otra, o una cadena sin fin evitan esa conclusión. [Las primeras premisas](../lean/TEMO_v28/Premisas.lean) Por muchas premisas que la tortuga añada, Z nunca está entre ellas; con la regla, Z se acepta desde el primer paso. [La regla no es una premisa](../lean/TEMO_v28/Premisas.lean)

**Lectura.** La deducción necesita dos cosas que no deduce: primeras premisas y una regla de deducir. Ninguna de las dos se justifica del todo sin usar lo que se quiere justificar. Son puntos de partida, como la lógica lo es para la ciencia ([v0.27](TEMO_Tratado_v27.md#8-lo-que-decide-la-lógica)). Kurt Gödel probó además un límite que esta versión no formaliza. Según la *Stanford Encyclopedia of Philosophy*, en cualquier sistema formal coherente en el que pueda hacerse cierta aritmética, «there are statements of the language of F which can neither be proved nor disproved in F». Uno de ellos, la frase de Gödel, «is often called "true but unprovable"». Ni siquiera en matemáticas se sigue toda verdad de unas premisas fijas.

## 6. No poder negar no es demostrar

El argumento de la revisión tiene esta forma. Supóngase que Dios no existe. Como la verdad objetiva existe y el razonamiento lógico genera conocimiento válido, eso podría demostrarse. Pero no se puede negar a Dios científicamente. Luego Dios existe.

John Locke dio nombre en 1690 a una manera de argumentar: «to require the adversary to admit what they allege as a proof, or to assign a better. And this I call argumentum ad ignorantiam». Y respondió que eso no hace verdadera una opinión: «It proves not another man to be in the right way, nor that I ought to take the same with him, because I know not a better». La *Internet Encyclopedia of Philosophy* describe la falacia de la ignorancia en dos formas. La segunda es ésta: «Not knowing that a statement is false is taken to be a proof that it is true». Pone el ejemplo contrario, «Nobody has ever proved to me there's a God, so I know there is no God», y advierte que sólo sería un buen razonamiento si, además de buscar a fondo, «if the being or object were to exist, then there would be a discoverable proof of this».

**Modelo.** La lógica sola demuestra lo que se cumple en todos los modelos. El razonamiento lógico demuestra lo que se sigue de unas premisas. Una frase dice en qué modelos existe Dios. La premisa que falta, el puente, dice que toda verdad del modelo real puede demostrarse.

**Resultado.** Con la premisa «si Dios no existiera, podría demostrarse», la reducción al absurdo funciona. Pero hay un modelo en que vale el puente, Dios no puede negarse y existe. Y hay otro en que hay verdades demostrables, todo lo demostrable es verdad, Dios no puede negarse ni afirmarse, no existe y el puente falla. Con el puente, que Dios no pueda afirmarse prueba que no existe. Y si no puede afirmarse ni negarse, el puente es contradictorio. [No poder negar](../lean/TEMO_v28/Ignorancia.lean)

Con el razonamiento lógico pasa lo mismo si las premisas son fijas. El puente «toda verdad se sigue de ellas» es contradictorio si de ellas no se sigue ni que Dios exista ni que no exista. Sin el puente, hay premisas verdaderas que no niegan a Dios en un modelo sin Dios. Si valen premisas verdaderas cualesquiera, toda verdad se sigue de alguna. Pero entonces «no se puede negar a Dios» equivale a «no es verdad que Dios no exista». [Razonamiento lógico](../lean/TEMO_v28/Ignorancia.lean)

**Lectura.** Una reducción al absurdo muestra que sus suposiciones no pueden ser todas verdaderas, pero no dice cuál falla. La de la revisión usa tres: que Dios no existe, que toda verdad puede demostrarse y que no se puede negar a Dios. Los dos primeros modelos muestran que puede fallar la primera o la segunda. La [v0.27](TEMO_Tratado_v27.md#5-dios-como-verdad) mostró que, en los sentidos de «Dios» que examinó, salvo el de que haya alguna verdad, hay modelos sin él. Con la lógica sola, Dios tampoco puede afirmarse, y la suposición que cae es la segunda. La contradicción no confirma que Dios exista: tumba el puente.

Hablar de razonamiento lógico en lugar de lógica no lo arregla. Con premisas fijas, como las de la ciencia o lo que ya se sabe, el puente es falso por lo dicho en la sección anterior. Con premisas verdaderas cualesquiera, la segunda premisa del argumento ya es su conclusión: es la petición de principio de la que hablaba Mill. Para saber si esa premisa es verdadera, habría que saber antes si Dios existe.

De los axiomas de la revisión sí se sigue que la existencia de Dios no contradice la lógica. Su inexistencia tampoco. La [v0.27](TEMO_Tratado_v27.md) mostró qué puede negarse sin contradicción según qué se llame Dios. No puede negarse que haya alguna verdad. Sí pueden negarse una Verdad primera, el bien objetivo, un ser que no puede faltar o un Dios bueno ante el mal, siempre con premisas que el creyente rechaza, igual que las pruebas a favor dependen de premisas que rechaza el ateo.

## 7. Del bien a la moral

Dejando a Dios aparte, la revisión preguntó si del axioma de que el bien es objetivo se desprende una moral objetiva. Antes hay que precisar el axioma. La [v0.27](TEMO_Tratado_v27.md#7-negar-sin-contradecirse) mostró que la lógica sola no lo demuestra: negar todo bien es coherente, salvo que se acepte que conocer la verdad es un bien. Como axioma, en cambio, es legítimo, y la TEMO lo toma como hipótesis desde la [v0.4](TEMO_Tratado_v04.md#iii-el-bien-y-su-objetividad). Allí la objetividad significa «independencia de la aprobación particular del observador».

La misma v0.4 advirtió: «Se necesita, no obstante, una premisa normativa para pasar de una mejora descriptiva a una razón moral». La [v0.22](TEMO_Tratado_v22.md#6-el-estanque-y-la-granada) comprobó que cada premisa candidata deja algo fuera. Hacer lo que más suma obliga a sacar del estanque a un niño que se ahoga, pero también a lanzarse sobre una granada para salvar a otros, algo que Urmson tenía por heroico y no debido. No elegir lo que es peor para alguien y mejor para nadie no obliga a sacar al niño si mojarse cuesta algo. Una regla por clases de daño acierta en los dos casos, a costa de un escalón: un daño apenas más grave que el límite cambia el deber.

**Modelo.** Cada perspectiva juzga qué actos son buenos, y una regla convierte lo bueno en debido. Un juicio es objetivo si no cambia con quien juzga. La regla es común si es la misma para todos. Sólo mira el bien si da lo mismo con dos juicios que coinciden en qué es bueno.

**Resultado.** Con un bien objetivo y una regla común que sólo mira el bien, el deber es objetivo. Con un bien objetivo y una regla que cambia con quien juzga, el deber no lo es. Un bien objetivo sin ningún deber es coherente. Y un bien que no es objetivo puede dar un deber objetivo si la regla no depende de él. [Del bien al deber](../lean/TEMO_v28/Moral.lean)

**Lectura.** Del bien objetivo no se desprende por sí solo una moral objetiva. Hace falta una premisa que pase del bien al deber, y esa premisa tiene que ser también objetiva. La objetividad del bien, además, no es necesaria. Una moral puede ser objetiva por una regla que no dependa del bien, como quería Kant al poner la ley moral antes que el concepto del bien ([v0.23](TEMO_Tratado_v23.md#1-el-problema)). Hace falta también alguien que pueda actuar: el bienestar de un animal es un bien, pero el animal no tiene deberes, porque no todo ser sintiente es agente moral. Y la moral no se agota en el deber: según la [v0.24](TEMO_Tratado_v24.md#3-qué-puede-exigirse), puede haber deber sin derecho a exigirlo. La TEMO hace lo que el resultado pide. Sus normas N1 a N5 son el puente entre su bien y sus deberes, y se presentan como propuestas, no como verdades demostradas.

## 8. Enumeraciones

`TEMO_pruebas_v28.py` repite los resultados por enumeración, con la biblioteca estándar de Python. [Enumeraciones](TEMO_pruebas_v28.py)

- De 4.096 razonamientos con dos premisas sobre dos frases simples, 2.401 son válidos. Ninguno tiene premisas verdaderas y conclusión falsa en ninguna de las 4 situaciones posibles. Pero en 4.116 pares de razonamiento válido y situación la conclusión es falsa, porque alguna premisa lo es. En 676 pares, un razonamiento no válido tiene premisas y conclusión verdaderas.
- En 1.152 casos con tres mundos, el saber que descarta todas las alternativas siempre pasa a lo que se deduce. Con el saber sensible, en 20 casos se sabe la premisa, se cree la conclusión que se sigue de ella y no se sabe. En 16 casos el saber sensible sabe una premisa que el otro no sabe.
- En 65.536 sistemas de 4 frases con reglas «si x, entonces y», lo que se llega a saber deduciendo es exactamente lo que se sigue de las premisas, y lo sabido en cada paso deja en pie los mismos modelos. Deduciendo se aprenden 92.672 frases que no estaban entre las premisas. En 13.824 sistemas hacen falta dos pasos o más, hasta 3.
- De 66.066 maneras de ordenar hasta 4 cosas, 572 no tienen círculos. En ellas, nada puede saberse si todo lo sabido se deduce de algo sabido anterior, y todo saber descansa en alguna primera premisa sabida; en las que tienen círculos, siempre puede saberse algo así. La tortuga añade 30 premisas sin que Z esté entre ellas, y con la regla Z se acepta en cada paso.
- De 98 modelos con 1 a 4 mundos, en 39 no puede negarse a Dios con la lógica sola y Dios no existe. En todos ellos falla el puente, que sólo vale con un mundo; entonces Dios se demuestra o se refuta, y en el único modelo en que no puede negarse, existe. Con premisas fijas y verdaderas, en 171 casos no puede negarse a Dios y no existe. Con premisas verdaderas cualesquiera, que no pueda negarse a Dios equivale siempre a que exista.
- En 1.048.576 combinaciones de dos perspectivas, dos actos, un juicio del bien y una regla para cada perspectiva, un bien objetivo con la misma regla para todos da siempre un deber objetivo. Con un bien objetivo, en 196.608 combinaciones las reglas distintas dan deberes distintos. En 192, la misma regla no pide nada aunque haya algo bueno. En 576, un bien que no es objetivo da a todos el mismo deber, que no es vacío.

## 9. Qué cambia en la TEMO

**Las tesis de la revisión.** Se conservan así:

- Que el razonamiento deductivo es lógico y capaz de generar conocimiento válido: es lógico por definición, y da conocimiento si las premisas son verdaderas y se saben y si se deduce bien. Que el saber pase siempre a lo que se deduce queda como supuesto.
- Que la verdad objetiva existe: es un teorema de la v0.27.
- Que no se puede negar a Dios científicamente: con la lógica sola es verdad en los sentidos de «Dios» que examinó la v0.27. Con observación, queda como hipótesis.
- Que de esas dos tesis se deduce, por reducción al absurdo, que Dios existe si el razonamiento lógico es verdad: no se sigue. Hace falta un puente que se contradice si tampoco puede afirmarse a Dios. Con premisas verdaderas cualesquiera, el argumento da por supuesta su conclusión.
- Que la objetividad del bien puede demostrarse: la lógica sola no la demuestra. Se conserva como axioma, como hace la TEMO desde la v0.4.
- Que del bien objetivo se desprende una moral objetiva: sólo con un puente objetivo entre el bien y el deber.

**Los teoremas de la TEMO.** Son conocimiento deductivo de la clase examinada. Lean garantiza que se deduce bien, no que las premisas sean verdaderas. Por eso cada auditoría enumera las premisas de cada resultado.

**Las normas N1 a N5.** Son el puente de la TEMO entre el bien y el deber. Esta versión muestra que sólo dan una moral objetiva si no dependen de quien juzga.

**Lo que queda abierto.** Qué saber elegir, el que descarta todas las alternativas o el sensible. Si el puente de la TEMO entre el bien y el deber es objetivo, y por qué. Y el límite de Gödel, que aquí no se formaliza.

## 10. Supuestos nuevos

Siguen vigentes el registro de la [v0.9](TEMO_Tratado_v09.md#7-registro-de-supuestos) y las filas que añadieron la [v0.10](TEMO_Tratado_v10.md#9-supuestos-nuevos), la [v0.11](TEMO_Tratado_v11.md#7-supuestos-nuevos), la [v0.12](TEMO_Tratado_v12.md#8-supuestos-nuevos), la [v0.13](TEMO_Tratado_v13.md#7-supuestos-nuevos), la [v0.14](TEMO_Tratado_v14.md#8-supuestos-nuevos), la [v0.15](TEMO_Tratado_v15.md#7-supuestos-nuevos), la [v0.16](TEMO_Tratado_v16.md#8-supuestos-nuevos), la [v0.17](TEMO_Tratado_v17.md#11-supuestos-nuevos), la [v0.18](TEMO_Tratado_v18.md#11-supuestos-nuevos), la [v0.19](TEMO_Tratado_v19.md#10-supuestos-nuevos), la [v0.20](TEMO_Tratado_v20.md#10-supuestos-nuevos), la [v0.21](TEMO_Tratado_v21.md#10-supuestos-nuevos), la [v0.22](TEMO_Tratado_v22.md#9-supuestos-nuevos), la [v0.23](TEMO_Tratado_v23.md#9-supuestos-nuevos), la [v0.24](TEMO_Tratado_v24.md#11-supuestos-nuevos), la [v0.25](TEMO_Tratado_v25.md#10-supuestos-nuevos), la [v0.26](TEMO_Tratado_v26.md#9-supuestos-nuevos) y la [v0.27](TEMO_Tratado_v27.md#11-supuestos-nuevos). Se añaden estas filas.

| Supuesto | Clase | Origen | Al retirarlo o variarlo |
|---|---|---|---|
| Un razonamiento es válido si su conclusión se cumple en todos los modelos de sus premisas | Elección de representación | [v0.28](../lean/TEMO_v28/Validez.lean) | Con una premisa falsa, un razonamiento válido puede concluir algo falso. [`valido_no_es_verdadero`](../lean/TEMO_v28/Validez.lean) |
| Saber es descartar todas las alternativas que lo visto no distingue | Supuesto epistemológico | [v0.28](../lean/TEMO_v28/Cierre.lean) | El saber pasa a lo que se deduce, pero no se sabe que el animal es una cebra. [`saber_lo_deducido`](../lean/TEMO_v28/Cierre.lean) |
| Saber es creer de forma sensible: en los mundos más cercanos en que algo es falso, no se cree | Supuesto epistemológico, el de Nozick y Dretske | [v0.28](../lean/TEMO_v28/Cierre.lean) | Se sabe más, pero no siempre lo que se deduce. [`saber_lo_deducido`](../lean/TEMO_v28/Cierre.lean) |
| Quien deduce sabe, en cada paso, las frases obtenidas hasta entonces | Elección de representación | [v0.28](../lean/TEMO_v28/Nuevo.lean) | Si se supiera todo lo que se sigue, deducir no enseñaría nada. [`conocimiento_nuevo`](../lean/TEMO_v28/Nuevo.lean) |
| Lo anterior no retrocede sin fin | Supuesto, el de Aristóteles | [v0.28](../lean/TEMO_v28/Premisas.lean) | Con un círculo o una cadena sin fin, todo lo sabido puede deducirse de otra cosa sabida. [`las_primeras_premisas`](../lean/TEMO_v28/Premisas.lean) |
| Toda verdad del modelo real puede demostrarse | Premisa implícita en el argumento de la revisión | [v0.28](../lean/TEMO_v28/Ignorancia.lean) | Sin ella, no poder negar a Dios no prueba que exista; con ella, si Dios no puede afirmarse ni negarse, hay contradicción. [`no_poder_negar`](../lean/TEMO_v28/Ignorancia.lean) |
| El razonamiento lógico parte de premisas verdaderas cualesquiera | Elección de representación | [v0.28](../lean/TEMO_v28/Ignorancia.lean) | Entonces «no se puede negar a Dios» equivale a la conclusión del argumento. [`razonamiento_logico`](../lean/TEMO_v28/Ignorancia.lean) |
| El bien es objetivo | Axioma de la revisión; hipótesis de la v0.4 | [v0.28](../lean/TEMO_v28/Moral.lean) | Un bien que no es objetivo puede dar un deber objetivo si la regla no depende de él. [`del_bien_al_deber`](../lean/TEMO_v28/Moral.lean) |
| La regla que pasa del bien al deber es común y sólo mira el bien | Premisa normativa, puente entre el bien y el deber | [v0.28](../lean/TEMO_v28/Moral.lean) | Si cambia con quien juzga, el deber deja de ser objetivo aunque el bien lo sea. [`del_bien_al_deber`](../lean/TEMO_v28/Moral.lean) |

## 11. Interlocutores

| Resultado de la TEMO | Interlocutor | Relación |
|---|---|---|
| Válido no es verdadero (v0.28) | Aristóteles, *Primeros analíticos* I 2 | Coincide: la validez es la necesidad de la conclusión dadas las premisas, no la verdad de la conclusión. |
| Saber lo que se deduce (v0.28) | Hawthorne 2004, Nozick 1981 y Dretske 1970 y 2013 | Las dos posiciones son coherentes. Una conserva el saber en lo que se deduce y sabe poco; la otra sabe más y no siempre lo conserva. |
| Conocimiento nuevo (v0.28) | Mill, la omnisciencia lógica, y Fermat y Wiles 1995 | Mill acierta sobre la información y no sobre el saber. |
| Las primeras premisas (v0.28) | Aristóteles, *Segundos analíticos*, Carroll 1895 y Gödel | Coincide con Aristóteles en que las primeras premisas no se deducen, y con Carroll en que la regla no es una premisa. Gödel no se formaliza. |
| No poder negar (v0.28) | Locke 1690 y la *Internet Encyclopedia of Philosophy* | El argumento de la revisión es un argumento desde la ignorancia; sólo valdría con el puente. |
| Razonamiento lógico (v0.28) | Mill | Con premisas verdaderas cualesquiera, el argumento es una petición de principio. |
| Del bien al deber (v0.28) | v0.4, v0.22, Urmson y Kant | La objetividad pasa del bien al deber sólo si el puente también es objetivo, y una regla que no depende del bien da un deber objetivo sin él. |

## 12. Balance

La aportación principal es separar lo que da la deducción de lo que pone quien deduce. La deducción garantiza que la verdad pasa de las premisas a la conclusión, y da saber nuevo sobre lo que se sigue. Las premisas, la regla de deducir y lo que cuenta como saber los pone quien deduce. Por eso no poder negar algo no lo demuestra, y por eso el bien objetivo no da por sí solo una moral objetiva: en los dos casos falta una premisa que la lógica no da.

Siguen abiertos la elección entre los dos saberes, la objetividad del puente de la TEMO entre el bien y el deber, el límite de Gödel y los puntos pendientes de las versiones anteriores.

## Fuentes

- Aristóteles. *Primeros analíticos* I 2, 24b18–20, y *Segundos analíticos* I 3. Citados según la *Stanford Encyclopedia of Philosophy*, [«Aristotle's Logic»](https://plato.stanford.edu/entries/aristotle-logic/).
- Carroll, L. (1895). «What the Tortoise Said to Achilles». *Mind* 4 (14): 278–280. [Wikisource](https://en.wikisource.org/wiki/What_the_Tortoise_Said_to_Achilles). [DOI 10.1093/mind/IV.14.278](https://doi.org/10.1093/mind/IV.14.278)
- Dretske, F. (1970). «Epistemic Operators». *The Journal of Philosophy* 67 (24): 1007–1023. [DOI 10.2307/2024710](https://doi.org/10.2307/2024710)
- Hawthorne, J. (2004). *Knowledge and Lotteries*. Oxford University Press. Citado según la *Stanford Encyclopedia of Philosophy*, [«Epistemic Closure»](https://plato.stanford.edu/entries/closure-epistemic/).
- *Internet Encyclopedia of Philosophy*. [«Fallacies»](https://iep.utm.edu/fallacy/), entrada «Appeal to Ignorance».
- Locke, J. (1690). *An Essay Concerning Human Understanding*, libro IV, cap. XVII, §§ 20 y 22. [Project Gutenberg, libro 10616](https://www.gutenberg.org/ebooks/10616)
- MacTutor History of Mathematics. [«Fermat's last theorem»](https://mathshistory.st-andrews.ac.uk/HistTopics/Fermat%27s_last_theorem/).
- Mill, J. S. *A System of Logic, Ratiocinative and Inductive*, 8.ª ed., Nueva York, Harper & Brothers, 1882, libro II, cap. III, § 2. [Project Gutenberg, libro 27942](https://www.gutenberg.org/ebooks/27942)
- Nozick, R. (1981). *Philosophical Explanations*, cap. 3. Harvard University Press. Citado según la *Stanford Encyclopedia of Philosophy*, [«Epistemic Closure»](https://plato.stanford.edu/entries/closure-epistemic/).
- *Stanford Encyclopedia of Philosophy*. [«Epistemic Logic»](https://plato.stanford.edu/entries/logic-epistemic/), [«Fallacies»](https://plato.stanford.edu/entries/fallacies/) y [«Gödel's Incompleteness Theorems»](https://plato.stanford.edu/entries/goedel-incompleteness/).
- Wiles, A. (1995). «Modular Elliptic Curves and Fermat's Last Theorem». *Annals of Mathematics* 141 (3). [DOI 10.2307/2118559](https://doi.org/10.2307/2118559)
