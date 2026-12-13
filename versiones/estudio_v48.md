# Estudio v0.48 · Experiencias místicas, testigos contradictorios y legitimación de gobiernos

¿Qué cambia en la frontera entre lo objetivo y lo subjetivo al admitir la posibilidad de vivir experiencias místicas —aunque puedan corresponder a estados alterados de la conciencia—, y qué ocurre cuando algunas culturas legitiman gobiernos sobre ellas? **No altera las reglas básicas de autoridad ni sustituye la verificación pública: una experiencia mística puede ser valiosa en la esfera privada y en comunidades voluntarias con salida libre, pero no distingue desde dentro su causa, no resuelve contradicciones entre testigos y, cuando se usa para legitimar un gobierno, destruye la transparencia y la revocación que frenan el abuso de poder. Primero, si una realidad trascendente y un estado alterado de conciencia producen la misma vivencia interna y el mismo relato observable ([v0.18](estudio_v18.md)), lo observado no decide ninguna de las dos hipótesis ni ninguna regla sobre lo vivido las separa; y si la coincidencia entre testigos nace de una fisiología o cultura compartida sin ventaja individual ([v0.26](estudio_v26.md)), multiplicar testigos conserva exactamente el empate. Segundo, cuando dos testigos o tradiciones invocan vivencias místicas incompatibles (Jones y Gellman 2026 [2004]), al menos uno falla necesariamente, la intensidad subjetiva de la convicción no desempata (Locke 1689, IV.19), y ninguna moral coherente ([v0.33](estudio_v33.md)) ni composible ([v0.34](estudio_v34.md)) puede aceptar la experiencia mística como título de autoridad por sí solo. Tercero, legitimar un gobierno en credenciales místicas privadas no auditables o en mandatos sagrados irrevocables convierte al gobernante en juez de su propia causa ([v0.40](estudio_v40.md)), mantiene vivo el equilibrio de colusión `(corrupto, corrupto)` en los tres perfiles defectuosos y hace perder la ventaja de la subsidiariedad; sólo la razón pública verificable (`L ≤ K`, [v0.46](estudio_v46.md)) con revocación ciudadana deja `(honesto, honesto)` como único equilibrio (Quong 2022). Cuarto, cuatro condiciones independientes —adhesión voluntaria, salida libre, ausencia de coacción sobre terceros y separación respecto al cargo público— (Locke 1689, *Letter Concerning Toleration*) ubican la espiritualidad mística en el mapa de las tres zonas ([v0.42](estudio_v42.md)).** [Demostraciones en Lean](../lean/Estudio_v48.lean)

La [v0.47](estudio_v47.md) se conserva íntegra.

## 1. El problema

La [v0.26](estudio_v26.md) ya estudió si las intuiciones y el relato de los estados místicos de William James (1902) sirven de indicio de algo mayor que la especie, y la [v0.27](estudio_v27.md) fijó que la lógica admite afirmar o descartar a Dios sin contradicción. Quedaban abiertas tres cuestiones con peso directo en la convivencia política y cultural:

1. Qué se sigue si admitimos a la vez que existen múltiples testigos de experiencias místicas y que esas vivencias podrían corresponder a estados alterados de la conciencia humana.
2. Qué ocurre cuando testigos o tradiciones místicas distintas relatan contenidos o mandatos mutuamente contradictorios.
3. Qué sucede estructuralmente en las culturas donde una vivencia mística, visión o mandato sagrado se invoca para legitimar un gobierno o blindar cargos públicos frente a los gobernados.

## 2. Causa trascendente frente a estado alterado y acuerdo de testigos

**Modelo.** Se definen dos mundos posibles (`MundoMistico`: `trascendente` y `estadoAlterado`) y el predicado `EsTrascendente`, junto con una observación común `obsMistica : MundoMistico → Bool := fun _ => true` que recoge que en ambos casos se vive una experiencia intensa y se produce el mismo relato. Se enlaza directamente con `Estudio18.Decide`, `Estudio18.NoRefuta` y `Estudio26.el_acuerdo_segun_el_origen`.

**Resultado.**

- **Indistinguibilidad por vivencia o relato (v0.18):** para todo mundo `w : MundoMistico`, la observación no decide `EsTrascendente` ni `¬ EsTrascendente`, y deja ambas hipótesis sin refutar (`NoRefuta`).
- **Imposibilidad de separación determinista:** ninguna regla `regla : Bool → R` basada únicamente en la vivencia o el relato observable devuelve resultados distintos en `trascendente` y en `estadoAlterado`.
- **Acuerdo por origen común (v0.26):** si el origen fisiológico o cultural compartido es independiente de la hipótesis trascendente (`Estudio26.Independiente`), la coincidencia de cualquier lista de testigos `ps` no constituye indicio.
- **Repetición sin ventaja individual (v0.26):** incluso con `k ≠ 0` testigos independientes, si una vivencia tiene la misma frecuencia bajo ambas causas (`cN * tH = cH * tN`), acumular `k` coincidencias conserva exactamente el empate (`cN ^ k * tH ^ k = cH ^ k * tN ^ k`).

[Causa y estado alterado](../lean/Estudio_v48/CausaYEstadoAlterado.lean)

**Lectura.** Quien atraviesa un estado místico sabe con certeza que tuvo esa experiencia, pero la experiencia en sí misma no decide su explicación causal frente a un estado alterado de conciencia compartido por cerebros humanos similares. Como recogen Richard Jones y Jerome Gellman (2026 [2004]), la validez verídica de una experiencia mística no se zanja con la mera vivencia aislada ni se refuta de golpe sólo por señalar un estado cerebral acompañante: permanece epistémicamente abierta, razón por la cual no puede operar como prueba pública vinculante para terceros.

## 3. Testigos místicos contradictorios y bloqueo de la autoridad

**Modelo.** Se formalizan dos testigos o tradiciones que invocan experiencias místicas para afirmar enunciados contrarios (`true` frente a `false`) y para exigir conductas contrarias a un ciudadano (`tituloMistico` sobre Carla, frente a `cumpleObediencia`), enlazando directamente con `Estudio33.titulos_enfrentados` y `Estudio34.puente_y_titulos_interpersonales`.

**Resultado.**

- **Error inevitable ante contradicción:** para toda verdad real `v : Bool`, si un testigo afirma `true` y otro `false`, nunca pueden acertar ambos (`¬ (v = true ∧ v = false)`) y al menos uno falla (`v ≠ true ∨ v ≠ false`).
- **La fuerza de la convicción no desempata:** si dos testigos enfrentados reportan la misma intensidad subjetiva (`intensA = intensB`), ningún criterio `criterio : Nat → R` basado en esa intensidad puede validar a uno y rechazar al otro.
- **Bloqueo lógico de la autoridad (v0.33):** `tituloMistico` está enfrentado (`Estudio33.Enfrentados`), de modo que no existe ninguna moral coherente donde la experiencia mística otorgue autoridad por sí sola (`¬ ∃ debe, DaAutoridad tituloMistico debe ∧ Coherente debe (!·)`).
- **Incompatibilidad en mundos posibles (v0.34):** `tituloMistico` está enfrentado en el mundo (`Estudio34.EnfrentadosMundo`), por lo que tampoco cabe en ninguna moral composible (`¬ ∃ debe, ... ∧ Composible`).

[Testigos contradictorios](../lean/Estudio_v48/TestigosContradictorios.lean)

**Lectura.** Jones y Gellman (2026 [2004]) señalan el peso directo de este problema: «Diversity of mystical claims, and especially any genuinely conflicting claims, would impact the Argument from Experience for the epistemic value of mystical experiences.» Tres siglos antes, John Locke (1689, Libro IV, cap. XIX, § 9) desmontó la apelación a la certeza interna con una frase tajante: «The strength of our persuasions is no evidence at all of their own rectitude: crooked things may be as stiff and inflexible as straight: and men may be as positive and peremptory in error as in truth.» Enlazado con la [v0.33](estudio_v33.md) y la [v0.34](estudio_v34.md), la consecuencia ética es exacta: cuando dos personas pueden invocar experiencias místicas incompatibles para mandar sobre un tercero, ese título no puede conferir autoridad política ni moral por sí solo.

## 4. Legitimación mística de gobiernos y ruptura del control del poder

**Modelo.** Se define `LegitimidadGobierno` por dos rasgos observables: si las razones que justifican el mando son auditables por los ciudadanos corrientes (`auditable`) y si los gobernados pueden destituir o revocar al gobernante (`revocable`). Se contraponen tres variantes de legitimación mística o sagrada (`gobiernoMisticoCerrado`, `gobiernoMisticoOpaco`, `gobiernoMandatoIrrevocable`) frente a `gobiernoPublicoRevocable`, enlazando directamente con `Estudio40.JuezPropio`, `Estudio40.Contrapesos`, `Estudio40.Reciprocidad` y `Estudio46.ComplejidadComoBarrera`.

**Resultado.**

- **Gobernante «iluminado» como juez en propia causa (v0.40):** si el aura sagrada sitúa al gobernante fuera de la sanción que aplica al ciudadano (`regimenAsimetrico s` con `0 < g < s`), abusar domina estrictamente para quien manda y viola `EsReciproco`; sólo bajo responsabilidad recíproca (`regimenReciproco s`) cumplir domina para gobernados y gobernantes.
- **Colusión en los tres perfiles defectuosos:** para todo perfil `lg` en el que falte auditabilidad pública o falte revocación (`(lg.auditable && lg.revocable) = false`), `(corrupto, corrupto)` es equilibrio de colusión con pago estrictamente mayor que `(honesto, honesto)`, y la arquitectura pierde su superioridad sobre la centralización uniforme (`¬ Estudio33.supera`).
- **Razón pública verificable y revocable (v0.40 y v0.46):** cuando el gobierno responde ante reglas claras dentro de la capacidad ciudadana de auditoría (`L ≤ K`, `transparenciaEfectiva L K = true`) y sujetas a revocación ciudadana (`true`), `(honesto, honesto)` queda como único equilibrio y la subsidiariedad supera tanto a la centralización uniforme como a la descentralización sin suelo.

[Legitimación política](../lean/Estudio_v48/LegitimacionPolitica.lean)

**Lectura.** Legitimar un gobierno en experiencias místicas privadas falla por una razón institucional concreta, no por desprecio hacia lo espiritual: **basa la obediencia obligatoria en una credencial inaccesible a quienes no vivieron esa experiencia y tiende a blindar al gobernante frente a la revocación ciudadana.** Jonathan Quong (2022 [2013]) resume así la exigencia alternativa de la razón pública (Rawls): «Public reason requires that the moral or political rules that regulate our common life be, in some sense, justifiable or acceptable to all those persons over whom the rules purport to have authority.» De hecho, incluso en tradiciones clásicas que hablaron de mandato sagrado —como la lectura de Mencio del Mandato del Cielo—, el freno real contra la tiranía sólo aparece cuando la legitimidad se evalúa por hechos observables por el pueblo y admite revocación ante el abuso.

## 5. Comunidades espirituales voluntarias y mapa de las tres zonas

**Modelo.** Se define `ComunidadEspiritual` mediante cuatro condiciones verificables: adhesión voluntaria (`adhesionVoluntaria`), salida libre sin castigo (`salidaLibre`), ausencia de coacción sobre terceros (`sinCoaccionATerceros`) y separación respecto al cargo público común (`cargoPublicoSeparado`). Se enlaza directamente con `Estudio37.tiraniaLocal` (minoría atrapada sin salida) y con el mapa de tres zonas de `Estudio42.MapaFrontera`.

**Resultado.**

- **Caracterización exacta y existencia no trivial:** `esEspiritualidadCompatible c = true` si y sólo si se cumplen simultáneamente las cuatro condiciones; `comunidadVoluntaria` las supera todas (`true`).
- **Independencia estricta de las cuatro condiciones:** cuatro patologías concretas (`pertenenciaForzada`, `sectaSinSalida`, `imposicionATerceros` y `teocraciaCargoPublico`) cumplen tres condiciones cada una y fallan exactamente una, quedando descartadas (`false`), mientras `Estudio37.tiraniaLocal.puedeSalir = false` confirma el bloqueo de salida.
- **Mapa de las tres zonas (v0.42):**
  - *Zona objetiva:* en toda sociedad válida (`CumpleMarco s`), los cargos comunes exigen transparencia verificable (`s.transparente = true`), revocación (`s.revocable = true`) y respeto a terceros (`¬ AdmisibleN3`).
  - *Zona de solapamiento:* dos sociedades válidas (`sociedadBase` y `sociedadAlternativa`) pueden albergar tradiciones comunitarias distintas mientras respeten las cuatro condiciones y el suelo común.
  - *Zona subjetiva:* dentro de la misma sociedad válida (`sociedadBase`), cultivar una práctica mística como fuente personal de sentido o compasión (`Estudio42.opcionPrivada true`) o vivir sin ella (`false`) son ambas plenamente legítimas sin dañar a terceros.

[Esfera espiritual y frontera](../lean/Estudio_v48/EsferaEspiritualYFrontera.lean)

**Lectura.** John Locke (1689, *A Letter Concerning Toleration*) trazó la línea que reconcilia libertad espiritual y gobierno auditable definiendo una iglesia o comunidad espiritual como «a voluntary society of men, joining themselves together of their own accord in order to the public worshipping of God in such manner as they judge acceptable to Him, and effectual to the salvation of their souls. I say it is a free and voluntary society. Nobody is born a member of any church». Junto con la segunda tesis de William James (1902, ya recogida en la [v0.26](estudio_v26.md)) —«No authority emanates from them which should make it a duty for those who stand outside of them to accept their revelations uncritically»—, el encaje queda limpio: la experiencia mística puede inspirar una vida personal honda y comunidades libres de cuidado mutuo ([v0.36](estudio_v36.md)), pero jamás sustituir el consentimiento, la prueba pública ni la revocación en el gobierno común.

## 6. Enumeraciones

`pruebas_v48.py` comprueba por enumeración exhaustiva los cuatro modelos con la biblioteca estándar de Python. [Enumeraciones](pruebas_v48.py)

- **Causa y estado alterado.** `0/4` reglas deterministas sobre la vivencia o relato separaron realidad trascendente de estado alterado; con igualdad de frecuencias (`cN * tH = cH * tN`), repetir `k` testigos conservó el empate en `430/430` casos.
- **Testigos contradictorios.** Ante afirmaciones opuestas al menos un testigo falló en `2/2` verdades (`0/2` aciertos simultáneos); ningún criterio de intensidad desempató convicciones iguales (`0/100`); y `0/4` morales coherentes o composibles aceptaron la experiencia mística como autoridad por sí sola.
- **Legitimación política.** Un gobernante sagrado impune prefirió abusar en `44/44` casos frente a `0/44` bajo reciprocidad; en los `3/3` perfiles sin auditabilidad pública o sin revocación reapareció la colusión `(C, C)`, mientras `1/1` perfil público revocable dejó `(H, H)` como único equilibrio (confirmado en `78/78` marcos claros `L ≤ K`).
- **Esfera espiritual y frontera.** De `16` perfiles comunitarios, exactamente `1/16` cumplió las cuatro condiciones (adhesión voluntaria, salida libre, sin coacción a terceros y separación del cargo público), `15/16` quedaron descartados y los `4/4` fallos aislados probaron su independencia.

## 7. Qué cambia en el estudio

**Extensión política y epistemológica de la v0.26 sobre el mapa de las tres zonas ([v0.42](estudio_v42.md)):**

- **Zona objetiva:** indistinguibilidad desde dentro entre causa trascendente y estado alterado cuando la vivencia observable coincide ([v0.18](estudio_v18.md)), error inevitable e imposibilidad de fundar autoridad por sí sola ante testigos místicos contradictorios ([v0.33](estudio_v33.md), [v0.34](estudio_v34.md)), y ruptura del control del poder (abuso asimétrico y colusión por opacidad o irrevocabilidad) cuando una vivencia privada legitima gobiernos ([v0.40](estudio_v40.md), [v0.46](estudio_v46.md)).
- **Zona de solapamiento:** comunidades espirituales o contemplativas voluntarias con salida libre, sin coacción sobre terceros y separadas de los cargos públicos comunes ([v0.37](estudio_v37.md)).
- **Zona subjetiva:** el valor vital, contemplativo o motivacional (por ejemplo, de compasión y cuidado práctico, [v0.36](estudio_v36.md)) que una experiencia mística puede tener para quien la vive, sea cual sea su origen.

**Lo que queda abierto.** Sigue abierta la cuestión empírica y metafísica de si existen experiencias místicas cuya explicación exceda un estado alterado cerebral (el estudio no lo afirma ni lo niega, igual que en la [v0.27](estudio_v27.md)), así como la transición histórica en sociedades donde tradiciones sagradas coexisten con instituciones cívicas en construcción.

## 8. Supuestos nuevos

Siguen vigentes el registro de la [v0.9](estudio_v09.md#7-registro-de-supuestos) y las filas añadidas de la v0.10 a la [v0.47](estudio_v47.md#8-supuestos-nuevos). Se añaden estas filas.

| Supuesto | Clase | Origen | Al retirarlo o variarlo |
|---|---|---|---|
| Observación idéntica `obsMistica` bajo causa trascendente y estado alterado de conciencia, más acuerdo con frecuencias empatadas | Representación epistémica (v0.18 y v0.26) | [v0.48](../lean/Estudio_v48/CausaYEstadoAlterado.lean) | Si existiera una prueba pública que sólo ocurriera en uno de los dos mundos, `obsMistica` dejaría de ser constante y decidiría entre ambos; mientras coincidan, ni la vivencia ni repetir testigos separan las causas. [`causa_y_estado_alterado`](../lean/Estudio_v48/CausaYEstadoAlterado.lean) |
| Testigos místicos que formulan enunciados o mandatos contrarios con igual intensidad subjetiva (`tituloMistico`) | Contramodelo de autoridad (Locke 1689, IV.19; Jones y Gellman 2026; v0.33–v0.34) | [v0.48](../lean/Estudio_v48/TestigosContradictorios.lean) | Al menos un testigo falla, la intensidad subjetiva no desempata y ninguna moral coherente ni composible admite la experiencia mística como título de autoridad por sí solo. [`testigos_contradictorios_y_autoridad`](../lean/Estudio_v48/TestigosContradictorios.lean) |
| Legitimación de gobierno caracterizada por auditabilidad ciudadana y revocación (`LegitimidadGobierno`) | Condición institucional de razón pública (Quong 2022; v0.40 y v0.46) | [v0.48](../lean/Estudio_v48/LegitimacionPolitica.lean) | Si falta auditabilidad pública (vivencia privada) o falta revocación (mandato sagrado irrevocable), reaparece la colusión `(corrupto, corrupto)` y el gobernante impune tiene incentivo a abusar; sólo con reglas claras (`L ≤ K`) y revocación queda `(honesto, honesto)`. [`legitimacion_mistica_rompe_control`](../lean/Estudio_v48/LegitimacionPolitica.lean) |
| Cuatro condiciones independientes de comunidad espiritual compatible (`ComunidadEspiritual`) | Delimitación de tolerancia religiosa y libertad de salida (Locke 1689; v0.37 y v0.42) | [v0.48](../lean/Estudio_v48/EsferaEspiritualYFrontera.lean) | Fallar cualquiera de las cuatro (adhesión voluntaria, salida libre, sin coacción a terceros o separación del cargo público) la vuelve incompatible; cumpliéndolas, encaja plenamente con la libertad privada y el pluralismo. [`esfera_espiritual_y_frontera`](../lean/Estudio_v48/EsferaEspiritualYFrontera.lean) |

## 9. Interlocutores

| Resultado del estudio | Interlocutor | Relación |
|---|---|---|
| Indistinguibilidad entre causa trascendente y estado alterado y límite del acuerdo (v0.48) | James (1902); Jones y Gellman (2026 [2004]); v0.18 y v0.26 | Formaliza por qué la vivencia interna y el relato compartido no deciden por sí solos entre explicación trascendente y estado cerebral alterado. |
| Testigos contradictorios, convicción subjetiva y bloqueo de autoridad (v0.48) | Locke (1689), *Essay* IV.19; Jones y Gellman (2026 [2004]); v0.33 y v0.34 | Prueba que la intensidad de la convicción no desempata testimonios contrarios y que la experiencia mística enfrentada no cabe como título de autoridad coherente. |
| Ruptura del control del poder en gobiernos de legitimidad mística (v0.48) | Rawls / Quong (2022 [2013]); v0.40 y v0.46 | Conecta la exigencia de razón pública directamente con la transparencia verificable y la revocación ciudadana necesarias para cerrar la colusión. |
| Comunidades espirituales voluntarias con salida libre y tres zonas (v0.48) | Locke (1689), *Letter Concerning Toleration*; James (1902); v0.37 y v0.42 | Separa la vida espiritual libre y valiosa en lo personal de la coacción sectaria o teocrática sobre terceros y cargos comunes. |

## 10. Balance

La v0.48 amplía la [v0.26](estudio_v26.md) al plano político y cultural: **el estudio no niega ni ridiculiza la experiencia mística, pero demuestra por qué no puede fundar gobiernos obligatorios.** Desde dentro, una vivencia intensa no separa por sí sola lo trascendente de un estado alterado de conciencia; ante testigos contradictorios, la convicción subjetiva no desempata; y en el gobierno común, apoyar la autoridad en credenciales privadas inauditables o irrevocables desactiva los controles que frenan el abuso. Su lugar legítimo —amplio y respetado— está en la libertad personal y en comunidades voluntarias con puerta de salida abierta, nunca por encima de la prueba pública ni de la revocación ciudadana.

## Fuentes

- James, W. (1902). *The Varieties of Religious Experience*, lecciones XVI y XVII, «Mysticism». [Project Gutenberg](https://www.gutenberg.org/ebooks/621)
- Jones, R. y Gellman, J. (2026 [2004]). «Mysticism». *Stanford Encyclopedia of Philosophy*, revisión sustantiva del 4 de septiembre de 2026. [Entrada](https://plato.stanford.edu/entries/mysticism/)
- Locke, J. (1689). *An Essay Concerning Human Understanding*, libro IV, cap. XIX («Of Enthusiasm»), § 9. [Wikisource](https://en.wikisource.org/wiki/An_Essay_Concerning_Human_Understanding/Book_IV/Chapter_XIX)
- Locke, J. (1689). *A Letter Concerning Toleration*. [Wikisource](https://en.wikisource.org/wiki/A_Letter_Concerning_Toleration)
- Quong, J. (2022 [2013]). «Public Reason». *Stanford Encyclopedia of Philosophy*, revisión sustantiva del 20 de abril de 2022. [Entrada](https://plato.stanford.edu/entries/public-reason/)
