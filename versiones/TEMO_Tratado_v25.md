# TEMO v0.25 · ¿Es un principio aceptar que hay deberes?

¿Es aceptar que uno tiene deberes morales un principio ético? **No es una norma con contenido ni lo que hace que los deberes obliguen. Aceptar que hay algún deber sólo descarta el nihilismo, la ética que no prohíbe nada, y no decide ningún caso. El primer principio de Tomás de Aquino, hacer el bien y evitar el mal, tiene la misma forma: lo cumple cualquier ética con su propio reparto entre bien y mal. Un deber que sólo depende de aceptarlo puede soltarlo quien lo aceptó, y entonces no ata, como vieron Hobbes y Kant. Atan los deberes aceptados ante otro, que sólo el otro puede soltar, y los que no suelta nadie. Tampoco se justifica con otro deber: cualquier deber anterior ya supone que hay deberes, y justificarlo por aceptarlo es un círculo que valdría para cualquier deber. Es un punto de partida, implícito en cualquier ética que no sea el nihilismo, como los principios indemostrables de Aristóteles o el hecho de la razón de Kant. Y es una condición para deliberar: quien duda puede dejar fuera el nihilismo si cuenta como Ross, pero no si lo mete en un valor esperado. Aceptar las normas de la TEMO es deliberar con ellas como premisas. No las hace verdaderas ni objetivas.** [Demostraciones en Lean](../lean/TEMO_v25.lean)

La [v0.24](TEMO_Tratado_v24.md) se conserva íntegra. Esta versión examina una pregunta planteada durante la revisión.

## 1. El problema

Durante la revisión se preguntó si aceptar que uno tiene deberes morales es un principio ético. La TEMO ya había dicho algo sobre ello. La [v0.4](TEMO_Tratado_v04.md) definió la objetividad como «independencia de la aprobación particular del observador» y probó que los hechos que formaliza admiten deberes distintos. [T10](../lean/TEMO_v04.lean) La [v0.18](TEMO_Tratado_v18.md#8-la-moral) concluyó que sus normas no se saben: se proponen. La [v0.24](TEMO_Tratado_v24.md) mostró que aceptar vuelve exigible un deber, porque la respuesta revela lo que estaba oculto. [`aceptar_revela`](../lean/TEMO_v24/Exigir.lean)

Falta precisar qué hace quien acepta. «Principio ético» puede querer decir tres cosas: una norma que decide casos, lo que hace que los deberes obliguen o un punto de partida de la justificación. Se examinan las tres y una cuarta: una condición para deliberar.

**Modelo.** Una ética dice, para cada situación y cada acto, si el acto está prohibido. Aceptar que uno tiene deberes es, como mínimo, aceptar que la ética propia prohíbe algo en alguna situación.

Jacob Ross separa aceptar de creer. Acepta una teoría quien delibera suponiendo que es verdadera o la toma como premisa del razonamiento práctico («if one deliberates on the supposition that this theory is true or if one adopts it as a premise in practical reasoning»). Aquí «aceptar» tiene ese sentido.

## 2. Aceptar que hay deberes no decide nada

**Resultado.** Una ética no tiene ningún deber si y sólo si es el nihilismo, la que no prohíbe nada. Y si hay al menos dos pares de situación y acto, para cada par hay éticas con deberes que prohíben el acto y otras que lo permiten. [Aceptar que hay deberes no decide](../lean/TEMO_v25/Neutral.lean)

**Lectura.** Aceptar que hay deberes descarta una sola ética entre todas las posibles. Con cuatro pares quedan 15 de 16, y cada par lo prohíben 8 y lo permiten 7. Es el resultado de la v0.4 un piso más arriba: allí los hechos no fijaban los deberes, y aquí aceptar que los hay tampoco. Sólo decide cuando hay un único caso posible. En el primer sentido, aceptar que hay deberes no es un principio ético. Es una tesis sobre la ética: la negación del nihilismo.

## 3. El primer principio

Tomás de Aquino pone en la base de la ley natural un precepto de esta forma: «Hoc est ergo primum praeceptum legis, quod bonum est faciendum et prosequendum, et malum vitandum». Es decir, el primer precepto de la ley es que hay que hacer y buscar el bien, y evitar el mal. Sobre él se fundan todos los demás («Et super hoc fundantur omnia alia praecepta legis naturae»). Tomás lo compara con los primeros principios de la demostración: unos y otros son conocidos por sí mismos («per se nota»).

**Modelo.** Se consideran dos lecturas. En la primera, cada acto es bueno o malo en cada situación, y está prohibido si y sólo si es malo. En la segunda, en cada menú se debe elegir lo mejor según un «mejor» transitivo, como en la [v0.23](TEMO_Tratado_v23.md).

**Resultado.** En la primera lectura, toda ética cumple el principio con algún reparto entre bien y mal, y fijado el reparto queda fijada la ética. En la segunda, un deber que sólo elige dentro del menú y siempre puede cumplirse es elegir lo mejor si y sólo si cumple alfa y beta, como probó la v0.23. Aun así, entre dos opciones distintas hay deberes coherentes que eligen una y otros que eligen la otra. [El primer principio](../lean/TEMO_v25/Principio.lean) · [`lo_mejor_sale_de_lo_debido`](../lean/TEMO_v23/Revelado.lean)

**Lectura.** El primer principio da la forma, no el contenido. El contenido está en el reparto entre bien y mal. Tomás no lo saca sólo del primer principio. Añade lo que la razón práctica capta de modo natural como bienes humanos («quae ratio practica naturaliter apprehendit esse bona humana»), según el orden de las inclinaciones naturales. La TEMO hace algo parecido con su concepción del bien, que según la [v0.10](TEMO_Tratado_v10.md) incluye la continuidad de la experiencia consciente, el bienestar, la autonomía y la integridad. Sus premisas con contenido están ahí, no en aceptar que hay deberes.

## 4. Obligarse a uno mismo

Thomas Hobbes, al explicar por qué el soberano no está sujeto a las leyes civiles, escribió: «Nor is it possible for any person to be bound to himselfe; because he that can bind, can release; and therefore he that is bound to himselfe onely, is not bound». Nadie puede estar obligado consigo mismo, porque quien puede atar puede soltar. Immanuel Kant planteó la misma dificultad para los deberes hacia uno mismo. Quien obliga podría librar en cualquier momento al obligado («der Verbindende … könne den Verbundenen … jederzeit von der Verbindlichkeit … lossprechen»). Si los dos son el mismo sujeto, no estaría atado a un deber que él mismo se impone.

**Modelo.** Cada atadura prohíbe un acto. Puede soltarla quien está atado, otra persona o nadie. Un acto está al alcance de quien está atado si cada atadura que lo prohíbe puede soltarla él mismo o ya la soltó quien podía.

**Resultado.** Si todas las ataduras las suelta quien está atado, todo acto queda a su alcance, como si no hubiera ninguna. Si una la suelta otro y no la ha soltado, el acto que prohíbe queda fuera de su alcance. Si no la suelta nadie, queda fuera haga quien haga lo que haga. [Quien puede soltar](../lean/TEMO_v25/Atarse.lean)

**Lectura.** Si aceptar que uno tiene deberes fuera lo que los crea, y uno pudiera dejar de aceptarlo, esos deberes no atarían. Lo que ata a quien acepta es aceptar ante otro, como en la promesa de la v0.24: sólo el otro puede soltar. Es también la forma de los derechos a los que su titular puede renunciar, como en el consentimiento real de la [v0.13](TEMO_Tratado_v13.md#5-consentimiento-real). Una norma objetiva en el sentido de la v0.4 tiene la forma del tercer caso: ninguna aprobación particular la crea ni la suelta.

Kant resolvió la dificultad con dos sentidos de «hombre». Quien tiene conciencia de un deber hacia sí mismo se considera a la vez como ser sensible («Sinnenwesen») y como ser de razón («Vernunftwesen»). Por eso puede reconocer ese deber sin contradecirse («ohne in Widerspruch mit sich zu gerathen»). En el modelo, eso equivale a que quien suelta no es quien está atado.

## 5. El primer deber

Aristóteles sostuvo que no todo conocimiento es demostrativo. La cadena de premisas tiene que acabar en verdades inmediatas, que no se demuestran («since the regress must end in immediate truths, those truths must be indemonstrable»). Rechazó también la demostración circular: se reduce a decir que si algo es, es, una manera fácil de probarlo todo («an easy way of proving anything»). Las citas son de la traducción inglesa de G. R. G. Mure.

**Modelo.** Cada deber se justifica con otro deber o es un punto de partida, que no se justifica con ninguno. Se sigue la cadena de justificaciones desde un deber. El número de deberes es finito.

**Resultado.** Si cada deber se justifica con alguno, la cadena desde cualquiera repite un deber en, como mucho, tantos pasos como deberes hay, y desde la repetición da vueltas. Un deber que se justifica a sí mismo no lleva a ningún otro, sea cual sea su contenido. Si algunos son puntos de partida, toda cadena llega a uno o da vueltas. Con infinitos deberes, en cambio, cada uno puede justificarse con el siguiente sin repetir nunca. [El primer deber](../lean/TEMO_v25/Primero.lean)

**Lectura.** Si aceptar que hay deberes fuera un deber justificado por aceptarlo, se justificaría a sí mismo. Pero cualquier deber, y también su contrario, puede justificarse a sí mismo del mismo modo: es la manera fácil de probarlo todo. Así que el primer deber es un punto de partida, o la cadena no acaba. Kant llamó hecho de la razón («Factum der Vernunft») a la conciencia de la ley moral. No puede sacarse razonando de datos anteriores de la razón («nicht aus vorhergehenden Datis der Vernunft … herausvernünfteln kann») y se nos impone por sí misma («sich für sich selbst uns aufdringt»). Para Tomás, el primer principio es conocido por sí mismo. En la TEMO, las normas N1–N5 son puntos de partida propuestos, no demostrados, como dijo la [v0.18](TEMO_Tratado_v18.md#8-la-moral).

En este tercer sentido, aceptar que hay deberes sí es un principio. No se deduce de otro deber. Va implícito en cualquier punto de partida que no sea el nihilismo, porque todo punto de partida que manda algo es ya un deber.

## 6. Deliberar sin saber

Quien no sabe qué ética es la verdadera puede repartir su confianza entre varias. Ross examina dos maneras de que una teoría no distinga entre opciones. Una teoría uniforme da el mismo valor a todas. El nihilismo, tal como él lo define, no da valor a ninguna («nihilistic theories don't assign values to any of our options»). Ross sostiene que, en los dos casos, la teoría puede dejarse fuera al decidir. La uniforme no cambia qué opción es mejor. El nihilismo no da razón a favor ni en contra, y las razones de las demás teorías quedan sin oposición. Concluye que puede rechazarse el nihilismo y deliberar suponiendo verdadera la otra teoría («I can harmlessly reject the nihilistic theory and deliberate on the supposition that the nondeflationary theory, TL, is true»).

William MacAskill respondió en «The Infectiousness of Nihilism» (2013). Según los resúmenes de su artículo, sostiene que, en un razonamiento de valor esperado, la falta de valor del nihilismo contagia a todas las opciones. El texto completo no se ha podido consultar, y la objeción se recoge sin cita literal.

**Modelo.** Cada ética recibe un peso entero. Con la vara de no obrar mal, una conducta suma los pesos de las éticas que cumple. El nihilismo leído como «nada está prohibido» lo cumple todo: es una ética uniforme. Con la vara del valor, cada ética da a cada conducta un valor o ninguno. El nihilismo leído como «nada vale nada» no da ninguno.

**Resultado.** La ética uniforme, con cualquier peso, no cambia qué conducta es mejor. En un valor esperado, la ética sin valores deja sin valor toda conducta, por poco peso que tenga. Si no dar valor es no dar razón, añadirla no cambia nada. [El nihilismo según cómo se cuente](../lean/TEMO_v25/Nihilismo.lean)

**Lectura.** Aceptar que hay deberes puede ser razonable sin saberlo: en dos de las tres formas de contar, el nihilismo no cambia lo que conviene hacer. En la tercera lo bloquea todo. El valor esperado entre éticas pide una escala común entre ellas, y la TEMO ya trabaja sin una escala común entre personas desde la [v0.22](TEMO_Tratado_v22.md). Las enumeraciones muestran además que el argumento de Ross depende de que la falta de valor sea total. Una ética que da valor a una conducta y no a otra cambia el orden en casi la mitad de los casos.

## 7. Qué hace quien acepta

Las secciones anteriores separan cuatro sentidos. Como norma que decide casos, aceptar que hay deberes no es un principio: sólo descarta el nihilismo. Como fuente de los deberes, tampoco, porque lo que uno acepta sólo ante sí mismo puede soltarlo. Como punto de partida, sí: no se deduce de otro deber y va implícito en cualquier ética que no sea el nihilismo. Como condición para deliberar, también, si el nihilismo se cuenta como hace Ross.

Esto precisa la v0.18 sin cambiarla. Allí se dijo que las normas de la TEMO se proponen. Aquí se añade qué hace quien las acepta. Quedan dos hipótesis.

**Hipótesis del reconocimiento.** Aceptar las normas de la TEMO es deliberar con ellas como premisas, en el sentido de Ross. Si obligan, obligan aunque nadie las acepte, y nadie puede soltarlas. Es la lectura que encaja con la objetividad de la v0.4.

**Hipótesis de la constitución.** Aceptar las normas es lo que las hace obligar. Entonces sólo atan si se aceptan ante otro que pueda soltarlas, como una promesa. No atarían a quien no las ha aceptado ni a quien sólo las aceptó ante sí mismo. La TEMO perdería la objetividad de la v0.4 frente a quienes no las acepten.

La TEMO conserva las dos como hipótesis. La primera es la que suponen las versiones anteriores.

## 8. Enumeraciones

`TEMO_pruebas_v25.py` repite los resultados por enumeración, con la biblioteca estándar de Python. [Enumeraciones](TEMO_pruebas_v25.py)

- Con n pares de situación y acto, de 1 a 5, hay 2^n − 1 éticas con algún deber: todas menos la vacía. Cada par lo prohíben 2^(n−1) y lo permiten 2^(n−1) − 1. Con un solo par, aceptar que hay deberes lo decide.
- Con 3 opciones, de 189 deberes que eligen dentro de cada menú, 13 cumplen alfa y beta, y son justo los que explica un «mejor» transitivo. En cada par, 5 eligen una opción, 5 la otra y 3 las dos.
- En 14.425 casos con hasta 3 ataduras y 2 actos, quien sólo está atado consigo mismo tiene todo a su alcance; en 584 de esos casos hay ataduras. Lo que prohíbe una atadura de otro sin soltar, o de nadie, queda siempre fuera de su alcance.
- Con hasta 4 deberes, las 1.114 cadenas en que cada deber se justifica con alguno repiten uno y desde ahí dan vueltas. En 288 pares de estructura y deber, el deber se justifica a sí mismo. Con puntos de partida, 1.031 cadenas llegan a uno y 1.681 dan vueltas.
- En 146 casos, añadir la ética uniforme no cambia qué conducta es mejor. En 2.114 casos con la vara del valor, la ética sin valores deja sin valor esperado toda conducta y, contada como falta de razón, no cambia nada. Una ética que da valor a una conducta y no a otra cambia el orden en 3.862 de 8.456 casos.

## 9. Qué cambia en la TEMO

**La pregunta de la revisión.** Se responde con un alcance fijado. Aceptar que uno tiene deberes no es una norma con contenido ni la fuente de los deberes. Es un punto de partida, implícito en cualquier ética que no sea el nihilismo, y una condición para deliberar si el nihilismo se cuenta como hace Ross.

**La v0.18.** Se precisa con dos hipótesis sobre qué hace quien acepta. La del reconocimiento es la que suponen las versiones anteriores.

**La v0.24.** La aceptación que vuelve exigible un deber es aceptación ante otro. Aceptar sólo ante uno mismo no ata.

**Lo que queda abierto.** Si puede descartarse la cadena sin fin sin suponer un número finito de deberes. Cómo deliberar cuando una ética da valor a unas opciones y no a otras. Y cómo se justifican ante otros los puntos de partida, el problema que dejó la [v0.9](TEMO_Tratado_v09.md): cada paso hacia los demás añade una premisa.

## 10. Supuestos nuevos

Siguen vigentes el registro de la [v0.9](TEMO_Tratado_v09.md#7-registro-de-supuestos) y las filas que añadieron la [v0.10](TEMO_Tratado_v10.md#9-supuestos-nuevos), la [v0.11](TEMO_Tratado_v11.md#7-supuestos-nuevos), la [v0.12](TEMO_Tratado_v12.md#8-supuestos-nuevos), la [v0.13](TEMO_Tratado_v13.md#7-supuestos-nuevos), la [v0.14](TEMO_Tratado_v14.md#8-supuestos-nuevos), la [v0.15](TEMO_Tratado_v15.md#7-supuestos-nuevos), la [v0.16](TEMO_Tratado_v16.md#8-supuestos-nuevos), la [v0.17](TEMO_Tratado_v17.md#11-supuestos-nuevos), la [v0.18](TEMO_Tratado_v18.md#11-supuestos-nuevos), la [v0.19](TEMO_Tratado_v19.md#10-supuestos-nuevos), la [v0.20](TEMO_Tratado_v20.md#10-supuestos-nuevos), la [v0.21](TEMO_Tratado_v21.md#10-supuestos-nuevos), la [v0.22](TEMO_Tratado_v22.md#9-supuestos-nuevos), la [v0.23](TEMO_Tratado_v23.md#9-supuestos-nuevos) y la [v0.24](TEMO_Tratado_v24.md#11-supuestos-nuevos). Se añaden estas filas.

| Supuesto | Clase | Origen | Al retirarlo o variarlo |
|---|---|---|---|
| Una ética es lo que prohíbe en cada situación; aceptar que hay deberes es aceptar que prohíbe algo | Elección de representación | [v0.25](../lean/TEMO_v25/Neutral.lean) | Con un solo par de situación y acto, aceptar que hay deberes lo decide. [`hay_deberes_no_decide`](../lean/TEMO_v25/Neutral.lean) |
| El primer principio se lee como «prohibido si y sólo si malo» o como «elegir lo mejor» | Elección de representación: dos lecturas de Tomás de Aquino | [v0.25](../lean/TEMO_v25/Principio.lean) | Fijado el reparto entre bien y mal, la ética queda fijada: el contenido está en el reparto. [`el_primer_principio`](../lean/TEMO_v25/Principio.lean) |
| Una atadura prohíbe un acto y la suelta quien está atado, otro o nadie | Elección de representación | [v0.25](../lean/TEMO_v25/Atarse.lean) | Si la suelta quien está atado, no ata. Si la suelta otro, ata hasta que la suelte. [`quien_puede_soltar`](../lean/TEMO_v25/Atarse.lean) |
| Hay un número finito de deberes, y cada uno se justifica con otro o es un punto de partida | Elección de representación | [v0.25](../lean/TEMO_v25/Primero.lean) | Con infinitos deberes cabe una cadena que nunca se repite. [`el_primer_deber`](../lean/TEMO_v25/Primero.lean) |
| Quien duda da pesos a las éticas y cuenta con la vara de no obrar mal, con el valor esperado o con razones | Elección de representación | [v0.25](../lean/TEMO_v25/Nihilismo.lean) | En el valor esperado, la ética sin valores lo contagia todo. Con razones, una falta parcial de valor cambia el orden. [`el_nihilismo_segun_como_se_cuente`](../lean/TEMO_v25/Nihilismo.lean) |
| Aceptar las normas de la TEMO es deliberar con ellas como premisas; no las crea ni las suelta | Hipótesis alternativa: precisa la v0.18 | [v0.25](TEMO_Tratado_v25.md#7-qué-hace-quien-acepta) | Si aceptarlas las creara, sólo atarían ante otro que pudiera soltarlas, y no ante uno mismo. [`quien_puede_soltar`](../lean/TEMO_v25/Atarse.lean) |
| Aceptar que uno tiene deberes morales es un principio ético | Pregunta de la revisión | [v0.25](TEMO_Tratado_v25.md) | No es una norma con contenido ni la fuente de los deberes. Es un punto de partida y, según cómo se cuente el nihilismo, una condición para deliberar. [`hay_deberes_no_decide`](../lean/TEMO_v25/Neutral.lean) · [`el_primer_deber`](../lean/TEMO_v25/Primero.lean) |

## 11. Interlocutores

| Resultado de la TEMO | Interlocutor | Relación |
|---|---|---|
| Aceptar que hay deberes no decide (v0.25) | Ross 2006 | Su distinción entre aceptar y creer da el sentido de «aceptar». Aceptar que hay deberes es rechazar el nihilismo en su sentido: deliberar suponiendo que es falso. |
| El primer principio (v0.25) | Tomás de Aquino, *Suma teológica* I-II, cuestión 94, artículo 2 | Su primer precepto tiene la forma que la v0.25 muestra sin contenido propio. El contenido lo toma de los bienes que capta la razón según las inclinaciones naturales. |
| Quien puede soltar (v0.25) | Hobbes 1651 | Quien puede atar puede soltar. La v0.25 lo prueba en un modelo de ataduras y añade los casos de otro y de nadie. |
| Quien puede soltar (v0.25) | Kant 1797 | Plantea la misma dificultad para los deberes hacia uno mismo y la resuelve con dos sentidos de «hombre». En el modelo, quien suelta no es quien está atado. |
| El primer deber (v0.25) | Aristóteles, *Analíticos segundos* I 3 | La cadena de premisas acaba en lo indemostrable, y el círculo prueba cualquier cosa. La v0.25 lo prueba para cadenas finitas de deberes y muestra que la cadena infinita no se descarta sin suponer un número finito. |
| El primer deber (v0.25) | Kant 1788 | La conciencia de la ley moral es un hecho de la razón, no una conclusión. Es un punto de partida en el sentido de la v0.25. |
| El nihilismo según cómo se cuente (v0.25) | Ross 2006; MacAskill 2013 | Ross deja fuera las teorías que no distinguen entre opciones; MacAskill objeta que el nihilismo contagia el valor esperado. La v0.25 muestra que cada uno acierta con una forma de contar distinta. |

## 12. Balance

La aportación principal es separar cuatro sentidos de «principio» en la pregunta. Aceptar que hay deberes no decide ningún caso ni hace que los deberes obliguen. Es un punto de partida, implícito en cualquier ética que no sea el nihilismo, y una condición razonable para deliberar si el nihilismo se cuenta como una teoría que no distingue entre opciones. Lo que ata a quien acepta es aceptar ante otro. Lo que la TEMO llama objetivo es lo que no suelta nadie. Los teoremas de esta versión son casi definicionales: su valor está en lo que distinguen.

Siguen abiertos la cadena sin fin, la falta parcial de valor, la justificación de los puntos de partida ante otros y los puntos pendientes de las versiones anteriores.

## Fuentes

- Aristóteles. *Analíticos segundos*, libro I, capítulo 3. Trad. inglesa de G. R. G. Mure. [The Internet Classics Archive](http://classics.mit.edu/Aristotle/posterior.1.i.html)
- Hobbes, T. (1651). *Leviathan*, capítulo 26, «Of Civill Lawes», párrafo 2. [Project Gutenberg, libro 3207](https://www.gutenberg.org/ebooks/3207)
- Kant, I. (1788). *Kritik der praktischen Vernunft*. Akademie-Ausgabe V, 31. [korpora.org](https://korpora.org/kant/aa05/031.html)
- Kant, I. (1797). *Die Metaphysik der Sitten*, Tugendlehre, §§ 1–3. Akademie-Ausgabe VI, 417–418. [korpora.org](https://korpora.org/kant/aa06/417.html)
- MacAskill, W. (2013). «The Infectiousness of Nihilism». *Ethics* 123 (3): 508–520. [DOI 10.1086/669564](https://doi.org/10.1086/669564)
- Ross, J. (2006). «Rejecting Ethical Deflationism». *Ethics* 116 (4): 742–768. [DOI 10.1086/505234](https://doi.org/10.1086/505234)
- Tomás de Aquino. *Summa Theologiae* I-II, cuestión 94, artículo 2. [Corpus Thomisticum](https://www.corpusthomisticum.org/sth2094.html)
