# TEMO v0.44 · Cálculo económico, dinero y sus límites

Si aceptamos que la economía estudia hechos reales —en particular, que los precios y el dinero ayudan a reducir la incertidumbre y el desperdicio al coordinar recursos escasos—, ¿se deduce científicamente que un mundo sin dinero o sin libertades económicas sea peor o indeseable? **Sí bajo una premisa de valor explícita, pero no por ciencia descriptiva sola, y nunca convirtiendo el dinero en la única medida del bien. Primero, sobre bienes sustituibles con escasez cambiante, guiarse por señales de precio desperdicia estrictamente menos que cualquier plan central fijo sin precios (Mises 1949; Hayek 1945; Herzog 2025); si la escasez no varía, esa ventaja desaparece. Segundo, que haya menos desperdicio es un hecho descriptivo: por sí solo es compatible con un criterio neutral e incluso con un criterio antieficiencia; sólo al añadir explícitamente la premisa valorativa N1 («menos desperdicio de recursos útiles es mejor») el mundo con cálculo económico resulta objetivamente preferible (Mongin 2006; [v0.28](TEMO_Tratado_v28.md)). Tercero, el cálculo de precios sin reglas ni suelo moral sufre tres cegueras estructurales: aprueba extracciones privadas que colapsan bienes compartidos ([v0.43](TEMO_Tratado_v43.md)), amplifica por igual el bienestar y el abuso según el fin de quien calcula ([v0.20](TEMO_Tratado_v20.md)), y deja invisibles a seres sintientes sin capacidad de pago ([v0.43](TEMO_Tratado_v43.md)). Cuarto, poner precio de mercado a cargos públicos, impunidad legal, reconocimiento moral o vidas humanas corrompe la imparcialidad ([v0.41](TEMO_Tratado_v41.md)), rompe la reciprocidad ante la ley ([v0.40](TEMO_Tratado_v40.md)) y choca con la dignidad ([v0.38](TEMO_Tratado_v38.md); Sandel 2012; Anderson 1993). El dinero funciona mejor como herramienta acotada dentro de un suelo común justo, no como medida universal de todo valor.** [Demostraciones en Lean](../lean/TEMO_v44.lean)

La [v0.43](TEMO_Tratado_v43.md) se conserva íntegra.

## 1. El problema

La cuestión surge directamente de la frontera entre ciencia y ética: si la economía muestra que las señales de precio y el dinero reducen la incertidumbre y el desperdicio en sociedades complejas, ¿permite eso declarar «científicamente indeseable» un mundo sin dinero ni libertades individuales? La pregunta obliga a separar cuatro planos que suelen confundirse en el debate público: qué demuestra la economía como hecho estructural, qué premisa moral hace falta para pasar del hecho al juicio de valor, qué daños y seres deja fuera un precio desnudo y qué esferas se destruyen si se ponen en venta.

## 2. Ventaja del cálculo con precios sobre bienes sustituibles

**Modelo.** Se modelan dos recursos sustituibles (`Recurso`: `recursoA` y `recursoB`) capaces de cubrir la misma necesidad bajo dos estados de escasez cambiante (`estado : Bool`): en `false`, `recursoA` es escaso (`cAlto`) y `recursoB` es abundante (`cBajo < cAlto`); en `true` la escasez se invierte. Se comparan una asignación guiada por señales locales de precio (`eligeConPrecio`) y cualquier plan central fijo sin señales de precio (`planCiego r`), midiendo el desperdicio acumulado en ambos estados (`costeTotalDosEstados`).

**Resultado.**

- **Nunca empeora en ningún estado:** para cualesquiera `cBajo < cAlto`, en todo estado `e` y frente a cualquier alternativa `r`, guiarse por el precio nunca cuesta más.
- **Ahorro estricto frente a todo plan fijo:** para cualquier plan ciego fijo `r`, existe al menos un estado donde las señales de precio desperdician estrictamente menos, y el coste acumulado total de `eligeConPrecio` (`cBajo + cBajo`) es estrictamente menor que el de cualquier plan ciego (`cBajo + cAlto`).
- **Límite exacto del argumento:** cuando la escasez no cambia (`cBajo = cAlto`), las señales de precio no aportan ninguna ventaja sobre un plan fijo (`costeTotalDosEstados c c eligeConPrecio = costeTotalDosEstados c c (planCiego r)`).

[Cálculo con precios](../lean/TEMO_v44/Calculo.lean)

**Lectura.** Como resume Lisa Herzog (2025) recogiendo la tradición de Mises (1949) y Hayek (1945), «Market prices serve as an instrument for determining the opportunity costs of certain uses of resources, which also allows for comparisons of the different sets of resources individuals hold». El resultado formal confirma que la ventaja del cálculo económico no depende de una preferencia cultural, sino de un hecho estructural sobre información local y escasez cambiante (en línea con la [v0.37](TEMO_Tratado_v37.md)). Y deja claro también su límite: la ventaja viene del cambio y la dispersión de la escasez, no de ninguna virtud mágica del dinero cuando nada varía.

## 3. Del hecho económico al juicio de valor

**Modelo.** Se enlaza `Calculo.lean` con `TEMO_v28.Moral` (`TEMO28.Objetivo`). Sobre el par de desperdicios `(dCon, dSin)` producidos por precios frente a plan ciego, se comparan tres criterios valorativos (`CriterioValor := Nat → Nat → Prop`): `criterioNeutral` (puramente descriptivo, no declara mejor ningún mundo), `criterioAntieficiencia` (prefiere el mayor gasto o sacrificio) y `criterioNoDesperdiciar` (adopta `PremisaNoDesperdiciar`, versión económica de N1: `d1 < d2 → mejor d1 d2`).

**Resultado.**

- **El hecho descriptivo no fuerza por sí solo el juicio de valor:** aun cumpliéndose siempre `dCon < dSin` para todo `cBajo < cAlto`, el criterio neutral no declara mejor ninguno de los dos mundos, y el criterio antieficiencia puede preferir coherentemente el mundo con mayor desperdicio.
- **Deducción obligada al explicitar N1:** para todo criterio que acepte `PremisaNoDesperdiciar`, el mundo con señales de precio resulta estrictamente mejor que cualquier mundo con plan ciego fijo.
- **Objetividad condicional ([v0.28](TEMO_Tratado_v28.md)):** si todas las personas de un grupo comparten esa premisa explícita, el juicio a favor del cálculo económico es objetivo (`TEMO28.Objetivo`, no cambia de una persona a otra).

[Hecho y valor](../lean/TEMO_v44/HechoYValor.lean)

**Lectura.** Como advierte Herzog (2025) citando a Philippe Mongin (2006), «philosophers who want to discuss normative issues about markets need to take care to make explicit the normative assumptions that might enter their view of these markets because they are built into the economists' models». Y como recordaba el propio Mises (1949, citado en Schmidtz y Boettke 2025), «Economics is not about things and tangible material objects; it is about men, their meanings and actions». Por eso, un mundo sin cálculo económico no es «científicamente indeseable» en abstracto, sino **condicionalmente peor** en cuanto se explicita el valor de no desperdiciar recursos que alivian el sufrimiento y sostienen vidas (N1).

## 4. Tres cegueras del precio sin límites morales

**Modelo.** Se importan `TEMO_v43.Interdependencia` y `TEMO_v43.NoCooperantes` para probar tres fallos del cálculo monetario aislado: (1) una regla de rentabilidad privada (`apruebaSoloPrecioPrivado`) cuando el daño a un bien compartido de capacidad `u ≥ 1` tiene precio `0`; (2) un agente con fin `bienestar` o `abuso` cuyo impacto real (`impactoDe`) crece con la eficiencia del cálculo (`eSin < eCon`); y (3) la visibilidad en la demanda puramente monetaria (`visibleEnDemandaMonetaria`, `0 < dinero`) aplicada a `sintienteSinDinero` (`dinero = 0`) frente a `objetoConPago` (`dinero = 10`).

**Resultado.**

- **Externalidades y colapso de bienes comunes ([v0.43](TEMO_Tratado_v43.md)):** para todo umbral `u ≥ 1` y toda ganancia privada `b > 0`, si el daño externo no tiene precio, el cálculo privado aprueba la extracción y `u + 1` agentes colapsan el bien común; sólo un límite sostenible compartido (`EsCuotaSostenible`) evita el colapso.
- **Instrumentalidad del cálculo ([v0.20](TEMO_Tratado_v20.md)):** calcular mejor aumenta el bienestar si el fin del agente es ayudar, pero aumenta en la misma medida el daño si el fin es abusar o explotar.
- **Invisibilidad de quien siente sin dinero ([v0.43](TEMO_Tratado_v43.md)):** `sintienteSinDinero` queda fuera de la demanda monetaria (`false`) aunque esté protegido por sintiencia (`true`), mientras `objetoConPago` cuenta en el mercado (`true`) sin sentir nada (`false`).

[Cegueras del precio solo](../lean/TEMO_v44/CeguerasPrecio.lean)

**Lectura.** El cálculo económico es un instrumento potente, no un sustituto de la ética. Sin reglas comunes que frenen los daños a terceros y a los bienes compartidos, sin límites contra la explotación y sin protección para quienes sienten pero no tienen ingresos (bebés, enfermos graves, personas desposeídas, animales sintientes), optimizar el precio privado optimiza también el daño.

## 5. Esferas fuera del mercado

**Modelo.** Se importan `TEMO_v38.Reparacion`, `TEMO_v40.JuezPropio`, `TEMO_v41.Esferas` y `Calculo.lean`. Se distinguen tres esferas (`TipoBien`: `sustituible`, `cargoPublico`, `dignidadYVida`) y se modela la subasta de un cargo común (`ventaDeCargo`) donde gana quien más puja sin mirar el mérito.

**Resultado.**

- **Vender cargos comunes corrompe la imparcialidad ([v0.41](TEMO_Tratado_v41.md)):** siempre que quien puja más tiene menos mérito (`mComprador < mAjeno` y `pujaAjeno < pujaComprador`), adjudicar el cargo por subasta viola `TEMO41.RespetaEsfera`, igual que el nepotismo; la selección imparcial la respeta siempre.
- **Comprar impunidad rompe la reciprocidad ante la ley ([v0.40](TEMO_Tratado_v40.md)):** dejar exento de sanción a quien manda o paga mientras el ciudadano común paga `s` (`0 < g < s`) rompe `TEMO40.EsReciproco` y hace estrictamente ventajoso abusar.
- **Límites del dinero ante el daño moral y la vida ([v0.38](TEMO_Tratado_v38.md)):** ningún pago económico sin reconocimiento sincero repara el daño moral, cualquier precio finito `M` asignado a una muerte queda superado por bastantes daños leves (`M + 1`), y medir el mismo daño corporal por ingresos rompe la igualdad.
- **Esfera legítima del dinero:** en bienes sustituibles dentro de un suelo común justo, los precios operan legítimamente y reducen el desperdicio, mientras los cargos públicos, la ley y la dignidad quedan fuera de venta.

[Esferas fuera del mercado](../lean/TEMO_v44/FueraDeMercado.lean)

**Lectura.** Como resume Herzog (2025) citando a Elizabeth Anderson (1993), Michael Sandel (2012) y Debra Satz (2010), hacen falta «limitations of their sphere of influence in order not to 'commodify' goods whose meaning is closely tied to values such as intimate relations, individual flourishing, or child-parent relationships». En el mapa de la TEMO, la conclusión es simétrica: **el dinero y las señales de precio son herramientas valiosas dentro de la esfera de bienes sustituibles, y destructivas cuando invaden la justicia común, el voto, los cargos públicos o la dignidad humana.**

## 6. Enumeraciones

`TEMO_pruebas_v44.py` repite y amplía los cuatro modelos por enumeración con la biblioteca estándar de Python. [Enumeraciones](TEMO_pruebas_v44.py)

- **Cálculo con precios.** En `90/90` comparaciones con escasez cambiante (`cBajo < cAlto` en `1..10` frente a planes fijos `A` y `B`), las señales de precio desperdician estrictamente menos; cuando la escasez no cambia (`cBajo = cAlto`), empataron exactamente `20/20` casos.
- **Hecho y valor.** En `56` casos donde el hecho descriptivo (`dCon < dSin`) se cumple al 100%, el criterio neutral declara mejor el cálculo en `0/56`, el criterio antieficiencia en `0/56` y el criterio N1 (no desperdiciar) en `56/56`.
- **Cegueras del precio solo.** Sin internalizar daños externos, el cálculo privado aprueba la extracción que colapsa el bien común en `50/50` casos; calcular mejor amplifica tanto el bienestar (`28/28`) como el abuso (`28/28`); y la demanda puramente monetaria deja invisible a `1/2` perfiles sintientes (`dinero = 0`) mientras atiende a `1/2` objetos inertes con pago.
- **Esferas fuera del mercado.** En `1296` escenarios de subasta de cargo común, los `225/225` casos donde puja más quien tiene menos mérito rompen el cargo imparcial (`0` fallos en selección imparcial); cualquier precio finito por muerte fue superado por daños leves en `105/105` pruebas y `0/66` pagos sin reconocimiento repararon el daño moral.

## 7. Qué cambia en la TEMO

**Integración precisa entre economía, cálculo y ética.** La v0.44 incorpora el cálculo económico al mapa de las tres zonas ([v0.42](TEMO_Tratado_v42.md)):

- **Zona objetiva:** la superioridad del cálculo con precios sobre planes ciegos ante escasez cambiante (en bienes sustituibles), la imposibilidad de saltar del hecho al valor sin premisa explícita, las tres cegueras estructurales del precio aislado y la corrupción que produce subastar cargos o impunidad.
- **Zona de solapamiento:** el uso práctico de precios y mercados en bienes sustituibles dentro de reglas comunes, internalización de externalidades y límites sostenibles ([v0.37](TEMO_Tratado_v37.md), [v0.43](TEMO_Tratado_v43.md)).
- **Zona subjetiva:** elegir el valor inicial («no desperdiciar», N1) y decidir qué proyectos personales perseguir con los propios medios sin dañar a terceros.

**Lo que queda abierto.** Siguen abiertos cómo diseñar en la práctica impuestos, cuotas o derechos que incorporen externalidades sin ahogar la innovación ni caer en captura regulatoria ([v0.17](TEMO_Tratado_v17.md), [v0.40](TEMO_Tratado_v40.md)), cómo repartir con justicia cuotas sostenibles ante necesidades muy desiguales ([v0.43](TEMO_Tratado_v43.md)) y cómo trazar en casos límite la frontera entre bien sustituible y bien que no debe mercantilizarse.

## 8. Supuestos nuevos

Siguen vigentes el registro de la [v0.9](TEMO_Tratado_v09.md#7-registro-de-supuestos) y las filas añadidas de la v0.10 a la [v0.43](TEMO_Tratado_v43.md#8-supuestos-nuevos). Se añaden estas filas.

| Supuesto | Clase | Origen | Al retirarlo o variarlo |
|---|---|---|---|
| Escasez cambiante (`cBajo < cAlto`) en bienes sustituibles con señales de precio veraces | Condición estructural empírica (Mises 1949; Hayek 1945) | [v0.44](../lean/TEMO_v44/Calculo.lean) | Si la escasez no cambia (`cBajo = cAlto`), las señales de precio empatan con el plan fijo; con escasez cambiante reducen siempre el desperdicio. [`ventaja_del_calculo_con_precios`](../lean/TEMO_v44/Calculo.lean) |
| Premisa valorativa explícita N1 («menos desperdicio de recursos útiles es mejor») | Premisa normativa (N1 y v0.28, ante Mongin 2006) | [v0.44](../lean/TEMO_v44/HechoYValor.lean) | Sin esta premisa, el hecho descriptivo `dCon < dSin` es compatible con la neutralidad o con un criterio antieficiencia; con ella, el mundo con cálculo es objetivamente mejor. [`hecho_no_basta_sin_premisa`](../lean/TEMO_v44/HechoYValor.lean) |
| Reglas comunes sobre externalidades, fines abusivos y seres sintientes sin capacidad de pago | Límites morales al precio (N1, N3, v0.20 y v0.43) | [v0.44](../lean/TEMO_v44/CeguerasPrecio.lean) | El cálculo privado solo aprueba el colapso de bienes comunes, amplifica el abuso y deja invisibles a seres sintientes sin dinero. [`cegueras_del_precio_solo`](../lean/TEMO_v44/CeguerasPrecio.lean) |
| Separación entre bienes sustituibles (con precio) y cargos públicos, ley y dignidad (fuera de venta) | Delimitación de esferas (v0.38, v0.40, v0.41; Sandel 2012; Anderson 1993) | [v0.44](../lean/TEMO_v44/FueraDeMercado.lean) | Subastar cargos rompe la imparcialidad; comprar impunidad rompe la reciprocidad legal; el dinero solo no repara daño moral ni tasa vidas humanas. [`limites_morales_del_mercado`](../lean/TEMO_v44/FueraDeMercado.lean) |

## 9. Interlocutores

| Resultado de la TEMO | Interlocutor | Relación |
|---|---|---|
| Ventaja del cálculo con precios ante escasez cambiante (v0.44) | Mises (1949), Hayek (1945) y Herzog (2025) | Formaliza la reducción de desperdicio en bienes sustituibles y precisa su límite exacto cuando la escasez no varía. |
| Hecho económico frente a premisa valorativa (v0.44) | Mongin (2006) vía Herzog (2025); v0.4 y v0.28 | Impide presentar una premisa moral (N1) como si fuera una conclusión puramente descriptiva, y fija cuándo el juicio pasa a ser objetivamente válido. |
| Cegueras del precio aislado (v0.44) | Bienes comunes, v0.20 y v0.43 | Enlaza externalidades, instrumentalidad del saber y sintientes sin ingresos en una sola prueba de por qué el precio no sustituye al suelo moral. |
| Esferas fuera del mercado (v0.44) | Anderson (1993), Sandel (2012) y Satz (2010) vía Herzog (2025); v0.38, v0.40 y v0.41 | Conecta los límites morales del mercado con la separación entre esfera privada, cargo común, reciprocidad legal y daño moral. |

## 10. Balance

La conclusión de la v0.44 se resume en una regla clara: **con reglas justas y en bienes materiales, perder capacidad de cálculo económico aumenta la incertidumbre y el desperdicio, y hace peor el mundo para quienes quieren evitar escasez y sufrimiento innecesarios.** Al mismo tiempo, la misma herramienta se vuelve dañina si pierde sus frenos: cuando la escasez no cambia no añade ventaja, sin suelo común colapsa bienes compartidos, sirve igual al abuso que al cuidado, ignora a quien siente sin dinero y corrompe la justicia, los cargos públicos y la dignidad si todo se pone en venta.

## Fuentes

- Anderson, E. (1993). *Values in Ethics and Economics*. Cambridge, MA: Harvard University Press. Citado según Herzog (2025), «Markets», *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/markets/)
- Hayek, F. A. (1945). «The Use of Knowledge in Society». *American Economic Review* 35 (4): 519–530. Citado según Schmidtz y Boettke (2025), «Friedrich Hayek», *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/friedrich-hayek/)
- Herzog, L. (2025 [2013]). «Markets». *Stanford Encyclopedia of Philosophy*, revisión sustantiva del 27 de agosto de 2025. [Entrada](https://plato.stanford.edu/entries/markets/)
- Mises, L. v. (1949). *Human Action: A Treatise on Economics*. New Haven: Yale University Press. Citado según Herzog (2025), «Markets», y Schmidtz y Boettke (2025), «Friedrich Hayek», *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/markets/)
- Mongin, P. (2006). «Value Judgments and Value Neutrality in Economics». *Economica* 73: 257–286. Citado según Herzog (2025), «Markets», *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/markets/)
- Sandel, M. J. (2012). *What Money Can't Buy: The Moral Limits of Markets*. Nueva York: Farrar Straus Giroux. Citado según Herzog (2025), «Markets», *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/markets/)
- Satz, D. (2010). *Why Some Things Should Not Be for Sale: The Moral Limits of Markets*. Oxford: Oxford University Press. Citado según Herzog (2025), «Markets», *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/markets/)
- Schmidtz, D. y Boettke, P. (2025 [2012]). «Friedrich Hayek». *Stanford Encyclopedia of Philosophy*, revisión sustantiva del 28 de febrero de 2025. [Entrada](https://plato.stanford.edu/entries/friedrich-hayek/)
