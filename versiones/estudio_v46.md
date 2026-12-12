# Estudio v0.46 · Moral compartida, presión social y criterio de ley sobrante

¿Pueden las reglas comunes bajo control ciudadano apoyarse de forma natural en criterios morales compartidos y en la presión social, sin necesidad de un sistema jurídico estatal forzado —y puede ese hecho justificar recortar leyes en sistemas hipercomplejos mediante un criterio generalmente aceptable de «ley sobrante»? **Sí en su ámbito propio, pero no en todo: la moral compartida y la reputación sostienen la convivencia cotidiana con coste coercitivo cero cuando las personas se ven y dependen entre sí, y sustituirlas por leyes innecesarias o hipercomplejas destruye cumplimiento moral, apaga la transparencia ciudadana y levanta barreras ocultas contra los pequeños; pero la presión social sola fracasa ante el anonimato, el castigo personal costoso, los rumores sin pruebas sobre inocentes, las minorías atrapadas y los daños a distancia o en bienes compartidos. Primero, la presión moral y reputacional basta mientras supere la tentación (`tent < m + rep`), pero falla cuando alguien es inmune a la reputación (`m = rep = 0`), cuando boicotear cuesta esfuerzo individual (`0 < c`) o cuando la mayoría sanciona sin garantía probatoria (castigando inocentes por rumor) o daña a vecinos lejanos y bienes comunes ([v0.37](estudio_v37.md), [v0.43](estudio_v43.md)). Segundo, introducir una multa formal donde la moral ya bastaba (`e < m`) puede empeorar la conducta: una multa débil (`f ≤ e`) desplaza el marco moral hacia un precio permitido, rompe el cumplimiento y eleva el coste social de `0` a `d + a`, mientras una multa fuerte redundante añade gestión innecesaria (`0 < a`); sólo cuando falta freno moral (`m ≤ e`) una regla calibrada (`e < f`, `a < d`) mejora el resultado. Tercero, cuando la complejidad legal supera la capacidad ciudadana de auditoría (`K < L`), la transparencia efectiva cae a `false` y reabre la colusión aunque exista revocación formal ([v0.40](estudio_v40.md)), mientras el coste fijo de cumplimiento (`mPeq < fComplejo ≤ mGra`) expulsa a pequeños competidores sin nombrar monopolio alguno ([v0.45](estudio_v45.md)). Cuarto, un criterio de cuatro filtros independientes —terceros o bien común, insuficiencia moral, balance de coste neto y claridad con acceso igualitario— identifica objetivamente tanto las leyes sobrantes como un suelo legal mínimo necesario, dejando los casos grises de precaución en el pluralismo legítimo de la zona subjetiva ([v0.42](estudio_v42.md)).** [Demostraciones en Lean](../lean/Estudio_v46.lean)

La [v0.45](estudio_v45.md) se conserva íntegra.

## 1. El problema

La [v0.40](estudio_v40.md) y la [v0.45](estudio_v45.md) cerraron la necesidad de unir libre entrada con un suelo común mínimo bajo control recíproco, transparencia y revocación ciudadana. Esa conclusión abre una pregunta práctica inmediata: si los ciudadanos comparten un núcleo moral básico, ¿hasta qué punto puede la convivencia funcionar de forma natural por presión social y reputación sin leyes estatales coercitivas? Y si los sistemas legales actuales acumulan capas hasta volverse ininteligibles, ¿qué criterio generalmente aceptable permite señalar qué leyes sobran sin destruir las garantías que realmente protegen a las personas?

Responder con rigor exige separar cuatro mecanismos: dónde basta la presión social informal y dónde se rompe; cómo puede una ley mal puesta desplazar la motivación moral; cómo la hipercomplejidad legal socava a la vez la transparencia ([v0.40](estudio_v40.md)) y la libre competencia ([v0.45](estudio_v45.md)); y qué filtro distingue leyes sobrantes, suelo legal necesario y casos grises de precaución ([v0.42](estudio_v42.md)).

## 2. Presión social basada en moral compartida y sus límites

**Modelo.** Se analiza un agente tentado a abusar por ganancia `tent` frente a un freno interno `m` y pérdida reputacional `rep` bajo coste coercitivo `0`. A continuación se modelan tres fallos propios de la presión informal sin garantías: (1) anonimato o inmunidad reputacional (`m = 0`, `rep = 0`, `0 < tent`); (2) coste personal `c > 0` de aplicar un boicot o sanción social (`costeSancionIndividual`); y (3) sanción informal por rumor (`sancionPorRumor`) frente a sanción condicionada a prueba imparcial (`sancionConPruebas`), enlazando además con los límites de la descentralización de la [v0.37](estudio_v37.md) (daño aguas abajo y minoría atrapada sin salida `tiraniaLocal`) y el colapso acumulativo de bienes compartidos de la [v0.43](estudio_v43.md).

**Resultado.**

- **Suficiencia parcial sin ley:** para todos `tent`, `m` y `rep` con `tent < m + rep`, el freno moral y reputacional supera estrictamente la tentación con coste coercitivo cero.
- **Anonimato e inmunidad:** cuando `m = 0` y `rep = 0`, toda tentación `0 < tent` vence a la presión informal.
- **Castigo personal costoso:** para todo coste `c > 0`, abstenerse cuesta estrictamente menos (`0 < c`) que asumir en solitario el esfuerzo de boicotear o enfrentar al infractor.
- **Rumor sin pruebas, tiranía mayoritaria y daños fuera del círculo:** ante un rumor falso (`culpable = false`, `rumor = true`) con sanción `s > 0`, la presión informal castiga estrictamente al inocente (`0 < s`) mientras exigir prueba lo protege (`0`); además persisten el vertido aguas abajo, la minoría atrapada sin salida (`Estudio37.tiraniaLocal`) y el colapso de bienes comunes (`Estudio43.colapsa u (u + 1) = true`).

[Presión social y sus límites](../lean/Estudio_v46/PresionSocialYLimites.lean)

**Lectura.** Bicchieri, Muldoon y Sontuoso (2023 [2011], recogiendo a Ostrom 2000) muestran que las normas sociales informales estabilizan cooperación real cuando «norm compliance results from the joint presence of a conditional preference for conformity and the belief that other people will conform as well as approve of conformity». Pero también documentan normas discriminatorias contra mujeres y minorías, y John Stuart Mill (1859, cap. 1) ya advirtió que «protection, therefore, against the tyranny of the magistrate is not enough: there needs protection also against the tyranny of the prevailing opinion and feeling; against the tendency of society to impose, by other means than civil penalties, its own ideas and practices as rules of conduct on those who dissent from them». H. L. A. Hart (1961, vía Green y Adams 2025) señaló por su parte por qué un sistema puramente informal requiere reglas mínimas de adjudicación y cambio. La presión moral hace gran parte del trabajo cotidiano, pero sin reglas claras de prueba, defensa y protección de terceros deja indefensos tanto a las víctimas del abusón anónimo como a los inocentes señalados por la mayoría.

## 3. Desplazamiento moral por multas mal calibradas

**Modelo.** Un agente afronta un esfuerzo `e` para cumplir una norma cuya infracción causa daño social `d`. Bajo norma moral informal (`cumpleBajoMoral m e`), infringir pesa `m` y el coste administrativo es `0`. Al sustituir el marco moral por una multa formal `f` (`cumpleBajoMulta f e`), infringir pasa a verse como pagar el precio `f` y se suma un coste administrativo y de vigilancia `a > 0` (`costeSocialRegimen`).

**Resultado.**

- **Norma moral suficiente:** si `e < m`, el agente cumple espontáneamente y el coste social total es `0`.
- **Efecto contraproducente de la multa débil:** si `e < m`, `f ≤ e`, `0 < d` y `0 < a`, introducir la multa rompe el cumplimiento (`cumpleBajoMulta f e = false`) y eleva el coste social de `0` a `d + a` (estrictamente peor que la norma moral e incluso que no intervenir sin gasto de gestión, pues `d < d + a`).
- **Desperdicio de la multa fuerte redundante:** si `e < m` y `e < f` con `0 < a`, la multa mantiene el cumplimiento, pero introduce un coste administrativo estricto (`0 < a`) que la norma moral evitaba.
- **Utilidad real cuando falta freno moral:** si `m ≤ e`, `e < f` y `a < d`, la moral informal fracasa (coste `d`), mientras la norma formal bien calibrada restaura el cumplimiento y reduce estrictamente el coste social (`a < d`).

[Desplazamiento moral por multa](../lean/Estudio_v46/DesplazamientoMoral.lean)

**Lectura.** El resultado formaliza el efecto empírico resumido por Herzog (2025) al citar el estudio de Gneezy y Rustichini (2000) sobre «the tendency of monetary incentives to "crowd out" the intrinsic motivation to act out of altruism or for the sake of the public good (... see also Gneezy/Rustichini's study on how a fine for late-coming parents at a day-care center increased their numbers because it was seen as a price (2000))» (en la misma línea de Bowles 1998, recogido en Bicchieri et al. 2023). Legislar y multar allí donde ya funcionaba la moral compartida no es inocuo: en el mejor caso desperdicia recursos de vigilancia, y en el peor sustituye el sentido del deber por un cálculo de precio o resquicio legal.

## 4. Complejidad legal como opacidad y barrera oculta de entrada

**Modelo.** Se enlazan directamente `Estudio_v40.Contrapesos` y `Estudio_v40.Reciprocidad` con el análisis de costes fijos de la [v0.45](estudio_v45.md). Un corpus legal de complejidad `L` sólo mantiene `transparenciaEfectiva L K = true` cuando no supera la capacidad finita de comprensión y auditoría de la ciudadanía corriente (`L ≤ K`). Además, cumplir un entramado normativo exige un gasto fijo administrativo o jurídico `f` (`viableBajoNorma m f := decide (f ≤ m)`), comparado entre un competidor pequeño (`mPeq`) y uno grande (`mGra`).

**Resultado.**

- **Reglas claras conservan el control ciudadano (v0.40):** si `L ≤ K`, `transparenciaEfectiva L K = true`; con revocación ciudadana (`true`), `(honesto, honesto)` es el único equilibrio sin colusión y la subsidiariedad supera estrictamente tanto a la centralización uniforme como a la descentralización sin suelo.
- **Hipercomplejidad apaga la transparencia:** si `K < L`, `transparenciaEfectiva L K = false`; aunque las leyes estén publicadas formalmente y exista revocación (`true`), reaparece el equilibrio estable de colusión `(corrupto, corrupto)` y la subsidiariedad pierde su ventaja.
- **Barrera oculta contra pequeños competidores (v0.45):** siempre que `fSimple ≤ mPeq < fComplejo ≤ mGra`, las reglas claras permiten operar a ambos, mientras la hiperregulación expulsa al pequeño (`false`) y conserva al grande (`true`) sin conceder ningún monopolio expreso en el texto de la ley.
- **Techo burocrático (v0.40):** para todo daño `d` y coste `c > 0` por capa, apilar `d + 1` capas cuesta estrictamente más que el daño original (`perdidaSocial d c 0 < perdidaSocial d c (d + 1)`).

[Complejidad legal, opacidad y barrera](../lean/Estudio_v46/ComplejidadComoBarrera.lean)

**Lectura.** Lon Fuller (1969 [1964]: 39, recogido en Rundle y Waldron 2026) fijó entre los ocho requisitos básicos del Estado de derecho «that such rules be general in scope and application, public, prospective, coherent, clear, stable, practicable, and there be congruence between official action and declared rule», y Rundle y Waldron (2026) subrayan que «law should be epistemically accessible: it should be a body of norms promulgated as public knowledge so that people can study it, internalize it, figure out what it requires of them, and use it as a framework for their plans and expectations and for settling their disputes with others». La prueba formal revela por qué esa claridad no es un adorno estilístico: **cuando un ordenamiento supera lo que una persona corriente puede auditar y pagar en papeleo, destruye por dentro los dos contrapesos de la v0.40 y la v0.45** —devuelve opacidad al árbitro y regala un monopolio de hecho a quien puede pagarse un departamento jurídico.

## 5. Criterio de cuatro filtros para ley sobrante y frontera subjetiva

**Modelo.** Se define `LeyEvaluada` con sus cuatro filtros explícitos: `pasaFiltroTercero` (protege a terceros, vulnerables o bienes comunes), `pasaFiltroAlternativa` (la moral y el acuerdo voluntario no bastan), `pasaFiltroCoste` (`costeTotal < danoEvitadoExtra`) y `pasaFiltroClaridadYAcceso` (`complejidad ≤ capacidadAuditoria` y `costeFijoCumplir ≤ margenPequeno`). Una ley está justificada (`esLeyJustificada`) si supera los cuatro; en caso contrario es sobrante (`esLeySobrante`). Para casos grises preventivos que superan los filtros objetivos, se define `apruebaPrecaucion umbral riesgo := decide (umbral ≤ riesgo)` y se conecta con las sociedades válidas de `Estudio_v42.MapaFrontera`.

**Resultado.**

- **Caracterización exacta:** `esLeyJustificada l = true` si y sólo si se cumplen simultáneamente las cinco condiciones de los cuatro filtros.
- **Refutación de «cero leyes»:** `leySueloMinimo` supera los cuatro filtros (`esLeyJustificada = true`, `esLeySobrante = false`), demostrando que existe un núcleo legal necesario que reduce el daño neto sin opacidad ni exclusión.
- **Independencia de los cuatro filtros:** se exhiben cuatro patologías concretas (`leyIntrusiva`, `leyRedundanteMoral`, `leyCostosa` y `leyHipercompleja`), cada una de las cuales pasa tres filtros y falla uno solo, quedando marcada como `esLeySobrante = true`.
- **Frontera objetiva/subjetiva (v0.42):** para todo par de umbrales de precaución `u1 < u2` y riesgo intermedio `u1 ≤ r < u2`, dos sociedades igualmente válidas bajo `Estudio42.CumpleMarco` (`sociedadBase` y `sociedadAlternativa`) discrepan con plena coherencia sobre conservar o simplificar la norma preventiva (`true` frente a `false`).

[Criterio de ley sobrante y frontera](../lean/Estudio_v46/CriterioLeySobrante.lean)

**Lectura.** John Stuart Mill (1859, cap. 1; véase también Stanton-Ife 2022) formuló el primer filtro al sostener que «the only purpose for which power can be rightfully exercised over any member of a civilised community, against his will, is to prevent harm to others». Añadir los otros tres filtros —alternativa moral suficiente, coste neto positivo y claridad con acceso igualitario— convierte esa intuición en una herramienta práctica contra la inflación legal sin caer en el extremo opuesto de desmantelar las garantías mínimas. Y trazar la frontera de la [v0.42](estudio_v42.md) evita la soberbia técnica: las leyes intrusivas, redundantes, ruinosas u opacas caen en la **zona objetiva** (bajo N1, N3 y N4), pero los umbrales intermedios de precaución pertenecen legítimamente a la decisión plural de cada comunidad.

## 6. Enumeraciones

`pruebas_v46.py` comprueba por enumeración exhaustiva los cuatro modelos con la biblioteca estándar de Python. [Enumeraciones](pruebas_v46.py)

- **Presión social y límites.** La moral y la reputación sostuvieron el cumplimiento sin ley en `925/925` casos con `tent < m + rep`; el anonimato sin freno falló en `10/10` casos; sancionar con coste propio fue dominado por abstenerse en `20/20`; el rumor falso castigó al inocente en `20/20` frente a `0/20` con garantía probatoria; y el bien común colapsó en `10/10` umbrales.
- **Desplazamiento moral.** Con moral suficiente (`e < m`), toda multa débil (`f ≤ e`) destruyó el cumplimiento y agravó el coste en `1250/1250` casos, y toda multa fuerte redundante desperdició gestión en `1375/1375`; cuando faltó freno moral (`m ≤ e`), la norma calibrada (`e < f`, `a < d`) redujo el coste social en `500/500` casos.
- **Complejidad legal.** Con reglas claras (`L ≤ K`), `(H, H)` fue el único equilibrio en `78/78` casos; al superar la capacidad de auditoría (`K < L`), la colusión `(C, C)` reapareció en `66/66` casos; el papeleo fijo complejo expulsó al pequeño y dejó al grande en `715/715` escenarios; y el techo burocrático se confirmó en `50/50` casos.
- **Criterio de ley sobrante.** De `16` combinaciones posibles de los cuatro filtros, exactamente `1/16` superó todos (núcleo mínimo), `15/16` fueron leyes sobrantes y los `4/4` fallos aislados confirmaron la independencia de cada filtro; en casos grises de precaución (`u1 ≤ r < u2`), dos sociedades válidas discreparon con coherencia en `165/165` combinaciones.

## 7. Qué cambia en el estudio

**Integración de moral informal, simplificación legal y transparencia en el mapa de las tres zonas ([v0.42](estudio_v42.md)):**

- **Zona objetiva:** dónde basta la presión social sin coerción y dónde fracasa estructuralmente (anonimato, castigo costoso, rumor sin pruebas, minorías atrapadas y bienes comunes), el desplazamiento moral por multas débiles, la ruptura de transparencia (`K < L`) y de libre entrada (`mPeq < fComplejo`) por hipercomplejidad legal, y los cuatro filtros independientes que detectan leyes sobrantes y justifican un núcleo legal mínimo.
- **Zona de solapamiento:** el diseño institucional que combina normas morales cotidianas, arbitraje imparcial con pruebas, pocas leyes inteligibles y revisión periódica para retirar normas caducas o excesivas ([v0.40](estudio_v40.md), [v0.45](estudio_v45.md)).
- **Zona subjetiva:** los casos grises de precaución ante riesgos intermedios, donde sociedades igualmente válidas eligen umbrales más cautos o más ligeros según sus prioridades y nivel real de confianza social.

**Lo que queda abierto.** Siguen abiertos cómo medir empíricamente en cada sector el umbral real donde la confianza informal deja de bastar, cómo diseñar mecanismos automáticos de caducidad y simplificación legal sin perder seguridad jurídica en reglas complejas de seguridad técnica, y las cuestiones pendientes sobre monopolios naturales y reparto de cuotas desiguales ([v0.43](estudio_v43.md), [v0.45](estudio_v45.md)).

## 8. Supuestos nuevos

Siguen vigentes el registro de la [v0.9](estudio_v09.md#7-registro-de-supuestos) y las filas añadidas de la v0.10 a la [v0.45](estudio_v45.md#8-supuestos-nuevos). Se añaden estas filas.

| Supuesto | Clase | Origen | Al retirarlo o variarlo |
|---|---|---|---|
| Peso moral y reputacional (`m + rep`), anonimato (`0`), coste personal de sancionar (`c > 0`) y rumor frente a prueba | Condiciones estructurales de normas informales (Mill 1859; Bicchieri et al. 2023; Hart 1961) | [v0.46](../lean/Estudio_v46/PresionSocialYLimites.lean) | Cuando `tent < m + rep`, la moral basta con coste `0`; al caer en anonimato, castigo costoso o rumor sin pruebas, la presión informal falla y exige garantías mínimas. [`presion_social_y_sus_limites`](../lean/Estudio_v46/PresionSocialYLimites.lean) |
| Sustitución del marco moral (`m`) por un precio explícito de multa (`f`) con coste de gestión `a > 0` | Mecanismo de desplazamiento motivacional (Gneezy y Rustichini 2000 vía Herzog 2025; Bowles 1998) | [v0.46](../lean/Estudio_v46/DesplazamientoMoral.lean) | Si ya regía `e < m`, una multa débil (`f ≤ e`) rompe el cumplimiento y empeora el coste social, y una multa fuerte desperdicia `a`; sólo cuando `m ≤ e` una regla calibrada (`e < f`, `a < d`) mejora el resultado. [`desplazamiento_moral_por_multa`](../lean/Estudio_v46/DesplazamientoMoral.lean) |
| Capacidad finita ciudadana de auditoría (`K`) y coste fijo de cumplimiento legal (`fComplejo`) frente al margen pequeño (`mPeq`) | Condición de claridad e igualdad ante la ley (Fuller 1969 vía Rundle y Waldron 2026; v0.40 y v0.45) | [v0.46](../lean/Estudio_v46/ComplejidadComoBarrera.lean) | Superar `K` apaga la transparencia efectiva y reabre la colusión `(corrupto, corrupto)`; superar `mPeq` expulsa al pequeño competidor y protege al grande sin nombrar monopolios. [`complejidad_legal_opacidad_y_barrera`](../lean/Estudio_v46/ComplejidadComoBarrera.lean) |
| Criterio conjunto de cuatro filtros (`LeyEvaluada`) y umbral de precaución (`apruebaPrecaucion`) | Criterio de ley sobrante y frontera de pluralismo (Mill 1859; Stanton-Ife 2022; v0.42) | [v0.46](../lean/Estudio_v46/CriterioLeySobrante.lean) | Fallar cualquiera de los cuatro filtros basta para marcar una ley como sobrante, existe núcleo mínimo necesario (`leySueloMinimo`) y en riesgos intermedios dos sociedades válidas discrepan legítimamente. [`criterio_ley_sobrante_y_frontera`](../lean/Estudio_v46/CriterioLeySobrante.lean) |

## 9. Interlocutores

| Resultado del estudio | Interlocutor | Relación |
|---|---|---|
| Presión social suficiente en grupos visibles y sus límites (v0.46) | Bicchieri, Muldoon y Sontuoso (2023 [2011]); Ostrom (2000); Mill (1859), cap. 1; Hart (1961) vía Green y Adams (2025) | Formaliza la fuerza real de las normas informales y a la vez sus fallos ante anonimato, castigo costoso, rumor sin pruebas y tiranía de la opinión dominante. |
| Desplazamiento moral por multas débiles y coste de multas redundantes (v0.46) | Gneezy y Rustichini (2000) vía Herzog (2025); Bowles (1998) vía Bicchieri et al. (2023) | Demuestra exactamente cuándo una multa empeora la conducta respecto a la norma moral y cuándo, al faltar base moral, una regla calibrada resulta necesaria. |
| Hipercomplejidad legal como opacidad y barrera oculta (v0.46) | Fuller (1969 [1964]) vía Rundle y Waldron (2026); v0.40 y v0.45 | Enlaza la claridad y accesibilidad del Estado de derecho directamente con el bloqueo de la colusión (v0.40) y la libre entrada de pequeños actores (v0.45). |
| Criterio de cuatro filtros para ley sobrante y frontera subjetiva (v0.46) | Mill (1859), cap. 1; Stanton-Ife (2022); v0.42 | Amplía el principio del daño con tres filtros estructurales verificables y fija dónde termina la crítica objetiva y empieza el umbral plural de precaución. |

## 10. Balance

La conclusión de la v0.46 cierra el puente entre la ética cotidiana y el diseño legal: **la moral compartida y la presión social sostienen gran parte de la convivencia con menos coste y más libertad que la coacción, y justifican recortar con firmeza los sistemas hiperlegislados —no para abolir toda norma común, sino para conservar pocas leyes claras, probatorias y auditables.** Cuando una norma no protege a terceros ni bienes comunes, sustituye una moral que ya funciona, cuesta más de lo que evita o se vuelve tan enrevesada que apaga la vigilancia ciudadana y ahoga al pequeño, sobra por razones estructurales. Conservar sólo el suelo mínimo que supera los cuatro filtros protege a la vez contra el abuso del más fuerte, contra la arbitrariedad de la mayoría y contra la captura oculta detrás de la complejidad legal.

## Fuentes

- Bicchieri, C., Muldoon, R. y Sontuoso, A. (2023 [2011]). «Social Norms». *Stanford Encyclopedia of Philosophy*, revisión sustantiva del 19 de diciembre de 2023. [Entrada](https://plato.stanford.edu/entries/social-norms/)
- Bowles, S. (1998). Citado según Bicchieri, Muldoon y Sontuoso (2023), «Social Norms», *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/social-norms/)
- Fuller, L. L. (1969 [1964]). *The Morality of Law*, ed. rev. New Haven: Yale University Press. Citado según Rundle y Waldron (2026), «The Rule of Law», *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/rule-of-law/)
- Gneezy, U. y Rustichini, A. (2000). Estudio sobre multas en guarderías citado según Herzog (2025), «Markets», *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/markets/)
- Green, L. y Adams, T. (2025 [2003]). «Legal Positivism». *Stanford Encyclopedia of Philosophy*, revisión sustantiva del 10 de octubre de 2025. [Entrada](https://plato.stanford.edu/entries/legal-positivism/)
- Hart, H. L. A. (1961). *The Concept of Law*. Oxford: Clarendon Press. Citado según Green y Adams (2025), «Legal Positivism», *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/legal-positivism/)
- Herzog, L. (2025 [2013]). «Markets». *Stanford Encyclopedia of Philosophy*, revisión sustantiva del 27 de agosto de 2025. [Entrada](https://plato.stanford.edu/entries/markets/)
- Mill, J. S. (1859). *On Liberty*, cap. 1. [Project Gutenberg](https://www.gutenberg.org/ebooks/34901)
- Ostrom, E. (2000). «Collective Action and The Evolution of Social Norms». *Journal of Economic Perspectives* 14(3): 137–158. Citado según Bicchieri, Muldoon y Sontuoso (2023), «Social Norms», *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/social-norms/)
- Rundle, K. y Waldron, J. (2026 [2016]). «The Rule of Law». *Stanford Encyclopedia of Philosophy*, revisión sustantiva del 17 de junio de 2026. [Entrada](https://plato.stanford.edu/entries/rule-of-law/)
- Stanton-Ife, J. (2022). «The Limits of Law». *Stanford Encyclopedia of Philosophy*, publicado el 29 de enero de 2022. [Entrada](https://plato.stanford.edu/entries/law-limits/)
