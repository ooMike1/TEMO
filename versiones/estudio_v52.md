# Estudio v0.52 · Sistemas autónomos de IA: responsabilidad del operador, creador y estatuto moral

¿Debería la ley convertir todo sistema autónomo dirigido por inteligencia artificial en una persona jurídica aparte tutelada por el laboratorio que la creó, o qué exige realmente el marco del estudio para los sistemas autónomos que actúan sobre terceros? **Puesta a prueba con contramodelos, la fórmula «persona jurídica aislada + tutela perpetua del laboratorio» falla en tres puntos concretos, mientras una regla más simple —operador identificable con capacidad real de reparación o fondo compartido, responsabilidad del creador sólo por fallos o abusos previsibles de diseño o servicio, y separación total entre responsabilidad civil y precaución por posible sintiencia— encaja sin fricción con los siete pilares de la [v0.42](estudio_v42.md) y supera los cuatro filtros legales de la [v0.46](estudio_v46.md). Primero, constituir una IA como entidad aparte con capital limitado (`capIA < dano`) funciona como escudo de impunidad: deja daño sin reparar a la víctima (`topePago < dano`), borra la deuda remanente del operador («propiedad sin responsabilidad», Nissenbaum vía Noorman 2023; Bryson, Diamantis y Grant 2017 vía Müller 2026) y, aun plenamente capitalizada, ningún desembolso automático sin reconocimiento humano repara el daño moral ([v0.38](estudio_v38.md), [v0.39](estudio_v39.md)); lo decisivo no es la etiqueta «persona jurídica», sino la solvencia exigible del operador o de un fondo de actividad. Segundo, obligar al laboratorio creador a tutelar cada despliegue castiga el desarrollo abierto prudente ante abusos imprevisibles (`Estudio38.soloCausa`), expulsa con su coste fijo a laboratorios pequeños y universidades blindando oligopolios ([v0.45](estudio_v45.md), [v0.46](estudio_v46.md)) y concentra poder unilateral sin contrapesos ([v0.40](estudio_v40.md)); la regla por previsibilidad responsabiliza al creador ante fallos o riesgos previsibles sin eximir jamás al operador libre (`respondeB`). Tercero, los dos ejes —protección moral por precaución (`Estudio18.precaucion`, `Estudio43.NoCooperantes`) y exigencia civil de operador responsable— son completamente ortogonales (realizan las cuatro combinaciones de `Bool × Bool`), de modo que imitar habla humana no otorga estatuto moral a una herramienta actual y una posible sintiencia futura merecería protección pasiva al margen de figuras societarias. Cuarto, los cuatro requisitos de gobernanza de IA se caracterizan e independizan y sitúan el umbral de seguro o fondo previo obligatorio en el pluralismo razonable ([v0.42](estudio_v42.md)).** [Demostraciones en Lean](../lean/Estudio_v52.lean)

La [v0.51](estudio_v51.md) se conserva íntegra.

## 1. El problema

Cuando un sistema autónomo dirigido por IA opera en el mundo real —contrata, conduce, gestiona pagos o toma decisiones que afectan a terceros sin aprobación humana paso a paso— surge la llamada «brecha de responsabilidad» (*responsibility gap*, Matthias 2004 vía Noorman 2023). Una propuesta frecuente consiste en dotar a cada sistema autónomo de personalidad jurídica propia bajo tutela del laboratorio creador. Someter esa sugerencia al método del estudio permite comprobar tanto dónde falla la propuesta inicial como si la alternativa —exigir un operador identificable con respaldo real, acotar la responsabilidad del creador por previsibilidad y separar la responsabilidad civil del estatuto moral— encaja coherentemente con el resto del estudio sin contradecir ningún pilar.

## 2. Escudo de persona jurídica aislada frente a operador con respaldo real

**Modelo.** Se amplía `Estudio39.Respaldo` definiendo `personaJuridicaAislada dano capIA` como una liquidación donde la víctima sólo cobra hasta el capital `capIA` de la entidad IA (`topePago dano capIA`) y el operador detrás queda liberado (`deudaPendienteCulpable = 0`, `adelantaFondo = 0`). Se contrasta con `Estudio39.respaldoConRecobro`, con el reconocimiento ante daño moral (`Estudio38.reparadoMoral`) y con cualquier garantía solvente (`dano ≤ garantia`).

**Resultado.**

- **Escudo de impunidad por infracapitalización:** para todo `capIA < dano`, la persona jurídica IA aislada deja a la víctima con daño sin reparar (`recibeVictima < dano`), borra la deuda remanente del operador (`= 0`), suspende `Estudio39.CumpleRespaldoJusto` y reduce el coste soportado por debajo del daño real (`pagaCulpableHoy < dano`).
- **Operador identificable con fondo de respaldo (v0.39):** cuando `recursos < dano`, `respaldoConRecobro` cumple `CumpleRespaldoJusto`, repara íntegramente el daño material (`= dano`) y conserva deuda positiva del responsable.
- **Límite ante el daño moral (v0.38):** incluso si una entidad IA pagara cualquier suma `pago`, sin reconocimiento personal humano (`false`) el daño moral queda sin reparar (`¬ reparadoMoral d.moral ⟨pago, false⟩`).
- **Lo decisivo es la garantía solvente, no la etiqueta:** siempre que `dano ≤ garantia`, la cobertura material iguala `dano` con independencia de que exista o no personalidad jurídica aparte.

[Escudo de persona jurídica y operador](../lean/Estudio_v52/EscudoPersonaJuridicaYOperador.lean)

**Lectura.** Vincent C. Müller (2026 [2020], § 2.7) distingue con nitidez la discusión jurídica sobre entidades legales: «There is a wholly separate issue whether robots (or other AI systems) should be given the status of “legal entities”, or “legal persons” – in a sense in which natural persons, but also states, businesses or organisations are “legal entities”, namely they can have financial rights and liability, but not criminal liability (cf. Bryson, Diamantis, and Grant 2017; Bertolini and Aiello 2018).» A su vez, Merel Noorman (2023 [2012], § 3.2) recoge las barreras clásicas a la rendición de cuentas señaladas por Helen Nissenbaum: «Nissenbaum identified four barriers to accountability in society: (1) the problem of many hands, (2) the acceptance of computer bugs as an inherent element of large software systems, (3) using the computer as scapegoat and (4) ownership without liability.» El resultado formal confirma ese diagnóstico: crear una persona jurídica vacía convierte la máquina en chivo expiatorio y separa beneficio y responsabilidad, mientras exigir un operador identificable con respaldo o fondo compartido cierra la brecha sin ficciones.

## 3. Separación entre creador y operador frente a tutela obligatoria del laboratorio

**Modelo.** Se aplica `Estudio38.Transmision` a la cadena «laboratorio creador (A) → operador que despliega el sistema autónomo (B) → tercero dañado (C)», distinguiendo `despliegueAbiertoImprevisible := ⟨true, false, true, true⟩` (modelo abierto usado de forma abusiva e imprevisible por un tercero libre) de `despliegueConRiesgoPrevisible := ⟨true, true, true, true⟩` (fallo o abuso previsible al entregar el sistema o servicio). Se enlaza con `Estudio46.viableBajoNorma` para el coste fijo de tutela perpetua (`fTutela`) frente a la diligencia de diseño (`fDiseno`), y con `Estudio40.pagoUnico` para el poder unilateral de tutela sin contrapeso.

**Resultado.**

- **Fallo de la tutela ciega del creador:** hacer responder siempre al laboratorio por causalidad pura (`soloCausa`) castiga al creador prudente en `despliegueAbiertoImprevisible`, mientras la regla por previsibilidad lo absuelve (`¬ responsabilidadPrevisible`) manteniendo plenamente responsable al operador (`respondeB`).
- **Fallo de la exoneración total del creador:** ante `despliegueConRiesgoPrevisible`, el corte por tercero libre (`cortePorTercero`) eximiría al laboratorio imprudente, mientras la responsabilidad por previsibilidad obliga a ambos (creador y operador) y **nunca exonera al operador libre** (`∀ t, responsabilidadPrevisible t → t.libreB = true → respondeB t`).
- **Barrera contra modelos abiertos y pequeños laboratorios (v0.45–v0.46):** siempre que `fDiseno ≤ mPeq < fTutela ≤ mGra`, imponer tutela continua expulsa al pequeño laboratorio o universidad (`viableBajoNorma = false`) y blinda al gigante (`true`), mientras la diligencia razonable de diseño mantiene abierta la entrada a ambos (`true`, `true`).
- **Riesgo de tutela unilateral (v0.40):** concentrar control y apagado unilateral en el laboratorio sin contrapesos reproduce el incentivo estricto de abuso de un árbitro único (`pagoUnico .honesto < pagoUnico .corrupto`).

[Creador, operador y tutela](../lean/Estudio_v52/CreadorOperadorYTutela.lean)

**Lectura.** Merel Noorman (2023 [2012], § 1) resume el origen de la preocupación por la brecha de responsabilidad: «Indeed, Matthias argues that there is a growing ‘responsibility gap’: the more complex computer technologies become and the less human beings can directly control or intervene in the behavior of these technologies, the less we can reasonably hold human beings responsible for these technologies (Matthias, 2004).» Atribuir una tutela perpetua al laboratorio creador intenta cerrar esa brecha por el lado equivocado: destruye la competencia abierta, concentra poder en unos pocos gigantes y confunde el control del diseño con el control del despliegue. Separar la responsabilidad del creador (por fallos o riesgos previsibles de diseño o servicio) de la del operador concreto (por el despliegue y su cobertura de daños) cierra la brecha respetando tanto la justicia de la [v0.38](estudio_v38.md) como la libre entrada de la [v0.45](estudio_v45.md) y la [v0.46](estudio_v46.md).

## 4. Separación entre responsabilidad civil y estatuto moral

**Modelo.** Se define `EntidadEvaluada` con dos campos independientes: los indicios observables de sintiencia (`Estudio18.Indicios`) evaluados por `Estudio18.precaucion` (`proteccionMoralPrecaucion`), y si la entidad actúa de forma autónoma sobre terceros (`exigeOperadorResponsable`). Se analizan cuatro casos (`iaAutonomaActual` basada en `Estudio18.Caso.programa`, `iaFuturaBajoPrecaucion` basada en `Estudio18.Caso.robot`, `sintienteNoHerramienta` basada en `Estudio18.Caso.bebe` y `objetoInertePasivo`) junto con `Estudio43.proteccion_de_no_cooperantes`.

**Resultado.**

- **IA autónoma actual que imita habla humana:** `proteccionMoralPrecaucion iaAutonomaActual = false` (imitar lenguaje no confiere estatuto moral), pero `exigeOperadorResponsable iaAutonomaActual = true` (actuar sobre terceros sí exige operador responsable).
- **Sistema artificial futuro con indicios no imitados de sintiencia:** `proteccionMoralPrecaucion iaFuturaBajoPrecaucion = true` con independencia de la figura jurídica; y enlazado con la [v0.43](estudio_v43.md), la protección contra el sufrimiento se funda en la sintiencia (`proteccionPorSintiencia = true`) como protección pasiva, sin imponer deberes morales a quien no puede cumplir normas bajo `Estudio34.DeberImplicaPoder`.
- **Ortogonalidad completa:** los cuatro casos realizan exactamente las cuatro parejas `(false, true)`, `(true, true)`, `(true, false)` y `(false, false)` de `(proteccionMoralPrecaucion, exigeOperadorResponsable)`.

[Responsabilidad civil y estatuto moral](../lean/Estudio_v52/ResponsabilidadCivilYEstatutoMoral.lean)

**Lectura.** Vincent C. Müller (2026 [2020], § 2.7) sintetiza el consenso emergente en ética de la IA sobre el estatuto moral: «there is a trend in favour of the view that sentience is at least a necessary condition for moral status (Königs 2025).» Unificar «persona jurídica para cobrar daños» con «persona moral» comete un doble error: trata como casi-persona a software actual sin experiencia consciente y, al revés, supeditaría la protección de una hipotética mente artificial sintiente al régimen societario o propietario de un laboratorio. Mantener ambos planos separados alinea plenamente la gobernanza de la IA con la [v0.18](estudio_v18.md) y la [v0.43](estudio_v43.md).

## 5. Encaje con los siete pilares, criterio legal y mapa en tres zonas

**Modelo.** Se sintetiza la exigencia en cuatro condiciones independientes (`ReglaGobernanzaIA`: `operadorConRespaldo`, `creadorPorPrevisibilidad`, `separacionEstatutoMoral`, `controlYCompetenciaAbierta`), con existencia (`marcoJustoIA`) y cuatro patologías aisladas (`escudoPersonaVacia`, `tutelaCiegaLaboratorio`, `confusionPersonaMoral`, `tutelaSinContrapeso`). Se evalúa tanto `leyOperadorResponsableIA` como `leyTutelaObligatoriaLab` bajo los cuatro filtros de `Estudio46.esLeyJustificada`, y se integra la regla de umbral de seguro o fondo previo obligatorio (`exigeFondoPrevioIA`) en `Estudio42.MapaFrontera`.

**Resultado.**

- **Caracterización, existencia e independencia:** `esGobernanzaIACoherente r = true` si y sólo si cumple las cuatro condiciones; `marcoJustoIA` las cumple todas (`true`) y las cuatro patologías aisladas quedan descartadas (`false`).
- **Encaje con el criterio de ley sobrante (v0.46):** `leyOperadorResponsableIA` supera los cuatro filtros (`esLeyJustificada = true`, `esLeySobrante = false`), mientras `leyTutelaObligatoriaLab` queda descartada como ley sobrante (`esLeySobrante = true`) por opacidad y barrera fija contra pequeños equipos.
- **Mapa de las tres zonas (v0.42):**
  - *Zona objetiva:* totalmente compatible con los siete pilares de `CumpleMarco` (transparencia, revocación y veto a dañar terceros sin contradicción alguna).
  - *Zona de solapamiento:* ante sistemas autónomos de riesgo intermedio (`u1 ≤ r < u2`), dos sociedades igualmente válidas (`sociedadBase` y `sociedadAlternativa`) pueden elegir legítimamente umbrales distintos para exigir seguro o fondo previo obligatorio (`true` frente a `false`).
  - *Zona subjetiva:* dentro de la misma sociedad válida (`sociedadBase`), utilizar o no asistentes y herramientas de IA en la esfera privada sin dañar a terceros (`Estudio42.opcionPrivada true / false`) pertenece a la libertad personal.

[Encaje del marco y frontera IA](../lean/Estudio_v52/EncajeMarcoYFronteraIA.lean)

**Lectura.** La exigencia comprobada encaja de forma limpia con el resto del estudio sin añadir ningún octavo pilar ni engordar al Estado: simplemente aplica los pilares ya demostrados (reparación y fondo compartido de la [v0.38](estudio_v38.md)–[v0.39](estudio_v39.md), libre entrada y pocas leyes claras de la [v0.45](estudio_v45.md)–[v0.46](estudio_v46.md), control recíproco de la [v0.40](estudio_v40.md) y precaución ante posible sintiencia de la [v0.18](estudio_v18.md) y [v0.43](estudio_v43.md)) a un actor nuevo: los sistemas autónomos dirigidos por IA.

## 6. Enumeraciones

`pruebas_v52.py` comprueba por enumeración exhaustiva los cuatro modelos con la biblioteca estándar de Python. [Enumeraciones](pruebas_v52.py)

- **Escudo de persona jurídica y operador.** En `105/105` casos de infracapitalización (`capIA < dano`) la persona jurídica IA dejó daño sin reparar y exoneró al operador, frente a `105/105` reparaciones íntegras con respaldo y recobro; cuando existe garantía solvente (`dano ≤ garantia`), la cobertura material fue íntegra en `99/99` casos.
- **Creador, operador y tutela.** En `1/1` casos con abuso previsible y operador libre la responsabilidad del creador convivió sin eximir nunca al operador; y el coste fijo de tutela continua expulsó al laboratorio pequeño protegiendo al grande en `153/153` escenarios.
- **Responsabilidad civil y estatuto moral.** Los `4` casos arquetípicos y el recorrido de las `128` combinaciones realizaron las `4/4` parejas posibles de `(protección por precaución, operador responsable)`, confirmando su independencia total.
- **Encaje y frontera IA.** De `16` perfiles de gobernanza, exactamente `1/16` cumplió las cuatro condiciones, `15/16` quedaron descartados y los `4/4` fallos aislados probaron su independencia; exigir operador con respaldo pasó los `4` filtros de v0.46 mientras la tutela obligatoria del laboratorio quedó descartada; y dos sociedades válidas discreparon en umbrales de fondo previo en `165/165` casos.

## 7. Qué cambia en el estudio

**Integración de los sistemas autónomos de IA en la arquitectura existente sin añadir pilares nuevos ni sacrificar la libre entrada ([v0.42](estudio_v42.md), [v0.46](estudio_v46.md)):**

- **Zona objetiva:** descarte de la «persona jurídica IA infracapitalizada» como escudo de impunidad ([v0.38](estudio_v38.md), [v0.39](estudio_v39.md)), descarte de la tutela perpetua obligatoria del laboratorio por barrera oligopólica y poder unilateral ([v0.40](estudio_v40.md), [v0.45](estudio_v45.md), [v0.46](estudio_v46.md)), exigencia justificada de operador identificable con respaldo real junto a responsabilidad del creador por previsibilidad, y separación ortogonal entre responsabilidad civil y precaución por sintiencia ([v0.18](estudio_v18.md), [v0.43](estudio_v43.md)).
- **Zona de solapamiento:** el umbral concreto de riesgo a partir del cual se exige seguro o fondo previo obligatorio para desplegar sistemas autónomos de riesgo intermedio ([v0.42](estudio_v42.md)).
- **Zona subjetiva:** el uso o rechazo personal de herramientas y agentes de IA en la propia esfera privada sin dañar a terceros.

**Lo que queda abierto.** Siguen abiertos cómo auditar técnicamente en incidentes complejos qué parte del fallo proviene del modelo base y cuál del despliegue o adaptación del operador, qué evidencias empíricas futuras activarían en la práctica la regla de precaución en arquitecturas de IA no biológicas ([v0.18](estudio_v18.md)), y las cuestiones abiertas acumuladas en entregas anteriores ([v0.38](estudio_v38.md)–[v0.51](estudio_v51.md)).

## 8. Supuestos nuevos

Siguen vigentes el registro de la [v0.9](estudio_v09.md#7-registro-de-supuestos) y las filas añadidas de la v0.10 a la [v0.51](estudio_v51.md#8-supuestos-nuevos). Se añaden estas filas.

| Supuesto | Clase | Origen | Al retirarlo o variarlo |
|---|---|---|---|
| Persona jurídica IA aislada con capital `capIA` frente a operador con respaldo (`Estudio39.respaldoConRecobro`) y reconocimiento moral (`Estudio38.reparadoMoral`) | Reparación civil y responsabilidad no eludible (Müller 2026; Noorman 2023; v0.38 y v0.39) | [v0.52](../lean/Estudio_v52/EscudoPersonaJuridicaYOperador.lean) | Si `capIA < dano`, la entidad aparte deja daño sin reparar y exonera al operador; incluso con capital suficiente no repara el daño moral sin reconocimiento humano; lo decisivo es la solvencia exigible del operador o fondo. [`escudo_persona_juridica_y_operador`](../lean/Estudio_v52/EscudoPersonaJuridicaYOperador.lean) |
| Cadena creador–operador (`Estudio38.Transmision`), coste fijo de tutela (`fTutela`) frente a diligencia de diseño (`fDiseno`) y tutela unilateral (`Estudio40.pagoUnico`) | Responsabilidad escalonada y libre entrada (Noorman 2023; v0.38, v0.40 y v0.46) | [v0.52](../lean/Estudio_v52/CreadorOperadorYTutela.lean) | La tutela ciega castiga el desarrollo abierto prudente, expulsa a pequeños laboratorios y concentra poder unilateral; la previsibilidad responsabiliza al creador ante riesgos previsibles sin eximir nunca al operador libre. [`creador_operador_y_tutela`](../lean/Estudio_v52/CreadorOperadorYTutela.lean) |
| Doble eje ortogonal (`EntidadEvaluada`: `Estudio18.precaucion` frente a `actuaSobreTerceros`) y protección pasiva (`Estudio43.NoCooperantes`) | Separación entre estatuto moral y responsabilidad civil (Müller 2026; Birch 2024; v0.18 y v0.43) | [v0.52](../lean/Estudio_v52/ResponsabilidadCivilYEstatutoMoral.lean) | La IA actual que imita habla no activa precaución moral pero exige operador responsable; una entidad futura con indicios no imitados merece protección pasiva por sintiencia al margen de la figura civil. [`responsabilidad_civil_y_estatuto_moral`](../lean/Estudio_v52/ResponsabilidadCivilYEstatutoMoral.lean) |
| Cuatro condiciones independientes (`ReglaGobernanzaIA`), filtros de `Estudio46` y umbral plural de fondo previo (`exigeFondoPrevioIA`) sobre `Estudio42` | Encaje institucional y frontera plural (v0.42 y v0.46) | [v0.52](../lean/Estudio_v52/EncajeMarcoYFronteraIA.lean) | Exigir operador identificable con respaldo pasa los cuatro filtros de `Estudio46`, mientras la tutela obligatoria del laboratorio resulta ley sobrante; encaja con `CumpleMarco` y deja el umbral de seguro previo al pluralismo. [`encaje_marco_y_frontera_ia`](../lean/Estudio_v52/EncajeMarcoYFronteraIA.lean) |

## 9. Interlocutores

| Resultado del estudio | Interlocutor | Relación |
|---|---|---|
| Crítica a la persona jurídica IA infracapitalizada como escudo de impunidad (v0.52) | Bryson, Diamantis y Grant (2017) vía Müller (2026 [2020]), § 2.7; Nissenbaum vía Noorman (2023 [2012]), § 3.2; v0.38 y v0.39 | Formaliza cómo una entidad IA con responsabilidad limitada facilita «propiedad sin responsabilidad» y no cubre el daño moral, frente a un operador identificable con respaldo. |
| Separación entre creador (previsibilidad) y operador frente a tutela perpetua del laboratorio (v0.52) | Matthias (2004) vía Noorman (2023 [2012]), § 1; v0.38, v0.40, v0.45 y v0.46 | Cierra la brecha de responsabilidad sin destruir modelos abiertos, sin expulsar pequeños laboratorios y sin concentrar poder unilateral. |
| Separación ortogonal entre estatuto moral por precaución y responsabilidad civil (v0.52) | Müller (2026 [2020]), § 2.7; Birch (2024); v0.18 y v0.43 | Impide confundir una herramienta civil con una persona moral o supeditar la protección de posible sintiencia futura a figuras societarias. |
| Encaje con los siete pilares, filtros legales y pluralismo sobre seguros previos (v0.52) | v0.42 y v0.46 | Prueba que gobernar sistemas autónomos de IA no exige romper ningún pilar ni hipertrofiar el Estado, situando los umbrales preventivos en el pluralismo razonable. |

## 10. Balance

La v0.52 somete a prueba una propuesta jurídica muy discutida para la IA autónoma —crear una persona jurídica tutelada por el laboratorio— y muestra por qué choca con las garantías ya demostradas del estudio. A la vez comprueba que la alternativa sobria **encaja sin fricción con los siete pilares**: exigir detrás de todo sistema autónomo que actúe sobre terceros un **operador identificable con capacidad real de reparación o fondo compartido**, responsabilizar al creador sólo por fallos o abusos previsibles de diseño o servicio sin tutela monopolística, y mantener totalmente separada la responsabilidad civil de la regla de precaución por si algún día existiera duda seria de sintiencia artificial.

## Fuentes

- Birch, J. (2024). *The Edge of Sentience: Risk and Precaution in Humans, Other Animals, and AI*. Oxford University Press. [Acceso abierto](https://researchonline.lse.ac.uk/id/eprint/126246)
- Bryson, J. J., Diamantis, M. E. y Grant, T. D. (2017). «Of, for, and by the people: the legal lacuna of synthetic persons». *Artificial Intelligence and Law* 25: 273–291. Citado según Müller (2026), «Ethics of Artificial Intelligence and Robotics», *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/ethics-ai/)
- Matthias, A. (2004). «The Responsibility Gap: Ascribing Responsibility for the Actions of Learning Automata». *Ethics and Information Technology* 6: 175–183. Citado según Noorman (2023), «Computing and Moral Responsibility», *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/computing-responsibility/)
- Müller, V. C. (2026 [2020]). «Ethics of Artificial Intelligence and Robotics». *Stanford Encyclopedia of Philosophy*, revisión sustantiva del 27 de marzo de 2026. [Entrada](https://plato.stanford.edu/entries/ethics-ai/)
- Noorman, M. (2023 [2012]). «Computing and Moral Responsibility». *Stanford Encyclopedia of Philosophy*, revisión sustantiva del 2 de febrero de 2023. [Entrada](https://plato.stanford.edu/entries/computing-responsibility/)
