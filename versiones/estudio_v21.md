# Estudio v0.21 · ¿Es irracional mantener una preferencia ante información nueva?

¿Va contra la razón mantener una preferencia cuando una información nueva indica que otra opción es mejor? **Sólo en un caso: cuando se sabe toda la verdad, la otra opción es mejor para el propio fin y ningún compromiso la excluye. Entonces quedarse con la vieja es conseguir a sabiendas menos de lo que uno busca. Fuera de ese caso, mantenerla puede ser razonable. Una opción mejor en algo no obliga a quien pesa otras cosas: a todos los fines sólo los obliga la que no es peor en nada. Un dato suelto sólo lleva a algo peor si queda en pie un error sobre la opción nueva o sobre la vieja, y si el error descubierto es común a todas las creencias, mantener la preferencia es lo que se sigue de él. Ante la tentación, ninguna regla basada en lo que se siente separa los cambios reales de las tentaciones, y mantener lo decidido gana si las tentaciones pesan más. Y un compromiso puede excluir la opción mejor para uno mientras no se pague el daño o se obtenga el permiso.** [Demostraciones en Lean](../lean/Estudio_v21.lean)

La [v0.20](estudio_v20.md) se conserva íntegra. Esta versión examina una tesis propuesta durante la revisión.

## 1. El problema

Durante la revisión se propuso esta tesis: mantener una preferencia después de adquirir información nueva que indica que otra opción es mejor parece poco conforme a la razón.

Es la pregunta del *Protágoras*, y Sócrates fue más lejos: según él, nadie que sepa o crea que hay otra conducta posible y mejor sigue con la que lleva. Donald Davidson sostuvo en 1970 lo contrario: esas acciones existen, pero son irracionales. La v0.20 dejó abierto si el saber cambia las voluntades. Esta versión examina qué cambia en la elección.

La tesis supone tres cosas sin decirlas: que «mejor» es mejor para el propio fin, que la información es toda la verdad y que nada ajeno a ese fin, como un compromiso, cuenta en la elección. Las secciones siguientes retiran una a una esas condiciones.

## 2. Saber lo mejor y no elegirlo

**Modelo.** Las opciones son las de la v0.20: de cada una, quien elige cree un efecto y tiene uno real, y su fin los puntúa. Juzgar qué es lo mejor es elegir con lo que se cree. Mantener la preferencia es quedarse con una opción que ya se tenía, se sepa lo que se sepa. [Juicio](../lean/Estudio_v21/Juicio.lean)

**Resultado.** Con toda la verdad, quedarse con una opción nunca es mejor para el propio fin que lo que se juzga mejor, y es peor exactamente cuando esa opción no es de las mejores. [Mantener con toda la verdad](../lean/Estudio_v21/Juicio.lean)

**Lectura.** El resultado es definicional: se sigue de lo que significa juzgar qué es lo mejor. Lo que aporta es separar el juicio de la acción. Si preferir es lo mismo que juzgar mejor, como en Sócrates, nadie mantiene a sabiendas lo peor, y lo que lo parece es ignorancia. Si se separan, como en Davidson, se puede juzgar mejor una opción y hacer otra. Lo irracional de ese caso se mide con el fin de quien lo vive: deja de conseguir lo que él mismo busca. La [v0.7](estudio_v07.md) ya dio un modelo coherente de un testigo que sabe que avisar es mejor y pasa de largo. [Omisión informada](../lean/Estudio_v07/Auxilio.lean)

## 3. Mejor en algo y mejor en todo

**Modelo.** Cada opción vale algo en dos aspectos, como el sueldo y la cercanía a la familia. Un fin es monótono si nunca prefiere una opción a otra que no es peor en ningún aspecto. [Juicio](../lean/Estudio_v21/Juicio.lean)

**Resultado.** Todo fin monótono prefiere o iguala otra opción si y sólo si no es peor en ningún aspecto. Si es peor en alguno, el fin que sólo mira ese aspecto prefiere la vieja. Un trabajo nuevo paga 3 en lugar de 2, pero da 0 de cercanía en lugar de 3. Quien pesa por igual los dos aspectos prefiere el viejo, que le vale 5 frente a 3. [Sólo obliga lo mejor en todo](../lean/Estudio_v21/Juicio.lean)

**Lectura.** Una información que dice que otra opción es mejor en algo no obliga a nadie a cambiar, porque no dice cuánto pesa cada aspecto para cada uno. Sólo obliga a todo fin monótono la que muestra que la otra no es peor en nada. Es lo que encontró la v0.20: el saber sirve al fin de quien lo tiene, pero no lo fija. [El saber sirve a quien lo tiene](../lean/Estudio_v20/Saber.lean) Hume lo sostuvo en el *Tratado de la naturaleza humana*: la razón informa a la voluntad sobre los medios para sus fines, pero por sí sola no mueve a actuar ni puede oponerse a una pasión.

## 4. Un dato suelto

**Modelo.** Tras una información, quien elige compara la opción que tenía, tal como ahora la ve, con la que elige con lo que ahora cree. Una opción está sobrestimada si cree que vale para su fin más de lo que vale, y subestimada si cree que vale menos. [Revisión](../lean/Estudio_v21/Revision.lean)

**Resultado.** Pasar a una opción peor que la que se tenía exige un error que siga en pie: la nueva está sobrestimada o la vieja, subestimada. Los errores sobre las demás opciones no bastan. [Cambiar a peor exige un error](../lean/Estudio_v21/Revision.lean)

**Lectura.** El resultado generaliza el ejemplo de la v0.20, en el que la verdad sobre A llevaba a elegir B, que dañaba: allí quedaba en pie el error sobre B. [Una verdad suelta puede empeorar](../lean/Estudio_v20/Saber.lean) La tesis de la revisión supone que la información indica que la otra opción es mejor. Pero lo indica con lo que se cree de ella, y eso puede ser lo que está mal. Ante un dato suelto, la pregunta útil no es sólo si es verdadero, sino si se puede estar sobrestimando la opción nueva o subestimando la vieja.

## 5. Un error común

**Resultado.** Quien descubre que la opción elegida valía para su fin menos de lo que creía puede suponer que todas sus creencias se equivocaban en lo mismo. Entonces ninguna otra pasa a parecerle mejor: suponer un error común equivale a mantener la preferencia. Y si el error es de verdad común, la opción elegida ya es la mejor, así que cambiar nunca gana. [El error común no da razón para cambiar](../lean/Estudio_v21/Revision.lean)

Quien quiere el bien cree que A hará 10 y B, 8, y elige A. Se entera de que A hace 5. Si B hace de verdad 8, cambiar gana. Si B hace 3, porque se equivocaba en lo mismo con las dos, cambiar pierde y mantener gana. Ninguna de las dos reglas gana siempre. [Ni cambiar ni mantener ganan siempre](../lean/Estudio_v21/Revision.lean)

**Recuento.** Python cuenta los casos con dos opciones, valores reales de 0 a 4 y errores de 0 a 3 por encima del valor, en que quien elige A se entera de lo que vale y B pasa a parecerle mejor. Si el error es común, cambiar empeora en los 11 casos. Si cada opción tiene su propio error, empeora en el 38 % de 48 casos, mejora en el 31 % y en los demás da lo mismo. Si la estimación de B era exacta, mejora en los 11 (sección 8).

**Lectura.** La información nueva dice algo de las opciones y también de quien las estimaba. James E. Smith y Robert L. Winkler mostraron en 2006 que, aunque las estimaciones no se desvíen en promedio, la opción elegida por tener la mayor tiende a valer menos de lo estimado. Lo llamaron la maldición del optimizador, y propusieron corregir las estimaciones con métodos bayesianos, como un escepticismo disciplinado. Aquí, mantener o cambiar depende de si el error descubierto es común a todas las opciones o propio de la elegida. Mantener la preferencia no es irracional si hay razones para creer que el error es común, y cambiar no lo es si las hay para creer que es propio.

## 6. La tentación

**Modelo.** Quien ha tomado con calma una resolución, como dejar de fumar, pasa por episodios en que le parece mejor abandonarla. En unos ha cambiado de verdad la situación, y abandonarla gana G para el fin que tenía con calma. En otros es una tentación, y abandonarla le hace perder L. Lo que siente en el momento es una señal, y una regla decide según esa señal si abandona la resolución. Es la forma de las listas de la v0.20, con episodios de una persona en lugar de receptores. Una regla domina a mantener si no es peor en ningún episodio y es mejor en alguno. [Resolución](../lean/Estudio_v21/Resolucion.lean)

**Resultado.** Si cada cambio real se siente igual que alguna tentación, ninguna regla que dependa de lo que se siente domina a mantener la resolución: o la abandona en una tentación, o no la abandona en ningún cambio real. Seguir siempre lo que se siente gana en total si G por el número de cambios reales supera a L por el de tentaciones. Si con calma se distinguen, esperar a la calma domina a mantener cuando hay algún cambio real, siempre que esperar no cueste toda la ganancia. [La tentación no se ve](../lean/Estudio_v21/Resolucion.lean)

**Lectura.** Las dos primeras partes se obtienen del resultado de la v0.20 sobre la voluntad que no se ve. Allí no se veía qué quería otro; aquí no se ve si lo que uno siente es un cambio o una tentación. [La voluntad no se ve](../lean/Estudio_v20/Difusion.lean) Richard Holton sostiene que la debilidad de la voluntad no es actuar contra el mejor juicio, sino no atenerse a los propios planes. Llama resoluciones a las intenciones que uno forma precisamente para protegerse de inclinaciones contrarias. El modelo da la condición en que atenerse a ellas gana, y muestra que reconsiderar con calma es mejor que mantenerlas sin más. Ulises se hizo atar al mástil para oír a las sirenas sin ir hacia ellas: eligió mantener porque sabía que en ese momento no distinguiría.

La premisa es que el fin que se tiene con calma es el de la persona, y que la tentación cambia lo que parece, no el fin. Si el fin del momento contara también como suyo, cada tentación sería un cambio de fin. Juzgar la regla exigiría entonces comparar dos fines de la misma persona, y el modelo no lo hace.

## 7. Un compromiso

**Modelo.** Quien prometió algo a otro descubre una opción mejor para él: romper la promesa le da g más que cumplirla y quita l a quien confió en ella. Puede pagarle una compensación c. Cumplir deja a los dos como estaban; romper deja a uno con g − c y al otro con c − l. Se evalúa con la vía personal y con la suma de la [v0.19](estudio_v19.md). [Compromiso](../lean/Estudio_v21/Compromiso.lean)

**Resultado.** La vía personal aprueba romper la promesa si y sólo si la compensación cubre el daño de quien confió, no supera la ganancia y la ganancia supera al daño. Sin compensación, sólo lo aprueba si quien confió no pierde nada. Hay una compensación con la que lo aprueba si y sólo si la ganancia supera al daño. La suma lo aprueba si la ganancia supera al daño, se pague o no. [Romper pagando](../lean/Estudio_v21/Compromiso.lean)

**Lectura.** Una opción mejor para uno no es mejor sin más cuando un compromiso la excluye, y mantener la promesa no va contra la razón. La vía personal no aprueba romperla sin pagar el daño. El principio de fidelidad de Thomas Scanlon, que la [v0.17](estudio_v17.md) usó para el compromiso tácito, pide cumplir salvo una justificación especial, a menos que el otro consienta lo contrario. La suma, en cambio, no ve si se paga.

Es la idea del incumplimiento eficiente. Según la *Stanford Encyclopedia of Philosophy*, el análisis económico explica bien que el derecho favorezca romper un contrato pagando la indemnización cuando así la cosa acaba en manos de quien más la valora. Daniel Friedmann lo criticó en 1989 desde la moral de las promesas. La vía personal sólo coincide con esa idea si se paga todo el daño. Si se puede pedir permiso, ofrecer un pago que cubra el daño y deje ganancia consigue lo mismo con el consentimiento de quien confió, como exige la [N4](estudio_v06.md). Las dos se separan cuando no se le puede preguntar, como en un compromiso tácito con muchos compradores, o cuando no acepta.

## 8. Enumeraciones

Python recorre 96.300 casos con hasta tres opciones y valores de −2 a 2. Comprueba que, con toda la verdad, quedarse con una opción nunca es mejor para el propio fin que lo que se juzga mejor, y que es peor en los 53.500 casos en que esa opción no es de las mejores. En 625 pares de opciones con dos aspectos, 18 fines monótonos prefieren o igualan la otra opción sólo si no es peor en ningún aspecto: dieciséis sumas con pesos de 0 a 3, el mínimo y el máximo. En los 100 pares en que la otra es mejor en un aspecto y peor en el otro, unos fines prefieren cada una.

En 33.600 casos en que lo elegido vale de verdad menos que otra opción, comprueba que lo elegido está sobrestimado o la otra opción, subestimada. En 1.550 problemas con un error común, lo elegido ya es lo mejor, y descontar a todas las opciones el error de la elegida no cambia la elección. Calcula también los porcentajes de la sección 5.

Con hasta cuatro episodios y dos señales, hay 1.368 casos en que cada cambio real se siente igual que alguna tentación. En ellos, ninguna de las 4 reglas posibles domina a mantener. En 3.069 casos, seguir siempre lo que se siente gana en total sólo si G por los cambios reales supera a L por las tentaciones. En 6.138, esperar a la calma domina a mantener si hay algún cambio real. Por último, comprueba en 180 casos las condiciones de la sección 7. [Enumeración independiente](pruebas_v21.py)

## 9. Qué cambia en el estudio

**La tesis de la revisión.** Se conserva como hipótesis, con su alcance. Mantener la preferencia va contra la razón cuando se sabe toda la verdad, la otra opción es mejor para el propio fin y ningún compromiso la excluye, y eso es definicional. Fuera de ese caso, mantener puede ser razonable: si la otra opción es mejor en algo pero no en todo, si queda en pie un error que puede ser común, si lo que se siente puede ser una tentación o si un compromiso la excluye.

**El saber y las voluntades.** La v0.20 dejó abierto si el saber cambia las voluntades. La v0.21 separa dos cosas. El saber cambia las elecciones: con toda la verdad, nadie elige algo peor para su fin. No cambia por sí solo los fines: a todos los fines sólo los obliga lo que es mejor en todo. Si Sócrates tuviera razón, saber lo mejor bastaría para elegirlo. El modelo lo representa como definición y deja abierta la cuestión de hecho.

**La razón y la moral.** Cumplir un compromiso puede ir contra el propio fin sin ir contra la razón. El estudio sigue sin presuponer que la integridad racional implique la moral, y el compromiso muestra por qué: lo mejor para el propio fin puede no estar permitido.

**Lo que queda abierto.** Si el fin del momento cuenta también como fin de la persona. Cómo saber si un error es común o propio. Y la responsabilidad de quien transmite un saber, que la v0.20 dejó abierta.

## 10. Supuestos nuevos

Siguen vigentes el registro de la [v0.9](estudio_v09.md#7-registro-de-supuestos) y las filas que añadieron la [v0.10](estudio_v10.md#9-supuestos-nuevos), la [v0.11](estudio_v11.md#7-supuestos-nuevos), la [v0.12](estudio_v12.md#8-supuestos-nuevos), la [v0.13](estudio_v13.md#7-supuestos-nuevos), la [v0.14](estudio_v14.md#8-supuestos-nuevos), la [v0.15](estudio_v15.md#7-supuestos-nuevos), la [v0.16](estudio_v16.md#8-supuestos-nuevos), la [v0.17](estudio_v17.md#11-supuestos-nuevos), la [v0.18](estudio_v18.md#11-supuestos-nuevos), la [v0.19](estudio_v19.md#10-supuestos-nuevos) y la [v0.20](estudio_v20.md#10-supuestos-nuevos). Se añaden estas filas.

| Supuesto | Clase | Origen | Al retirarlo o variarlo |
|---|---|---|---|
| Juzgar qué es lo mejor es elegir con lo que se cree; mantener la preferencia es quedarse con una opción que se tenía | Elección de representación | [v0.21](../lean/Estudio_v21/Juicio.lean) | Si preferir se identifica con juzgar mejor, nadie mantiene a sabiendas lo peor (Sócrates). Si se separan, el caso es posible y su pérdida se mide con el propio fin. [`mantener_con_toda_la_verdad`](../lean/Estudio_v21/Juicio.lean) |
| Las opciones valen algo en varios aspectos, y los fines son monótonos | Elección de representación | [v0.21](../lean/Estudio_v21/Juicio.lean) | Con un solo aspecto, ser mejor en algo es ser mejor en todo, y la información obliga a todos los fines. [`solo_obliga_lo_mejor_en_todo`](../lean/Estudio_v21/Juicio.lean) |
| Lo que se cree de cada opción puede estar sobrestimado o subestimado | Elección de representación | [v0.21](../lean/Estudio_v21/Revision.lean) | Sin error sobre la opción nueva ni sobre la vieja, cambiar nunca lleva a algo peor. [`cambiar_a_peor_exige_un_error`](../lean/Estudio_v21/Revision.lean) |
| El error descubierto puede ser común a todas las creencias o propio de la opción elegida | Supuesto descriptivo | [v0.21](../lean/Estudio_v21/Revision.lean) | Si es común, lo que se sigue es mantener; si es propio y la nueva se estimaba sin error, cambiar nunca empeora (Python). [`el_error_comun_no_da_razon_para_cambiar`](../lean/Estudio_v21/Revision.lean) |
| El fin que se tiene con calma es el de la persona; la tentación cambia lo que parece, no el fin | Premisa normativa propuesta | [v0.21](../lean/Estudio_v21/Resolucion.lean) | Si el fin del momento contara como suyo, cada tentación sería un cambio de fin, y la regla no podría juzgarse con un solo fin. [`la_tentacion_no_se_ve`](../lean/Estudio_v21/Resolucion.lean) |
| Los episodios de una misma persona se suman | Elección de representación | [v0.21](../lean/Estudio_v21/Resolucion.lean) | Sin sumar, sólo queda la dominación, y ninguna regla basada en lo que se siente domina a mantener si los cambios reales se sienten como tentaciones. [`la_tentacion_no_se_ve`](../lean/Estudio_v21/Resolucion.lean) |
| Lo que se siente en el momento no separa los cambios reales de las tentaciones | Supuesto descriptivo | [v0.21](../lean/Estudio_v21/Resolucion.lean) | Si con calma se separan, esperar a la calma domina a mantener cuando hay algún cambio real. [`la_tentacion_no_se_ve`](../lean/Estudio_v21/Resolucion.lean) |
| Romper una promesa da g a quien la rompe y quita l a quien confió; la compensación pasa íntegra de uno a otro | Elección de representación | [v0.21](../lean/Estudio_v21/Compromiso.lean) | Sin compensación, la vía personal sólo aprueba romper si l es 0. La suma no depende de la compensación. [`romper_pagando`](../lean/Estudio_v21/Compromiso.lean) |
| Mantener una preferencia tras saber que otra opción es mejor va contra la razón | Hipótesis propuesta en la revisión | [v0.21](estudio_v21.md) | Vale con toda la verdad, para el propio fin y sin un compromiso que excluya la otra opción. No vale si la otra sólo es mejor en algo, ante un error que puede ser común, ante la tentación ni con un compromiso. [`mantener_con_toda_la_verdad`](../lean/Estudio_v21/Juicio.lean) |

## 11. Interlocutores

| Resultado del estudio | Interlocutor | Relación |
|---|---|---|
| Saber lo mejor y no elegirlo (v0.21, v0.7) | Sócrates en el *Protágoras*; Davidson 1970 | Sócrates niega que quien sabe o cree que hay algo mejor y posible siga con lo peor. Davidson sostiene que esas acciones existen y son irracionales. El modelo representa la primera lectura como definición y la segunda separando el juicio de la acción. |
| Mejor en algo y mejor en todo (v0.21, v0.20) | Hume | La razón informa a la voluntad sobre los medios, pero no la mueve por sí sola. Sólo la información de que una opción no es peor en nada obliga a todos los fines monótonos. |
| Un dato suelto y un error común (v0.21) | Smith y Winkler 2006 | La opción elegida por tener la mayor estimación tiende a valer menos de lo estimado, y proponen corregirlo con métodos bayesianos. La v0.21 muestra que mantener o cambiar depende de si el error descubierto es común o propio. |
| La tentación (v0.21, v0.20) | Holton 1999; Homero, *Odisea*, canto XII | Holton entiende la debilidad de la voluntad como no atenerse a una resolución, formada para protegerse de inclinaciones contrarias. El modelo da la condición en que atenerse a ella gana, y muestra que reconsiderar con calma la mejora. |
| Un compromiso (v0.21, v0.17) | Incumplimiento eficiente; Friedmann 1989; Scanlon 1998 | El análisis económico explica que el derecho favorezca romper un contrato pagando la indemnización si así la cosa acaba en manos de quien más la valora; Friedmann lo critica desde la moral de las promesas. La vía personal sólo lo aprueba si se paga todo el daño, y el principio de fidelidad de Scanlon pide además el consentimiento. |

## 12. Balance

La aportación principal es precisar cuándo mantener una preferencia va contra la razón. Con toda la verdad, para el propio fin y sin un compromiso que lo impida, sí, y eso es definicional. La información nueva obliga a cambiar cuando muestra que la otra opción no es peor en nada, cuando no queda en pie un error sobre la nueva o la vieja y cuando lo que se siente no es una tentación. Si el error descubierto es común, mantener la preferencia es lo que se sigue de la información. Como lo que se siente no separa los cambios reales de las tentaciones, las resoluciones son razonables, y reconsiderarlas con calma, mejor. Un compromiso hace que la opción mejor para uno no lo sea sin más: la vía personal pide pagar todo el daño, y el principio de fidelidad, además, el permiso.

Siguen abiertos si el saber cambia los fines, cómo saber si un error es común y los puntos pendientes de las versiones anteriores.

## Fuentes

- Davidson, D. (1970). «How Is Weakness of the Will Possible?». Reimpreso en *Essays on Actions and Events* (1980). Oxford: Clarendon Press, 21–42.
- Friedmann, D. (1989). «The Efficient Breach Fallacy». *The Journal of Legal Studies* 18(1): 1–24. [DOI](https://doi.org/10.1086/468138)
- Holton, R. (1999). «Intention and Weakness of Will». *The Journal of Philosophy* 96: 241–262.
- Homero. *Odisea*, canto XII.
- Hume, D. (1739–1740). *A Treatise of Human Nature*.
- Platón. *Protágoras*, 358b–c.
- Scanlon, T. M. (1998). *What We Owe to Each Other*. Cambridge (Massachusetts): Harvard University Press.
- Smith, J. E. y Winkler, R. L. (2006). «The Optimizer's Curse: Skepticism and Postdecision Surprise in Decision Analysis». *Management Science* 52(3): 311–322. [DOI](https://doi.org/10.1287/mnsc.1050.0451) · [Resumen en RePEc](https://ideas.repec.org/a/inm/ormnsc/v52y2006i3p311-322.html)
- *Stanford Encyclopedia of Philosophy*: [«Hume's Moral Philosophy»](https://plato.stanford.edu/entries/hume-moral/), [«The Philosophy of Contract Law»](https://plato.stanford.edu/entries/contract-law/) y [«Weakness of Will»](https://plato.stanford.edu/entries/weakness-will/).
