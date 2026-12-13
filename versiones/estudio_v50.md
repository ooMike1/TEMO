# Estudio v0.50 · Huella vital, techo sostenible, necesidades desiguales y regeneración voluntaria

¿Es un deber moral asumir que vivir requiere cierto grado de contaminación cuya huella hay que minimizar al máximo o hacer lo más negativa posible (dejar el mundo con menos contaminación de la que encontramos)? **No en su versión extrema, pero corregirla aporta piezas clave sobre justicia ecológica y cierra la pregunta abierta en la [v0.43](estudio_v43.md) sobre cuotas con necesidades desiguales. Primero, llevar «minimizar huella» o «saldo negativo obligatorio» al extremo choca con tres límites demostrables: si vivir con bienestar básico exige una huella inevitable `hVital > 0`, minimizar huella a toda costa antepone no vivir a vivir bien incluso cuando el entorno absorbe esa huella sin colapsar (`hVital ≤ cap`); en un entorno ya limpio (`stock = 0`), dejar menos contaminación que cero es físicamente imposible y no puede obligar bajo «deber implica poder» ([v0.34](estudio_v34.md)); y exigir «lo más negativa posible» sin tope borra la línea entre deber y generosidad ([v0.22](estudio_v22.md)). Segundo, frente al reparto igualitario ciego (`u / 2`), cuando dos personas tienen necesidades vitales desiguales (`nA + nB ≤ u` con `u / 2 < nB`), priorizar la subsistencia sobre las emisiones de lujo (Shue 2014 vía Caney 2020) cubre ambos mínimos vitales sin colapsar el entorno, y la regeneración activa (huella neta negativa `reg > 0`) amplía la capacidad efectiva a `u + reg` suprimiendo colapsos que afectaban a lo básico. Tercero, conviene separar tres planos: el exceso dañino por encima de la cuota exige reparación; mantenerse dentro de la cuota es cumplimiento justo; y limpiar más de lo que se emite (`emision < limpieza`) reduce una sobrecarga previa como generosidad supererogatoria (Heyd 2024; [v0.36](estudio_v36.md)), sin arruinar a inocentes por deudas heredadas ([v0.39](estudio_v39.md)). Cuarto, sustituir procesos sucios por limpios (`hL ≤ u < hS`) supera a la vez a contaminar sin techo y a sacrificar bienestar vital, y cuatro requisitos independientes sitúan la ética ecológica en el mapa de tres zonas ([v0.42](estudio_v42.md)).** [Demostraciones en Lean](../lean/Estudio_v50.lean)

La [v0.49](estudio_v49.md) se conserva íntegra.

## 1. El problema

La [v0.43](estudio_v43.md) probó que en bienes comunes interdependientes, actos pequeños «inofensivos» por separado colapsan juntos el sistema y exigen cuotas sostenibles (`n * q ≤ u`), pero dejó abierta explícitamente una cuestión difícil: **cómo repartir cuotas sostenibles cuando las personas tienen necesidades vitales muy desiguales.** Al mismo tiempo surge una intuición ética extendida: puesto que vivir implica casi siempre cierta huella contaminante, ¿no sería un deber moral minimizarla al extremo o hacerla lo más negativa posible para dejar el mundo más limpio de lo que lo encontramos?

Poner esa intuición a prueba con el método del estudio obliga a separar cuatro preguntas: dónde se rompe la minimización extrema; cómo repartir el margen sostenible cuando el mínimo vital varía entre personas; cómo distinguir el deber exigible de no dañar o reparar del ideal voluntario de regeneración neta negativa; y qué papel cumple la sustitución limpia frente al recorte del bienestar básico.

## 2. Límites de la minimización extrema y del saldo negativo obligatorio

**Modelo.** Se comparan dos opciones vitales (`OpcionVital`): `vivirBasico v hVital` (bienestar `v > 0`, huella inevitable `hVital > 0`) y `noVivir` (`bienestar = 0`, `huella = 0`) bajo un criterio monométrico puro `prefiereMenorHuellaPura` frente al techo ecológico `Estudio43.colapsa cap hVital`. Para el deber universal de dejar el entorno más limpio que antes, se modela `stockFinal stockInicial hMin limpieza := stockInicial + hMin - limpieza` en un entorno inicialmente limpio (`stockInicial = 0`, `limpieza ≤ 0`), enlazado con `Estudio34.DeberImplicaPoder` y con la exigencia sin umbral de `Estudio22.el_estanque_y_la_granada`.

**Resultado.**

- **Choque con el mínimo vital:** para todo `v > 0`, `hVital > 0` y `hVital ≤ cap`, el entorno absorbe `vivirBasico` sin colapsar (`Estudio43.colapsa cap hVital = false`), pero `prefiereMenorHuellaPura` antepone `noVivir` a `vivirBasico` pese a destruir todo el bienestar (`0 < v`).
- **Imposibilidad en entorno limpio (v0.34):** para toda huella vital inevitable `hMin > 0`, ningún mundo con `limpieza ≤ 0` cumple `stockFinal 0 hMin limpieza < 0` (`¬ Estudio34.Puede`), de modo que bajo `DeberImplicaPoder` ninguna norma puede imponer el deber universal de dejar siempre saldo negativo.
- **Exigencia sin tope (v0.22):** obligar a hacer la huella «lo más negativa posible» reproduce el fallo de `DebidaSuma` en la granada (`¬ DebidaSuma (ayuda 100 300) (0, 0)`), borrando el límite entre obligación y generosidad libre.

[Límites de la minimización extrema](../lean/Estudio_v50/LimiteMinimizacionExtrema.lean)

**Lectura.** La contaminación no es un mal abstracto independiente de quienes sienten: cuenta moralmente (N1) porque daña la salud, el bienestar o el futuro de seres sintientes. Convertir una cifra de contaminación en el único objetivo absoluto contradice el propio valor de la vida y del bienestar básico (N1), exige lo imposible cuando el entorno ya está sano ([v0.34](estudio_v34.md)) y convierte toda existencia en una deuda sin fin ([v0.22](estudio_v22.md)).

## 3. Cuotas con necesidades desiguales y regeneración solidaria

**Modelo.** Dos personas afrontan necesidades vitales mínimas desiguales `nA` y `nB` (por ejemplo, una persona sana y otra que requiere cuidados médicos o calefacción adicional) dentro de un techo ecológico `u`. Se evalúa `repartoVitalSostenible u nA nB cA cB := decide (nA ≤ cA ∧ nB ≤ cB ∧ cA + cB ≤ u)`, comparando el reparto igualitario ciego `(u / 2, u / 2)` frente a la prioridad de subsistencia `(nA, nB)` y frente a emisiones de lujo `lujo > 0`. Por último, se modela el efecto de una absorción neta regeneradora `reg > 0` que amplía la capacidad efectiva del entorno a `u + reg`.

**Resultado.**

- **Fallo de la cuota igualitaria ciega (cierre de la pregunta abierta en v0.43):** siempre que `nA + nB ≤ u` y `u / 2 < nB`, el reparto igualitario `(u / 2, u / 2)` deja sin cubrir el mínimo vital de la persona más vulnerable (`repartoVitalSostenible = false`), mientras asignar por prioridad de subsistencia `(nA, nB)` cubre a ambos sin colapsar el entorno (`repartoVitalSostenible = true` y `Estudio43.colapsa u (nA + nB) = false`).
- **Prioridad de subsistencia sobre emisiones de lujo:** cuando `nA + nB ≤ u < nA + lujo + nB`, añadir consumo de lujo provoca colapso (`true`), mientras recortar el lujo restaura la sostenibilidad (`false`) sin afectar ninguna necesidad vital.
- **Efecto solidario de la huella neta negativa:** si `u < cargaBasica ≤ u + reg`, sin regeneración el sistema colapsa (`Estudio43.colapsa u cargaBasica = true`), pero la regeneración neta `reg` amplía la capacidad efectiva y suprime el colapso (`Estudio43.colapsa (u + reg) cargaBasica = false`).

[Cuotas desiguales y regeneración](../lean/Estudio_v50/CuotasDesigualesYRegeneracion.lean)

**Lectura.** Simon Caney (2020, § 6.1) resume así la distinción clásica de Henry Shue: «One approach put forward by Henry Shue argues that rights to emit greenhouse gases should be distributed so as to meet peoples’ "subsistence" needs, and that such emissions should take priority over "luxury" emissions (Shue 2014: chapter 2).» En la misma línea, Lukas Meyer (2026 [2003], § 4.3) formula la tesis suficiente de la justicia intergeneracional: «The positive thesis states that we have weighty non-instrumental reasons to secure at least enough of some benefit(s).» Aquí aparece además el sentido más profundo de la huella neta negativa: **cuando alguien con medios absorbe más contaminación de la que genera, ensancha el techo sostenible común y protege el mínimo vital de quienes no pueden reducir el suyo.**

## 4. Sobrecarga, deber de reparación y regeneración supererogatoria

**Modelo.** Se clasifica la conducta individual mediante `clasificarHuella cuota emision limpieza` en tres clases excluyentes: `excesoDanino` (`cuota + limpieza < emision`), `cumplimientoJusto` (`limpieza ≤ emision ≤ cuota + limpieza`) y `regeneracionSupererogatoria` (`emision < limpieza`). Se modela la reducción de una sobrecarga previa `D` mediante `sobrecargaTrasRegenerar D emision limpieza := D - (limpieza - emision)` y se analiza el reparto de una deuda ecológica heredada `D > u` frente al umbral de ruina `u` de una persona inocente ([v0.39](estudio_v39.md)).

**Resultado.**

- **Deber de reparación ante exceso propio:** si `cuota + limpieza < emision`, la huella es `excesoDanino` y supera la cuota (`Estudio43.colapsa cuota (emision - limpieza) = true`).
- **Cumplimiento justo:** si `limpieza ≤ emision ≤ cuota + limpieza`, se clasifica como `cumplimientoJusto` y no rebasa la cuota (`false`).
- **Regeneración supererogatoria:** si `emision < limpieza` (huella neta negativa), se clasifica como `regeneracionSupererogatoria` (sin colapso) y reduce estrictamente cualquier sobrecarga previa positiva (`0 < D → sobrecargaTrasRegenerar D emision limpieza < D`).
- **Límite ante deuda ecológica heredada (v0.39):** si `u < D`, `c ≤ u` y `D ≤ n * c`, un solo inocente acotado a su umbral de no ruina `u` no puede absorber la deuda (`0 < sobrecargaTrasRegenerar D 0 u`), mientras repartir el esfuerzo entre `n` participantes con aportación asumible `c ≤ u` elimina por completo la sobrecarga (`sobrecargaTrasRegenerar D 0 (n * c) = 0`) sin arruinar a nadie.

[Sobrecarga, reparación y supererogación](../lean/Estudio_v50/SobrecargaReparacionYSupererogacion.lean)

**Lectura.** Simon Caney (2020, § 5.2.1) recoge la base intuitiva del principio de responsabilidad ante el exceso: «One principle commonly referred to as the Polluter Pays Principle holds that burdens should be borne in proportion to how much an agent has emitted (Shue 2014: 182–186).» Pero en cuanto alguien ya se mantiene dentro de su cuota justa (y más aún cuando repara daños que no causó), pasar a dejar el entorno **más limpio de lo que lo encontró** entra en el terreno que David Heyd (2024 [2002]) describe con exactitud: «Roughly speaking, supererogatory acts are morally good although not (strictly) required.» Separar ambos planos evita tanto la indulgencia con quien contamina por encima de su cuota como la culpa perpetua o la ruina de inocentes por deudas heredadas ([v0.39](estudio_v39.md)).

## 5. Sustitución limpia frente a recorte vital y mapa de las tres zonas

**Modelo.** Se comparan tres respuestas ante una necesidad vital `v > 0` con techo `u`: `procesoSucio` (`u < hS`), `recorteVital` (`noVivir`) y `procesoLimpio` (`hL ≤ u`). Se sintetiza el marco en cuatro requisitos independientes (`ReglaEcologica`: `respetaMinimoVital`, `respetaTechoSostenible`, `separaDeberDeGenerosidad` y `repartoProporcionado`) y se enlaza el margen preventivo extra (`apruebaMargenVerde`) con `Estudio42.MapaFrontera`.

**Resultado.**

- **Dominancia de la sustitución limpia:** para todo `v > 0` y `hL ≤ u < hS`, el proceso limpio evita el colapso (`false`, frente a `true` del proceso sucio) y conserva estrictamente más bienestar vital que el recorte (`0 < v`).
- **Caracterización exacta, existencia e independencia:** `esReglaEcologicaCoherente r = true` si y sólo si cumple las cuatro condiciones; `marcoEcologicoJusto` las cumple todas (`true`), mientras cuatro patologías independientes (`ecologismoAntivital`, `extraccionSinTecho`, `exigenciaSinTope` y `cargaRuinaInocente`) fallan una sola cada una y quedan descartadas (`false`).
- **Mapa de las tres zonas (v0.42):**
  - *Zona objetiva:* evitar el colapso común, respetar el mínimo vital, priorizar sustitución limpia y no exigir lo imposible ni arruinar inocentes.
  - *Zona de solapamiento:* ante riesgos ecológicos intermedios (`u1 ≤ r < u2`), dos sociedades igualmente válidas (`sociedadBase` y `sociedadAlternativa`) pueden elegir márgenes preventivos verdes distintos por encima del suelo sostenible (`true` frente a `false`).
  - *Zona subjetiva:* dentro de la misma sociedad válida (`sociedadBase`), dedicar tiempo y recursos propios a regeneración neta negativa más allá de la propia cuota (`Estudio42.opcionPrivada true`) o a otros fines pacíficos (`false`) pertenece a la generosidad y libertad personal.

[Sustitución limpia y frontera](../lean/Estudio_v50/SustitucionLimpiaYFrontera.lean)

**Lectura.** El resultado ordena el debate ecológico sin falsos dilemas: ni barra libre que derrumbe bienes compartidos, ni ascetismo punitivo que sacrifique necesidades vitales. La salida que supera a ambos extremos consiste en respetar el techo sostenible priorizando la subsistencia sobre el lujo, reemplazar procesos sucios por limpios para preservar el bienestar y celebrar —sin convertirla en látigo obligatorio sin tope— la generosidad de quien elige dejar el mundo más limpio de lo que lo encontró.

## 6. Enumeraciones

`pruebas_v50.py` comprueba por enumeración exhaustiva los cuatro modelos con la biblioteca estándar de Python. [Enumeraciones](pruebas_v50.py)

- **Límites de la minimización extrema.** En `125/125` escenarios sostenibles (`hVital ≤ cap`), minimizar huella a toda costa antepuso no vivir al bienestar vital; y en un entorno ya limpio (`stock = 0`), dejar saldo menor que cero fue imposible en `20/20` niveles de huella vital.
- **Cuotas desiguales y regeneración.** Con necesidades vitales desiguales sostenibles, el reparto igualitario ciego falló en `66/66` casos frente a `66/66` aciertos bajo prioridad de subsistencia; recortar el lujo evitó el colapso sin tocar lo vital en `305/305` casos; y la regeneración neta suprimió el colapso ampliando el margen en `204/204`.
- **Sobrecarga, reparación y supererogación.** Los `116/116` excesos rebasaron la cuota, los `214/214` cumplimientos justos la respetaron, las `270/270` acciones de huella neta negativa redujeron la sobrecarga previa, y ante deuda heredada el reparto compartido la eliminó sin arruinar a inocentes en `394/394` escenarios.
- **Sustitución limpia y frontera.** El proceso limpio superó tanto al sucio como al recorte vital en `416/416` escenarios; de `16` perfiles de regla ecológica, exactamente `1/16` cumplió las cuatro condiciones, `15/16` quedaron descartados y los `4/4` fallos aislados probaron su independencia; y dos sociedades válidas discreparon en márgenes preventivos verdes en `165/165` casos.

## 7. Qué cambia en el estudio

**Cierre de la pregunta abierta en la v0.43 y delimitación de la ética de la huella ecológica en el mapa de tres zonas ([v0.42](estudio_v42.md)):**

- **Zona objetiva:** refutación de la minimización extrema antivital y del deber universal de saldo negativo en entornos limpios ([v0.34](estudio_v34.md)), prioridad de subsistencia frente a cuotas igualitarias ciegas y frente a emisiones de lujo (cerrando la cuestión abierta en la [v0.43](estudio_v43.md)), dominancia de la sustitución limpia sobre contaminar sin techo y sobre recortar bienestar básico, deber de reparar el exceso propio y reparto compartido sin ruina ante deuda heredada ([v0.39](estudio_v39.md)).
- **Zona de solapamiento:** el margen preventivo verde adicional por encima del suelo sostenible ante riesgos intermedios ([v0.42](estudio_v42.md)) y el diseño colectivo de programas de restauración compartida.
- **Zona subjetiva:** la regeneración supererogatoria (huella neta negativa) más allá de la propia cuota justa como virtud y generosidad libre ([v0.22](estudio_v22.md), [v0.36](estudio_v36.md)).

**Lo que queda abierto.** Siguen abiertos cómo estimar empíricamente el umbral exacto entre necesidad vital y consumo prescindible en distintas culturas y climas, cómo medir la capacidad real de absorción de ecosistemas complejos con efectos no lineales, y las cuestiones abiertas acumuladas en entregas anteriores ([v0.38](estudio_v38.md)–[v0.49](estudio_v49.md)).

## 8. Supuestos nuevos

Siguen vigentes el registro de la [v0.9](estudio_v09.md#7-registro-de-supuestos) y las filas añadidas de la v0.10 a la [v0.49](estudio_v49.md#8-supuestos-nuevos). Se añaden estas filas.

| Supuesto | Clase | Origen | Al retirarlo o variarlo |
|---|---|---|---|
| Huella vital mínima positiva (`hVital > 0`) junto a bienestar vital (`v > 0`) y limpieza acotada al stock existente (`limpieza ≤ stockInicial`) | Supuesto físico y vital (v0.34, v0.43) | [v0.50](../lean/Estudio_v50/LimiteMinimizacionExtrema.lean) | Minimizar huella a toda costa sacrifica el bienestar vital incluso sin colapso; en un entorno ya limpio (`stock = 0`), dejar saldo negativo es imposible y no puede obligar bajo «deber implica poder». [`limites_minimizacion_extrema`](../lean/Estudio_v50/LimiteMinimizacionExtrema.lean) |
| Necesidades vitales desiguales (`nA`, `nB`), consumo de lujo (`lujo`) y absorción regenerativa neta (`reg`) | Estructura de reparto en bienes comunes (Shue 2014 vía Caney 2020; Meyer 2026; v0.43) | [v0.50](../lean/Estudio_v50/CuotasDesigualesYRegeneracion.lean) | Con `nA + nB ≤ u` y `u / 2 < nB`, la cuota igualitaria falla y la prioridad de subsistencia cubre a ambos sin colapso; recortar el lujo salva el techo y la regeneración `reg` amplía la capacidad a `u + reg`. [`cuotas_desiguales_y_regeneracion`](../lean/Estudio_v50/CuotasDesigualesYRegeneracion.lean) |
| Clasificación tripartita (`excesoDanino`, `cumplimientoJusto`, `regeneracionSupererogatoria`) y deuda heredada `D` frente a umbral de ruina `u` | Separación deber/supererogación y reparto sin ruina (Caney 2020; Heyd 2024; v0.22 y v0.39) | [v0.50](../lean/Estudio_v50/SobrecargaReparacionYSupererogacion.lean) | El exceso colapsa la cuota y pide reparación; la huella negativa reduce sobrecarga previa como supererogación; y ante `u < D`, sólo el reparto compartido (`c ≤ u`, `D ≤ n * c`) elimina la deuda sin arruinar inocentes. [`sobrecarga_reparacion_y_supererogacion`](../lean/Estudio_v50/SobrecargaReparacionYSupererogacion.lean) |
| Sustitución limpia (`hL ≤ u < hS`), cuatro requisitos independientes (`ReglaEcologica`) y margen preventivo verde (`apruebaMargenVerde`) | Criterio de coherencia ecológica y frontera plural (v0.42 y v0.43) | [v0.50](../lean/Estudio_v50/SustitucionLimpiaYFrontera.lean) | El proceso limpio domina a contaminar sin techo y a recortar lo vital; fallar cualquiera de los cuatro requisitos descarta la regla; y en riesgos intermedios (`u1 ≤ r < u2`) dos sociedades válidas discrepan legítimamente. [`sustitucion_limpia_y_frontera`](../lean/Estudio_v50/SustitucionLimpiaYFrontera.lean) |

## 9. Interlocutores

| Resultado del estudio | Interlocutor | Relación |
|---|---|---|
| Refutación de la minimización extrema antivital y del saldo negativo obligatorio en entorno limpio (v0.50) | Kant / «deber implica poder» (v0.34); v0.22 y v0.43 | Muestra que la huella ecológica es instrumental al daño real y que exigir minimizarla sin límite contradice tanto el bienestar vital como «deber implica poder». |
| Prioridad de subsistencia sobre lujo y cierre del reparto con necesidades desiguales (v0.50) | Shue (2014) vía Caney (2020), § 6.1; Meyer (2026 [2003]), § 4.3; v0.43 | Resuelve el fallo de la cuota igualitaria ciega y formaliza cómo la regeneración voluntaria ensancha el margen seguro colectivo. |
| Separación entre reparar el exceso, cumplir la cuota y regeneración supererogatoria (v0.50) | Caney (2020), § 5.2.1; Heyd (2024 [2002]); v0.22, v0.36 y v0.39 | Concilia responsabilidad por exceso con generosidad libre («dejar el mundo más limpio») sin cargar a inocentes con la ruina por deudas heredadas. |
| Dominancia de la sustitución limpia y cuatro requisitos sobre el mapa de tres zonas (v0.50) | v0.42 y v0.43 | Prioriza la innovación limpia frente al sacrificio vital y separa el techo ecológico objetivo del margen preventivo plural. |

## 10. Balance

La v0.50 precisa una idea intuitiva muy valiosa quitándole su trampa extrema: **no existe un deber moral de reducir la propia huella hasta sacrificar la vida ni de dejar siempre menos contaminación que cero cuando el entorno ya está limpio.** Lo que sí exige la justicia es no rebasar el techo sostenible que protege a otros y a quienes vendrán después, priorizar las necesidades vitales desiguales sobre las emisiones de lujo, sustituir procesos sucios por limpios y reparar el propio exceso (o repartir sin ruina las sobrecargas heredadas). Y una vez cumplido ese suelo justo, **ir más allá con huella neta negativa para dejar el mundo más limpio de lo que lo encontramos** brilla en su lugar propio: como una forma generosa y solidaria de cuidado que ensancha el margen vital para todos.

## Fuentes

- Caney, S. (2020). «Climate Justice». *Stanford Encyclopedia of Philosophy*, publicado el 4 de junio de 2020. [Entrada](https://plato.stanford.edu/entries/justice-climate/)
- Heyd, D. (2024 [2002]). «Supererogation». *Stanford Encyclopedia of Philosophy*, revisión sustantiva del 4 de marzo de 2024. [Entrada](https://plato.stanford.edu/entries/supererogation/)
- Meyer, L. (2026 [2003]). «Intergenerational Justice». *Stanford Encyclopedia of Philosophy*, revisión sustantiva del 17 de julio de 2026. [Entrada](https://plato.stanford.edu/entries/justice-intergenerational/)
- Shue, H. (2014 [1993]). *Climate Justice: Vulnerability and Protection*, cap. 2 («Subsistence Emissions and Luxury Emissions»). Oxford University Press. Citado según Caney (2020), «Climate Justice», *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/justice-climate/)
