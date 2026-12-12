# TEMO v0.38 · Daño, reparación, previsibilidad y responsabilidad

¿Puede medirse todo daño por su coste de reparación a precio de mercado, sumando el daño moral y una muerte de coste tendiente a infinito, y modularse la responsabilidad según la previsibilidad y la intención? **Sólo en parte, y únicamente si se separan dos planos distintos en la frontera entre lo objetivo y lo subjetivo. Medir por reparación a precio de mercado aporta objetividad en bienes materiales sustituibles, pero falla si omite el daño moral —que además no se repara sólo con dinero, sin reconocimiento—, si valora daños corporales según ingresos de mercado (contra N2) o si pone un precio finito a la muerte (que bastantes daños leves superan, v0.15). Con «deber implica poder» (v0.34), una muerte irreparable no impone el deber imposible de devolver la vida, pero sí permite exigir mitigación y reconocimiento. Además, mezclar el daño efectivo (objetivo) con el principio de control y previsibilidad (subjetivo-práctico) produce la paradoja de la suerte moral (Nagel, Williams): ninguna vara única cumple ambos a la vez; desdoblar *culpa* y *deber de reparar* la resuelve. Por último, la estructura causal distingue usar un daño como medio (vetado por N3) de causarlo como efecto colateral previsto —que sigue exigiendo necesidad, proporcionalidad y reparación—, y la responsabilidad por abuso previsible resuelve la cadena causal de la v0.20 sin eximir nunca al tercero libre.** [Demostraciones en Lean](../lean/TEMO_v38.lean)

La [v0.37](TEMO_Tratado_v37.md) se conserva íntegra.

## 1. El problema

Esta versión cierra el principal bloque práctico pendiente desde la [v0.4](TEMO_Tratado_v04.md) y la [v0.20](TEMO_Tratado_v20.md): distinguir **daño, reparación, error previsible, intención y responsabilidad**. Se articula en torno al objetivo reformulado de la TEMO —trazar la frontera y el solapamiento entre lo objetivo y lo subjetivo— y somete a prueba una propuesta concreta:

- medir el daño por el coste de su reparación a precio ajustado al mercado,
- incorporar también el coste de la reparación del **daño moral**,
- asignar a la muerte un coste tendiente a infinito,
- y responsabilizar al creador del daño mitigando o agravando según cuán previsible era causarlo.

## 2. Reparación material, daño moral, mercado y muerte irreparable

**Modelo.** Un daño (`Dano`) se describe por tres componentes: coste material de reposición en mercado (`material`), daño moral (`moral`: sufrimiento emocional, humillación, ruptura de confianza) e irreparabilidad (`irreparable`, como la muerte). Se comparan una medida puramente material (`soloMaterial`), la suma `materialYMoral`, un requisito de reparación del daño moral que exige compensación suficiente más reconocimiento sincero (`reparadoMoral`), una valoración de un mismo daño corporal según ingresos de mercado (`costePorIngreso`) y dos actos posibles ante una muerte (`devolverVida`, imposible en todo mundo, frente a `mitigar`, realizable).

**Resultado.**

- **Ceguera al daño moral:** dos actos con el mismo coste material (`10`) pero distinto daño moral (`0` frente a `5`) empatan en `soloMaterial`, mientras `materialYMoral` los separa.
- **Insuficiencia del dinero solo ante el daño moral:** si reparar un daño moral exige reconocimiento de la falta, ningún pago económico `pago` sin reconocimiento (`reconoce = false`) completa la reparación moral.
- **Límite del precio de mercado frente a N2:** medir el mismo daño corporal (`2`) por ingresos de mercado (`10` frente a `1`) lo valora diez veces más en quien más gana, violando la imparcialidad ante sufrimientos equivalentes.
- **Muerte «tendiente a infinito» ([v0.15](TEMO_Tratado_v15.md)):** para cualquier precio finito `M` asignado a una muerte y cualquier daño leve positivo `d > 0`, `M + 1` daños leves superan a `M`.
- **Muerte irreparable y «deber implica poder» ([v0.34](TEMO_Tratado_v34.md)):** bajo `DeberImplicaPoder`, nadie puede tener el deber literal de devolver la vida, pero sí existe una moral composible que obliga a mitigar el daño y reconocer la falta ante los sobrevivientes.

[Reparación y daño moral](../lean/TEMO_v38/Reparacion.lean)

**Lectura.** El coste de reposición a precio de mercado competitivo aporta una referencia objetiva útil en bienes materiales fungibles (con las salvedades de mercado ya estudiadas en la [v0.17](TEMO_Tratado_v17.md)). Pero extenderlo sin matices a todo daño topa con tres muros: (1) excluir el daño moral deja fuera humillaciones y traumas reales, y repararlo exige reconocimiento y aceptación de la víctima ([v0.7](TEMO_Tratado_v07.md), [v0.12](TEMO_Tratado_v12.md)–[v0.13](TEMO_Tratado_v13.md)), no sólo dinero; (2) aplicar precios por renta a daños personales contradice N2; y (3) la muerte no se protege bien con un precio finito gigante ni exige un deber imposible de devolución, sino un estatuto de daño irreparable con deber de mitigación y responsabilidad.

## 3. Previsibilidad, suerte moral y separación de culpa y reparación

**Modelo.** Un episodio (`Episodio`) consta del nivel de riesgo previsible bajo el control del agente (`previsible`: 0 = imprevisible, 1 = descuido, 2 = imprudencia grave, 3 = daño buscado) y del daño efectivo ocurrido (`dano`, que puede depender del azar). El **principio de control** (`DependeDeControl`) exige que dos episodios con la misma previsibilidad y control reciban igual evaluación, pase lo que pase por azar. El **principio de reparación efectiva** (`MideDanoEfectivo`) exige reflejar el daño real ocurrido.

**Resultado.**

- **Paradoja de la suerte moral:** no existe ninguna función única `j : Episodio → Nat` que cumpla a la vez `DependeDeControl` y `MideDanoEfectivo`.
- **Resolución sin contradicción:** desdoblar la evaluación en `culpa` (que depende del control y la previsibilidad) y `reparacion` (que depende del daño efectivo) cumple ambos principios a la vez.
- **Contraste de casos:** dos conductores igual de imprudentes (`previsible = 2`), uno que atropella (`dano = 5`) y otro que por suerte no daña a nadie (`dano = 0`), tienen **la misma culpa**, pero sólo el primero tiene **deber de reparar**. En un accidente imprevisible (`previsible = 0`, `dano = 5`), la culpa es nula pero el daño objetivo sigue existiendo.
- **Agravación por previsibilidad:** a igualdad de daño positivo `d > 0`, aumentar la previsibilidad (`p1 < p2`) agrava estrictamente el reproche (`reprocheAgravado`).

[Previsibilidad y suerte moral](../lean/TEMO_v38/Previsibilidad.lean)

**Lectura.** Como resume Dana Nelkin (2025) sobre el problema planteado por Bernard Williams (1976) y Thomas Nagel (1979), el conflicto surge del *Control Principle* («we are morally assessable only to the extent that what we are assessed for depends on factors under our control») frente a nuestros juicios sobre daños efectivos. Separar **culpa** (lado del control y la previsibilidad del agente) de **reparación** (lado objetivo del daño real en el mundo) aclara exactamente la propuesta del usuario: la previsibilidad mitiga o agrava la culpa y la sanción, mientras el daño objetivo fija qué necesita ser reparado.

## 4. Daño como medio frente a daño colateral previsto

**Modelo.** Un plan causal (`PlanCausal`) registra si se logra un fin bueno (`fin`), si causa un daño previsto (`dano`), si el fin se lograría igual sin el daño (`finSinDano`), si existe alternativa limpia (`hayAlternativa`), y las magnitudes del fin y del daño. Un daño se usa **como medio** (`EsMedio`) si el fin no se lograría sin él (`finSinDano = false`); es **efecto colateral previsto** (`EsColateral`) si el fin se lograría igual sin él (`finSinDano = true`). La admisibilidad bajo doble efecto (`AdmisibleDobleEfecto`) exige además ausencia de alternativa limpia y proporcionalidad (`gravedadDano ≤ valorFin`).

**Resultado.**

- Ningún plan usa un mismo daño a la vez como medio y como efecto colateral.
- Dos planes con idéntico fin logrado y daño causado pueden diferir estructuralmente: usar el daño como medio queda prohibido (choca con N3), mientras un daño colateral proporcionado y sin alternativa cumple doble efecto.
- Ser colateral **no basta por sí solo**: un daño colateral desproporcionado (`10 > 1`) o evitable (`hayAlternativa = true`) queda igualmente prohibido.
- Incluso en un plan colateral admisible, el daño objetivo a la víctima sigue existiendo (`dano = true`), manteniendo viva la cuestión de su reparación.

[Intención y doble efecto](../lean/TEMO_v38/Intencion.lean)

**Lectura.** Como expone Alison McIntyre (2023), la doctrina del doble efecto sostiene que «sometimes it is permissible to cause a harm as an unintended and merely foreseen side effect… even though it would not be permissible to cause such a harm as a means to bringing about the same good end», y exige «that the good effect be not produced by means of the evil effect». Formalizarlo con contrafactuales causales muestra que la diferencia entre instrumentalizar a otro (N3) y causar un efecto colateral tiene base estructural, no meramente psicológica — pero también muestra que el efecto colateral no es un cheque en blanco ni borra el daño sufrido por la víctima.

## 5. Responsabilidad en cadena ante un tercero libre

**Modelo.** A entrega una herramienta o saber a B, y B decide libremente si dañar a C (`Transmision`: `causaNecesaria`, `abusoPrevisible`, `abusaB`, `libreB`). Se comparan tres reglas para la responsabilidad de A: causalidad pura (`soloCausa`), ruptura total por intervención de un tercero libre (`cortePorTercero`) y responsabilidad por abuso previsible (`responsabilidadPrevisible`), junto con la responsabilidad directa de B (`respondeB`).

**Resultado.**

- La **causalidad pura** culpa al transmisor prudente ante un abuso imprevisible de un tercero libre.
- La **ruptura total por tercero libre** absuelve al cómplice o imprudente que entrega el medio cuando el abuso de B era previsible.
- La **responsabilidad por abuso previsible** absuelve al transmisor prudente, responsabiliza al imprudente o cómplice y **nunca libera a B**: cuando B abusa libremente, ambos responden (responsabilidad compartida, no suma fija).

[Responsabilidad en cadena](../lean/TEMO_v38/Cadena.lean)

**Lectura.** Este módulo responde directamente a la pregunta abierta desde la [v0.20](TEMO_Tratado_v20.md#4-balance-de-la-v020) (transmisión de saberes de doble uso) y recoge la tensión estudiada por Hart y Honoré (1959, 1985) y la prueba de previsibilidad de la intervención de terceros analizada por Michael Moore (2024). Que un tercero actúe libremente le hace plenamente responsable, pero no borra la responsabilidad de quien le facilitó el daño de forma previsible.

## 6. Enumeraciones

`TEMO_pruebas_v38.py` repite y amplía los modelos por enumeración con la biblioteca estándar de Python. [Enumeraciones](TEMO_pruebas_v38.py)

- **Reparación y daño moral.** De 256 comparaciones de daños (material y moral de 0 a 3), en 48 empatan en coste material pero difieren en daño moral, y en 11 incluir el daño moral invierte el orden. Ningún pago económico sin reconocimiento repara el daño moral. Al medir por ingresos, el mismo daño corporal recibe distinto valor en 60 de 75 casos. Todo precio finito para la muerte es superado por daños leves; bajo «deber implica poder», ninguna moral obliga a devolver la vida y sí cabe obligar a mitigar.
- **Previsibilidad y suerte moral.** De 256 funciones sobre los 8 episodios (4 niveles de previsibilidad × daño 0 o 5), 16 cumplen el principio de control, 1 mide el daño efectivo y 0 cumplen ambos a la vez. A igual daño positivo, aumentar la previsibilidad agrava estrictamente el reproche en los 30 pares ordenados.
- **Intención (medio frente a colateral).** De 144 planes causales, 18 usan el daño como medio (0 admisibles bajo doble efecto) y 18 son daños colaterales previstos; de estos últimos, 12 quedan prohibidos por desproporcionados o evitables y los 6 admisibles conservan un daño real que reparar.
- **Responsabilidad en cadena.** De 16 escenarios de transmisión ante un tercero, la causalidad pura culpa al transmisor prudente en 1 caso, la ruptura total por tercero libre absuelve al cómplice en 1 caso, y la responsabilidad por abuso previsible imputa responsabilidad compartida sin eximir nunca al tercero en 1 caso.

## 7. Qué cambia en la TEMO

**Cierre del bloque de responsabilidad sobre la frontera objetivo/subjetivo.** La v0.38 sitúa con exactitud dónde cae cada pieza de la responsabilidad moral:

- **Lado objetivo:** el daño real ocurrido (tanto material como moral e irreparable) y el coste de reposición a precio de mercado en bienes sustituibles.
- **Zona de solapamiento:** el reconocimiento del daño moral (exige tanto reparación práctica como reconocimiento y aceptación de la víctima), la separación entre *deber de reparar* y *culpa*, la distinción causal entre daño como medio (N3) y daño colateral previsto, y la responsabilidad compartida por abuso previsible de un tercero libre.
- **Límites que se mantienen:** no hay precio de mercado válido para la vida, la salud ni la dignidad sin violar N2; ningún precio finito impide la suma de daños leves contra la muerte ([v0.15](TEMO_Tratado_v15.md)); y un daño irreparable exige mitigación y reconocimiento, no lo imposible ([v0.34](TEMO_Tratado_v34.md)).

**Lo que queda abierto.** Quedan abiertos cómo valorar la proporcionalidad de un daño colateral sin una escala numérica única, cómo articular la reparación en accidentes sin culpa (seguros o fondos compartidos), y una prueba conjunta unificada de todas las propuestas de la TEMO sin sumas interpersonales.

## 8. Supuestos nuevos

Siguen vigentes el registro de la [v0.9](TEMO_Tratado_v09.md#7-registro-de-supuestos) y las filas añadidas de la v0.10 a la [v0.37](TEMO_Tratado_v37.md#8-supuestos-nuevos). Se añaden estas filas.

| Supuesto | Clase | Origen | Al retirarlo o variarlo |
|---|---|---|---|
| El daño incluye daño moral, cuya reparación exige reconocimiento además de compensación material | Premisa normativa y distinción conceptual | [v0.38](../lean/TEMO_v38/Reparacion.lean) | Sin daño moral, actos con humillación o trauma empatan con actos sin ellos; sin reconocimiento, el dinero solo bastaría para comprar cualquier agravio. [`alcance_de_la_reparacion`](../lean/TEMO_v38/Reparacion.lean) |
| Separar culpa (principio de control y previsibilidad) de deber de reparar (daño efectivo) | Distinción normativa, ante Nagel y Williams | [v0.38](../lean/TEMO_v38/Previsibilidad.lean) | Exigir una sola medida que cumpla ambos principios a la vez lleva a contradicción (paradoja de la suerte moral). [`culpa_y_reparacion`](../lean/TEMO_v38/Previsibilidad.lean) |
| Distinción contrafactual entre daño como medio y daño colateral previsto, más necesidad y proporcionalidad | Condición normativa (N3 y doble efecto) | [v0.38](../lean/TEMO_v38/Intencion.lean) | Retirar necesidad o proporcionalidad permitiría daños colaterales evitables o graves por fines triviales; mantenerla no borra el daño objetivo sufrido por la víctima. [`medio_y_colateral`](../lean/TEMO_v38/Intencion.lean) |
| Responsabilidad en cadena por abuso previsible, compartida sin liberar al tercero libre | Premisa normativa, ante Hart y Honoré | [v0.38](../lean/TEMO_v38/Cadena.lean) | Con causalidad pura se culpa al transmisor prudente; con ruptura total por tercero libre se absuelve al cómplice que prevé el abuso. [`responsabilidad_en_cadena`](../lean/TEMO_v38/Cadena.lean) |

## 9. Interlocutores

| Resultado de la TEMO | Interlocutor | Relación |
|---|---|---|
| Reparación material, daño moral y muerte (v0.38) | v0.12, v0.13, v0.15, v0.17 y v0.34 | Acota la medida por precio de mercado a bienes fungibles, incorpora el daño moral con reconocimiento, enlaza la muerte finita con v0.15 y concilia la irreparabilidad con «deber implica poder» (v0.34). |
| Culpa frente a reparación (v0.38) | Williams (1976) y Nagel (1979), según Nelkin (2025) | Prueba la incompatibilidad de unir el principio de control con el daño efectivo en una sola función, y la resuelve separando culpa y deber de reparar. |
| Daño como medio frente a colateral (v0.38) | Doctrina del doble efecto, según McIntyre (2023) | Formaliza la distinción contrafactual enlazada con N3 y prueba que ser colateral no basta sin necesidad, proporcionalidad y reparación. |
| Responsabilidad en cadena (v0.38) | Hart y Honoré (1959, 1985), según Moore (2024); v0.20 | Cierra el problema abierto de la v0.20 contrastando causalidad pura, ruptura por tercero libre y previsibilidad con responsabilidad compartida. |

## 10. Balance

La v0.38 completa el bloque de responsabilidad práctica y sitúa la propuesta de reparación en la frontera entre lo objetivo y lo subjetivo: el precio de mercado da objetividad en daños materiales sustituibles, el daño moral exige además reconocimiento, la muerte irreparable impone mitigación en lugar de un deber imposible, la culpa se separa del deber de reparar para disolver la suerte moral, el daño como medio se distingue estructuralmente del colateral, y la previsibilidad del abuso fija la responsabilidad en cadena sin absolver al tercero libre.

## Fuentes

- Hart, H. L. A. y Honoré, T. (1985 [1959]). *Causation in the Law*, 2.ª ed. Oxford University Press. Citado según Moore.
- McIntyre, A. (2023). «Doctrine of Double Effect». *Stanford Encyclopedia of Philosophy*, revisión sustantiva del 17 de julio de 2023. [Entrada](https://plato.stanford.edu/entries/double-effect/)
- Moore, M. (2024). «Causation in the Law». *Stanford Encyclopedia of Philosophy*, revisión sustantiva del 4 de febrero de 2024. [Entrada](https://plato.stanford.edu/entries/causation-law/)
- Nagel, T. (1979). «Moral Luck». En *Mortal Questions*. Cambridge University Press. Citado según Nelkin.
- Nelkin, D. K. (2025). «Moral Luck». *Stanford Encyclopedia of Philosophy*, revisión sustantiva del 20 de enero de 2025. [Entrada](https://plato.stanford.edu/entries/moral-luck/)
- Williams, B. (1976). «Moral Luck». *Proceedings of the Aristotelian Society*, vol. supl. 50: 115–135. Citado según Nelkin.
