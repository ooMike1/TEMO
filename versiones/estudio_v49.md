# Estudio v0.49 · Registros abiertos sin árbitro único (blockchain y Bitcoin) y sus límites frente al mundo físico

¿Aporta algo al estudio la existencia innegable de Bitcoin y de los registros abiertos sin árbitro único (*blockchain*)? **No altera ninguna premisa moral básica, pero sí prueba un hecho institucional relevante y marca con precisión su límite: en reglas puramente digitales, la verificación abierta entre muchos participantes demuestra que se puede prescindir de un árbitro central y reforzar la salida real frente a abusos financieros, pero el código automático no puede sustituir al juicio humano vigilado sobre el mundo físico ni anula la concentración de poder o el colapso de bienes comunes. Primero, para reglas internas del registro (evitar doble gasto `gasto ≤ saldo` y fijar un tope de emisión `emitido + emisionExtra ≤ tope`), la verificación mecánica rechaza automáticamente cualquier abuso sin depender de un árbitro único impune ([v0.40](estudio_v40.md)), y contar con una vía abierta de salida con coste menor que el abuso (`cSalida < perdidaAbuso`) reduce la vulnerabilidad de la minoría atrapada ([v0.37](estudio_v37.md); Nakamoto 2008). Segundo, dentro del registro digital una entrega libre cumplida y un engaño o firma bajo amenaza producen exactamente la misma firma válida ([v0.18](estudio_v18.md)): ninguna regla puramente interna separa ambos casos, conectar el registro al mundo físico reintroduce un informador humano (oráculo) sujeto a los mismos riesgos de abuso y colusión de la [v0.40](estudio_v40.md), y existe un compromiso real entre ahorrar gestión sin fraude (`0 < cMed`) y proteger con mediación o depósito en garantía ante el fraude (`cMed < danoFraude`). Tercero, la seguridad sin Estado exige mayoría honesta (`poderAtacante < poderHonesto`, Nakamoto 2008), puede erosionarse por concentración de costes fijos o efectos de red ([v0.45](estudio_v45.md), [v0.46](estudio_v46.md)) y sigue ciega frente al colapso de bienes comunes físicos ([v0.43](estudio_v43.md), [v0.44](estudio_v44.md)). Cuarto, cuatro condiciones independientes —hecho digital interno, validación dispersa, externos cubiertos y participación voluntaria— delimitan cuándo basta el registro sin árbitro y sitúan el uso de pagos irreversibles frente a sistemas mediados en el mapa de tres zonas ([v0.42](estudio_v42.md)).** [Demostraciones en Lean](../lean/Estudio_v49.lean)

La [v0.48](estudio_v48.md) se conserva íntegra.

## 1. El problema

La [v0.40](estudio_v40.md) demostró que un árbitro único sin contrapeso tiene incentivo a abusar y que cerrar el control exige vigilancia recíproca, transparencia y revocación o salida; la [v0.44](estudio_v44.md) y la [v0.45](estudio_v45.md) situaron el dinero y la competencia libre dentro de un suelo común mínimo; y la [v0.48](estudio_v48.md) analizó el extremo de la autoridad opaca e inauditable. La existencia práctica de Bitcoin (Nakamoto 2008) y de las cadenas públicas de bloques plantea exactamente el extremo opuesto: **reglas contables y monetarias completamente verificables por cualquiera sin un árbitro central.**

Evaluar con rigor qué cambia y qué no cambia obliga a evitar tanto el escepticismo ciego como el entusiasmo ingenuo de «el código es ley»: hace falta separar (1) qué prueba de hecho la verificación abierta sin árbitro en lo puramente digital, (2) dónde se rompe al saltar al mundo físico (el puente del oráculo y la irreversibilidad ante el fraude o la coacción), (3) qué riesgos internos y externos sobreviven sin Estado (captura mayoritaria, concentración por costes fijos y bienes comunes físicos), y (4) qué parte corresponde a hechos objetivos y qué parte a libre elección plural ([v0.42](estudio_v42.md)).

## 2. Verificación abierta sin árbitro único y salida creíble

**Modelo.** Se define una cuenta digital con saldo, emisión acumulada y tope fijo (`EstadoCuenta`), junto a la regla mecánica `transicionValida e gasto emisionExtra := decide (gasto ≤ e.saldo ∧ e.emitido + emisionExtra ≤ e.tope)`, verificable de forma independiente por cualquier nodo. Se enlaza directamente con `Estudio40.pagoUnico`, `Estudio40.contrapesos_y_colusion`, `Estudio40.reciprocidad_en_subsidiariedad` y `Estudio37.tiraniaLocal`, y se modela la pérdida ante abuso financiero según exista o no salida abierta (`perdidaAnteAbuso`).

**Resultado.**

- **Verificación mecánica sin discrecionalidad:** toda transición que respeta saldo y tope queda aprobada (`true`), mientras cualquier intento de doble gasto (`e.saldo < gasto`) o emisión por encima del tope (`e.tope < e.emitido + emisionExtra`) resulta rechazado automáticamente (`false`).
- **Contraste con el árbitro único (v0.40):** un árbitro único sin contrapeso prefiere abusar (`pagoUnico .honesto < pagoUnico .corrupto`), mientras la transparencia abierta con capacidad de revocación o salida (`true, true`) deja `(honesto, honesto)` como único equilibrio y preserva la superioridad de la subsidiariedad sobre ambos extremos.
- **Salida real frente a bloqueo o confiscación (v0.37):** mientras `Estudio37.tiraniaLocal.puedeSalir = false` deja sin defensa a la minoría atrapada, disponer de una vía abierta de salida con coste menor que el abuso (`cSalida < perdidaAbuso`) reduce estrictamente la pérdida (`perdidaAnteAbuso cSalida perdidaAbuso true < perdidaAnteAbuso cSalida perdidaAbuso false`).

[Verificación sin árbitro](../lean/Estudio_v49/VerificacionSinArbitro.lean)

**Lectura.** Satoshi Nakamoto (2008) formuló el núcleo técnico de esta posibilidad con claridad: «What is needed is an electronic payment system based on cryptographic proof instead of trust, allowing any two willing parties to transact directly with each other without the need for a trusted third party.» En la filosofía del dinero, Boudewijn de Bruin, Lisa Herzog, Martin O'Neill y Joakim Sandberg (2023 [2018]) recogen cómo la aparición de Bitcoin reactivó el argumento de Hayek (1978 [1976]) sobre moneda privada y competencia monetaria: «Advocacy of private money creation has received a more recent stimulus with the rise of Bitcoin and other crypto-currencies, with some of Bitcoin’s advocates drawing on similar libertarian arguments to those offered by Hayek and Selgin». Para el estudio, lo importante no es la marca de una moneda concreta, sino el hecho constructivo demostrado: en reglas puramente digitales y auditables, el control abierto distribuido y la salida creíble son realizables sin depender de un único guardián central.

## 3. Frontera con el mundo físico, problema del puente (oráculo) e irreversibilidad

**Modelo.** Se definen dos mundos físicos (`MundoEntrega`: `cumplidoLibre` frente a `enganoOCoaccion`) que presentan exactamente la misma firma y saldo válidos dentro del registro digital (`obsRegistro : MundoEntrega → Bool := fun _ => true`), enlazando con `Estudio18.Decide` y `Estudio18.NoRefuta`. Para el informador externo que introduce hechos físicos en el código (el «oráculo»), se enlaza con `Estudio40.JuezPropio` y `Estudio40.Contrapesos`. Por último, se compara la pérdida social de un intercambio directo irreversible frente a un mecanismo de mediación o depósito en garantía (*escrow*) de coste `cMed` con y sin fraude (`perdidaIntercambio`).

**Resultado.**

- **Indistinguibilidad del mundo físico desde el registro (v0.18):** para todo mundo `w : MundoEntrega`, el registro digital no decide `EsAcuerdoJusto` ni `¬ EsAcuerdoJusto`, deja ambas hipótesis sin refutar (`NoRefuta`), y ninguna regla determinista basada únicamente en el registro digital separa un acuerdo libre cumplido de una estafa o firma bajo coacción.
- **Reaparición del árbitro en el puente físico (v0.40):** un informador externo impune (`regimenAsimetrico s` con `0 < g < s`) tiene incentivo estricto a falsear datos o abusar y rompe la reciprocidad; y entre dos oráculos sin transparencia o sin revocación (`(t && r) = false`), reaparece la colusión `(corrupto, corrupto)`.
- **Compromiso real entre irreversibilidad y mediación:** sin fraude (`hayFraude = false`) y con `0 < cMed`, el pago directo irreversible ahorra estrictamente el coste de mediación (`0 < cMed`); pero ante fraude, robo de claves o incumplimiento físico (`hayFraude = true`) con `cMed < danoFraude`, el depósito en garantía o mediación reduce estrictamente la pérdida frente a la ejecución irreversible ciega (`cMed < danoFraude`).

[Frontera con el mundo físico](../lean/Estudio_v49/FronteraMundoFisico.lean)

**Lectura.** El resultado desmonta la consigna de que el código automático hace innecesaria la justicia humana: una cadena de bloques verifica con precisión matemática si una clave firmó una orden digital, pero **no puede verificar por sí sola consentimiento libre (N4), calidad de un bien físico, engaño ni culpa frente a azar ([v0.38](estudio_v38.md)).** Curiosamente, el propio Nakamoto (2008) reconoció de forma explícita esta asimetría en la introducción del artículo original: «Transactions that are computationally impractical to reverse would protect sellers from fraud, and routine escrow mechanisms could easily be implemented to protect buyers.» En cuanto se cruza la frontera hacia hechos del mundo físico o se protegen disputas entre partes, reaparecen los mediadores y oráculos humanos —y con ellos, intacta, la exigencia de control recíproco, transparencia y revocación de la [v0.40](estudio_v40.md).

## 4. Concentración de validación y ceguera ante bienes comunes físicos

**Modelo.** Se define la seguridad del consenso abierto frente a captura mayoritaria mediante `redSegura poderHonesto poderAtacante := decide (poderAtacante < poderHonesto)`, enlazando después con las barreras por coste fijo de `Estudio46.viableBajoNorma`, el efecto de red de `Estudio45.nuevoTamanoRed1`, y el colapso de bienes comunes bajo incentivos privados sin coste externo de `Estudio44.cegueras_del_precio_solo` y `Estudio43.colapsa`.

**Resultado.**

- **Seguridad condicionada a la dispersión de poder:** `redSegura h a = true ↔ a < h`; la red resiste con mayoría honesta (`a < h`), pero cae (`false`) en cuanto una coalición o concentración alcanza `h ≤ a`.
- **Tendencia a la concentración sin Estado (v0.45 y v0.46):** si operar un validador exige un coste fijo `F` que supera el margen del participante pequeño pero no el del grande (`fSimple ≤ mPeq < F ≤ mGra`), el coste fijo expulsa al pequeño (`false`) y conserva al grande (`true`); además, el efecto de red amplía toda ventaja inicial (`n₂ < n₁ < nuevoTamanoRed1 n₁ n₂`).
- **Ceguera ante bienes comunes físicos (v0.43 y v0.44):** para toda capacidad común `u ≥ 1` y toda recompensa interna `b > 0`, si el protocolo no incorpora el daño sobre recursos compartidos (`costeCobrado = 0`), aprueba privadamente la actividad y `u + 1` participantes colapsan el bien común (`colapsa u (u + 1) = true`), mientras sólo una cuota sostenible (`EsCuotaSostenible`) evita el colapso.

[Concentración y comunes](../lean/Estudio_v49/ConcentracionYComunes.lean)

**Lectura.** Nakamoto (2008) fijó de entrada la condición exacta de seguridad: «As long as a majority of CPU power is controlled by nodes that are not cooperating to attack the network, they’ll generate the longest chain and outpace attackers.» Retirar al Estado no elimina por arte de magia las dinámicas de concentración probadas en la [v0.45](estudio_v45.md) (economías de escala en equipamiento de validación, agrupación en grandes operadores y efecto de red) ni internaliza por sí solo impactos externos sobre bienes compartidos físicos ([v0.43](estudio_v43.md), [v0.44](estudio_v44.md)). La descentralización técnica es una condición empírica que puede degradarse si no se vigilan las barreras de entrada y los recursos comunes.

## 5. Cuatro condiciones de uso adecuado y mapa de las tres zonas

**Modelo.** Se define `CasoRegistro` con cuatro condiciones independientes para que un registro abierto sin árbitro funcione adecuadamente sin exigir arbitraje externo de fondo: hecho puramente digital (`hechoPuramenteDigital`), validación dispersa (`poderAtacante < poderHonesto`), externos cubiertos (`externosCubiertos`) y participación voluntaria (`participacionVoluntaria`). Para el pluralismo entre pagos irreversibles y mediación se define `prefiereIrreversible umbral riesgo := decide (riesgo < umbral)`, enlazando con `Estudio42.MapaFrontera`.

**Resultado.**

- **Caracterización exacta y existencia no trivial:** `esAdecuadoSinArbitro r = true` si y sólo si se cumplen simultáneamente las cuatro condiciones; `registroAbiertoValido` las supera todas (`true`).
- **Independencia estricta de las cuatro condiciones:** cuatro patologías concretas (`contratoFisicoSinOraculo`, `redCapturadaPorMayoria`, `consumoSinLimiteComun` y `adopcionForzada`) cumplen tres condiciones cada una y fallan exactamente una, quedando descartadas (`false`).
- **Mapa de las tres zonas (v0.42):**
  - *Zona objetiva:* en toda sociedad válida (`CumpleMarco s`), los asuntos físicos comunes siguen exigiendo transparencia verificable, revocación ciudadana y veto a dañar terceros; la tecnología digital complementa la auditoría y la salida, pero no sustituye el suelo común.
  - *Zona de solapamiento:* ante riesgos intermedios de fraude (`u1 ≤ r < u2`), dos sociedades igualmente válidas (`sociedadBase` y `sociedadAlternativa`) discrepan legítimamente sobre favorecer pagos irreversibles directos (`true`) o exigir mecanismos mediados (`false`).
  - *Zona subjetiva:* dentro de la misma sociedad válida (`sociedadBase`), elegir voluntariamente pagar o ahorrar en un medio digital abierto sin intermediario (`Estudio42.opcionPrivada true`) o en un sistema mediado reversible (`false`), sin dañar a terceros, es una decisión privada libre.

[Herramienta y frontera](../lean/Estudio_v49/HerramientaYFrontera.lean)

**Lectura.** Igual que el cálculo con precios en la [v0.44](estudio_v44.md), un registro abierto sin árbitro es una **herramienta acotada**, no un sustituto universal de la moral ni de la ley. Cuando opera dentro de sus cuatro condiciones, aporta un bien institucional tangible: contabilidad auditable y una salida voluntaria real frente a la captura monetaria. Fuera de ellas —ante hechos físicos, disputas con engaño, concentración de validadores o daños sobre bienes comunes— sigue necesitando el mismo suelo común bajo control recíproco que el resto del estudio.

## 6. Enumeraciones

`pruebas_v49.py` comprueba por enumeración exhaustiva los cuatro modelos con la biblioteca estándar de Python. [Enumeraciones](pruebas_v49.py)

- **Verificación sin árbitro.** La regla mecánica aprobó `510/510` transiciones válidas, rechazó `1500/1500` intentos de doble gasto y `1980/1980` emisiones fuera de tope; y disponer de salida abierta (`cSalida < perdidaAbuso`) redujo la pérdida en `45/45` escenarios.
- **Frontera con el mundo físico.** `0/4` reglas sobre el registro digital distinguieron entrega libre de fraude o coacción; un oráculo impune prefirió abusar en `44/44` casos y dos oráculos admitieron colusión en `3/3` perfiles sin circuito completo; sin fraude el pago directo ahorró gestión en `90/90` casos, mientras con fraude la mediación redujo la pérdida en `45/45`.
- **Concentración y bienes comunes.** La red resistió en `45/45` casos con mayoría honesta (`a < h`) y cayó en `55/55` con captura mayoritaria (`h ≤ a`); el coste fijo de validación expulsó al pequeño participante en `715/715` escenarios, el efecto de red amplió ventajas en `55/55`, y sin cuota externa el incentivo interno colapsó el bien común en `50/50` casos.
- **Herramienta y frontera.** De `16` perfiles de uso, exactamente `1/16` cumplió las cuatro condiciones (hecho digital, mayoría honesta, externos cubiertos y voluntariedad), `15/16` quedaron descartados y los `4/4` fallos aislados probaron su independencia; ante riesgo intermedio de fraude (`u1 ≤ r < u2`), dos sociedades válidas discreparon con coherencia en `165/165` combinaciones.

## 7. Qué cambia en el estudio

**Integración de los registros abiertos verificables sin árbitro en la arquitectura de sociedad abierta ([v0.40](estudio_v40.md), [v0.42](estudio_v42.md), [v0.44](estudio_v44.md)–[v0.45](estudio_v45.md)):**

- **Zona objetiva:** en reglas puramente digitales, la verificación abierta elimina la discrecionalidad de un árbitro único y aporta salida creíble mientras `poderAtacante < poderHonesto`; pero el registro digital no decide hechos físicos ni consentimiento (N4), todo oráculo físico reproduce el problema del árbitro ([v0.40](estudio_v40.md)), las economías de escala y efectos de red pueden concentrar la validación ([v0.45](estudio_v45.md)) y el protocolo sigue ciego ante bienes comunes físicos ([v0.43](estudio_v43.md)).
- **Zona de solapamiento:** el diseño híbrido que combina contabilidad abierta o salida monetaria con depósitos en garantía (*escrow*), mediación revisable y umbrales plurales frente al riesgo de fraude ([v0.42](estudio_v42.md)).
- **Zona subjetiva:** la elección personal y voluntaria entre medios de pago irreversibles sin intermediario y sistemas mediados reversibles cuando no se daña a terceros.

**Lo que queda abierto.** Siguen abiertos qué mecanismos concretos de consenso minimizan mejor a la vez la concentración de validadores y el consumo de recursos comunes físicos, cómo diseñar sistemas de oráculos distribuidos resistentes a sobornos en disputas complejas, y las cuestiones abiertas de entregas anteriores ([v0.43](estudio_v43.md)–[v0.48](estudio_v48.md)).

## 8. Supuestos nuevos

Siguen vigentes el registro de la [v0.9](estudio_v09.md#7-registro-de-supuestos) y las filas añadidas de la v0.10 a la [v0.48](estudio_v48.md#8-supuestos-nuevos). Se añaden estas filas.

| Supuesto | Clase | Origen | Al retirarlo o variarlo |
|---|---|---|---|
| Regla mecánica interna (`transicionValida`: `gasto ≤ saldo`, `emitido + emisionExtra ≤ tope`) y salida abierta con coste `cSalida < perdidaAbuso` | Mecanismo de verificación abierta y salida (Nakamoto 2008; v0.37 y v0.40) | [v0.49](../lean/Estudio_v49/VerificacionSinArbitro.lean) | Bloquea mecánicamente doble gasto y emisión fuera de regla sin árbitro único, y reduce la pérdida frente a quedar atrapado sin salida (`tiraniaLocal`). [`verificacion_abierta_sin_arbitro`](../lean/Estudio_v49/VerificacionSinArbitro.lean) |
| Observación interna idéntica (`obsRegistro`) para entrega libre y engaño/coacción, oráculo externo (`Estudio40`) y compromiso `perdidaIntercambio` | Frontera digital/física y mediación (Nakamoto 2008; v0.18 y v0.40) | [v0.49](../lean/Estudio_v49/FronteraMundoFisico.lean) | El registro solo no decide consentimiento ni entrega física; un oráculo sin control recíproco abusa o colude; sin fraude el pago directo ahorra `cMed`, pero con fraude la mediación ahorra `danoFraude - cMed`. [`frontera_fisica_y_oraculo`](../lean/Estudio_v49/FronteraMundoFisico.lean) |
| Seguridad por mayoría honesta (`poderAtacante < poderHonesto`), coste fijo de validación `F` y ausencia de coste externo sobre bien común (`0`) | Límites internos y externos de redes sin Estado (Nakamoto 2008; v0.43–v0.46) | [v0.49](../lean/Estudio_v49/ConcentracionYComunes.lean) | Al caer `a < h`, cae la seguridad sin árbitro; costes fijos altos y efecto de red concentran la validación; y sin cuota externa, `u + 1` participantes colapsan el bien común físico. [`concentracion_y_bienes_comunes`](../lean/Estudio_v49/ConcentracionYComunes.lean) |
| Cuatro condiciones independientes de uso sin árbitro (`CasoRegistro`) y umbral plural de irreversibilidad (`prefiereIrreversible`) | Delimitación de herramienta y mapa de tres zonas (de Bruin et al. 2023; v0.42) | [v0.49](../lean/Estudio_v49/HerramientaYFrontera.lean) | Fallar cualquiera de las cuatro condiciones invalida operar sin árbitro; ante riesgo intermedio `u1 ≤ r < u2`, dos sociedades válidas discrepan legítimamente sobre pago irreversible frente a mediado. [`herramienta_digital_y_frontera`](../lean/Estudio_v49/HerramientaYFrontera.lean) |

## 9. Interlocutores

| Resultado del estudio | Interlocutor | Relación |
|---|---|---|
| Verificación abierta de reglas digitales y salida sin permiso (v0.49) | Nakamoto (2008); Hayek (1978 [1976]) vía de Bruin et al. (2023 [2018]); v0.37 y v0.40 | Aporta un ejemplo constructivo real de verificación distribuida y salida monetaria sin árbitro central en reglas internas. |
| Frontera digital/física, problema del oráculo e irreversibilidad frente a *escrow* (v0.49) | Nakamoto (2008); v0.18, v0.38 y v0.40 | Prueba por qué las firmas digitales no verifican hechos físicos ni consentimiento, y por qué mediar disputas físicas reintroduce el control recíproco del árbitro. |
| Captura mayoritaria, concentración por costes fijos y bienes comunes físicos (v0.49) | Nakamoto (2008); v0.43, v0.44, v0.45 y v0.46 | Muestra que retirar al Estado no suprime el riesgo de concentración mayoritaria ni internaliza daños sobre recursos compartidos. |
| Criterio de cuatro condiciones y pluralismo entre irreversibilidad y mediación (v0.49) | de Bruin, Herzog, O'Neill y Sandberg (2023 [2018]); v0.42 y v0.44 | Ubica las cadenas de bloques como herramienta valiosa pero acotada dentro de un suelo común justo. |

## 10. Balance

La v0.49 cierra el arco abierto en la [v0.48](estudio_v48.md) mirando el polo opuesto de la verificación pública: **si la legitimación mística falla porque nadie corriente puede auditarla, los registros abiertos sin árbitro demuestran hasta dónde puede llegar la auditoría mecánica —y exactamente dónde se detiene.** En reglas puramente digitales y con validación dispersa, Bitcoin y las cadenas de bloques prueban de hecho que se puede auditar sin árbitro único y preservar una salida creíble frente al abuso financiero. Pero en cuanto entran hechos del mundo físico, robos de claves, engaños, concentración de validadores o bienes comunes compartidos, el código automático no sustituye a la justicia humana con pruebas, control recíproco y revocación ciudadana.

## Fuentes

- de Bruin, B., Herzog, L., O'Neill, M. y Sandberg, J. (2023 [2018]). «Philosophy of Money and Finance». *Stanford Encyclopedia of Philosophy*, revisión sustantiva del 10 de marzo de 2023. [Entrada](https://plato.stanford.edu/entries/money-finance/)
- Hayek, F. A. (1978 [1976]). *Denationalisation of Money*. Citado según de Bruin, Herzog, O'Neill y Sandberg (2023), «Philosophy of Money and Finance», *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/money-finance/)
- Nakamoto, S. (2008). «Bitcoin: A Peer-to-Peer Electronic Cash System». [Nakamoto Institute](https://nakamotoinstitute.org/library/bitcoin/) · [bitcoin.org](https://bitcoin.org/bitcoin.pdf)
