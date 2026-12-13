# Estudio v0.51 · Reforma prudente, caducidad normativa, portabilidad y segunda oportunidad

¿Cómo puede una sociedad abierta mejorar en el tiempo sin provocar grandes desastres y mantener sano un marco legal mínimo sin que la complejidad, los monopolios de red o las deudas impagables lo degraden desde dentro? **Las entregas anteriores fijaron una foto de qué reglas convienen ([v0.37](estudio_v37.md)–[v0.50](estudio_v50.md)), pero aún faltaba demostrar la regla de viaje en el tiempo y cerrar tres huecos prácticos abiertos en [v0.39](estudio_v39.md), [v0.45](estudio_v45.md) y [v0.46](estudio_v46.md). Primero, bajo incertidumbre sobre si una reforma será beneficiosa o dañina, probarla en una comunidad piloto con marcha atrás (`cRev < (n * T - 1) * d`) acota la pérdida y evita la ruina social que provoca imponerla de golpe a toda la sociedad, al coste explícito de retrasar `(n - 1) * g` si resulta buena —y con el límite inverso de que esperar ante un umbral irreversible ya inminente cruza el colapso (`Estudio43.colapsa`). Segundo, incluso partiendo de un marco mínimo transparente (`L0 ≤ K`), acumular leyes sin poda rebasa la capacidad ciudadana de auditoría en tiempo finito (`t = K - L0 + 1`), apaga la transparencia y reabre la colusión de los árbitros ([v0.40](estudio_v40.md), [v0.46](estudio_v46.md)); sólo la poda periódica acotada al suelo mínimo (`Lmin ≤ L0 ≤ K`, `a ≤ p`) preserva indefinidamente tanto las garantías básicas como la transparencia. Tercero, ante monopolios nacidos del efecto de red ([v0.45](estudio_v45.md)), combinar interoperabilidad y portabilidad sin fricción (`cCambio = 0`) cancela la ventaja de tamaño y devuelve la competencia por calidad sin un regulador que fije precios —mientras un coste de cambio residual mantiene el encierro y un estándar técnico pesado expulsa al pequeño innovador. Cuarto, al cobrar deudas de un culpable ([v0.39](estudio_v39.md)), proteger su mínimo vital (`mVital < ing`) y cobrar sobre el excedente durante varios periodos (`ing < T * (ing - mVital)`) recobra estrictamente más dinero incluso para la víctima que un embargo asfixiante, y un horizonte finito de segunda oportunidad evita la servidumbre perpetua sin caer en el perdón ciego; los cuatro requisitos se independizan y ubican en el mapa de tres zonas ([v0.42](estudio_v42.md)).** [Demostraciones en Lean](../lean/Estudio_v51.lean)

La [v0.50](estudio_v50.md) se conserva íntegra.

## 1. El problema

Hasta la v0.50, el estudio había delimitado qué garantías mínimas sostienen una sociedad abierta y por qué tanto la ausencia total de suelo común como el exceso de leyes rompen resultados concretos. Quedaba, sin embargo, el paso de la foto fija al **funcionamiento en el tiempo**: cómo introducir reformas sin jugarse el todo por el todo, cómo impedir que un marco claro se vuelva opaco por simple acumulación de normas, cómo neutralizar monopolios digitales de red sin crear un regulador discrecional de precios y cómo cobrar deudas reparadoras sin aplastar la subsistencia ni la capacidad futura de pagar.

## 2. Reforma gradual reversible frente a reforma total e irreversibilidad

**Modelo.** En una sociedad de `n ≥ 2` comunidades y horizonte `T ≥ 2` periodos se evalúa una reforma incierta que puede generar ganancia `g > 0` o daño `d > 0` por comunidad y periodo. Se comparan dos estrategias: imponerla de golpe y sin vuelta atrás en las `n` comunidades (`gananciaTotal := n * T * g`, `danoTotal := n * T * d`) frente a probarla en `1` comunidad piloto durante el primer periodo y extenderla si funciona o revertirla con coste `cRev` si falla (`gananciaPiloto := g + n * (T - 1) * g`, `danoPiloto := d + cRev`), frente a un umbral de ruina social `R` (`arruinaSociedad R perdida`). Como límite inverso, se enlaza con `Estudio43.colapsa` un escenario donde la demora añade `cargaInercia` sobre un techo `u` frente a una acción inmediata `cargaSegura`.

**Resultado.**

- **Acotación de catástrofe y evitación de ruina:** para todo `2 ≤ n`, `2 ≤ T`, `0 < d`, siempre que `cRev < (n * T - 1) * d` y `d + cRev ≤ R < n * T * d`, el piloto pierde estrictamente menos (`danoPiloto < danoTotal`), evita la ruina (`arruinaSociedad = false`) y la reforma total la provoca (`true`). Además, la ventaja en el peor caso vale si y sólo si `d + cRev < n * T * d` (reversibilidad real).
- **Coste explícito de prudencia:** si la reforma resulta beneficiosa (`0 < g`), el piloto deja de ganar exactamente `(n - 1) * g` durante el primer periodo (`gananciaPiloto + (n - 1) * g = gananciaTotal`, luego `gananciaPiloto < gananciaTotal`).
- **Límite inverso ante daño irreversible con retraso:** si `stock + cargaSegura ≤ u < stock + cargaInercia`, esperar un periodo cruza el colapso (`Estudio43.colapsa = true`) mientras actuar de inmediato lo evita (`false`).

[Reforma gradual y reversibilidad](../lean/Estudio_v51/ReformaGradualYReversibilidad.lean)

**Lectura.** Stephen Thornton (2026 [1997], § 10) resume así la propuesta clásica de Karl Popper frente a las reformas totales: «Popper advocates what he (rather unfortunately) terms “piecemeal social engineering” as the central mechanism for social planning: in utilising this mechanism, intentional actions are directed to the achievement of one specific goal at a time, which makes it possible to determine whether adverse unintended effects of intentional actions occur, in order to correct and readjust when this proves necessary.» En la misma línea, Andreas Follesdal (2022 [2003], § 3.2) destaca el valor epistémico de la experimentación descentralizada: «Federal orders may facilitate learning by fostering alternative solutions to similar problems and sharing lessons from such a laboratory of ‘experiments in living’ (Rose-Ackerman 1980).» El modelo muestra a la vez la fuerza del piloto reversible bajo incertidumbre, su coste real de oportunidad si el cambio era bueno y la frontera donde demorar falla: ante daños irreversibles ya inminentes.

## 3. Acumulación normativa en el tiempo, caducidad y poda acotada

**Modelo.** Se amplía `Estudio46.ComplejidadComoBarrera` a una trayectoria discreta `t : Nat` desde un estado inicial transparente (`L0 ≤ K`, donde `K` es la capacidad ciudadana de auditoría). Se comparan tres dinámicas: `complejidadSinPoda L0 a t := L0 + t * a` (altas `a > 0` por periodo sin retiradas), `complejidadConPoda L0 a p` (retiradas `p` por periodo sin tope inferior) y `complejidadConPodaAcotada Lmin L0 a p` (poda que nunca perfora el suelo legal mínimo `Lmin`), enlazadas directamente con `Estudio46.transparenciaEfectiva`, `Estudio40.EsEquilibrioPago` y la superioridad de la subsidiariedad (`Estudio33.supera`).

**Resultado.**

- **Colapso en tiempo finito sin poda:** incluso empezando en un Estado mínimo transparente (`L0 ≤ K`), cualquier entrada positiva `0 < a` rebasa `K` en `t = K - L0 + 1`, apaga `Estudio46.transparenciaEfectiva`, reabre el equilibrio de colusión `(corrupto, corrupto)` pese a existir revocación formal y destruye la superioridad de la subsidiariedad.
- **Invariante indefinido con caducidad equilibrada (`a ≤ p`):** por inducción sobre `t : Nat`, retirar o simplificar al menos lo que entra mantiene `L ≤ K` en **todo** instante `t`, conservando `(honesto, honesto)` como único equilibrio y la ventaja de la subsidiariedad.
- **Poda insuficiente (`p < a`):** vuelve a rebasar `K` y apagar la transparencia en tiempo finito.
- **Poda ciega frente a poda acotada al suelo mínimo:** sin tope inferior, `a < p` perfora cualquier suelo mínimo `0 < Lmin` en tiempo finito (`preservaSueloMinimo = false`), mientras `complejidadConPodaAcotada` con `Lmin ≤ L0 ≤ K` y `a ≤ p` preserva para todo `t : Nat` tanto el suelo mínimo (`true`) como la transparencia efectiva (`true`).

[Caducidad y poda normativa](../lean/Estudio_v51/CaducidadYPodaNormativa.lean)

**Lectura.** Kristen Rundle y Jeremy Waldron (2026 [2016], § 1) subrayan la exigencia de accesibilidad del Estado de derecho: «First, law should be epistemically accessible: it should be a body of norms promulgated as public knowledge so that people can study it, internalize it, figure out what it requires of them, and use it as a framework for their plans and expectations and for settling their disputes with others.» La demostración muestra un resultado dinámico poco intuitivo: **no basta diseñar una vez un Estado mínimo claro.** Sin cláusulas de caducidad o poda periódica que compensen las normas nuevas —y sin proteger a la vez el suelo mínimo frente a derogaciones ciegas—, la transparencia se apaga sola en pasos contados.

## 4. Portabilidad e interoperabilidad frente al monopolio de red

**Modelo.** Se amplía `Estudio45.MonopolioSinEstado` con un incumbente de tamaño `n1 > 0` y valor neto o calidad `q1`, frente a un competidor entrante de tamaño `n2` y calidad estrictamente superior `q1 < q2`. Sin interoperabilidad, el usuario compara `valorIncumbenteAislado n1 q1 := Estudio45.valorRed n1 + q1` frente a `valorEntranteAislado n2 q2 cCambio := Estudio45.valorRed n2 + q2 - cCambio`. Con interoperabilidad, ambas ofertas acceden a la base conjunta `n1 + n2` (`valorInteroperable n1 n2 q cCambio`). Se enlaza además con `Estudio46.viableBajoNorma` para evaluar el coste fijo de un estándar técnico abierto ligero (`fAbierto`) frente a uno pesado (`fPesado`).

**Resultado.**

- **Encierro de red (*lock-in*) de un incumbente peor:** para todo `0 < n1` y `q1 < q2`, siempre que `n2 + q2 < n1 + q1 + cCambio`, el usuario libre percibe menos valor en el entrante mejor y queda retenido en la red incumbente peor.
- **Restauración de la competencia por calidad sin fijar precios:** con interoperabilidad y portabilidad sin fricción (`cCambio = 0`), el efecto de tamaño se cancela exactamente (`valorInteroperable n1 n2 q1 0 < valorInteroperable n1 n2 q2 0 ↔ q1 < q2`), de modo que el entrante mejor vence para cualquier ventaja inicial `n2 < n1` sin que ningún regulador fije precios.
- **Coste de cambio residual:** incluso con red interoperable, si persiste un coste de salida tal que `q2 ≤ q1 + cCambio`, el entrante mejor (`q1 < q2`) sigue bloqueado (`valorInteroperable n1 n2 q2 cCambio ≤ valorInteroperable n1 n2 q1 0`).
- **Límite de la estandarización pesada:** si imponer un estándar complejo eleva el gasto fijo de cumplimiento (`fAbierto ≤ mPeq < fPesado ≤ mGra`), expulsa al pequeño innovador (`viableBajoNorma = false`) y protege al grande (`true`), mientras un estándar ligero mantiene viables a ambos.

[Portabilidad y monopolio de red](../lean/Estudio_v51/PortabilidadYMonopolioDeRed.lean)

**Lectura.** Lisa Herzog (2025 [2013], § 1) advierte sobre este fenómeno en las plataformas contemporáneas: «To the degree to which such deviations from the model of a competitive market are unavoidable – for example because network effects in the digital realm lead to highly concentrated markets – they need to be taken into account in normative evaluations of these markets.» En la distinción clásica de Albert O. Hirschman (1970, citado en Herzog 2025, § 3.2) entre «salida» (*exit*) y «voz» (*voice*), la interoperabilidad y la portabilidad de datos restauran la **salida real** sin entregar a un árbitro el poder discrecional de fijar precios (minimizando la captura de la [v0.45](estudio_v45.md)), siempre que los estándares sean abiertos y ligeros para no convertirse ellos mismos en barrera de entrada.

## 5. Suelo vital, segunda oportunidad ante deudas y mapa en tres zonas

**Modelo.** Se amplía el recobro de un culpable insolvente de la [v0.39](estudio_v39.md) a un horizonte de `T` periodos. El culpable debe `D > ing`, genera ingreso `ing` por periodo y necesita un mínimo vital `0 < mVital < ing`. Se comparan `recobroAsfixiante D ing` (embarga `ing` en el periodo 1, deja al deudor bajo su mínimo vital y anula su generación futura) y `recobroConSueloVital D ing mVital T` (conserva `mVital` cada periodo y aplica el excedente `ing - mVital` durante `T` periodos), junto al perdón ciego (`Estudio39.fondoConPerdon`) y el saldo remanente tras un horizonte vital `H` (`saldoSinSegundaOportunidad D exc H := D - H * exc`). Se sintetizan los cuatro módulos en `ReglaReformaPrudente` (`pilotoReversible`, `caducidadNormativa`, `salidaPortabilidad`, `sueloVitalYSegundaOportunidad`) y se ubican sobre `Estudio42.MapaFrontera` mediante `apruebaPlazo`.

**Resultado.**

- **Paradoja del cobro asfixiante:** siempre que `0 < mVital < ing < D` y `ing < T * (ing - mVital)`, proteger el suelo vital no sólo preserva la subsistencia del deudor, sino que **recobra estrictamente más dinero para la víctima o el fondo** que embargarlo entero (`recobroAsfixiante < recobroConSueloVital`).
- **Frente al perdón ciego y la deuda perpetua:** el perdón sin esfuerzo borra la deuda material (`Estudio39.respaldo_sin_perdon`), mientras el recobro sobre excedente recupera siempre una suma positiva (`0 < recobroConSueloVital` con `0 < D`, `mVital < ing`, `0 < T`); y cuando una deuda excede todo el excedente de un horizonte completo (`H * exc < D`), sin segunda oportunidad queda deuda perpetua (`0 < saldoSinSegundaOportunidad`) pese al esfuerzo máximo sostenible.
- **Caracterización, existencia e independencia:** `esReformaPrudente r = true` si y sólo si cumple las cuatro salvaguardas; `reformaPrudenteJusta` las cumple todas (`true`), mientras las cuatro patologías aisladas (`reformaTotalCiega`, `acumulacionSinPoda`, `encierroDeRed`, `deudaAsfixiante`) fallan exactamente una y quedan descartadas (`false`).
- **Mapa de las tres zonas (v0.42):**
  - *Zona objetiva:* transparencia efectiva, revocación y veto a dañar terceros en toda sociedad válida (`CumpleMarco`), junto a la imposibilidad de conservar transparencia sin poda y la dominancia del suelo vital cuando aumenta incluso el recobro.
  - *Zona de solapamiento:* ante un plazo intermedio (`p1 < p ≤ p2`) de caducidad normativa o de segunda oportunidad, dos sociedades igualmente válidas (`sociedadBase` y `sociedadAlternativa`) discrepan legítimamente (`apruebaPlazo p1 p = false` frente a `apruebaPlazo p2 p = true`).
  - *Zona subjetiva:* dentro de la misma sociedad válida (`sociedadBase`), perdonar voluntariamente una deuda que se nos debe o lanzar un experimento cívico voluntario sin imponerlo a terceros (`Estudio42.opcionPrivada true / false`) pertenece a la libertad privada.

[Segunda oportunidad y frontera](../lean/Estudio_v51/SegundaOportunidadYFrontera.lean)

**Lectura.** Boudewijn de Bruin, Lisa Herzog, Martin O’Neill y Joakim Sandberg (2023 [2018], § 5.2) señalan la fragilidad estructural del sobreendeudamiento: «Highly indebted individuals are more vulnerable when it comes to ups and downs either in their personal lives (e.g., illness, loss of job, divorce) or in the economy as a whole (e.g., economic slumps) (Mian & Sufi 2014).» Proteger el mínimo vital al cobrar una deuda reparadora concilia la justicia hacia la víctima con el respeto a la subsistencia ([v0.50](estudio_v50.md)) y con «deber implica poder» ([v0.34](estudio_v34.md)): evita tanto la impunidad del perdón ciego como la trampa improductiva de arruinar al deudor.

## 6. Enumeraciones

`pruebas_v51.py` comprueba por enumeración exhaustiva los cuatro modelos con la biblioteca estándar de Python. [Enumeraciones](pruebas_v51.py)

- **Reforma gradual y reversibilidad.** En `608/608` escenarios dañinos reversibles el piloto local evitó la ruina que provocó la reforma total; en `125/125` reformas beneficiosas el coste de retraso fue exactamente `(n - 1) * g`; y ante umbrales irreversibles la demora disparó el colapso en `438/438` casos.
- **Caducidad y poda normativa.** Sin poda la transparencia colapsó en tiempo finito en `176/176` escenarios y con poda insuficiente en `378/378`; la poda equilibrada preservó `L ≤ K` en `378/378`; la poda ciega perforó el suelo mínimo en `414/414`, mientras la poda acotada conservó `Lmin ≤ L ≤ K` en `621/621`.
- **Portabilidad y monopolio de red.** Sin interoperabilidad el incumbente peor retuvo al usuario en `1412/1412` casos; con interoperabilidad y portabilidad el entrante mejor ganó en `588/588` casos sea cual sea `n1`; un coste de cambio residual bloqueó al entrante mejor en `1375/1375`; y un estándar pesado expulsó al pequeño competidor en `153/153` escenarios.
- **Segunda oportunidad y frontera.** Proteger el suelo vital recobró estrictamente más que el embargo asfixiante en `576/576` escenarios; sin segunda oportunidad quedó saldo perpetuo en `156/156` deudas impagables; de `16` perfiles de reforma prudente, exactamente `1/16` cumplió las cuatro salvaguardas, `15/16` quedaron descartados y los `4/4` fallos aislados probaron su independencia; y dos sociedades válidas discreparon en plazos intermedios en `165/165` casos.

## 7. Qué cambia en el estudio

**Paso de la estructura estática al mantenimiento en el tiempo y cierre de tres huecos prácticos ([v0.39](estudio_v39.md), [v0.45](estudio_v45.md), [v0.46](estudio_v46.md)) sobre el mapa de tres zonas ([v0.42](estudio_v42.md)):**

- **Zona objetiva:** ventaja del piloto local reversible para acotar catástrofes bajo incertidumbre (con su coste explícito de retraso y su límite ante umbrales irreversibles inminentes), imposibilidad de mantener transparente un Estado mínimo sin poda periódica acotada al suelo mínimo, cancelación del encierro de red mediante interoperabilidad y portabilidad ligeras sin fijar precios, y paradoja del cobro asfixiante frente al recobro sobre excedente con suelo vital protegido.
- **Zona de solapamiento:** duración concreta de las cláusulas de caducidad normativa, horizonte temporal exacto de la segunda oportunidad ante deudas impagables y momento óptimo para fijar estándares técnicos abiertos.
- **Zona subjetiva:** condonación voluntaria de deudas propias e iniciativas experimentales voluntarias sin imposición a terceros.

**Lo que queda abierto.** Siguen abiertos la gestión concreta de monopolios naturales físicos de infraestructura única (donde no cabe duplicar redes ni basta la portabilidad digital), la calibración empírica de los costes de reversión y los plazos de revisión, cómo distinguir en casos dudosos accidente fortuito e imprudencia, y las demás cuestiones empíricas y axiológicas acumuladas en entregas anteriores ([v0.38](estudio_v38.md)–[v0.50](estudio_v50.md)).

## 8. Supuestos nuevos

Siguen vigentes el registro de la [v0.9](estudio_v09.md#7-registro-de-supuestos) y las filas añadidas de la v0.10 a la [v0.50](estudio_v50.md#8-supuestos-nuevos). Se añaden estas filas.

| Supuesto | Clase | Origen | Al retirarlo o variarlo |
|---|---|---|---|
| Piloto local reversible (`1` comunidad en periodo `1`, coste de reversión `cRev`) frente a reforma total irreversible en `n ≥ 2` comunidades y `T ≥ 2` periodos | Dinámica de reforma bajo incertidumbre (Popper 1945 vía Thornton 2026; Follesdal 2022) | [v0.51](../lean/Estudio_v51/ReformaGradualYReversibilidad.lean) | Si `cRev < (n * T - 1) * d`, el piloto evita ruinas que la reforma total provoca; si la reforma es buena cuesta exactamente `(n - 1) * g`; y ante un umbral irreversible inmediato (`Estudio43.colapsa`), demorar cruza el colapso. [`reforma_gradual_y_reversibilidad`](../lean/Estudio_v51/ReformaGradualYReversibilidad.lean) |
| Trayectoria temporal de complejidad legal con altas `a`, poda `p` y suelo legal mínimo `Lmin` frente a auditoría ciudadana `K` | Dinámica normativa multiperiodo (Rundle y Waldron 2026; v0.40 y v0.46) | [v0.51](../lean/Estudio_v51/CaducidadYPodaNormativa.lean) | Sin poda (`a > 0`) o con poda insuficiente (`p < a`), la transparencia colapsa en tiempo finito y vuelve la colusión; con poda ciega (`a < p`) cae el suelo mínimo; sólo la poda acotada (`Lmin ≤ L0 ≤ K`, `a ≤ p`) preserva ambos para todo `t`. [`caducidad_y_poda_normativa`](../lean/Estudio_v51/CaducidadYPodaNormativa.lean) |
| Valor de red `Estudio45.valorRed`, calidad neta `q1 < q2`, coste de cambio `cCambio` y coste fijo de estándar (`fAbierto`, `fPesado`) | Competencia en redes y salida (Herzog 2025; Hirschman 1970; v0.45 y v0.46) | [v0.51](../lean/Estudio_v51/PortabilidadYMonopolioDeRed.lean) | Sin interoperabilidad el incumbente peor retiene usuarios; con interoperabilidad y `cCambio = 0` gana siempre la mejor calidad; un `cCambio` residual bloquea de nuevo la salida y un estándar pesado expulsa al pequeño innovador. [`portabilidad_y_monopolio_de_red`](../lean/Estudio_v51/PortabilidadYMonopolioDeRed.lean) |
| Cobro asfixiante frente a recobro sobre excedente con suelo vital (`0 < mVital < ing`), horizonte de segunda oportunidad `H` y cuatro salvaguardas (`ReglaReformaPrudente`) | Justicia reparadora temporal y frontera plural (de Bruin et al. 2023; v0.39 y v0.42) | [v0.51](../lean/Estudio_v51/SegundaOportunidadYFrontera.lean) | Con `ing < D` y `ing < T * (ing - mVital)`, proteger el suelo vital recobra más incluso para la víctima; sin segunda oportunidad queda deuda perpetua ante `H * exc < D`; fallar cualquiera de las cuatro salvaguardas descarta la regla; y en plazos intermedios dos sociedades válidas discrepan legítimamente. [`segunda_oportunidad_y_frontera`](../lean/Estudio_v51/SegundaOportunidadYFrontera.lean) |

## 9. Interlocutores

| Resultado del estudio | Interlocutor | Relación |
|---|---|---|
| Piloto local reversible, coste de retraso y límite ante daño irreversible (v0.51) | Popper (1945) vía Thornton (2026 [1997]), § 10; Follesdal (2022 [2003]), § 3.2; v0.37 y v0.43 | Formaliza la ingeniería social gradual y los experimentos locales mostrando su ventaja contra la ruina, su coste de oportunidad y cuándo no cabe demorar. |
| Colapso de transparencia sin poda e invariante con poda acotada al suelo mínimo (v0.51) | Rundle y Waldron (2026 [2016]), § 1; v0.40 y v0.46 | Demuestra que un Estado mínimo claro sólo sigue siendo transparente en el tiempo mediante caducidad y simplificación acotadas al suelo común. |
| Interoperabilidad y portabilidad ligeras frente a encierro de red (v0.51) | Herzog (2025 [2013]), §§ 1 y 3.2; Hirschman (1970); v0.45 y v0.46 | Cierra la cuestión del efecto de red de la v0.45 mediante salida real sin control discrecional de precios, acotando el riesgo de estándares pesados. |
| Paradoja del cobro asfixiante, segunda oportunidad y mapa en tres zonas (v0.51) | de Bruin, Herzog, O’Neill y Sandberg (2023 [2018]), § 5.2; v0.39, v0.42 y v0.50 | Cierra el hueco de la v0.39 mostrando que proteger el mínimo vital mejora incluso el recobro, mientras un plazo finito evita la deuda perpetua sin caer en el perdón ciego. |

## 10. Balance

La v0.51 completa la guía práctica añadiendo cómo **mejorar y conservar sana una sociedad abierta a lo largo del tiempo**: probar reformas inciertas en pequeño y con marcha atrás (actuando sin demora sólo ante daños irreversibles inminentes), acompañar toda norma nueva de caducidad y poda que no perfore el suelo común, neutralizar monopolios digitales de red abriendo la salida con interoperabilidad y portabilidad ligeras en vez de crear reguladores discrecionales, y cobrar deudas respetando un suelo vital y un horizonte de segunda oportunidad que beneficien tanto al deudor como a la reparación real.

## Fuentes

- de Bruin, B., Herzog, L., O’Neill, M. y Sandberg, J. (2023 [2018]). «Philosophy of Money and Finance». *Stanford Encyclopedia of Philosophy*, revisión sustantiva del 10 de marzo de 2023. [Entrada](https://plato.stanford.edu/entries/money-finance/)
- Follesdal, A. (2022 [2003]). «Federalism». *Stanford Encyclopedia of Philosophy*, revisión sustantiva del 2 de noviembre de 2022. [Entrada](https://plato.stanford.edu/entries/federalism/)
- Herzog, L. (2025 [2013]). «Markets». *Stanford Encyclopedia of Philosophy*, revisión sustantiva del 27 de agosto de 2025. [Entrada](https://plato.stanford.edu/entries/markets/)
- Hirschman, A. O. (1970). *Exit, Voice, and Loyalty: Responses to Decline in Firms, Organizations, and States*. Cambridge, MA: Harvard University Press. Citado según Herzog (2025), «Markets», *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/markets/)
- Popper, K. R. (1945). *The Open Society and Its Enemies*, vol. 1. Londres: Routledge. Citado sobre ingeniería social gradual según Thornton (2026), «Karl Popper», *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/popper/)
- Rundle, K. y Waldron, J. (2026 [2016]). «The Rule of Law». *Stanford Encyclopedia of Philosophy*, revisión sustantiva del 17 de junio de 2026. [Entrada](https://plato.stanford.edu/entries/rule-of-law/)
- Thornton, S. (2026 [1997]). «Karl Popper». *Stanford Encyclopedia of Philosophy*, revisión sustantiva del 31 de julio de 2026. [Entrada](https://plato.stanford.edu/entries/popper/)
