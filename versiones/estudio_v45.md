# Estudio v0.45 · Competencia libre, margen cero, monopolios y captura del árbitro

Si un mercado libre perfecto, sin un Estado capaz de proteger monopolios, tiende a operar cerca del precio de coste —con una ganancia extraordinaria media cercana a cero—, ¿significa eso que acercar a cero el margen medio hace siempre mejor el mercado y que basta retirar al Estado para impedir los monopolios? **Acierta al mostrar que abrir la entrada sin privilegios legales erosiona las rentas viejas y amplía el acceso frente al monopolio protegido, y que un árbitro impune convierte los privilegios legales en negocio rentable; pero falla si toma la media del margen como termómetro único, si exige margen cero instantáneo o si supone que sin Estado desaparecen los monopolios y los daños comunes. Primero, en bienes replicables bajo competencia en precios sin barreras, operar al coste real es equilibrio de margen cero, maximiza el acceso y vuelve inestable cualquier sobreprecio holgado; pero la media sola engaña porque un mercado polarizado con un monopolio (`+m`) y un arruinado (`-m`) también da media cero. Segundo, los monopolios surgen también sin intervención estatal: costes fijos altos crean monopolio natural por subaditividad estricta, el efecto de red concentra elecciones libres en la red mayor y los cárteles voluntarios replican al monopolista ([v0.17](estudio_v17.md)). Tercero, forzar margen cero desde el primer día impide amortizar inventos costosos (`acceso = 0`), mientras la competencia dinámica —margen temporal para inventar seguido de erosión competitiva al coste— supera en acceso tanto al margen cero forzado como al monopolio permanente con una media positiva pero baja (y sólo una financiación previa aparte permite coste desde el día uno). Cuarto, un árbitro impune crea incentivo mutuo para comprar barreras legales, pero un mercado desnudo colapsa bienes compartidos ([v0.43](estudio_v43.md), [v0.44](estudio_v44.md)); la salida coherente combina libre entrada con un suelo común mínimo bajo control recíproco, transparencia y revocación ciudadana ([v0.40](estudio_v40.md)).** [Demostraciones en Lean](../lean/Estudio_v45.lean)

La [v0.44](estudio_v44.md) se conserva íntegra.

## 1. El problema

La [v0.44](estudio_v44.md) demostró que las señales de precio ahorran desperdicio en bienes sustituibles con escasez cambiante y dejó abierta la cuestión de cómo evitar que las reglas comunes caigan en **captura regulatoria** (que el árbitro blinde privilegios en vez de proteger el suelo común). La hipótesis de esta entrega plantea una tesis fuerte de economía política: en un mercado libre ideal, sin un Estado capaz de sostener monopolios, la competencia empuja el margen extraordinario medio hacia cero, y cuanto más cerca de cero está esa media, más eficiente es el mercado.

Comprobarla formalmente exige separar cuatro preguntas: qué logra exactamente la libre entrada sobre el margen y qué oculta la media estadística; qué monopolios aparecen incluso sin Estado; cómo choca el margen cero instantáneo con la innovación costosa; y cómo cerrar a la vez la captura de privilegios por el árbitro y el colapso de bienes comunes.

## 2. Erosión del margen por libre entrada y límite estadístico de la media

**Modelo.** Se formaliza una competencia discreta en precios (Bertrand) entre dos oferentes simétricos con coste real completo `c` (incluyendo trabajo, materiales, desgaste y coste de oportunidad) sobre una demanda decreciente (`Estudio17.Decreciente`). En `beneficioBertrand`, quien cobra menos capta toda la demanda y el empate la reparte a medias. En paralelo, se comparan las sumas de márgenes (con signo) y las rentas máximas de `mercadoAlCoste` (`[0, 0]`) frente a `mercadoPolarizado m` (`[m, -m]` para todo `m > 0`).

**Resultado.**

- **El coste real es equilibrio de margen cero:** para toda demanda y todo coste `c`, `(c, c)` es equilibrio de Bertrand (`EsEquilibrioBertrand`), da beneficio extraordinario `0` (`Estudio17.beneficio`), iguala o supera en acceso a cualquier precio `p ≥ c` bajo demanda decreciente y ahorra exactamente `(p - c) * demanda p` a los compradores.
- **Inestabilidad de sobreprecios holgados:** bajo demanda decreciente, ningún par simétrico `(p, p)` con `c + 3 ≤ p` y `0 < demanda p` es equilibrio: recortar el precio a `p - 1` aumenta estrictamente el beneficio.
- **Ceguera de la media sola:** para todo `m > 0`, `mercadoAlCoste` y `mercadoPolarizado m` tienen exactamente la misma suma y media de margen (`0`), pero el mercado polarizado oculta una renta monopolística arbitrariamente grande `m > 0`.

[Margen cero y media](../lean/Estudio_v45/MargenCero.lean)

**Lectura.** Adam Smith (1776, libro I, cap. VII) formuló esta dinámica al distinguir el precio de monopolio del precio natural de libre competencia: «The price of monopoly is upon every occasion the highest which can be got. The natural price, or the price of free competition, on the contrary, is the lowest which can be taken, not upon every occasion indeed, but for any considerable time together.» La prueba confirma el núcleo de esa intuición en bienes replicables sin barreras, pero fija su límite estadístico: la **media cero** por sí sola confunde competencia sin rentas (`[0, 0]`) con un monopolio rodeado de empresas en pérdidas (`[+m, -m]`). Una media baja sólo es buena señal cuando proviene de dispersión baja y libre entrada, no de compensar rentas gigantes con ruinas.

## 3. Monopolios que surgen sin intervención estatal

**Modelo.** Se examinan tres mecanismos sin ninguna ley que prohíba competir: (1) un servicio de red con coste fijo `F > 0` y coste variable `c` por usuario (`costeProveedor F c q = F + c * q`), comparando un proveedor único frente a dos competidores que se reparten `q₁ + q₂`, y evaluando la franja de margen total `F ≤ M < 2 * F`; (2) dos redes de tamaños `n₂ < n₁` donde el valor para cada nuevo usuario crece con el tamaño actual (`valorRed n = n`); y (3) el cártel voluntario de la [v0.17](estudio_v17.md).

**Resultado.**

- **Monopolio natural por costes fijos altos:** para todo `F > 0`, `c`, `q₁` y `q₂`, dividir la producción entre dos proveedores cuesta estrictamente `F` más que concentrarla en uno (`costeProveedor F c (q₁ + q₂) + F = costeProveedor F c q₁ + costeProveedor F c q₂`); y cuando el margen total del mercado satisface `F ≤ M < 2 * F`, un solo proveedor cubre su coste fijo mientras dos competidores pierden dinero conjuntamente.
- **Concentración por efecto de red:** si `n₂ < n₁`, todo nuevo usuario que elige libremente prefiere la red mayor y amplía la ventaja (`n₂ < n₁ < nuevoTamanoRed1 n₁ n₂`).
- **Cártel voluntario sin Estado:** por `Estudio17.el_cartel_imita_al_vendedor_unico`, varios vendedores libres que se reparten la demanda igualan exactamente el beneficio y el precio óptimo del monopolista sin privilegio estatal.

[Monopolios sin Estado](../lean/Estudio_v45/MonopolioSinEstado.lean)

**Lectura.** La tesis neoliberal clásica resumida por Butler (1985, citado en Vallier 2026) sostiene que «Free markets undermine monopoly economic power, whereas government generates it». Sin embargo, incluso Robert Nozick (1974: 17, citado en Mack 2026) preguntó explícitamente «Why would a virtual monopoly arise in this market without the government intervention that elsewhere creates and maintains it?», mostrando que los efectos de red y las economías de escala concentran la elección libre sin prohibición legal. En la misma línea, Herzog (2025) recuerda que «even in seemingly competitive markets there are often "pockets" of unequal market power». Retirar al Estado elimina los monopolios *legales*, pero no suprime los monopolios naturales, de red ni los cárteles voluntarios.

## 4. Paradoja del margen cero instantáneo e innovación dinámica

**Modelo.** Se extiende el modelo de invención con coste fijo `F > 0` y fabricación `c` de la [v0.17](estudio_v17.md) a dos periodos (`accesoDosPeriodos`), comparando tres trayectorias: margen cero forzado desde el día uno `(c, c)`, monopolio permanente `(p₁, p₁)` y competencia dinámica `(p₁, c)` —margen temporal en el periodo 1 que cubre `F`, seguido de entrada competitiva que baja el precio al coste `c` en el periodo 2—. Además se modela una cuarta vía explícita: financiación previa aparte (`accesoConFinanciacionPrevia`) con precio `c` desde el periodo 1.

**Resultado.**

- **Margen cero forzado impide inventar (v0.17):** para todo `F > 0` y todo `q ≤ c`, el acceso es `0`, mientras cualquier precio viable `p₁` logra acceso positivo.
- **La competencia dinámica supera a ambos extremos:** siempre que `0 < F ≤ (p₁ - c) * demanda p₁` y bajar al coste amplía la demanda (`demanda p₁ < demanda c`), se cumple estrictamente:
  `acceso(c, c) = 0 < acceso(p₁, p₁) < acceso(p₁, c)`,
  y el margen acumulado de la competencia dinámica es **estrictamente positivo** (`0 < p₁ - c`) y **estrictamente menor** que el del monopolio permanente (`p₁ - c < 2 * (p₁ - c)`).
- **Vía alternativa con financiación previa:** si el coste fijo `F` se financia de antemano fuera del precio (cooperativa de usuarios, fondo común o mecenazgo), cobrar `c` en ambos periodos logra `2 * demanda c`, estrictamente superior incluso a `(p₁, c)`.

[Innovación y margen](../lean/Estudio_v45/InnovacionYMargen.lean)

**Lectura.** El resultado precisa el lugar real de «acercar el margen medio a cero»: en un mundo donde hay que inventar y asumir costes fijos, forzar margen cero inmediato mata la innovación (`acceso = 0`), mientras blindar monopolios perpetuos restringe el acceso (`2 * D(p₁)`). Lo óptimo dentro del mecanismo de precios es un **margen medio bajo pero positivo**: suficiente recompensa temporal para amortizar la mejora y rápida erosión competitiva hacia el coste una vez difundida. Si se busca operar a coste puro desde el primer día, hay que explicitar cómo se financia antes `F`.

## 5. Captura del árbitro, privilegios y doble frontera del suelo común

**Modelo.** Se enlazan `Estudio_v40.JuezPropio`, `Estudio_v40.Contrapesos`, `Estudio_v43.Interdependencia` y `Estudio_v44.CeguerasPrecio`. Un monopolista obtiene renta `R` gracias a una barrera legal frente a `0` bajo libre entrada, y ofrece al árbitro un soborno o beneficio `b` (`0 < b < R`). Se comparan un árbitro impune (`regimenAsimetrico s`), un árbitro con responsabilidad recíproca y circuito completo (`regimenReciproco s` más transparencia y revocación ciudadana) y un mercado desnudo sin suelo común (`costeCobrado = 0` sobre bienes compartidos de capacidad `u ≥ 1`).

**Resultado.**

- **Captura rentable bajo árbitro impune:** para todo `0 < b < R` y `b < s`, bajo `regimenAsimetrico s` el monopolista conserva ganancia neta positiva (`0 < R - b`), el árbitro tiene incentivo estricto a aceptar (`beneficioNetoDominaAbusar`) y se viola la reciprocidad ante la ley.
- **Bloqueo bajo control recíproco y circuito completo:** bajo `regimenReciproco s` con `b < s`, se cumple la reciprocidad y rechazar la captura domina estrictamente para el árbitro; además, con contrapesos, transparencia y revocación (`true, true`), `(honesto, honesto)` queda como único equilibrio sin colusión.
- **Doble límite frente al mercado desnudo:** retirar todo suelo común tampoco resuelve el problema: con coste externo `0`, el cálculo privado aprueba la extracción y `u + 1` agentes colapsan el bien común, mientras una cuota sostenible evita el colapso ([v0.43](estudio_v43.md), [v0.44](estudio_v44.md)).

[Captura y libre entrada](../lean/Estudio_v45/CapturaYLibreEntrada.lean)

**Lectura.** Buchanan y Tullock (1962, recogidos en Vallier 2026 junto con Butler 1983: «Large bureaucracies turn too much power over to administrators, power that practically begs to be misused by special interests») aciertan en el riesgo estructural: un regulador sin contrapesos ni revocación convierte el permiso legal en mercancía para blindar monopolios. A la vez, Herzog (2025) recuerda que los mercados «do not lead to efficient outcomes in cases of "market failure", specifically when there are external effects or public goods». La conclusión cierra la brecha abierta en la [v0.44](estudio_v44.md): **ni Estado capturado que protege monopolios ni mercado sin suelo común**, sino libre entrada sobre bienes sustituibles combinada con un suelo común mínimo sometido a control recíproco, transparencia y revocación ciudadana ([v0.40](estudio_v40.md)).

## 6. Enumeraciones

`pruebas_v45.py` repite y amplía los cuatro modelos por enumeración con la biblioteca estándar de Python. [Enumeraciones](pruebas_v45.py)

- **Margen cero y media.** `(c, c)` fue equilibrio de Bertrand con margen `0` en `5/5` niveles de coste (`c` en `1..5`, demanda `max(0, 12 - p)`) y maximizó el acceso en `45/45` comparaciones; todo sobreprecio holgado (`p ≥ c + 3`) se erosionó por recorte en `30/30` casos; y `20/20` mercados polarizados `[m, -m]` dieron media `0` ocultando renta monopolística `m > 0`.
- **Monopolios sin Estado.** Un único proveedor ahorró exactamente `F` en `320/320` repartos con coste fijo alto; en `55/55` escenarios `F ≤ M < 2F` sólo un proveedor resultó viable; el efecto de red concentró elecciones libres en la red mayor en `55/55` casos; y el cártel voluntario igualó el beneficio monopolístico en `4/4` niveles de coste.
- **Innovación y margen.** En `380/380` escenarios viables con `F > 0`, el margen cero forzado dio acceso `0`, la competencia dinámica `(p₁, c)` superó tanto al margen cero como al monopolio permanente (`380/380`) con margen acumulado positivo pero estrictamente menor (`380/380`), y la financiación previa alcanzó el máximo `2 * D(c)` (`380/380`).
- **Captura y libre entrada.** En `285/285` escenarios (`0 < b < R` y `b < s`) con árbitro impune, comprar una barrera monopolística convino a ambos; bajo responsabilidad recíproca se bloqueó en `285/285` y con transparencia y revocación `(honesto, honesto)` fue el único equilibrio (`1/4`); sin suelo común, el cálculo privado colapsó bienes compartidos en `50/50` casos frente a `0/50` con cuota sostenible.

## 7. Qué cambia en el estudio

**Integración de competencia, beneficio e innovación en el mapa de las tres zonas ([v0.42](estudio_v42.md)):**

- **Zona objetiva:** la erosión de sobreprecios por libre entrada en bienes replicables, la ceguera de la media sin mirar dispersión, la existencia de monopolios sin Estado (naturales, de red y cárteles), el choque entre margen cero instantáneo e invención costosa, y el incentivo a la captura regulatoria cuando falta control recíproco.
- **Zona de solapamiento:** el diseño práctico de competencia dinámica con libre entrada, financiación compartida o previa de investigación abierta, y suelo común mínimo protegido frente a captura mediante transparencia y revocación ciudadana ([v0.40](estudio_v40.md), [v0.44](estudio_v44.md)).
- **Zona subjetiva:** elegir entre modelos empresariales con margen temporal o modelos cooperativos/sin ánimo de lucro en libertad, siempre dentro del suelo común justo.

**Lo que queda abierto.** Siguen abiertos cómo regular en la práctica monopolios naturales y efectos de red (interoperabilidad abierta, propiedad cooperativa o tarifas auditadas) sin caer en captura, cómo calibrar la duración óptima del margen innovador frente a la imitación libre, y el reparto justo de cuotas sostenibles ante necesidades muy desiguales ([v0.43](estudio_v43.md), [v0.44](estudio_v44.md)).

## 8. Supuestos nuevos

Siguen vigentes el registro de la [v0.9](estudio_v09.md#7-registro-de-supuestos) y las filas añadidas de la v0.10 a la [v0.44](estudio_v44.md#8-supuestos-nuevos). Se añaden estas filas.

| Supuesto | Clase | Origen | Al retirarlo o variarlo |
|---|---|---|---|
| Bienes replicables con coste real completo `c` y entrada libre sin barreras | Condición estructural de competencia (Smith 1776; Bertrand) | [v0.45](../lean/Estudio_v45/MargenCero.lean) | Con libre entrada y demanda decreciente, `(c, c)` es equilibrio de margen `0` y los sobreprecios holgados se erosionan; mirar sólo la media oculta mercados polarizados `[m, -m]`. [`erosion_del_margen_y_limite_de_la_media`](../lean/Estudio_v45/MargenCero.lean) |
| Coste fijo alto de infraestructura (`F > 0`), efectos de red o acuerdos colusorios | Condiciones empíricas de concentración sin Estado (Nozick 1974; v0.17) | [v0.45](../lean/Estudio_v45/MonopolioSinEstado.lean) | Incluso sin intervención estatal surgen monopolios naturales (subaditividad estricta), concentración por red y cárteles voluntarios con precio monopolístico. [`monopolios_sin_estado`](../lean/Estudio_v45/MonopolioSinEstado.lean) |
| Coste fijo de invención `F > 0` en horizonte de dos periodos (`(p₁, c)`) o financiación previa | Condición dinámica de innovación (v0.17) | [v0.45](../lean/Estudio_v45/InnovacionYMargen.lean) | Forzar margen cero desde el día uno destruye el acceso (`0`); la competencia dinámica supera a ambos extremos con margen medio bajo y positivo; sólo la financiación previa aparte permite coste desde el día uno. [`margen_temporal_e_innovacion`](../lean/Estudio_v45/InnovacionYMargen.lean) |
| Árbitro con capacidad de fijar barreras legales frente a control recíproco y suelo común | Condición institucional de captura frente a reciprocidad (Buchanan y Tullock 1962; v0.40 y v0.44) | [v0.45](../lean/Estudio_v45/CapturaYLibreEntrada.lean) | Un árbitro impune convierte las barreras monopolísticas en ganancia mutua; sin suelo común colapsan los bienes compartidos; el control recíproco transparente y revocable bloquea la captura preservando el suelo común. [`captura_regulatoria_y_libre_entrada`](../lean/Estudio_v45/CapturaYLibreEntrada.lean) |

## 9. Interlocutores

| Resultado del estudio | Interlocutor | Relación |
|---|---|---|
| Erosión del margen por libre entrada y precio natural (v0.45) | Smith (1776), libro I, cap. VII | Formaliza por qué la libre competencia empuja los bienes replicables hacia el coste real y añade el límite estadístico de la media sola. |
| Monopolios sin Estado: red, costes fijos y cártel (v0.45) | Nozick (1974) vía Mack (2026); Herzog (2025); v0.17 | Demuestra formalmente por qué retirar el Estado elimina privilegios legales pero deja activos monopolios naturales, efectos de red y cárteles voluntarios. |
| Margen temporal frente a margen cero forzado y monopolio permanente (v0.45) | v0.17 y debates sobre innovación dinámica | Separa erosión rápida de rentas viejas (competencia dinámica) de exigir margen cero instantáneo, explicitando la vía alternativa de financiación previa. |
| Captura regulatoria frente a suelo común controlado (v0.45) | Buchanan y Tullock (1962) y Butler (1983, 1985) vía Vallier (2026); Herzog (2025); v0.40 y v0.44 | Cierra la pregunta abierta de la v0.44: ni árbitro impune que blinda monopolios ni mercado sin suelo común. |

## 10. Balance

La conclusión de la v0.45 afina con precisión el papel del beneficio en un mercado libre: **en bienes replicables, que el margen extraordinario tienda a cero es una buena señal cuando resulta de la libre entrada sin privilegios legales ni daños ocultos a terceros, no una meta para forzar desde el día uno ni el único indicador de salud.** La media sola oculta monopolios mezclados con ruinas; retirar al Estado elimina privilegios legales, pero deja en pie monopolios naturales, efectos de red y cárteles voluntarios; innovar con costes fijos exige margen temporal (o financiación previa compartida) seguido de rápida imitación; y evitar tanto los monopolios protegidos por poder como el colapso de bienes comunes exige unir libre entrada con un suelo común mínimo bajo control recíproco, transparencia y revocación ciudadana.

## Fuentes

- Buchanan, J. M. y Tullock, G. (1962). *The Calculus of Consent*. Citado según Vallier (2026), «Neoliberalism», *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/neoliberalism/)
- Butler, E. (1983, 1985). Citado según Vallier (2026), «Neoliberalism», *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/neoliberalism/)
- Herzog, L. (2025 [2013]). «Markets». *Stanford Encyclopedia of Philosophy*, revisión sustantiva del 27 de agosto de 2025. [Entrada](https://plato.stanford.edu/entries/markets/)
- Mack, E. (2026 [2014]). «Robert Nozick's Political Philosophy». *Stanford Encyclopedia of Philosophy*, revisión sustantiva del 3 de junio de 2026. [Entrada](https://plato.stanford.edu/entries/nozick-political/)
- Nozick, R. (1974). *Anarchy, State, and Utopia*. Nueva York: Basic Books. Citado según Mack (2026), «Robert Nozick's Political Philosophy», *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/nozick-political/)
- Smith, A. (1776). *An Inquiry into the Nature and Causes of the Wealth of Nations*, libro I, cap. VII. [Project Gutenberg](https://www.gutenberg.org/ebooks/3300)
- Vallier, K. (2026 [2021]). «Neoliberalism». *Stanford Encyclopedia of Philosophy*, revisión sustantiva del 10 de marzo de 2026. [Entrada](https://plato.stanford.edu/entries/neoliberalism/)
