# TEMO v0.24 · ¿Obliga la confianza?

¿Puede un acto de confianza inicial justificar un deber moral? **Por sí solo, no basta para que quien confía pueda exigir nada si no se ve lo que gana quien recibe: toda exigencia nacida sólo de haber confiado o no pide nada o puede dejar a quien recibe peor que si no le hubieran confiado. Sí puede fundar un deber de quien recibe, el de cuidar de quien confió. Pero ese deber se mide con lo que sólo sabe quien recibe, de modo que puede haber deber sin derecho a exigirlo, como en la exigencia callada de Løgstrup. La aceptación lo vuelve exigible, porque la respuesta revela lo que estaba oculto. Usar lo recibido sólo vale como aceptar si se sabía el precio. La suma y la regla de no desperdiciar no distinguen entre devolver y quedárselo. Si quien recibe sólo cumple lo exigible, sin una promesa previa nadie confía, aunque los dos podrían ganar: el deber que hace razonable confiar tiene que existir antes, como sostuvo Hume. Y quien con su acto lleva a otro a renunciar a algo debe cumplir o avisarle a tiempo, sea quien recibe o quien confía.** [Demostraciones en Lean](../lean/TEMO_v24.lean)

La [v0.23](TEMO_Tratado_v23.md) se conserva íntegra. Esta versión examina una pregunta planteada durante la revisión.

## 1. El problema

Durante la revisión se preguntó si un acto de confianza inicial puede justificar un deber moral. La TEMO ya había tratado la confianza en tres casos. La [v0.7](TEMO_Tratado_v07.md) propuso la premisa de respeto a la confianza: quien obtiene acceso voluntario para una finalidad limitada que comprende debe respetar ese alcance. Su modelo no crea un encargo vinculante a partir de una expectativa privada. La [v0.8](TEMO_Tratado_v08.md) fijó cuándo el silencio vale como aceptación. La [v0.21](TEMO_Tratado_v21.md) mostró que la vía personal sólo aprueba romper una promesa si se paga todo el daño de quien confió. En los tres casos, quien recibe la confianza hizo algo: aceptó el acceso, calló en las condiciones debidas o prometió.

Falta el acto de confianza solo: prestar, adelantar trabajo o enviar algo sin que el otro haya prometido nada.

**Modelo.** Quien confía adelanta x: dinero, trabajo o un bien. Quien lo recibe gana v con ello y después devuelve r. Frente a no haber confiado, quien recibe queda en v − r y quien confió, en r − x. Es la forma del juego de la confianza de Joyce Berg, John Dickhaut y Kevin McCabe (1995). Cada participante recibía 10 dólares. Lo que el primero enviaba llegaba triplicado al segundo, que decidía cuánto devolver.

Se distinguen tres cosas. Un deber dice qué debe hacer alguien. Una exigencia es lo que otro puede reclamarle. Una exigencia impone si, al cumplirla, quien recibe queda peor que si no le hubieran confiado nada, es decir, si pide más de lo que ganó.

## 2. Las reglas conocidas no ven la devolución

**Resultado.** Cada devolución es una opción de quien recibe, y todas suman lo mismo: v − x. Por eso ninguna es peor para alguien y mejor para nadie que otra, y todas alcanzan la suma máxima. Ni la regla de no desperdiciar ni la suma de la [v0.22](TEMO_Tratado_v22.md) distinguen entre devolver y quedárselo. La vía personal aprueba el cambio completo, confiar y devolver r, frente a no confiar si y sólo si r cubre lo adelantado, no pasa de lo ganado y lo ganado supera lo adelantado. Es la promesa rota con pago de la v0.21 con otros nombres. La suma lo aprueba si lo ganado supera lo adelantado, se devuelva lo que se devuelva. [Las reglas no ven la devolución](../lean/TEMO_v24/Reglas.lean)

**Lectura.** Aprobar un resultado no obliga a nadie a producirlo. Una vez recibido lo adelantado, devolver es un traspaso, y las dos reglas lo permiten todo. Si hay un deber de devolver, tiene que venir de otra parte. Si devolver no fuera un traspaso, como cuando se devuelve ayuda con ayuda, la suma sí lo distinguiría. Ese caso no se formaliza aquí.

## 3. Qué puede exigirse

**Modelo.** Quien recibe sabe cuánto ganó. Los demás sólo ven algunos datos, y cada dato deja abiertas varias ganancias compatibles con él. Una exigencia se calcula con lo que se ve.

**Resultado.** Una exigencia nunca impone si y sólo si no pasa de lo que lo visible asegura que se ganó. Tiene la forma de un resultado de la [v0.20](TEMO_Tratado_v20.md): si la voluntad de quien recibe un saber de doble uso no se ve, la vía personal no aprueba ninguna regla que decida a quién transmitirlo según lo que se ve. [Exigir lo que se ve](../lean/TEMO_v24/Exigir.lean) · [`la_voluntad_no_se_ve`](../lean/TEMO_v20/Difusion.lean)

**Dos casos.** Si se adelanta un bien o un servicio, lo ganado puede ser cualquier cantidad desde cero. Entonces ninguna exigencia nacida sólo de haber confiado puede pedir nada sin imponer en algún caso. Robert Nozick objetó al principio del juego limpio que permitiría a otros ponernos en deuda con sólo darnos beneficios. En su ejemplo, los vecinos organizan un sistema de entretenimiento público y asignan a cada adulto un día para preparar y emitir el programa. ¿Debe uno cumplir su turno cuando le llega? Nozick responde que no, sin duda («surely not»). En el juego de la confianza, en cambio, lo recibido está a la vista y llega triplicado, y pedir lo adelantado no impone. [En especie y en dinero](../lean/TEMO_v24/Exigir.lean)

**Lectura.** Con el dinero a la vista, el bienestar de quien recibe no prohíbe exigir lo adelantado. Falta otra cosa: la exigencia no sale de ningún acto de quien recibe. La TEMO cuenta la autonomía dentro del bien, pero esta versión no decide si basta para prohibir esa exigencia. Quedan dos hipótesis. Según la primera, puede exigirse lo adelantado cuando lo recibido está a la vista y lo cubre. Según la segunda, sólo los actos de quien recibe crean exigencias contra él.

## 4. La exigencia callada

Knud Ejler Løgstrup sostuvo que nadie trata con otro sin tener en sus manos algo de su vida («without holding something of that person's life in their hands»). Quien confía pone en manos del otro más o menos de su vida, y con ello surge la exigencia de cuidarla («the demand to take care of this person's life»). Esa exigencia no se dice: «never becomes vocal but is and remains silent». Quien la recibe tiene que decidir en qué consiste, y el otro no está en condiciones de precisarlo («they themselves are not in a position to say anything about this»). Las citas son de la traducción inglesa de 2020.

**Modelo.** Cuidar de quien confió admite muchas lecturas. Aquí se adopta una mínima: devolverle lo adelantado hasta donde alcance lo ganado. Lo calcula quien recibe, que sabe cuánto ganó.

**Resultado.** Cuidar así nunca impone, y lo repone todo si y sólo si lo ganado alcanza. Es lo que más devuelve entre los deberes que no imponen ni hacen ganar a quien confió. Y cuando lo visible no asegura lo que pide, ninguna exigencia que nunca imponga llega a pedirlo. [La exigencia callada](../lean/TEMO_v24/Exigir.lean)

**Lectura.** El deber se mide con lo que sabe quien debe; el derecho a exigir, con lo que ven los demás. Cuando no saben lo mismo, puede haber deber sin derecho. Esto da una razón formal del silencio de la exigencia de Løgstrup: quien confió no sabe cuánto pide. La razón vale para cualquier otra lectura del cuidado cuya cuantía dependa de lo que sólo sabe quien recibe. Løgstrup añade un límite que la TEMO ya tenía: ni las buenas intenciones ni saber mejor lo que conviene al otro dan derecho a adueñarse de su voluntad («Nothing, however, gives someone the right to make themselves the master of another human being's individuality or will»).

## 5. Aceptar y aprovechar

**Modelo.** Antes de confiar, se ofrece una devolución r. Quien recibe la acepta sabiendo lo que ganará, y la acepta si y sólo si no le deja peor. La oferta y la respuesta se ven.

**Resultado.** Lo pactado nunca impone, y llega a r siempre que se acepta, aunque lo ganado no se vea. Una exigencia que use la respuesta nunca impone si y sólo si no pide más de r a quien acepta ni nada a quien rechaza. La respuesta sube lo exigible de cero a lo aceptado. [Aceptar revela](../lean/TEMO_v24/Exigir.lean)

**Lectura.** La aceptación convierte en derecho lo que antes era una exigencia callada, porque revela lo que estaba oculto: que a quien recibe le compensa. Coincide con el principio de fidelidad de T. M. Scanlon. Si alguien lleva a otro, voluntaria e intencionadamente, a esperar que hará algo, sabiendo que el otro quiere esa seguridad, y se cumplen ciertas condiciones de conocimiento mutuo, debe hacerlo salvo que el otro consienta lo contrario. El deber recae en quien llevó a esperar, no en quien esperó. La v0.8 había fijado cuándo callar vale como aceptar, con cuatro condiciones inspiradas en A. John Simmons. [Silencio](../lean/TEMO_v08/Silencio.lean)

**Aprovechar.** El Código Civil regula la gestión de negocios ajenos sin mandato. Según su artículo 1893, el dueño «que aproveche las ventajas» de la gestión «será responsable de las obligaciones contraídas en su interés, e indemnizará al gestor los gastos necesarios y útiles». Usar lo recibido funciona entonces como aceptar.

**Resultado.** Si quien recibe sabe que usarlo le obliga a pagar r, lo usa sólo si le compensa, y el pago nunca le deja peor. Si no lo sabe, lo usa en cuanto gana algo, y el pago le deja peor exactamente cuando gana algo, pero menos que r. Es la primera condición de la v0.8, saber que callar cuenta, aplicada al uso. En el ejemplo de Nozick, nadie había aceptado el turno: sólo se había beneficiado del programa. [Aprovechar sabiendo el precio](../lean/TEMO_v24/Exigir.lean)

## 6. El deber va antes que la confianza

David Hume describe a dos granjeros: «Your corn is ripe to-day; mine will be so to-morrow». A los dos les conviene ayudarse, pero ninguno se fía del otro, y así «both of us lose our harvests for want of mutual confidence and security». Para Hume, las promesas son una invención humana («promises are human inventions, founded on the necessities and interests of society»). [Hume, *Tratado*, 3.2.5.7–8](https://davidhume.org/texts/t/3/2/5)

**Resultado.** Supongamos que quien recibe sólo cumple lo exigible y que lo ganado no se ve. Sin una promesa previa, confiar hace perder lo adelantado, así que nadie confía. Se pierde con ello un cambio que la vía personal aprueba en cuanto lo ganado supera lo adelantado. Con una promesa aceptada antes de confiar, los dos ganan con alguna devolución si y sólo si lo ganado supera lo adelantado en más de una unidad; con cantidades divisibles bastaría que lo superase. Cuidar de quien confió le repone, como mucho, lo adelantado: nunca le hace ganar. [El deber va antes](../lean/TEMO_v24/Dependencia.lean)

**Lectura.** Entre quienes sólo cumplen lo exigible, el deber que hace razonable confiar tiene que existir antes de confiar. Es la tesis de Hume, dentro de este modelo. Da un sentido preciso a la tesis de la [v0.23](TEMO_Tratado_v23.md) de que lo debido va antes. La exigencia callada protege a quien confía, pero no le da motivo para confiar: quien confía así no espera ganar.

## 7. Cumplir o avisar

**Modelo.** Quien depende de otro tenía una alternativa. Si confió, renunció a ella. Quien indujo la dependencia puede cumplir, abandonar sin avisar o avisar. Avisar a tiempo devuelve la alternativa; tarde, no. Se propone una regla de la dependencia: no dejar a quien depende por debajo de su alternativa. Es una premisa normativa, no un teorema.

**Resultado.** Si confió y aún hay tiempo, avisar basta y abandonar sin avisar no. Pasado el plazo, sólo cumplir. Si no confió, ninguna salida le deja peor, y la regla no pide nada. [Cumplir o avisar](../lean/TEMO_v24/Dependencia.lean)

**El Código Civil.** Según el artículo 1888, quien se encarga voluntariamente de un negocio ajeno sin mandato «está obligado a continuar su gestión hasta el término del asunto y sus incidencias, o a requerir al interesado para que le sustituya en la gestión, si se hallase en estado de poder hacerlo por sí». Es cumplir o avisar, y el aviso sólo vale si el interesado aún puede actuar.

**Quién induce.** La regla pone el deber en quien indujo la dependencia. Se aplica a cuatro casos:

- Confianza sin pedir: quien depende es quien confía, y la dependencia la indujo él mismo. La regla no obliga a quien recibe.
- Invitación: quien recibe pidió que le enviaran algo. Debe devolver lo que cubra lo adelantado o retirar la invitación a tiempo.
- Gestión: quien empieza a ocuparse de un asunto ajeno hace que otros no se ocupen. Debe acabar o avisar.
- Encargo: quien confía encarga una tarea, y el otro renuncia por ella a otros trabajos. Aquí quien induce es quien confía: debe mantener el encargo o avisar a tiempo.

**Lectura.** El acto inicial de confianza puede justificar un deber, pero de quien indujo la dependencia. En el encargo obliga a quien confía, no a quien recibe. El principio de fidelidad de Scanlon pide más, cumplir salvo que el otro consienta, y exige más condiciones. La regla de la dependencia se conforma con avisar, pero no necesita promesa.

## 8. La urgencia

El artículo 1893 añade: «La misma obligación le incumbirá cuando la gestión hubiera tenido por objeto evitar algún perjuicio inminente y manifiesto, aunque de ella no resultase provecho alguno». Aquí un acto ajeno obliga al dueño sin que acepte ni aproveche nada. La v0.8 ya había dado un título para actuar sin consentimiento en la urgencia, el consentimiento presunto, que sólo vale cuando ninguna respuesta puede llegar a tiempo. El artículo añade un deber del dueño: reembolsar. [Consentimiento presunto](../lean/TEMO_v08/Urgencia.lean)

**Modelo.** Alguien actúa sin encargo para evitar al dueño una pérdida inminente L. Le cuesta x y sale bien en k de cada n casos. El dueño le reembolsa x, salga bien o no. Frente a que nadie actuara, el dueño gana L − x si sale bien y pierde x si sale mal.

**Resultado.** Con la media de la v0.22, reembolsar no deja peor al dueño según lo que se sabía si y sólo si n·x ≤ k·L. Con la garantía, que mira el peor desenlace, siempre le deja peor. [La urgencia](../lean/TEMO_v24/Dependencia.lean)

**Lectura.** El deber de reembolsar extiende el consentimiento presunto de la v0.8 al pago, y sólo no impone si se juzga con la media. La condición n·x ≤ k·L la añade el modelo; el artículo no la fija. La [v0.13](TEMO_Tratado_v13.md#5-consentimiento-real) no admite como consentimiento lo que cada cual aceptaría antes de saber qué le toca, pero allí se podía preguntar. Aquí no se puede, y la aceptación no puede revelar nada.

## 9. Enumeraciones

`TEMO_pruebas_v24.py` repite los resultados por enumeración, con la biblioteca estándar de Python y fracciones exactas. [Enumeraciones](TEMO_pruebas_v24.py)

- En 255 pares de caso y devolución, ninguna devolución domina a otra y todas suman lo mismo. La vía personal aprueba 75, exactamente las que cubren lo adelantado sin pasar de lo ganado.
- En especie, 81 de 1.296 exigencias no imponen: todas las que no piden nada. Con el dinero a la vista, 1.944 de 20.736, entre ellas pedir lo adelantado.
- Cuidar repone todo en 28 de 49 casos. En especie, en 36 pide algo que ninguna exigencia sin imponer puede pedir.
- De 405 exigencias que usan la respuesta, 90 no imponen: las que no piden más de lo aceptado a quien acepta ni nada a quien rechaza.
- Sin saber el precio, aprovechar impone en 10 de 54 casos; sabiéndolo, en ninguno.
- En 40 casos, sin promesa nadie confía. En 25 se pierde un cambio que la vía personal aprueba, y en 20 una promesa previa haría ganar a los dos.
- En 72 casos de dependencia, con tiempo basta avisar, sin tiempo sólo cumplir y, sin dependencia, ninguna salida deja peor.
- De 504 casos de urgencia, reembolsar no deja peor según lo que se sabía en 192. En 88 de ellos puede salir mal y dejar peor después.

## 10. Qué cambia en la TEMO

**La pregunta de la revisión.** Se responde con un alcance fijado. Un acto de confianza inicial no basta para que quien confía pueda exigir nada cuando lo ganado no se ve. Puede fundar un deber callado de quien recibe, si se acepta una premisa como la de Løgstrup. Lo vuelven exigible la aceptación o el uso sabiendo el precio. Y obliga a quien, con su acto, indujo la dependencia, que puede ser quien confía.

**La v0.7 y la v0.21.** La premisa de respeto a la confianza de la v0.7 pide un acceso voluntario, y la v0.24 da una razón: sin un acto de quien recibe, lo que pide la lealtad no puede exigirse sin riesgo de imponer. La compensación de la v0.21 sale de una promesa, que es una aceptación previa.

**Lo que queda abierto.** Si la autonomía basta para prohibir que se exija lo adelantado cuando lo recibido está a la vista. Qué pide cuidar, más allá de reponer. Si obliga una dependencia que quien la induce no conocía ni debía conocer. Y con qué regla se juzga lo que se sabía en la urgencia.

## 11. Supuestos nuevos

Siguen vigentes el registro de la [v0.9](TEMO_Tratado_v09.md#7-registro-de-supuestos) y las filas que añadieron la [v0.10](TEMO_Tratado_v10.md#9-supuestos-nuevos), la [v0.11](TEMO_Tratado_v11.md#7-supuestos-nuevos), la [v0.12](TEMO_Tratado_v12.md#8-supuestos-nuevos), la [v0.13](TEMO_Tratado_v13.md#7-supuestos-nuevos), la [v0.14](TEMO_Tratado_v14.md#8-supuestos-nuevos), la [v0.15](TEMO_Tratado_v15.md#7-supuestos-nuevos), la [v0.16](TEMO_Tratado_v16.md#8-supuestos-nuevos), la [v0.17](TEMO_Tratado_v17.md#11-supuestos-nuevos), la [v0.18](TEMO_Tratado_v18.md#11-supuestos-nuevos), la [v0.19](TEMO_Tratado_v19.md#10-supuestos-nuevos), la [v0.20](TEMO_Tratado_v20.md#10-supuestos-nuevos), la [v0.21](TEMO_Tratado_v21.md#10-supuestos-nuevos), la [v0.22](TEMO_Tratado_v22.md#9-supuestos-nuevos) y la [v0.23](TEMO_Tratado_v23.md#9-supuestos-nuevos). Se añaden estas filas.

| Supuesto | Clase | Origen | Al retirarlo o variarlo |
|---|---|---|---|
| Confiar es adelantar x; recibir, ganar v; devolver, traspasar r; todo se mide frente a no haber confiado | Elección de representación | [v0.24](../lean/TEMO_v24/Reglas.lean) | Como la devolución es un traspaso, la suma y no desperdiciar no la distinguen. Si devolver costara y diera cantidades distintas, la suma sí la distinguiría; no se formaliza. [`las_reglas_no_ven_la_devolucion`](../lean/TEMO_v24/Reglas.lean) |
| Impone la exigencia que deja a quien recibe peor que si no le hubieran confiado nada | Criterio propuesto, de bienestar | [v0.24](../lean/TEMO_v24/Exigir.lean) | Con la autonomía como criterio, exigir lo adelantado en el juego del dinero también impone, aunque no deje peor. [`en_especie_y_en_dinero`](../lean/TEMO_v24/Exigir.lean) |
| Lo exigible se calcula con lo que se ve, y lo ganado puede no verse | Supuesto descriptivo | [v0.24](../lean/TEMO_v24/Exigir.lean) | Si lo ganado se viera, lo exigible sin imponer llegaría a lo ganado, y el deber de cuidar sería exigible. [`exigir_lo_que_se_ve`](../lean/TEMO_v24/Exigir.lean) |
| Cuidar de quien confió es devolverle lo adelantado hasta donde alcance lo ganado | Elección de representación: lectura mínima de Løgstrup | [v0.24](../lean/TEMO_v24/Exigir.lean) | Cualquier otra cuantía que dependa de lo que sólo sabe quien recibe queda igual de callada: lo exigible sin imponer no pasa de lo que asegura lo visible. [`la_exigencia_callada`](../lean/TEMO_v24/Exigir.lean) |
| Quien acepta, acepta sabiendo lo que ganará y sólo si no le deja peor | Supuesto descriptivo idealizado | [v0.24](../lean/TEMO_v24/Exigir.lean) | Si acepta o usa sin saber el precio, el pago le deja peor cuando gana algo, pero menos que el precio. [`aprovechar_sabiendo_el_precio`](../lean/TEMO_v24/Exigir.lean) |
| Quien recibe sólo cumple lo exigible | Supuesto descriptivo sobre la conducta | [v0.24](../lean/TEMO_v24/Dependencia.lean) | Si cumple la exigencia callada, confiar no hace perder, pero tampoco ganar. [`el_deber_va_antes`](../lean/TEMO_v24/Dependencia.lean) |
| Regla de la dependencia: no dejar a quien depende por debajo de su alternativa | Premisa normativa propuesta | [v0.24](../lean/TEMO_v24/Dependencia.lean) | Sin dependencia no pide nada. Con la fidelidad de Scanlon, avisar no basta. [`cumplir_o_avisar`](../lean/TEMO_v24/Dependencia.lean) |
| En la urgencia, el dueño reembolsa si eso no le deja peor según lo que se sabía, juzgado con la media | Hipótesis alternativa, inspirada en el artículo 1893 del Código Civil | [v0.24](../lean/TEMO_v24/Dependencia.lean) | Con la garantía, reembolsar siempre deja peor. [`la_urgencia_segun_lo_sabido`](../lean/TEMO_v24/Dependencia.lean) |
| Un acto de confianza inicial puede justificar un deber moral | Pregunta de la revisión | [v0.24](TEMO_Tratado_v24.md) | No basta para exigir si lo ganado no se ve. Puede fundar un deber callado; lo vuelve exigible la aceptación, y obliga a quien indujo la dependencia. [`la_exigencia_callada`](../lean/TEMO_v24/Exigir.lean) · [`cumplir_o_avisar`](../lean/TEMO_v24/Dependencia.lean) |

## 12. Interlocutores

| Resultado de la TEMO | Interlocutor | Relación |
|---|---|---|
| Las reglas no ven la devolución; el deber va antes (v0.24) | Berg, Dickhaut y McCabe 1995 | Su juego de la confianza da el modelo. La v0.24 no estudia qué hacen las personas, sino qué puede exigirse y qué reglas lo distinguen. |
| Qué puede exigirse (v0.24) | Nozick 1974 | Objeta al principio del juego limpio que permitiría ponernos en deuda con sólo darnos beneficios. La v0.24 le da la razón cuando lo ganado no se ve; cuando está a la vista, la objeción descansa en la autonomía. |
| La exigencia callada (v0.24) | Løgstrup 1956 | Sostiene que la confianza crea una exigencia callada, cuyo contenido decide quien la recibe. La v0.24 da una razón formal de su silencio: quien confía no sabe cuánto pide. |
| Aceptar revela; cumplir o avisar (v0.24) | Scanlon 1998 | Su principio de fidelidad pone el deber en quien lleva a otro a esperar algo. La v0.24 coincide en quién soporta el deber y separa dos alcances: cumplir, por fidelidad, o avisar, por dependencia. |
| El deber va antes (v0.24) | Hume 1739–1740 | Los granjeros pierden sus cosechas por falta de confianza, y la promesa es una invención que la hace posible. La v0.24 lo recoge en un modelo con quien sólo cumple lo exigible. |
| Aprovechar, cumplir o avisar, urgencia (v0.24) | Código Civil, artículos 1888–1893 | La gestión sin mandato obliga a quien la empieza a seguir o avisar, y al dueño sólo si ratifica (artículo 1892), aprovecha o hubo urgencia. Son los caminos que examina la v0.24. |

## 13. Balance

La aportación principal es separar el deber de la exigencia en la confianza. El deber se mide con lo que sabe quien debe; la exigencia, con lo que ven los demás. Por eso confiar no basta para exigir cuando lo ganado no se ve, aunque pueda fundar un deber callado. La aceptación cierra la distancia, porque revela lo oculto, y el uso sólo la cierra si se sabía el precio. Las reglas de la v0.22 no ayudan, porque devolver es un traspaso. Entre quienes sólo cumplen lo exigible, el deber tiene que preceder a la confianza, como en Hume. Y el acto que induce a depender obliga a su autor a cumplir o avisar, también cuando su autor es quien confía.

Siguen abiertos el peso propio de la autonomía, el contenido del cuidado, la dependencia inducida sin saberlo, la regla para juzgar la urgencia y los puntos pendientes de las versiones anteriores.

## Fuentes

- Berg, J., Dickhaut, J. y McCabe, K. (1995). «Trust, Reciprocity, and Social History». *Games and Economic Behavior* 10: 122–142. [DOI 10.1006/game.1995.1027](https://doi.org/10.1006/game.1995.1027)
- Código Civil, artículos 1888–1894. [Texto consolidado en el BOE](https://www.boe.es/buscar/act.php?id=BOE-A-1889-4763#art1888)
- Hume, D. (1739–1740). *A Treatise of Human Nature*, libro 3, parte 2, sección 5, párrafos 7–8. [davidhume.org](https://davidhume.org/texts/t/3/2/5)
- Løgstrup, K. E. (2020 [1956]). *The Ethical Demand*. Trad. de B. Rabjerg y R. Stern. Oxford University Press, capítulo 1, secciones 1–4.
- Nozick, R. (1974). *Anarchy, State, and Utopia*. Nueva York: Basic Books, 90–95. Citado a través de la *Stanford Encyclopedia of Philosophy*, [«Political Obligation»](https://plato.stanford.edu/entries/political-obligation/), sección 4.2.
- Scanlon, T. M. (1998). *What We Owe to Each Other*. Harvard University Press, 304. Citado a través de la *Stanford Encyclopedia of Philosophy*, [«Promises»](https://plato.stanford.edu/entries/promises/), sección 3.1.
