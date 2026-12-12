# TEMO v0.33 · ¿Qué premisas de la TEMO no pueden negarse?

¿Qué premisas de la TEMO no puede negar una moral objetiva sin contradecirse? Después de la v0.32 se propuso analizarlo con lógica: las premisas cuya negación lleva a contradicción se quedan, y las que no queden claras van aparte. **Aquí una moral se contradice si manda a alguien una cosa y su contraria. Con esa condición, la lógica fija los límites de la autoridad, pero no qué cuenta como bien. Nada que puedan tener a la vez dos partes enfrentadas da autoridad por sí solo: ni poder hacer algo, ni necesitarlo, ni saber más, ni quererlo para los propios fines, ni tomarlo por el mal menor. Como esos títulos chocan de hecho, negar las premisas que los limitan lleva a contradicción. Se quedan esas premisas, la primera frase de la N3, las condiciones de la N4 que impiden imponer un acuerdo y que imaginar algo no es aprobarlo. Van aparte lo que cuenta como bien (N1), la falta de una medida común, la imparcialidad (N2), la defensa (N5) y los conceptos que dependen de la experiencia: negarlos no lleva a contradicción. El resultado depende de que una moral objetiva no pueda mandar cosas contrarias, como sostuvo Kant. Quien admita dilemas morales verá dilemas donde aquí hay contradicciones.** [Demostraciones en Lean](../lean/TEMO_v33.lean)

La [v0.32](TEMO_Tratado_v32.md) se conserva íntegra.

## 1. El problema

Después de la v0.32 se hicieron dos preguntas: si las propuestas de la TEMO son objetivamente los mejores valores morales conocidos y si integran la moral objetiva. La respuesta fue que no lo son como resultado, y que sólo integran la moral objetiva en parte, porque falta un juez común para comparar éticas. Después se propuso otra prueba: analizar con lógica si negar alguna premisa supone una contradicción como moral objetiva. Las premisas cuya negación se contradiga se quedan. Las que no queden claras se ponen aparte.

La lógica es un juez común a todos. Lo que no puede negarse sin contradicción obliga a cualquier moral objetiva, sostenga lo que sostenga en lo demás.

La TEMO ya tenía varias piezas:

- La [v0.4](TEMO_Tratado_v04.md#11-el-principio-de-equivalencia) advirtió que la imparcialidad no se sigue de la objetividad formal: una regla egoísta puede ser universal.
- La [v0.4](TEMO_Tratado_v04.md#12-legitimidad-y-ausencia-de-autoatribución) sostuvo que desear una facultad no da legitimidad para ejercerla frente a otro, y que lo mismo vale para la fuerza.
- La [v0.4](TEMO_Tratado_v04.md#13-cuatro-posiciones-jurídicas) distinguió, con Hohfeld, la libertad de actuar de la pretensión, que tiene un deber ajeno correlativo, y trató la defensa como una libertad.
- La [v0.29](TEMO_Tratado_v29.md#2-los-dos-axiomas) llama objetiva a una verdad que es verdadera para todos.
- La [v0.32](TEMO_Tratado_v32.md#3-el-menos-malo) mostró que, sin medida común, puede haber varias cosas que nada supera.
- La [v0.27](TEMO_Tratado_v27.md#8-lo-que-decide-la-lógica) mostró que negar que haya alguna verdad objetiva se refuta a sí mismo, y que negar todo bien es coherente.

## 2. Sin juez común

**Modelo.** Una regla de ayuda acierta o falla en las tres pruebas de la [v0.22](TEMO_Tratado_v22.md#6-el-estanque-y-la-granada): obligar a sacar al niño del estanque, no obligar a lanzarse sobre la granada y no tener escalón. Una regla supera a otra si acierta en todo lo que acierta la otra.

**Resultado.**

- Si cada propuesta se juzga con su propio criterio, cualquiera que se conozca es el mejor bien conocido.
- Entre no desperdiciar, la suma y la regla de clases intermedias, ninguna es el mejor bien conocido, y las tres son lo mejor conocido.

[Sin juez común](../lean/TEMO_v33/Juez.lean)

**Lectura.** Las propuestas de la TEMO no pueden llamarse objetivamente las mejores. Con su propio criterio gana cualquiera. Con las pruebas de la propia TEMO, cada regla conocida falla donde otra acierta. Tampoco integran la moral objetiva en un sentido fuerte: donde las éticas chocan, integrar obliga a elegir. Hace falta un juez común, y la lógica lo es. Si negar una premisa lleva a contradicción, esa premisa obliga a cualquier moral objetiva.

## 3. Qué es contradecirse como moral objetiva

**Condiciones.** La prueba usa tres:

- **Coherencia.** Una moral no manda a nadie una cosa y su contraria.
- **Objetividad.** La moral es la misma para todos los que juzgan, como en la [v0.29](TEMO_Tratado_v29.md#2-los-dos-axiomas). Si se contradice, se contradice para todos.
- **Hechos.** Hay conflictos: dos necesitan el mismo pan, dos que saben más que un tercero discrepan, dos quieren cosas contrarias.

**Lectura.** La coherencia es de Kant. Deber y obligación expresan la necesidad práctica objetiva de ciertas acciones, y «zwei einander entgegengesetzte Regeln nicht zugleich nothwendig sein können»: dos reglas opuestas no pueden ser necesarias a la vez. Por eso un choque de deberes es inconcebible: «obligationes non colliduntur». Encaja con lo que se pide, contradecirse como moral objetiva, porque Kant apoya la coherencia en que el deber sea objetivo.

No todos la aceptan. Ruth Barcan Marcus propuso llamar coherente a un conjunto de reglas «if there is some possible world in which they are all obeyable in all circumstances in that world». Con esa noción, las negaciones de la sección 5 no se contradicen: generan dilemas, situaciones en que se manda algo y su contrario. Esta versión adopta la condición de Kant, y el resultado depende de ella.

Kant distinguió además el deber de sus razones. Dos razones para obligar pueden chocar, pero entonces una de ellas no basta para obligar, y «der stärkere Verpflichtungsgrund behält den Platz»: prevalece la razón más fuerte. La sección siguiente es esa idea hecha modelo.

## 4. Títulos que chocan

**Modelo.** Un título es lo que alguien invoca para que otro haga algo: necesitarlo, poder forzarlo, saber más, quererlo para los propios fines, un acuerdo. Da autoridad por sí solo si basta tenerlo para que el otro deba obedecer. Un título está enfrentado si alguien lo tiene sobre una persona para una cosa y alguien, el mismo u otro, para la contraria. Lo contrario de lo contrario es lo mismo. Una precedencia dice quién va antes, y no va en los dos sentidos.

**Resultado.**

- Si un título da autoridad por sí solo y está enfrentado, la moral manda a alguien una cosa y su contraria.
- Un título puede dar autoridad por sí solo en una moral coherente si y sólo si no está enfrentado.
- Si sólo cuenta cuando nadie lo tiene para lo contrario, cualquier título da una autoridad coherente.
- Con una precedencia, el título que prevalece nunca choca.

[Títulos que chocan](../lean/TEMO_v33/Autoridad.lean)

**Lectura.** Lo que falla no es el título, sino el «por sí solo». Un título puede contar como razón, prevalecer por una precedencia o valer cuando nadie se le opone. Lo que no puede es bastar siempre. La precedencia es la regla de Kant, pero necesita algo que diga qué razón es más fuerte, y sin medida común puede no haberlo.

## 5. Lo que se queda

**Modelo.** Carla tiene un solo pan. Ana tiene un título para que se lo dé a ella, y Bruno, para que se lo dé a él. El mismo caso vale para dos necesidades, dos que pueden forzarla, dos que saben más que ella, dos fines o dos acuerdos. En el caso del mal menor, Ana y Bruno comparan con el mismo criterio, sin medida común, las opciones con autonomía 1 y saber 2 y con autonomía 2 y saber 1, de la [v0.32](TEMO_Tratado_v32.md#3-el-menos-malo). Reprobar algo exige imaginarlo.

**Resultado.**

- Si Ana y Bruno tienen sobre Carla el mismo título para cosas contrarias, ese título no puede dar autoridad por sí solo en una moral coherente.
- Si los títulos son acuerdos y prevalece el primero, prevalece el de Ana, no el de Bruno, y no hay contradicción.
- Aunque juzguen con la misma comparación, sin medida común Ana y Bruno pueden tomar por mal menor opciones contrarias. Si tomar algo por mal menor diera derecho a imponerlo, la moral sería incoherente.
- Si imaginar fuera aprobar, una moral que repruebe algo lo aprobaría y lo reprobaría a la vez.

[Títulos que chocan](../lean/TEMO_v33/Autoridad.lean) · [Imaginar y conocer](../lean/TEMO_v33/Conceptos.lean)

**Lectura.** Se quedan estas premisas, porque negarlas lleva a contradicción:

1. **Una capacidad no equivale a un derecho.** Si poder hacer algo diera derecho a hacerlo, con el deber ajeno de no impedirlo, y Ana y Bruno pudieran quitarle el pan a Carla, ella debería dejar que se lo llevara Ana y que se lo llevara Bruno, y sólo hay un pan. La premisa se queda si el derecho es una pretensión, como en la v0.4. Si es sólo una libertad, no hay contradicción. Hobbes lo vio: «RIGHT, consisteth in liberty to do, or to forbeare; Whereas LAW, determineth, and bindeth to one of them». Por eso pudo decir sin contradecirse que «every man has a Right to every thing», aunque ese derecho no obligue a nadie.
2. **El beneficio agregado, la necesidad o el conocimiento no dan por sí solos autoridad sobre otros.** Dos necesitan el mismo pan. Dos saben más que Carla y discrepan. Si el beneficio se lee como «más beneficio que no hacer nada», dos planes incompatibles lo dan a la vez.
3. **Asumir un mal menor no da derecho a imponerlo.** Dos toman por mal menor opciones contrarias. Sin medida común, pasa aunque juzguen igual.
4. **La primera frase de la N3: nadie puede sustituir por sus propios fines la dirección que otro da a su existencia sin una justificación independiente.** Si los propios fines bastaran, dos con fines contrarios mandarían cosas contrarias. Por la misma razón se queda que la justicia limita los medios, leído como «un fin bueno no basta para cualquier medio».
5. **La N4, en parte: un acuerdo exige aceptación libre y posibilidad de rechazarlo, y debe respetar los derechos de terceros.** Aquí esos derechos incluyen los que dio un acuerdo anterior. Si valiera una aceptación forzada, el título sería el poder de forzar, y dos pueden tenerlo. Si un acuerdo pudiera ir contra los que dio uno anterior, dos acuerdos de Carla con contenido contrario la obligarían a la vez. Respetar lo acordado antes es la precedencia que lo evita.
6. **Imaginar algo no equivale a aprobarlo.**

Las cinco primeras niegan que un título baste, y dependen de un hecho: que el título choque. Choca a menudo, porque hay escasez, desacuerdo y bienes sin medida común. La sexta depende de que la moral repruebe algo, porque entonces lo aprobaría y lo reprobaría a la vez.

## 6. Lo que va aparte

**Resultado.**

- Dos morales coherentes pueden discrepar. Una manda a Carla dar el pan a Bruno, que sufre más hambre, y otra, a Ana, a quien lo prometió primero.
- Un privilegio que tiene una sola persona y que nunca manda cosas contrarias no choca.
- Con una medida común y un máximo único, «el máximo beneficio» no choca; con un empate, sí.
- Una moral que manda no golpear a nadie, ni siquiera para defenderse, es coherente.
- Imaginar puede ir siempre con desear.
- Si una moral manda conocer el mal, manda también lo que exige lo que manda y conocer el mal exigiera cometerlo, no podría mandar abstenerse de él. Si no manda conocerlo, no hay contradicción.

[Lo que la lógica no fija](../lean/TEMO_v33/Contenido.lean) · [Imaginar y conocer](../lean/TEMO_v33/Conceptos.lean)

**Lectura.** Van aparte, como propuestas, estas premisas:

1. **Lo que cuenta como bien:** la N1, según la cual el sufrimiento cuenta como razón para reducirlo, y que el bien incluya la continuidad de la experiencia consciente, el bienestar, la autonomía y la integridad. La coherencia no elige entre contenidos. Mill objetó a Kant que no logra mostrar «any contradiction, any logical (not to say physical) impossibility, in the adoption by all rational beings of the most outrageously immoral rules of conduct». Esta versión le da la razón en cuanto al contenido, pero no en cuanto a la autoridad.
2. **Que no haya una medida común.** Negarlo no se contradice. Con una medida común y sin empates, «el máximo beneficio» puede dar autoridad sin contradicción. Por eso va aparte con ella la segunda frase de la N3, «el beneficio agregado no basta para justificarlo», cuando se lee como «el máximo beneficio».
3. **La imparcialidad (N2).** Un privilegio de una sola persona es coherente. La v0.4 ya vio que la imparcialidad no se sigue de la objetividad formal. Si lo tienen dos por ser quienes son y mandan cosas contrarias, choca: el egoísmo de todos con autoridad se contradice; el privilegio de un solo tirano, no. Si se definiera la moral objetiva como imparcial, la N2 se quedaría, pero por definición, no por contradicción.
4. **La defensa (N5).** Prohibir toda defensa es coherente. Admitirla sin condiciones también lo es como libertad. Sólo chocaría si el que se defiende pudiera exigir al otro que ceda.
5. **La N4, en cuanto a la información y la competencia.** Una aceptación sin información o sin competencia sigue siendo de quien acepta, y con la precedencia no choca.
6. **Imaginar no equivale a desear ni a hacer, y conocer el mal no exige experimentarlo ni cometerlo.** Que imaginar sea desear no se contradice. Que imaginar o conocer el mal exija experimentarlo, hacerlo o cometerlo sólo lleva a contradicción si la moral manda conocer lo que prohíbe, y eso es otra premisa: que una moral deba poder cumplirse a sabiendas.
7. **Las distinciones y los supuestos descriptivos.** Separar el deber de la exigibilidad, los derechos negativos de los positivos, defenderse de someter y la exigencia del permiso para usar la fuerza son distinciones conceptuales. Identificar dos de esas nociones no lleva por sí solo a contradicción. Las definiciones de conciencia y de voluntad fijan significados, y que no todo ser sintiente sea agente moral o que las voluntades reales sepan y puedan poco se sostiene por experiencia. Lo primero se quedaría si se añadiera que deber implica poder.

## 7. Enumeraciones

`TEMO_pruebas_v33.py` repite los resultados por enumeración, con la biblioteca estándar de Python. [Enumeraciones](TEMO_pruebas_v33.py)

- **Sin juez común.** De 255 conjuntos de reglas de ayuda que aciertan o fallan en las tres pruebas, 159 tienen una regla mejor que todas, y en 96 hay varias que nada supera. Entre no desperdiciar, la suma y la regla de clases intermedias no hay una mejor, y ninguna supera a otra.
- **Títulos que chocan.** De 256 títulos posibles entre dos personas y dos actos, en 207 alguien tiene el título sobre una persona para una cosa y alguien, el mismo u otro, para la contraria. Son exactamente los que no caben como autoridad en una moral coherente. Restringidos a los casos sin oposición, ninguno choca. Con tres personas hay 1.323 combinaciones de títulos enfrentados y precedencias. En todas, el título que prevalece nunca choca: manda alguien en 468 y nadie en 855.
- **Acuerdos.** De 84 series de uno a tres acuerdos de Carla con Ana o con Bruno, en 56 se compromete a cosas contrarias. Si todos valen, la moral se contradice. Si prevalece el primero, nunca.
- **Mal menor.** De 511 conjuntos de opciones con autonomía y saber de 0 a 2, juzgadas igual por todos, 170 tienen varias que nada supera. Suman 186 parejas de males menores que dos personas podrían querer imponer a la vez.
- **Imaginar y conocer.** De 256 repartos de imaginar, aprobar, reprobar y desear sobre dos cosas, 36 reprueban algo sin aprobarlo y exigen imaginar lo que reprueban. En ninguno imaginar es aprobar, y en 13 imaginar va con desear. Hay 256 combinaciones de lo que manda una moral sobre conocer y cometer el mal y de lo que exige cada acto, siempre con que conocerlo exige cometerlo. En 76 la moral es coherente y manda lo que exige lo que manda. En ninguna de ellas manda a la vez conocer el mal y abstenerse de él, y en 24 manda abstenerse sin mandar conocerlo.
- **Lo que la lógica no fija.** De 64 morales posibles sobre a quién da cada uno el pan, 27 son coherentes, y la coherencia no elige entre ellas. Un privilegio de una sola persona que no se contradice nunca choca. De 16 formas de medir el beneficio de dos opciones de 0 a 3, en 4 hay empate y «el máximo beneficio» choca.

## 8. Qué cambia en la TEMO

**La tesis de la revisión.** Las premisas de la TEMO se dividen en dos grupos. Nada se borra.

- **Se quedan**, porque negarlas lleva a contradicción: las seis de la sección 5. Forman un núcleo sobre los límites de la autoridad.
- **Van aparte**, como propuestas, las siete de la sección 6.

La prueba se aplicó a las premisas de la [síntesis](../TEMO_Tratado.md#1-la-teoría): conceptos, bien, justicia y normas. No se aplicó a las elecciones de representación de cada versión.

**Las normas N1 a N5.** La primera frase de la N3 y la parte de la N4 sobre aceptación libre, rechazo y derechos ajenos pasan al núcleo. La N1, la N2, la N5 y el resto de la N3 y de la N4 siguen como propuestas.

**Las preguntas anteriores.** El núcleo lo comparte cualquier moral objetiva coherente en un mundo con conflictos. En ese sentido, integra la moral objetiva. Lo que va aparte ni es lo mejor conocido ni la integra: es una propuesta.

**Lo que queda abierto.** Queda por decidir si se acepta la coherencia de Kant o se admiten dilemas, si se añade que deber implica poder y qué precedencia resuelve los choques cuando no hay medida común.

## 9. Supuestos nuevos

Siguen vigentes el registro de la [v0.9](TEMO_Tratado_v09.md#7-registro-de-supuestos) y las filas que añadieron la [v0.10](TEMO_Tratado_v10.md#9-supuestos-nuevos), la [v0.11](TEMO_Tratado_v11.md#7-supuestos-nuevos), la [v0.12](TEMO_Tratado_v12.md#8-supuestos-nuevos), la [v0.13](TEMO_Tratado_v13.md#7-supuestos-nuevos), la [v0.14](TEMO_Tratado_v14.md#8-supuestos-nuevos), la [v0.15](TEMO_Tratado_v15.md#7-supuestos-nuevos), la [v0.16](TEMO_Tratado_v16.md#8-supuestos-nuevos), la [v0.17](TEMO_Tratado_v17.md#11-supuestos-nuevos), la [v0.18](TEMO_Tratado_v18.md#11-supuestos-nuevos), la [v0.19](TEMO_Tratado_v19.md#10-supuestos-nuevos), la [v0.20](TEMO_Tratado_v20.md#10-supuestos-nuevos), la [v0.21](TEMO_Tratado_v21.md#10-supuestos-nuevos), la [v0.22](TEMO_Tratado_v22.md#9-supuestos-nuevos), la [v0.23](TEMO_Tratado_v23.md#9-supuestos-nuevos), la [v0.24](TEMO_Tratado_v24.md#11-supuestos-nuevos), la [v0.25](TEMO_Tratado_v25.md#10-supuestos-nuevos), la [v0.26](TEMO_Tratado_v26.md#9-supuestos-nuevos), la [v0.27](TEMO_Tratado_v27.md#11-supuestos-nuevos), la [v0.28](TEMO_Tratado_v28.md#10-supuestos-nuevos), la [v0.29](TEMO_Tratado_v29.md#10-supuestos-nuevos), la [v0.30](TEMO_Tratado_v30.md#8-supuestos-nuevos), la [v0.31](TEMO_Tratado_v31.md#7-supuestos-nuevos) y la [v0.32](TEMO_Tratado_v32.md#7-supuestos-nuevos). Se añaden estas filas.

| Supuesto | Clase | Origen | Al retirarlo o variarlo |
|---|---|---|---|
| Una moral objetiva no manda a nadie una cosa y su contraria | Condición propuesta, de Kant | [v0.33](../lean/TEMO_v33/Autoridad.lean) | Si se admiten dilemas, como Marcus, las negaciones de la sección 5 generan dilemas, no contradicciones. [`titulos_enfrentados`](../lean/TEMO_v33/Autoridad.lean) |
| Los títulos chocan de hecho: dos necesitan lo mismo, discrepan o quieren cosas contrarias | Supuesto descriptivo | [v0.33](../lean/TEMO_v33/Autoridad.lean) | Un título que nunca chocara podría dar autoridad por sí solo sin contradicción. [`titulos_enfrentados`](../lean/TEMO_v33/Autoridad.lean) |
| Un derecho es una pretensión con un deber ajeno correlativo | Elección de representación, de la v0.4 | [v0.33](../lean/TEMO_v33/Autoridad.lean) | Si el derecho es sólo libertad, como en Hobbes, que toda capacidad sea un derecho no se contradice. [`premisas_que_se_quedan`](../lean/TEMO_v33/Autoridad.lean) |
| Reprobar algo exige imaginarlo | Supuesto conceptual | [v0.33](../lean/TEMO_v33/Conceptos.lean) | Sin él, imaginar podría ser aprobar sin contradicción. [`imaginar_y_conocer`](../lean/TEMO_v33/Conceptos.lean) |
| Lo que la lógica no fija se conserva como propuesta | Decisión de método | [v0.33](../lean/TEMO_v33/Contenido.lean) | Retirarlo dejaría la TEMO reducida a su núcleo sobre la autoridad, sin teoría del bien. [`lo_que_no_fija_la_logica`](../lean/TEMO_v33/Contenido.lean) |

## 10. Interlocutores

| Resultado de la TEMO | Interlocutor | Relación |
|---|---|---|
| Títulos que chocan (v0.33) | Kant, *Die Metaphysik der Sitten*, AA VI 224 | Un choque de deberes es inconcebible, y entre razones que chocan prevalece la más fuerte. La v0.33 lo prueba en un modelo y añade que, sin medida común, la más fuerte puede no existir. |
| Coherencia (v0.33) | Marcus 1980, según McConnell, «Moral Dilemmas», *Stanford Encyclopedia of Philosophy* | Para Marcus, unas reglas que generan dilemas no son incoherentes. Con su noción, la sección 5 da dilemas, no contradicciones. |
| Capacidad y derecho (v0.33) | Hobbes, *Leviathan*, cap. XIV | El derecho como libertad permite que todos tengan derecho a todo sin contradicción. Como pretensión, no. |
| Lo que la lógica no fija (v0.33) | Mill, *Utilitarianism*, cap. I | La contradicción no excluye reglas inmorales. La v0.33 lo confirma para el contenido, no para la autoridad. |
| La imparcialidad va aparte (v0.33) | v0.4 | La imparcialidad no se sigue de la objetividad formal. |

## 11. Balance

La aportación principal es una división de la TEMO. Su núcleo lógico son los límites de la autoridad: nada que puedan tener a la vez dos partes enfrentadas da autoridad por sí solo. Negar esos límites lleva a que la moral mande cosas contrarias, porque los títulos chocan de hecho. El resto de la TEMO, sobre todo su teoría del bien, la imparcialidad y la defensa, va aparte como propuesta: negarlo no lleva a contradicción. El núcleo depende de la coherencia de Kant. Quien admita dilemas conserva los mismos resultados como dilemas.

Siguen abiertos si se admite que deber implica poder, qué precedencia resuelve los choques sin medida común y los puntos pendientes de las versiones anteriores.

## Fuentes

- Hobbes, T. (1651). *Leviathan*, capítulo 14, «Of the First and Second Naturall Lawes, and of Contracts». [Project Gutenberg, libro 3207](https://www.gutenberg.org/ebooks/3207)
- Kant, I. (1797). *Die Metaphysik der Sitten*, Einleitung. Akademie-Ausgabe VI, 224. [korpora.org](https://korpora.org/kant/aa06/224.html)
- Marcus, R. B. (1980). «Moral Dilemmas and Consistency». *The Journal of Philosophy* 77: 121–136. Citado según McConnell.
- McConnell, T. (2022). «Moral Dilemmas». *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/moral-dilemmas/)
- Mill, J. S. (1863). *Utilitarianism*, capítulo 1. 7.ª ed., Londres, Longmans, Green, and Co., 1879. [Project Gutenberg, libro 11224](https://www.gutenberg.org/ebooks/11224)
