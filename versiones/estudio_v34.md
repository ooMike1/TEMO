# Estudio v0.34 · ¿Hasta dónde llega el núcleo lógico?

¿Qué demuestra realmente el núcleo lógico de la v0.33 y qué se añade al cruzarlo con el anonimato y con «deber implica poder»? **La v0.33 sólo probó que nadie está obligado a obedecer un título que choca, no que el otro tenga prohibido forzarlo: pasar de no deber obedecer a la prohibición de someter (N3) exige una premisa puente. Al añadir el anonimato —que cambiar los nombres no cambie el juicio— cae el privilegio de un solo tirano, pero también toda precedencia anónima en un empate simétrico, y sigue haciendo falta una premisa de contenido para descartar rasgos arbitrarios. Al introducir mundos posibles, «deber implica poder» separa al ser incapaz del agente moral, pero admite dilemas sin aglomeración; la realizabilidad conjunta entre varias personas cierra la brecha que la v0.33 dejaba abierta cuando dos personas reciben mandatos que no caben a la vez en el mundo. Aun con todo este núcleo ampliado, la moral vacía sigue cumpliendo todas las condiciones lógicas: la lógica recorta mandatos, pero no produce por sí sola ningún deber.** [Demostraciones en Lean](../lean/Estudio_v34.lean)

La [v0.33](estudio_v33.md) se conserva íntegra.

## 1. El problema

La [v0.33](estudio_v33.md) separó un núcleo lógico sobre los límites de la autoridad y dejó abiertas tres cuestiones: si se añade que deber implica poder, si una moral objetiva admite dilemas y qué precedencia resuelve los choques cuando no hay medida común.

Al examinar de cerca las demostraciones de la v0.33 aparece además un cuarto punto, interno al núcleo mismo:

- En [Autoridad.lean](../lean/Estudio_v33/Autoridad.lean), probar que un título enfrentado no da autoridad por sí solo significa que el destinatario **no queda obligado a obedecer**.
- La primera frase de la N3 dice más que eso: dice que el otro **no puede someterlo** por sus propios fines, es decir, tiene el deber de no forzarlo.
- La [v0.4](estudio_v04.md#13-cuatro-posiciones-jurídicas) ya había advertido, con Hohfeld, que no tener deber de obedecer (libertad) no equivale a que otro tenga deber de abstenerse (pretensión).
- La [v0.7](estudio_v07.md) había formalizado el anonimato (cambiar nombres sin cambiar hechos no cambia el juicio), pero la v0.33 no lo cruzó con la coherencia de la autoridad.
- La coherencia de la v0.33 sólo miraba los mandatos dirigidos a una misma persona, no si los deberes de varias personas caben a la vez en el mismo mundo.

Esta versión pone a prueba el núcleo de la v0.33 en esos tres frentes y delimita qué puede fijar la lógica sola.

## 2. No deber obedecer no prohíbe forzar

**Modelo.** Una moral se desdobla en dos relaciones: lo que cada persona debe hacer ante los títulos (`obedece`) y los casos en que alguien tiene el deber de no forzar a otro (`debeNoForzar`). Tener permiso o libertad de hacer algo es no tener el deber de hacer lo contrario, como en Hohfeld. La premisa puente dice: si una persona no tiene el deber de hacer algo, nadie tiene permiso de forzarla a hacerlo (`NoForzarSinDeber`).

**Resultado.**

- La moral vacía, que no manda nada a nadie, es coherente según la v0.33, no da autoridad por sí solo a ningún título no vacío y permite cualquier acto a cualquiera, incluido forzar.
- En el caso del pan de la v0.33, que Carla no deba obedecer ni a Ana ni a Bruno es compatible tanto con que ambos tengan permiso de forzarla (estado de naturaleza) como con que ambos tengan prohibido forzarla (N3).
- Con la premisa puente «no forzar a quien no debe», si la obligación de obedecer sólo nace de títulos sin oposición, en todo choque nadie debe obedecer y nadie puede forzar.
- Cuando sí hay deber de obedecer, la premisa puente no decide por sí sola si el titular tiene permiso de usar la fuerza para cobrarlo.

[No forzar](../lean/Estudio_v34/NoForzar.lean)

**Lectura.** El resultado corrige una lectura demasiado fuerte de la v0.33. La contradicción de los títulos enfrentados sólo establece la primera mitad de la N3: los propios fines de otro (o su fuerza, su necesidad o su saber) no crean en ti un deber de obedecer. Eso deja abierto el estado de naturaleza que describió Hobbes: sin deberes correlativos, cada cual es libre de intentar imponerse.

La distinción es la de Hohfeld (explicada por Wenar): «*A* has a privilege to φ *if and only if* *A* has no duty not to φ». Que Ana carezca de pretensión sobre Carla da a Carla libertad de desobedecer, no una pretensión frente a la fuerza de Ana. Para pasar de ahí a la prohibición de someter (la segunda mitad de la N3) hace falta una premisa puente: que sin deber previo está prohibido forzar. Además, como ya probó la [v0.4](estudio_v04.md#13-cuatro-posiciones-jurídicas), incluso cuando existe un deber de obedecer, esa premisa puente no concede sin más permiso de coacción.

## 3. Simetría de nombres y límites de la precedencia

**Modelo.** Un renombrado permuta las personas y, de modo compatible con «contraria», los actos. Una regla de autoridad es anónima si renombrar personas y actos en los títulos renombra igual los deberes. Una regla de precedencia es anónima si renombrar personas y actos en los títulos renombra igual quién va antes que quién. Una situación es simétrica para un par de aspirantes si existe un renombrado que deja igual los títulos e intercambia sus papeles.

**Resultado.**

- En cualquier situación simétrica que deja fija a la persona obligada y cambia un acto por su contrario, ninguna regla a la vez anónima y coherente puede mandar ese acto ni su contrario.
- Si una simetría intercambia a dos personas, ninguna precedencia a la vez anónima y asimétrica puede poner a una por delante de la otra; en un choque simétrico, ninguna prevalece.
- En el caso del pan de la v0.33, ninguna regla anónima y coherente puede consagrar el privilegio de Ana ni el de Bruno: el tirano único de la v0.33 cae al exigir anonimato.
- Un hecho asimétrico —como el orden temporal de los acuerdos— define una precedencia anónima y asimétrica: desempata cuando los instantes difieren y se abstiene cuando coinciden.
- Sin embargo, la misma regla anónima y coherente aplicada a un rasgo arbitrario (por ejemplo, un número asignado sin relación con el bienestar) manda dar el pan a quien menos hambre tiene.

[Simetría y precedencia](../lean/Estudio_v34/Simetria.lean)

**Lectura.** El cruce de la [v0.7](estudio_v07.md) con la [v0.33](estudio_v33.md) cambia el mapa del privilegio. La v0.4 y la v0.7 habían mostrado que el anonimato solo no descarta el egoísmo como razón propia. La v0.33 había mostrado que la coherencia sola descarta el egoísmo con autoridad de todos, pero no el privilegio de un solo tirano. Juntas, coherencia y anonimato descartan también al tirano único por nombre propio.

A la vez, el mismo teorema fija un límite duro a una pregunta abierta de la v0.33: ninguna precedencia anónima puede resolver un choque del todo simétrico (dos necesidades iguales, dos acuerdos simultáneos). Ante un empate simétrico, una moral coherente y anónima sólo puede abstenerse de mandar o apoyarse en un hecho externo que rompa la simetría (un orden previo, un turno o un sorteo).

Y el último resultado impide exagerar el alcance del anonimato: excluir privilegios por nombre no equivale a la imparcialidad sustantiva (N2). Una regla anónima puede seguir discriminando por cualquier rasgo asimétrico irrelevante. Para que cuente el sufrimiento y no un rasgo caprichoso siguen haciendo falta N1 y N2 como propuestas.

## 4. Deber implica poder, dilemas y choques entre varias personas

**Modelo.** Se introduce un conjunto de mundos posibles y una relación que dice qué actos cumple cada persona en cada mundo. Una persona puede hacer un acto si lo cumple en algún mundo. Se distinguen cuatro condiciones, de menor a mayor fuerza:

- **Deber implica poder:** todo acto debido puede cumplirse en algún mundo posible.
- **Aglomeración individual:** cualesquiera dos deberes de una misma persona pueden cumplirse a la vez en algún mundo.
- **Coherencia (v0.33):** ninguna persona recibe dos mandatos contrarios.
- **Realizabilidad conjunta (composibilidad):** existe un mismo mundo posible en el que todas las personas cumplen a la vez todos sus deberes.

Se analizan tres escenarios: un acto imposible para un ser incapaz, el pan de Carla y un puente estrecho donde sólo cabe una persona a la vez (tres mundos: nadie cruza, cruza sólo Ana o cruza sólo Bruno).

**Resultado.**

- La realizabilidad conjunta implica «deber implica poder» y la aglomeración individual. Si los actos contrarios nunca se cumplen en el mismo mundo, la aglomeración individual implica la coherencia de la v0.33.
- Bajo «deber implica poder», quien no puede realizar un acto en ningún mundo no puede tener el deber de hacerlo. Sin esa condición, una moral coherente de la v0.33 puede imponer deberes imposibles.
- En el pan de Carla, mandar a la vez darlo a Ana y darlo a Bruno cumple «deber implica poder» (Carla puede cumplir cada mandato por separado), pero falla la aglomeración, la coherencia de la v0.33 y la realizabilidad conjunta. Con aglomeración, un primer acuerdo válido impide que un segundo acuerdo contrario obligue a Carla.
- En el puente estrecho, mandar cruzar a Ana y cruzar a Bruno cumple la coherencia de la v0.33, «deber implica poder» y la aglomeración individual, pero **no** es realizable en conjunto.
- En general, un título puede dar autoridad por sí solo en una moral realizable en conjunto si y sólo si existe un mundo donde se cumplen a la vez todos los actos que exige. Si dos titulares exigen actos incompatibles en el mundo —incluso a personas distintas—, ninguna moral realizable en conjunto puede dar autoridad a ese título. En el puente, el título de cruzar a la vez pasa la prueba de la v0.33 y falla la realizabilidad conjunta.

[Poder y choques entre personas](../lean/Estudio_v34/Poder.lean)

**Lectura.** Este bloque resuelve tres cabos sueltos de la v0.33.

Primero, formaliza la tesis que Kant expresó en *Die Religion innerhalb der Grenzen der bloßen Vernunft* (AA VI, 50): «Denn wenn das moralische Gesetz gebietet: wir sollen jetzt bessere Menschen sein, so folgt unumgänglich: wir müssen es auch können» (si la ley moral manda que seamos mejores personas, se sigue inevitablemente que debemos poder serlo). Con ella se demuestra lo que la v0.33 sólo anotó sin prueba: un ser sintiente que no puede cumplir una norma no puede tener ese deber, así que no todo ser sintiente es agente moral.

Segundo, precisa el debate sobre los dilemas morales resumido por McConnell a partir de Bernard Williams (1965) y Ruth Barcan Marcus (1980). «Deber implica poder» por sí solo no elimina los dilemas: hace falta añadir la aglomeración para derivar la coherencia de Kant. Quien admite dilemas conserva «deber implica poder» renunciando a la aglomeración. Con aglomeración, en cambio, se obtiene una segunda derivación de la cláusula de la N4 sobre acuerdos anteriores: el segundo acuerdo incompatible no puede generar deber.

Tercero, saca a la luz un hueco real de la v0.33. Comprobar que nadie recibe dos órdenes opuestas no basta cuando varias personas comparten un mundo con recursos o espacios limitados. Dos personas pueden recibir órdenes individualmente posibles y sin contradicción personal, pero físicamente incompatibles entre sí. Hillel Steiner llamó *compossibility* (composibilidad) a la exigencia de que los derechos y deberes de todos puedan cumplirse a la vez sin interferencia mutua. Adoptarla extiende el núcleo de la v0.33 de los choques sobre una sola persona a los choques sobre un mundo compartido.

## 5. Frontera y consistencia del núcleo ampliado

**Modelo.** Se reúnen las condiciones lógicas ampliadas (coherencia, anonimato, «deber implica poder», aglomeración y realizabilidad conjunta) y se ponen a prueba con dos extremos: la moral vacía y una regla concreta para el puente estrecho basada en el orden de llegada (quien llega estrictamente antes debe cruzar; quien llega después debe esperar; en caso de empate, nadie recibe mandato y ambos tienen prohibido forzar al otro).

**Resultado.**

- Si existe al menos un mundo posible, la moral vacía cumple a la vez coherencia, «deber implica poder», aglomeración, realizabilidad conjunta y anonimato.
- La regla de llegada al puente, junto con la premisa puente «no forzar sin deber», es realizable en conjunto para todo perfil de tiempos, anónima ante el intercambio de personas, coordina el paso cuando los tiempos difieren y se abstiene prohibiendo forzar en los empates.

[Núcleo ampliado](../lean/Estudio_v34/Nucleo.lean)

**Lectura.** Las dos partes fijan la frontera exacta de lo que da la lógica. Por un lado, incluso el núcleo lógico ampliado es satisfecho por la moral vacía: ninguna condición de coherencia, simetría o realizabilidad crea deberes positivos ni prohíbe forzar a nadie. La lógica opera como filtro, no como fuente de contenido. Por otro lado, el núcleo ampliado junto con la premisa puente es consistente y admite reglas no vacías que coordinan acciones entre varias personas.

## 6. Enumeraciones

`pruebas_v34.py` repite los resultados por enumeración, con la biblioteca estándar de Python. [Enumeraciones](pruebas_v34.py)

- **No forzar.** Sin obligación de obedecer sobre el pan hay 16 combinaciones coherentes de prohibiciones de forzar: en 4 ambos tienen permiso de forzar (estado de naturaleza) y en 4 ambos lo tienen prohibido (N3). De 256 títulos entre dos personas y dos actos, 207 presentan choques; con la regla sin oposición y la premisa puente, en todos ellos nadie debe obedecer ni nadie puede forzar. Cuando sí hay deber de obedecer, la premisa puente deja 4 variantes que incluyen tanto permitir como prohibir la fuerza.
- **Simetría y precedencia.** De 256 reglas sobre el pan de Carla, 81 son coherentes y 27 consagran el privilegio de Ana en el choque; 16 son anónimas y sólo 3 son a la vez anónimas y coherentes, y las 3 se abstienen en las situaciones simétricas. Con tiempos de 0 a 2 (9 perfiles), «llegar antes» desempata en los 6 casos sin empate y se abstiene en los 3 empates. De 81 cruces de hambre y rasgo arbitrario, en 9 la regla anónima por rasgo da el pan a quien menos hambre tiene.
- **Deber implica poder y puente.** En el pan, de 4 morales las 4 cumplen «deber implica poder», 3 cumplen aglomeración y exactamente 1 es un dilema que cumple lo primero y falla lo segundo. Ante un acto imposible, 3 morales son coherentes pero sólo 2 cumplen «deber implica poder». En el puente estrecho, de 16 morales, 9 son coherentes y cumplen aglomeración individual, pero sólo 8 son realizables en conjunto: exactamente 1 (mandar cruzar a ambos) pasa la v0.33 y falla en el mundo. De 256 títulos sobre el puente, 49 pasan la coherencia de la v0.33, 40 son realizables en conjunto y 9 chocan entre personas distintas sin contradecir a ninguna por separado.
- **Núcleo ampliado.** La moral vacía pasa todas las condiciones lógicas. En el puente con tiempos de 0 a 3 (16 perfiles), la regla de llegada es realizable en conjunto y anónima en los 16, coordina el paso en los 12 sin empate y se abstiene prohibiendo forzar en los 4 empates.

## 7. Qué cambia en el estudio

**Precisiones sobre el núcleo de la v0.33.** Nada se borra, pero el reparto entre núcleo lógico y propuestas se afina en cuatro puntos:

1. **La N3 se parte en dos mitades.** Del núcleo de la v0.33 sólo se sigue que los fines ajenos (o la fuerza, la necesidad o el saber) **no obligan a obedecer**. Que además esté **prohibido forzar** a quien no debe obedecer requiere la premisa puente «no forzar sin deber» (o una protección de la autonomía propuesta explícitamente).
2. **El anonimato refuerza el núcleo, sin sustituir a la N2.** Al añadir que los nombres no importan, cae el privilegio del tirano único por nombre y queda demostrado que ninguna precedencia anónima puede desempatar un choque simétrico. Sigue fuera la N2 sustantiva, porque el anonimato no descarta rasgos arbitrarios.
3. **La coherencia se refuerza con «deber implica poder» y realizabilidad conjunta.** Con «deber implica poder», que no todo ser sintiente sea agente moral pasa a ser teorema. Con aglomeración se obtiene la coherencia de la v0.33 y se aclara el coste de admitir dilemas. Con realizabilidad conjunta (composibilidad), el núcleo cubre también los choques físicos entre deberes de personas distintas.
4. **La lógica sola admite la moral vacía.** Incluso el núcleo ampliado no genera ningún deber por sí solo: el salto a una moral con contenido (no forzar, respetar acuerdos, considerar el sufrimiento) sigue dependiendo de propuestas explícitas.

**Lo que queda abierto.** Sigue abierto si se adopta la realizabilidad conjunta frente a los dilemas, cómo justificar la premisa puente «no forzar sin deber», cómo tratar los empates simétricos cuando abstenerse resulta costoso, y los problemas sustantivos pendientes (en particular el choque entre libertad propia y «no desperdiciar», las decisiones en grupo sin unanimidad y la responsabilidad ante daños colaterales).

## 8. Supuestos nuevos

Siguen vigentes el registro de la [v0.9](estudio_v09.md#7-registro-de-supuestos) y las filas añadidas de la v0.10 a la [v0.33](estudio_v33.md#9-supuestos-nuevos). Se añaden estas filas.

| Supuesto | Clase | Origen | Al retirarlo o variarlo |
|---|---|---|---|
| Si alguien no tiene deber de hacer algo, nadie tiene permiso de forzarlo a hacerlo (`NoForzarSinDeber`) | Premisa normativa puente | [v0.34](../lean/Estudio_v34/NoForzar.lean) | Sin ella, que los títulos enfrentados no obliguen a obedecer es compatible con el estado de naturaleza donde todos pueden forzar. [`no_obedecer_no_prohibe_forzar`](../lean/Estudio_v34/NoForzar.lean) |
| Anonimato: renombrar personas y actos en los hechos renombra igual los deberes y las precedencias | Condición formal, de la v0.7 | [v0.34](../lean/Estudio_v34/Simetria.lean) | Sin él, el privilegio de un solo tirano es coherente (v0.33). Con él, cae el tirano y ninguna precedencia desempata un choque simétrico, aunque caben rasgos arbitrarios. [`simetria_bloquea_mandato`](../lean/Estudio_v34/Simetria.lean), [`tirano_y_desempate`](../lean/Estudio_v34/Simetria.lean) |
| Deber implica poder: todo acto debido puede cumplirse en algún mundo posible | Condición propuesta, de Kant | [v0.34](../lean/Estudio_v34/Poder.lean) | Sin ella, una moral coherente puede imponer deberes a seres incapaces. Con ella sola siguen cabiendo dilemas. [`jerarquia_del_poder`](../lean/Estudio_v34/Poder.lean), [`dilemas_y_promesas`](../lean/Estudio_v34/Poder.lean) |
| Aglomeración individual: dos deberes de una misma persona pueden cumplirse juntos en algún mundo | Condición de coherencia práctica | [v0.34](../lean/Estudio_v34/Poder.lean) | Retirarla permite dilemas conservando «deber implica poder» (Williams, Marcus); mantenerla implica la coherencia de la v0.33 y bloquea promesas incompatibles. [`jerarquia_del_poder`](../lean/Estudio_v34/Poder.lean), [`dilemas_y_promesas`](../lean/Estudio_v34/Poder.lean) |
| Realizabilidad conjunta (composibilidad): existe un mundo donde todos cumplen a la vez sus deberes | Condición propuesta, de Steiner | [v0.34](../lean/Estudio_v34/Poder.lean) | Sin ella, una moral coherente y con aglomeración individual puede mandar a dos personas acciones físicamente incompatibles, como cruzar a la vez un puente estrecho. [`puente_y_titulos_interpersonales`](../lean/Estudio_v34/Poder.lean) |

## 9. Interlocutores

| Resultado del estudio | Interlocutor | Relación |
|---|---|---|
| No deber obedecer no prohíbe forzar (v0.34) | Hohfeld (vía Wenar 2025); Hobbes, *Leviathan*, cap. 14 | Hohfeld separa libertad (ausencia de deber) de pretensión (deber ajeno correlativo). La v0.34 muestra que la v0.33 sólo dio libertad de desobedecer; pasar a prohibir la fuerza exige una premisa puente para salir del estado de naturaleza de Hobbes. |
| Simetría de nombres y precedencias (v0.34) | v0.4, v0.7 y v0.33 | Cruza el anonimato de la v0.7 con la coherencia de la v0.33: descarta el privilegio de un solo tirano y bloquea el desempate en choques simétricos, pero deja intacta la necesidad de N2 frente a rasgos arbitrarios. |
| Deber implica poder (v0.34) | Kant, *Die Religion innerhalb der Grenzen der bloßen Vernunft*, AA VI 50 | Si la ley moral manda algo, debemos poder hacerlo. La v0.34 prueba que esto excluye deberes para seres incapaces y separa el papel de «deber implica poder» del de la aglomeración. |
| Dilemas y aglomeración (v0.34) | Williams (1965) y Marcus (1980), según McConnell (2022) | Confirma en Lean que «deber implica poder» sin aglomeración admite dilemas, mientras que con aglomeración produce la coherencia de Kant. |
| Choques entre personas distintas (v0.34) | Steiner (1994), según Wenar (2025) | Extiende la coherencia de la v0.33 a la realizabilidad conjunta (*compossibility*) entre varios agentes en un mismo mundo compartido. |

## 10. Balance

La aportación principal es fijar el alcance real del núcleo lógico del estudio y cerrarlo en tres direcciones:

- **Hacia abajo (qué no probó la v0.33):** no deber obedecer un título que choca no prohíbe todavía que el otro te fuerce; la prohibición de someter (N3) necesita una premisa puente, y la lógica sola siempre admite la moral vacía.
- **Hacia los lados (simetría de nombres):** coherencia más anonimato tumban al tirano único y demuestran que ninguna precedencia anónima puede desempatar un choque simétrico, sin bastar todavía para la N2 sustantiva.
- **Hacia el mundo compartido (poder y varias personas):** «deber implica poder» formaliza el límite entre paciente y agente moral, la aglomeración marca la frontera exacta con los dilemas, y la realizabilidad conjunta atrapa los choques entre personas distintas que la v0.33 no veía.

## Fuentes

- Hobbes, T. (1651). *Leviathan*, capítulo 14, «Of the First and Second Naturall Lawes, and of Contracts». [Project Gutenberg, libro 3207](https://www.gutenberg.org/ebooks/3207)
- Kant, I. (1793). *Die Religion innerhalb der Grenzen der bloßen Vernunft*, primer tratado. Akademie-Ausgabe VI, 50. [korpora.org](https://korpora.org/kant/aa06/050.html)
- Kant, I. (1797). *Die Metaphysik der Sitten*, Einleitung. Akademie-Ausgabe VI, 224. [korpora.org](https://korpora.org/kant/aa06/224.html)
- Marcus, R. B. (1980). «Moral Dilemmas and Consistency». *The Journal of Philosophy* 77: 121–136. Citado según McConnell.
- McConnell, T. (2022). «Moral Dilemmas». *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/moral-dilemmas/)
- Steiner, H. (1994). *An Essay on Rights*. Oxford: Blackwell. Citado según Wenar.
- Wenar, L. (2025). «Rights». *Stanford Encyclopedia of Philosophy*, revisión sustantiva del 7 de junio de 2025. [Entrada](https://plato.stanford.edu/entries/rights/)
- Williams, B. (1965). «Ethical Consistency». *Proceedings of the Aristotelian Society*, volumen suplementario 39: 103–124. Citado según McConnell.
