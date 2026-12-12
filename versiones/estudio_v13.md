# Estudio v0.13 · ¿Quién paga la compensación?

¿Quién paga la compensación que, según la v0.12, justifica que la clase impida sumar? **Sólo sirve que pague quien consiente de verdad.** Si quienes pagan no consienten ni quedan compensados, la razón de la reparación necesita la misma premisa que debía fundar, ahora aplicada a lo que pierden ellos. Si se cuenta como consentimiento lo que cada cual aceptaría antes de saber qué le tocará, el mismo criterio puede obligar a arriesgar muertes para evitar daños menores. Lean prueba que ese criterio es compatible con la clase exactamente cuando alguien no acepta nunca ese riesgo. El estudio ya sostiene que aceptar un mal menor para uno mismo no da permiso para imponerlo a otro. Si exige consentimiento real, la v0.12 se mantiene y su alcance queda fijado por lo que la gente decide asegurar. [Demostraciones en Lean](../lean/Estudio_v13.lean)

La [v0.12](estudio_v12.md) se conserva íntegra. Esta versión examina la suposición de la que dependía: que gastar los medios de la compensación no deja a nadie con una pérdida.

## 1. El problema

La v0.12 mostró que la compensación justifica no sumar hasta donde llegan los medios. Supuso que gastar esos medios no deja a nadie con una pérdida. También advirtió que los principios de reparación de la v0.7 no obligan a nadie a pagar la compensación de un daño natural costoso. [Alcance de la reparación](../lean/Estudio_v12/Reparacion.lean)

Hay cuatro maneras de pagar:

- **Imponer el pago.** Un deber obliga a pagar, lo acepten o no quienes pagan.
- **Aceptación supuesta.** Se cobra a todos porque todos lo aceptarían antes de saber a quién le tocará el daño.
- **Consentimiento real.** Pagan quienes lo eligen, por ejemplo mediante un seguro voluntario.
- **Paga quien se beneficia.** La persona salvada compensa a los demás, si lo acepta.

## 2. Si quien paga no queda compensado

**Resultado.** Comparemos los planes por lo que dejan sin compensar. Si se salva a uno y se compensa a los demás con el dinero de k pagadores que no lo aceptan, esos k quedan con una pérdida. Por el resultado de la v0.12 aplicado a esa pérdida, con dos o más pagadores la premisa de compensación no prohíbe que ese plan sea peor que dejar morir al uno. [Alcance de la reparación](../lean/Estudio_v12/Reparacion.lean)

**Lectura.** Para que el plan sea aceptable hace falta otra premisa: que ningún número de pérdidas de los pagadores pese más que una muerte. Es la relevancia de clase de la v0.11, aplicada ahora a lo que pierden quienes pagan. Si cada pagador pierde menos que cada uno de los afectados, esta premisa se sigue de la original y es más débil. Pero sigue siendo del mismo tipo, y la compensación no la funda. [Relevancia monótona](../lean/Estudio_v11/Clase.lean)

Además, con un número fijo de pagadores, la parte de cada uno crece con el número de personas compensadas, como comprueba Python. Por tanto, un deber de pagar impuesto sin consentimiento no funda la clase: sólo desplaza la premisa a otro par de daños. [Enumeración independiente](pruebas_v13.py)

## 3. Lo que todos aceptarían antes de saber qué les toca

**Modelo.** Una población grande va a sufrir una desgracia. Con la política A, una persona al azar morirá y otras m se librarán de un daño menor. Con la B, se salvará esa persona y m personas al azar sufrirán el daño menor. Antes de saber qué le tocará, cada persona compara su pequeño riesgo de morir con A y su riesgo mayor de sufrir el daño menor con B. Si prefiere A con un número, también la prefiere con uno mayor, porque con B crece su riesgo del daño menor. El *Pareto antes del daño* dice que, si todas las actitudes presentes en la población prefieren A, la carga de B es peor. Es el mismo criterio que justificaría cobrar un seguro a todos porque todos lo aceptarían. [Riesgo](../lean/Estudio_v13/Riesgo.lean)

**Resultado.** Supongamos clases separadas, como en la v0.11, y un número finito de actitudes ante el riesgo. Entonces hay un régimen que cumple el número, la gravedad, la transitividad, la relevancia de clase y el Pareto antes del daño exactamente cuando alguna actitud presente no prefiere nunca A. Si cada actitud prefiere A a partir de algún número, todas la prefieren a partir del mayor de ellos, y entonces el Pareto antes del daño choca con la relevancia de clase. [Pareto antes del daño y clase](../lean/Estudio_v13/Riesgo.lean)

**Resultado.** Describamos cada actitud por un umbral: cuántas veces pesa para ella morir frente al daño menor. Todas prefieren A exactamente cuando ninguna carece de umbral y el número supera el mayor umbral. La persona más reacia fija el número a partir del cual el criterio obliga a sumar. [La más reacia fija el número](../lean/Estudio_v13/Riesgo.lean)

Python comprueba en 39.780 combinaciones que, si cada persona valora los riesgos con su propia escala, prefiere A exactamente cuando el número supera su umbral, sea cual sea el tamaño de la población. En 119 poblaciones con hasta tres actitudes comprueba cuándo hay unanimidad. Comprueba también que el régimen que decide primero la clase cumple el criterio exactamente cuando alguna actitud no tiene umbral.

**Lectura.** El criterio no compara a unas personas con otras. Cada persona aporta su propia escala entre morir y sufrir el daño menor, y con ella el criterio obtiene la tasa de cambio que el estudio se negó a imponer desde fuera. Mucha gente acepta pequeños riesgos de morir a cambio de ventajas menores, por ejemplo al conducir. Si todas las actitudes presentes lo hacen, el criterio obliga a sumar a partir de cierto número. En cambio, si una sola persona no acepta nunca ese riesgo, el criterio no se pronuncia.

## 4. Víctimas conocidas y desconocidas

**Ejemplo.** Retomemos los cuatro daños de la v0.11, con el dolor intenso pasajero como daño menor. Supongamos que en la población hay dos actitudes, con umbrales 10 y 1000. Si nadie sabe a quién le tocará morir, todos prefieren A exactamente a partir de 1.001 dolores intensos, y no existe ningún régimen con las cinco premisas. Si se sabe quién morirá, esa persona nunca prefiere la política que la deja morir: su actitud no tiene umbral. Entonces el criterio no se pronuncia y la clase vuelve a ser posible. [El ejemplo del riesgo](../lean/Estudio_v13/Ejemplo.lean)

**Lectura.** Con el Pareto antes del daño, la misma elección entre una muerte y muchos daños menores recibe respuestas distintas según se sepa o no quién va a morir. Es la conocida diferencia entre víctimas identificadas y víctimas estadísticas. Quien adopte el criterio tiene que aceptarla.

## 5. Consentimiento real

**Propuesta.** Sólo deja de ser una pérdida lo que quien paga ha elegido pagar. Una prima de seguro elegida no es una pérdida impuesta, aunque quien la paga no llegue nunca a cobrar. Lo que cada cual aceptaría antes de saber qué le toca no cuenta como consentimiento.

El estudio ya tiene razones para esta propuesta. La [v0.6](../lean/Estudio_v06/Justicia.lean) mostró que una carga total menor no da permiso para imponerla a quien la rechaza. Mostró también que estar dispuesto a asumir uno mismo un mal menor no da ese permiso sobre otro. El [consentimiento presunto](../lean/Estudio_v08/Urgencia.lean) de la v0.8 sólo vale cuando ninguna respuesta puede llegar a tiempo, y desaparece si se puede preguntar. A quien va a pagar un seguro o a correr un riesgo se le puede preguntar.

**Consecuencia.** Con consentimiento real se cumple la suposición de la v0.12: gastar esos medios no deja a nadie con una pérdida. La v0.12 se mantiene, con un alcance fijado por el fondo de quienes consienten y por lo que cuesta compensar. Ocurre lo mismo si la persona salvada acepta compensar a los demás. Pero quien rescata no puede contar con esa aceptación antes de tenerla.

## 6. Lo que gana y lo que no

**Lo que gana.** Responde a la pregunta que dejó abierta la v0.12 y examina el deber de compensar los daños naturales que aquélla registró como candidato. Impuesto sin consentimiento, ese deber desplaza la premisa de clase a los pagadores. Justificado por la aceptación supuesta, arrastra el Pareto antes del daño, que choca con la clase salvo que alguien rechace siempre el riesgo. Así, el estudio conserva la clase de un modo coherente con lo que ya sostenía sobre imponer un mal menor.

**Lo que no gana.**

- *El alcance depende de lo que la gente decide asegurar.* Fuera de los seguros elegidos, la compensación no funda la clase y vuelve la elección de la v0.10.
- *A quien no está asegurado no se le puede compensar.* Si los muchos no tienen seguro, la compensación no impide sumar.
- *Rechaza un criterio con mucho atractivo.* Si todos prefieren una política antes de saber qué les tocará, cuesta decir que la otra es mejor. El estudio rechaza el criterio cuando sirve para imponer un riesgo a quien puede responder.
- *Queda una tercera salida.* Consiste en aceptar el juicio previo sólo cuando lo que se arriesga admite compensación. Es compatible con la clase, porque nunca obliga a arriesgar una muerte. Pero es una premisa nueva, que restringe el criterio justo donde choca con la clase.

## 7. Supuestos nuevos

El registro de la [v0.9](estudio_v09.md#7-registro-de-supuestos) y las filas de la [v0.10](estudio_v10.md#9-supuestos-nuevos), la [v0.11](estudio_v11.md#7-supuestos-nuevos) y la [v0.12](estudio_v12.md#8-supuestos-nuevos) siguen vigentes. Se añaden estas filas.

| Supuesto | Clase | Origen | Al retirarlo o variarlo |
|---|---|---|---|
| Los planes se comparan por lo que dejan sin compensar | Elección de representación | [v0.13](estudio_v13.md) | Con dos o más pagadores sin compensar, la premisa de compensación no protege el plan de compensar. [`alcance_de_la_reparacion`](../lean/Estudio_v12/Reparacion.lean) |
| Pareto antes del daño: si todas las actitudes presentes prefieren una política, la carga de la otra es peor | Premisa examinada | [v0.13](../lean/Estudio_v13/Riesgo.lean) | Con clases separadas y un número finito de actitudes, es compatible con la relevancia de clase exactamente cuando alguna actitud no acepta nunca el riesgo. [`pareto_ex_ante_y_clase`](../lean/Estudio_v13/Riesgo.lean) |
| Quien prefiere salvar a los m también lo prefiere cuando son más | Supuesto descriptivo | [v0.13](../lean/Estudio_v13/Riesgo.lean) | La prueba lo usa para que todas las actitudes coincidan a partir del mayor de sus números. [`unanimidad_finita`](../lean/Estudio_v13/Riesgo.lean) |
| Hay un número finito de actitudes ante el riesgo | Elección de representación | [v0.13](../lean/Estudio_v13/Riesgo.lean) | Con infinitas actitudes de umbral creciente no habría un número común, aunque nadie rechazara siempre el riesgo. [`unanimidad_finita`](../lean/Estudio_v13/Riesgo.lean) |
| Cada actitud tiene un umbral: para ella, morir pesa como T veces el daño menor | Supuesto descriptivo del ejemplo | [v0.13](../lean/Estudio_v13/Riesgo.lean) | La persona más reacia fija el número a partir del cual el criterio obliga a sumar. [`la_mas_reacia_fija_el_numero`](../lean/Estudio_v13/Riesgo.lean) |
| Quien sabe que morirá nunca prefiere la política que lo deja morir | Supuesto descriptivo | [v0.13](../lean/Estudio_v13/Ejemplo.lean) | Con una víctima conocida, el criterio no se pronuncia. [`el_ejemplo_del_riesgo`](../lean/Estudio_v13/Ejemplo.lean) |
| Consentimiento real: sólo deja de ser una pérdida lo que quien paga eligió pagar | Premisa normativa propuesta | [v0.13](estudio_v13.md) | Con ella se cumple la suposición de la v0.12, con el fondo de quienes consienten. [`alcance_de_la_reparacion`](../lean/Estudio_v12/Reparacion.lean) |
| Hay un deber de compensar los daños naturales | Premisa candidata de la v0.12, examinada | [v0.12](estudio_v12.md) | Impuesto sin consentimiento, desplaza la premisa de clase a los pagadores. [`relevancia_monotona`](../lean/Estudio_v11/Clase.lean) |
| El juicio previo sólo vale cuando lo que se arriesga admite compensación | Hipótesis alternativa | [v0.13](estudio_v13.md) | — |

## 8. Interlocutores

| Resultado del estudio | Interlocutor | Relación |
|---|---|---|
| La más reacia fija el número (v0.13) | Harsanyi 1955 | Harsanyi muestra que, si cada persona y el juicio social valoran los riesgos según la utilidad esperada y el juicio social respeta la unanimidad, éste es una suma ponderada de las utilidades individuales. La v0.13 obtiene un efecto parecido sin escalas comunes: la persona más reacia fija el número a partir del cual hay que sumar. |
| Pareto antes del daño y clase (v0.13) | Frick 2015 | Frick propone justificar las políticas de riesgo ante cada persona según lo que puede esperar de ellas antes del daño. Un criterio así da por buena la política que todos prefieren de antemano. La v0.13 muestra que esa unanimidad choca con la clase salvo que alguien rechace siempre el riesgo. |
| Consentimiento real (v0.13) | Fleurbaey y Voorhoeve 2013 | Rechazan el Pareto antes del daño en ciertos casos, porque choca con decidir como se decidiría con toda la información. El estudio lo rechaza cuando sirve para imponer un riesgo a quien puede responder. |

## 9. Balance

La aportación principal consiste en fijar quién puede pagar la compensación sin deshacer la v0.12. Si paga quien no consiente, la premisa de clase se desplaza a los pagadores. Si se cuenta como consentimiento lo que todos aceptarían antes del daño, el criterio choca con la clase salvo que alguien rechace siempre el riesgo de morir. Además, la respuesta cambia según se sepa o no quién morirá. Si sólo cuenta el consentimiento real, la v0.12 se mantiene, con un alcance fijado por lo que la gente decide asegurar. Esta salida es coherente con lo que el estudio ya sostenía: aceptar un mal menor para uno mismo no da permiso para imponerlo a otro.

Quedan abiertos el peso de la muerte, las cargas mixtas y el caso de quienes no están asegurados. También siguen abiertos los puntos pendientes de las versiones anteriores.

## Fuentes

- Harsanyi, J. C. (1955). «Cardinal Welfare, Individualistic Ethics, and Interpersonal Comparisons of Utility». *Journal of Political Economy* 63 (4): 309–321. [Ficha](https://econpapers.repec.org/RePEc:ucp:jpolec:v:63:y:1955:p:309)
- Frick, J. (2015). «Contractualism and Social Risk». *Philosophy & Public Affairs* 43 (3): 175–223. [Ficha](https://stafforini.com/works/frick-2015-contractualism-social-risk/)
- Fleurbaey, M. y Voorhoeve, A. (2013). «Decide as You Would with Full Information! An Argument against Ex Ante Pareto». En Eyal, Hurst, Norheim y Wikler (eds.), *Inequalities in Health: Concepts, Measures, and Ethics*. Oxford: Oxford University Press, 113–128. [Repositorio de la LSE](https://researchonline.lse.ac.uk/id/eprint/49857)
