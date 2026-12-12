# TEMO v0.39 · Reparación social, accidentes sin culpa y riesgo compartido

Cuando un daño es imprevisible, quien lo causó no tiene culpa, pero el daño objetivo sigue ahí ([v0.38](TEMO_Tratado_v38.md)). ¿Debe entonces responder la sociedad por esa reparación? **Sí, bajo condiciones precisas que trazan otra línea clara entre lo objetivo y lo subjetivo. Entre dos inocentes —causante sin culpa y víctima sin culpa—, un daño grande arruina al menos a uno sea cual sea el reparto bilateral; repartirlo en un fondo común rompe ese empate sin arruinar a nadie. Pero esa responsabilidad social no recae por igual sobre cualquier desconocido: se funda legítimamente en compartir la actividad y sus ventajas (o un acuerdo previo de seguro mutuo, N4), sin cargar costes a terceros ajenos (N3); en infortunios totalmente ajenos a toda actividad o pacto, la solidaridad pertenece al plano de las propuestas (N1 y cuidado mutuo, [v0.36](TEMO_Tratado_v36.md)). Además, el fondo debe filtrar por previsibilidad: si cubre igual las imprudencias evitables, genera un dilema donde ser imprudente domina a cuidarse y empeora a todos; si sólo cubre la mala suerte imprevisible (Dworkin 2000), la prudencia vuelve a ser el único equilibrio. Por último, cuando un culpable sí existe pero no puede pagar, un fondo de respaldo con derecho de recobro repara a la víctima sin perdonar la deuda ni exigir hoy lo imposible, aunque ningún pago social sustituye el reconocimiento personal del daño moral.** [Demostraciones en Lean](../lean/TEMO_v39.lean)

La [v0.38](TEMO_Tratado_v38.md) se conserva íntegra.

## 1. El problema

La [v0.38](TEMO_Tratado_v38.md) separó **culpa** (control y previsibilidad) de **deber de reparar** (daño real) y dejó abierta una pregunta decisiva: qué hacer cuando ocurre un **accidente imprevisible** (`previsible = 0`, `dano > 0`) o cuando un **culpable no puede pagar** (`recursos < dano`). En el primer caso hay un daño real sin culpable; en el segundo hay un culpable sin medios inmediatos. Esta entrega examina cuándo y hasta dónde debe responder un grupo o sociedad, conectando la responsabilidad individual de la [v0.38](TEMO_Tratado_v38.md) con las estructuras colectivas de la [v0.37](TEMO_Tratado_v37.md).

## 2. El empate entre dos inocentes y el reparto del golpe

**Modelo.** Se parte de un episodio imprevisible de la [v0.38](TEMO_Tratado_v38.md) (`previsible = 0`, `dano = d > 0`), un umbral soportable `u` por encima del cual la persona queda arruinada, un reparto bilateral `(pA, pV)` entre causante inocente y víctima inocente (`pA + pV = d`), y un fondo compartido entre `n` participantes con cuota `c` y beneficio `b` de la actividad común (`FondoCompartidoValido`).

**Resultado.**

- **Culpa nula con daño real:** en todo accidente imprevisible, `culpa = 0` y `reparacion = d`.
- **Imposibilidad bilateral general:** si `2 * u < d`, **ningún** reparto entre los dos inocentes evita que al menos uno supere el umbral de ruina `u` (ni dejando sin reparar a la víctima, ni haciendo pagar todo al causante, ni repartiéndolo a medias).
- **Suficiencia del reparto colectivo:** si `n` miembros aportan una cuota `c` que cubre el daño (`d ≤ n * c`), queda dentro del umbral (`c ≤ u`) y no supera el beneficio obtenido de la actividad (`c ≤ b`), la víctima queda reparada por completo, nadie se arruina y todos conservan saldo neto no negativo.
- **Testigo concreto:** con daño `10` y umbral `4`, ningún reparto bilateral evita la ruina (`2 * 4 = 8 < 10`); con `5` participantes, cuota `2` y beneficio `3`, el fondo cubre los `10`, cada miembro paga `2 ≤ 4` y gana un saldo neto de `+1`.

[Accidentes sin culpa](../lean/TEMO_v39/Accidente.lean)

**Lectura.** Arthur Ripstein (2026) resume el corazón del derecho de daños en dos preguntas: cómo pueden tratarse las personas y «whose problem it is when things go wrong». En un accidente verdaderamente imprevisible, el marco puramente bilateral choca contra un muro aritmético: sólo puede elegir a qué inocente arruina. Compartir el golpe entre quienes disfrutan de la actividad desbloquea el empate sin castigar a nadie.

## 3. ¿Qué sociedad responde? Vínculo de actividad frente a terceros ajenos

**Modelo.** Cada persona (`Miembro`) se caracteriza por si participa en la actividad o marco común que genera el riesgo (`participa`), si aceptó voluntariamente un seguro o pacto mutuo (`acuerdo`), y el beneficio que obtiene (`beneficio`). Una persona es **ajena** (`esAjeno`) si no participa, no pactó y tiene beneficio `0`. Se comparan el `cobroUniversal` (cuota fija `c` a todo el mundo) y el `fondoActividad` (cuota topeada por `beneficio` para participantes, cuota `c` si pactó voluntariamente, y `0` para ajenos).

**Resultado.**

- **Perjuicio sin vínculo:** cobrar cualquier cuota positiva `r m > 0` a un tercero ajeno lo deja estrictamente peor que su beneficio (`0 < r m`) sin vínculo causal ni consentimiento (en choque con N3).
- **Fallo del cobro universal ciego:** para todo `c > 0`, `cobroUniversal c` viola `RespetaAjenos`.
- **Legitimidad del fondo de actividad y acuerdo:** para toda cuota `c`, `fondoActividad c` respeta a los terceros ajenos (`0`) y nunca empeora a ningún participante respecto a no tener la actividad (`cuota ≤ beneficio`).
- **Frontera objetivo/subjetivo en infortunios puros:** si nadie comparte actividad ni pacto previo (un infortunio natural puramente ajeno a toda cooperación), toda regla que respete a los ajenos recauda exactamente `0`.

[Quién responde](../lean/TEMO_v39/QuienResponde.lean)

**Lectura.** Como recoge Ripstein (2026) citando la tesis clásica de Guido Calabresi (1965), «we, as a society, have made a collective "Decision for Accidents"... We allow people to travel by car and truck knowing that it will lead to a certain number of deaths per year». Quien permite y disfruta de una actividad con riesgo residual comparte responsabilidad práctica sobre sus accidentes sin culpa —y eso **no** equivale a atribuir culpa moral colectiva a miembros inocentes (distinción central en Marion Smiley 2022). En cambio, cuando no hay actividad común ni acuerdo previo (N4), pedir a desconocidos que costeen la mala suerte ajena ya no sale de N3 ni de N4: pertenece a la propuesta sustantiva de ayuda y cuidado mutuo ([v0.22](TEMO_Tratado_v22.md), [v0.36](TEMO_Tratado_v36.md)).

## 4. Mala suerte bruta frente a imprudencia evitable

**Modelo.** Un grupo de tamaño `n = m + 2` elige entre ser `prudente` (coste de cuidado `c`) o `imprudente` (ahorra `c`, pero genera un daño evitable `n * q` superior a `c`). Se comparan un **fondo ciego** (`costeCiegoGeneral`), que reparte el daño de cada imprudente entre los `n` miembros a razón de `q` por cabeza, y un **fondo filtrado por previsibilidad** (`costeFiltradoGeneral`), que cubre la cuota `f` de accidentes imprevisibles para todos pero carga el daño evitable `n * q` a quien eligió ser imprudente. Además se analiza el juego simétrico de 2 personas (`c = 4`, `q = 3`, `d = 6`, `f = 1`).

**Resultado.**

- **Teorema general de riesgo moral (`n = m + 2`):** siempre que el cuidado cueste más que la cuota individual pero menos que el daño total (`q < c < (m + 2) * q`):
  1. en un **fondo ciego**, ser imprudente es estrictamente más barato que ser prudente sea cual sea el número `k` de compañeros imprudentes;
  2. pero cuando todos son imprudentes, cada miembro paga `(m + 2) * q > c`, quedando todos estrictamente peor que si hubieran sido prudentes;
  3. en el **fondo filtrado**, ser prudente es estrictamente más barato que ser imprudente para cualquier cuota `f` de cobertura frente a accidentes imprevisibles.
- **Equilibrios en 2 personas:** bajo fondo ciego, `(imprudente, imprudente)` es el único equilibrio de Nash y empeora a ambos (`6 > 4`); bajo fondo filtrado, `(prudente, prudente)` es el único equilibrio y la imprudencia ajena no encarece nada al prudente.

[Límite ante la imprudencia](../lean/TEMO_v39/Abuso.lean)

**Lectura.** El resultado formaliza la distinción de Ronald Dworkin (2000, citado según Lippert-Rasmussen 2023) entre **mala suerte bruta** (*brute luck*: «a matter of how risks fall out that are not in that sense deliberate gambles») y **riesgo elegido** (*option luck*: «whether someone gains or loses through accepting an isolated risk he or she should have anticipated and might have declined»). Un fondo social que borra esa frontera destruye su propia sostenibilidad y castiga a los prudentes; filtrarlo por previsibilidad mantiene íntegro el escudo contra la mala suerte sin premiar el descuido.

## 5. Respaldo social cuando el culpable no puede pagar

**Modelo.** Ante un daño material previsible `dano` causado por un culpable con recursos inmediatos insuficientes (`recursos < dano`), se comparan tres liquidaciones (`Liquidacion`): `soloCulpable` (sólo cobra hoy lo que el culpable tiene), `fondoConPerdon` (el fondo paga a la víctima y deja en `0` la obligación del culpable) y `respaldoConRecobro` (el fondo adelanta `dano - recursos` para reparar de inmediato a la víctima, cobra hoy al culpable sólo lo que puede pagar y conserva la deuda pendiente `dano - recursos`). Se enlaza además con `reparadoMoral` de la [v0.38](TEMO_Tratado_v38.md).

**Resultado.**

- **Insuficiencia de cobrar sólo al culpable:** deja siempre a la víctima sin reparar por completo (`recibeVictima < dano`).
- **Fallo del fondo con perdón:** repara a la víctima, pero borra por completo la carga del culpable (`0`), reabriendo el abuso demostrado en la sección 4.
- **Unicidad del respaldo con recobro:** para todo `recursos < dano`, `respaldoConRecobro` satisface a la vez los cuatro requisitos: (a) reparación material íntegra e inmediata de la víctima, (b) respeto a «deber implica poder» en el cobro inmediato (`pagaCulpableHoy ≤ recursos`), (c) preservación íntegra de la deuda del culpable (`pagaCulpableHoy + deudaPendiente = dano`, con deuda pendiente positiva), y (d) desembolso mínimo del fondo (`dano - recursos`).
- **Límite frente al daño moral ([v0.38](TEMO_Tratado_v38.md)):** ningún pago `pago` adelantado por un fondo social repara un daño moral si el culpable no reconoce personalmente la falta (`¬ reparadoMoral d.moral ⟨pago, false⟩`).

[Respaldo sin perdón](../lean/TEMO_v39/Respaldo.lean)

**Lectura.** Como subraya Jules Coleman (2001, citado en Ripstein 2026), cuando sí hubo falta personal, el vínculo entre culpable y víctima no se borra por el hecho de socializar el pago. El respaldo con recobro separa lo urgente (proteger a la víctima de una segunda desgracia por la falta de medios del culpable) de lo justo hacia el futuro (mantener la deuda del culpable) y de lo intransferible (el reconocimiento moral que sólo el culpable puede dar).

## 6. Enumeraciones

`TEMO_pruebas_v39.py` repite y amplía los modelos por enumeración con la biblioteca estándar de Python. [Enumeraciones](TEMO_pruebas_v39.py)

- **Accidentes sin culpa.** De 72 pares (daño `1..12` × umbral `1..6`), en 30 ningún reparto bilateral evita la ruina de al menos un inocente (`0` de `11` repartos en daño `10` y umbral `4`), y los 30 quedan resueltos sin ruina con un fondo compartido de `2` a `12` participantes.
- **Quién responde.** De 256 reglas de cuota sobre los 4 perfiles de vínculo, 64 respetan a los terceros ajenos (todas recaudan `0` ante un infortunio sin actividad compartida ni acuerdo) y 36 además nunca empeoran a ningún participante. Sobre 128 perfiles y cuotas, el cobro universal empeora a los ajenos en todos los casos (`4/4`) y el fondo de actividad en `0`.
- **Mala suerte frente a imprudencia.** En los 196 escenarios de grupo (`n = 2..6`) con `q < c < n·q`, el fondo ciego hace dominante la imprudencia y empeora a todos en `196/196`, mientras el fondo filtrado por previsibilidad hace dominante la prudencia en `196/196`. En el juego de 2 personas, el único equilibrio pasa de `(imprudente, imprudente)` a `(prudente, prudente)`.
- **Respaldo social sin perdón.** En los 55 casos de culpable sin recursos suficientes (daño `1..10`, `recursos < daño`), cobrar sólo al culpable repara a la víctima en `0`, el fondo con perdón mantiene la deuda en `0`, y el respaldo con recobro cumple los cuatro requisitos en `55/55`. Además, `0` de `55` pagos del fondo reparan el daño moral si el culpable no reconoce la falta.

## 7. Qué cambia en la TEMO

**Cierre de la reparación en accidentes sin culpa y vínculo entre v0.37 y v0.38.** La v0.39 traza la frontera exacta de la responsabilidad social por daños:

- **Lado objetivo (estructura del riesgo y los incentivos):** el empate aritmético entre dos inocentes cuando el daño supera `2 * u`, el colapso de incentivos de un fondo ciego ante imprudencias evitables y la imposibilidad de sustituir con dinero social el reconocimiento moral del culpable.
- **Zona de solapamiento:** el fondo ligado a una actividad compartida o a un pacto previo de seguro mutuo (nace de la participación o el acuerdo, y genera obligaciones concretas de cobertura sin culpa colectiva) y el respaldo con derecho de recobro ante culpables sin medios.
- **Zona de propuesta (no deducible sólo por N3–N4):** la cobertura solidaria de infortunios puramente ajenos a toda actividad común y sin seguro previo, que depende de aceptar N1 o el cuidado mutuo de la [v0.36](TEMO_Tratado_v36.md).

**Lo que queda abierto.** Siguen abiertos cómo distinguir en la práctica grados dudosos entre imprevisible e imprudente bajo incertidumbre, cómo fijar el límite máximo de cobro futuro a un culpable sin arruinar su subsistencia (conexión con «deber implica poder»), cómo valorar la proporcionalidad de un daño colateral sin escala única, y una prueba conjunta unificada de la teoría sin sumas interpersonales.

## 8. Supuestos nuevos

Siguen vigentes el registro de la [v0.9](TEMO_Tratado_v09.md#7-registro-de-supuestos) y las filas añadidas de la v0.10 a la [v0.38](TEMO_Tratado_v38.md#8-supuestos-nuevos). Se añaden estas filas.

| Supuesto | Clase | Origen | Al retirarlo o variarlo |
|---|---|---|---|
| Umbral soportable de ruina `u` que hace preferible repartir un accidente imprevisible grande entre `n` participantes | Premisa estructural y de prudencia | [v0.39](../lean/TEMO_v39/Accidente.lean) | Si `d ≤ 2 * u` o no existe umbral de ruina, el reparto bilateral no queda bloqueado; con `d > 2 * u`, ningún reparto entre dos inocentes evita arruinar al menos a uno. [`empate_entre_inocentes`](../lean/TEMO_v39/Accidente.lean) |
| Vínculo de actividad compartida o pacto previo (N4) como título para exigir contribución al fondo social | Premisa normativa (N3 y N4) | [v0.39](../lean/TEMO_v39/QuienResponde.lean) | Retirarlo permite cobrar a terceros ajenos sin beneficio ni consentimiento; mantenerlo deja fuera los infortunios puros sin actividad común ni pacto, que requieren N1 o cuidado mutuo. [`quien_responde_por_el_dano`](../lean/TEMO_v39/QuienResponde.lean) |
| Filtrado del fondo por previsibilidad (separar mala suerte bruta de imprudencia evitable) | Condición de diseño e incentivos, ante Dworkin | [v0.39](../lean/TEMO_v39/Abuso.lean) | Sin ese filtro (fondo ciego), la imprudencia domina estrictamente a la prudencia en todo grupo con `q < c < n·q` y empeora a todos. [`limite_del_fondo_ante_imprudencia`](../lean/TEMO_v39/Abuso.lean) |
| Respaldo social con derecho de recobro ante culpables sin recursos suficientes, sin sustituir el reconocimiento moral | Premisa normativa (v0.34 y v0.38) | [v0.39](../lean/TEMO_v39/Respaldo.lean) | Sin respaldo, la víctima queda sin reparar; sin recobro (perdón), se borra la deuda del culpable; en ningún caso el dinero del fondo suple el reconocimiento personal del daño moral. [`respaldo_sin_perdon`](../lean/TEMO_v39/Respaldo.lean) |

## 9. Interlocutores

| Resultado de la TEMO | Interlocutor | Relación |
|---|---|---|
| Empate entre dos inocentes y actividad compartida (v0.39) | Calabresi (1965) y Ripstein (2026) | Formaliza cuándo repartir el coste entre los participantes de una actividad rompe el empate bilateral sin castigar a nadie. |
| Vínculo frente a terceros ajenos y culpa colectiva (v0.39) | Smiley (2022); v0.22 y v0.36 | Separa la responsabilidad práctica de un fondo de actividad de la culpa moral colectiva, y delimita lo exigible por N3–N4 frente a la solidaridad de N1. |
| Fondo ciego frente a fondo filtrado (v0.39) | Dworkin (2000), según Lippert-Rasmussen (2023) | Prueba formalmente por qué cubrir igual la imprudencia evitable que la mala suerte bruta destruye los incentivos a cuidarse. |
| Respaldo con recobro y daño moral (v0.39) | Coleman (2001), según Ripstein (2026); v0.34 y v0.38 | Combina protección inmediata a la víctima con deuda viva del culpable y carácter intransferible del reconocimiento moral. |

## 10. Balance

La v0.39 completa el mapa de la reparación al pasar del individuo a la sociedad: los accidentes imprevisibles justifican un fondo compartido entre quienes participan en la actividad común o pactan protegerse, siempre filtrado por previsibilidad para no premiar la imprudencia y complementado con un respaldo con recobro cuando un culpable no puede pagar —sin borrar su deuda ni fingir que el dinero social repara por sí solo el daño moral.

## Fuentes

- Calabresi, G. (1965). «The Decision for Accidents: An Approach to Nonfault Allocation of Costs». *Harvard Law Review* 78 (4): 713–745. Citado según Ripstein.
- Coleman, J. L. (2001). *The Practice of Principle: In Defence of a Pragmatist Approach to Legal Theory*. Oxford University Press. Citado según Ripstein.
- Dworkin, R. (2000). *Sovereign Virtue*. Cambridge, MA: Harvard University Press. Citado según Lippert-Rasmussen.
- Lippert-Rasmussen, K. (2023). «Justice and Bad Luck». *Stanford Encyclopedia of Philosophy*, revisión sustantiva del 2 de febrero de 2023. [Entrada](https://plato.stanford.edu/entries/justice-bad-luck/)
- Ripstein, A. (2026 [2022]). «Theories of the Common Law of Torts». *Stanford Encyclopedia of Philosophy*, revisión sustantiva del 15 de junio de 2026. [Entrada](https://plato.stanford.edu/entries/tort-theories/)
- Smiley, M. (2022). «Collective Responsibility». *Stanford Encyclopedia of Philosophy*, revisión sustantiva del 19 de diciembre de 2022. [Entrada](https://plato.stanford.edu/entries/collective-responsibility/)
