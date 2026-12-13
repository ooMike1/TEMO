# Estudio v0.54 · Frenos mínimos al crecimiento del poder y sus límites

¿Por qué tiende a crecer el aparato público incluso sin asumir que el Estado tenga «voluntad propia» ni que todas las personas sean corruptas, qué frenos mínimos mantienen el poder dentro de una franja auditable y dónde falla cada freno si se lleva demasiado lejos? **Sin añadir suposiciones psicológicas fuertes —basta aceptar personas falibles con información limitada que responden a incentivos—, cuatro mecanismos estructurales explican la expansión y concentración del poder, cada uno admite un freno mínimo comprobado y cada freno tiene un contramodelo real cuando se aplica a ciegas. Primero, en crisis sucesivas, cualquier retirada incompleta de poderes de emergencia (`r < e`, efecto trinquete; Higgs 1987) rebasa en un número finito de crisis la capacidad ciudadana de auditoría `K` y reabre la colusión (`Estudio40`), mientras la caducidad automática completa (`r = e`) preserva `P0 ≤ K`; pero tanto prohibir toda respuesta excepcional como dejar caer una caducidad prematura en plena crisis activa empeoran estrictamente el daño. Segundo, cuando una medida con pérdida social neta (`B < C`) concentra el beneficio en pocos (`m`) y reparte el coste entre muchos (`N`; Olson 1965; Buchanan y Tullock 1962), los beneficiarios se movilizan mientras los ciudadanos dispersos no (`Estudio53`), acumulando pérdida neta `k * (C - B)`; la regla de generalidad y la equivalencia fiscal desmontan ese incentivo, pero generalizar ayudas ante daños localizados beneficiosos (`C < B`) desperdicia recursos y una supermayoría rígida bloquea reformas útiles igual que privilegios. Tercero, sin límite de mandato, cualquier atrincheramiento acumulativo (`rEntr > 0`, Acton 1887) supera en tiempo finito toda sanción fija `s`, mientras acotar el mandato (`gBase + T * rEntr < s`) preserva el cumplimiento en `Estudio40.JuezPropio`; sin embargo, la hiperrotación encarece la curva de aprendizaje y limitar mandatos sin responsabilidad recíproca posterior incentiva el abuso en el último periodo (*lame duck*). Cuarto, un organismo sin alternativa ni referencia comparada sostiene holgura presupuestaria (`Cmin < B ≤ Vmax`, Niskanen 1971) sin necesidad de robo personal, mientras alternativas comparables con salida creíble (`Calt + cSalida < Vmax`; Tiebout 1956; Hirschman 1970) acotan estrictamente esa holgura; y mantener el tamaño dentro de la franja sana plural `[Lmin, K]` (`Estudio53`) conserva a la vez garantías, transparencia y pluralismo de tamaños, frente a la congelación ciega que perfora el suelo mínimo cuando crecen las necesidades básicas reales.** [Demostraciones en Lean](../lean/Estudio_v54.lean)

La [v0.53](estudio_v53.md) se conserva íntegra.

## 1. El problema

La [v0.40](estudio_v40.md), la [v0.46](estudio_v46.md), la [v0.51](estudio_v51.md) y la [v0.53](estudio_v53.md) demostraron que el control recíproco requiere transparencia efectiva, revocación y costes ciudadanos asumibles, y que el espacio institucional sano no es un punto único dogmático, sino una **franja** entre un suelo mínimo de garantías y un techo de auditoría ciudadana (`Lmin ≤ L ≤ K`).

Quedaba por comprobar, con el mismo estándar mínimo de supuestos de la [v0.53](estudio_v53.md) (sin pagos fijos ni casillas predefinidas), **qué mecanismos empujan al poder por encima de ese techo y cuáles son los frenos mínimos junto con sus fallos simétricos**:

1. poderes excepcionales de emergencia que no se retiran del todo al pasar la crisis;
2. privilegios concentrados cuyos costes se diluyen entre millones de contribuyentes;
3. atrincheramiento por permanencia prolongada en el cargo frente a la pérdida de experiencia y el efecto del último mandato;
4. inercia presupuestaria en servicios sin alternativa frente a la congelación ciega ante necesidades nuevas.

## 2. Efecto trinquete en emergencias y caducidad automática

**Modelo.** Se parte de un marco transparente (`P0 ≤ K`) que afronta `k` crisis reales sucesivas. Cada crisis añade `e` facultades excepcionales y la retirada ordinaria al terminar devuelve `r ≤ e` (`poderConTrinquete P0 e r k := P0 + k * (e - r)`), enlazado con `Estudio46.transparenciaEfectiva` y `Estudio40.Contrapesos`. Frente al riesgo opuesto, en una crisis real de duración `Tcrisis` con daño `dCrisis` por periodo sin intervención y coste operativo `cEmerg < dCrisis` con medida excepcional, se comparan `costeSinRespuesta`, `costeRespuestaCompleta` y `costeCaducidadPrematura` (cuando el poder caduca en `Tcad < Tcrisis` y el bloqueo impide renovarlo mientras la crisis sigue activa).

**Resultado.**

- **Trinquete en un número finito de crisis:** para todo `P0 ≤ K` y toda retirada incompleta `r < e` (aunque todas las crisis sean reales y no haya mala fe), existe un número finito de crisis `k = K - P0 + 1` tras el cual `K < poderConTrinquete P0 e r k`, se apaga la transparencia efectiva y reaparece el equilibrio de colusión `(corrupto, corrupto)`.
- **Caducidad automática completa (`r = e`):** si las facultades excepcionales vuelven automáticamente a `P0` al cerrarse la crisis, el marco permanece transparente y `(honesto, honesto)` sigue siendo el único equilibrio tras cualquier número `k` de crisis.
- **Contramodelo 1 (prohibir respuesta excepcional):** para todo `0 < Tcrisis` y `cEmerg < dCrisis`, prohibir la actuación de emergencia causa estrictamente más daño que responder con caducidad (`costeRespuestaCompleta < costeSinRespuesta`).
- **Contramodelo 2 (caducidad prematura bloqueada en crisis activa):** para todo `Tcad < Tcrisis` y `cEmerg < dCrisis`, cortar la cobertura antes del fin real de la crisis impone un daño evitable estricto (`costeRespuestaCompleta < costeCaducidadPrematura`).

[Efecto trinquete en emergencias](../lean/Estudio_v54/EfectoTrinqueteEmergencias.lean)

**Lectura.** Robert Higgs (1987) describió cómo las grandes crisis dejan un residuo institucional permanente porque retirar poderes suele ser políticamente más difícil que aprobarlos. El modelo precisa dos cosas sin asumir malas intenciones: la caducidad automática con renovación explícita ante pruebas verificables impide la deriva acumulativa, pero atar las manos ante una emergencia real o bloquear una renovación necesaria mientras el peligro sigue activo produce pérdidas reales evitables.

## 3. Privilegios concentrados, regla de generalidad y equivalencia fiscal

**Modelo.** Se conecta directamente con `Estudio53.ControlConCosteCiudadano`. Una medida con pérdida social neta (`B < C`) reparte un beneficio `B` entre un grupo pequeño de `m > 0` beneficiarios (ganancia individual `B / m`, movilización `grupoPresionMoviliza` si `costeLobby < B / m`) y un coste `C` entre `N > 0` ciudadanos (`Estudio53.perdidaPorCiudadano C N = C / N`). Se analizan dos frenos —regla de generalidad (beneficio `bU` y coste `cU` iguales para los `N` ciudadanos) y equivalencia fiscal (los `m` beneficiarios financian el coste `C`)— frente al contramodelo de una ayuda focalizada netamente beneficiosa (`C < B`) sometida a generalización ciega (`costeUniformeExtendido`) o a un umbral rígido de supermayoría (`apruebaSupermayoria`).

**Resultado.**

- **Asimetría de acción colectiva sin soborno:** para cualesquiera `0 < m`, `0 < N`, `B < C`, `costeLobby < B / m` y `C ≤ N * costeRes`, los beneficiarios se movilizan (`true`) mientras los ciudadanos dispersos no (`Estudio53.ciudadanoMoviliza = false` incluso con transparencia y revocación), y apilar `k > 0` medidas así acumula una pérdida social neta estricta `k * (C - B) > 0`.
- **Freno 1 — Regla de generalidad:** cuando beneficio y coste se aplican por igual a todos (`0 < N`), cualquier medida con pérdida agregada (`N * bU < N * cU`) empeora a cada individuo (`bU < cU`) y elimina al grupo ganador.
- **Freno 2 — Equivalencia fiscal:** cuando los `m` beneficiarios soportan el coste `C` de la medida con `B < C`, el beneficio individual nunca supera al coste (`B / m ≤ C / m`, y estrictamente `B / m < C / m` siempre que `m ≤ C - B`), desmontando el incentivo a pedir privilegios ruinosos.
- **Contramodelo de frenos ciegos:** ante una ayuda localizada beneficiosa (`C < B`) para `m < N` afectados, obligar a repartir `a > 0` a todos los no afectados añade desperdicio estricto (`C < C + (N - m) * a`), y exigir una supermayoría por encima del apoyo favorable (`votosFavor < umbral`) bloquea la medida útil igual que un privilegio.

[Privilegios concentrados y frenos](../lean/Estudio_v54/PrivilegiosConcentrados.lean)

**Lectura.** Mancur Olson (1965) y James Buchanan junto a Gordon Tullock (1962) mostraron que el gasto y las reglas especiales crecen aunque nadie robe cuando los ganadores son pocos y visibles y los pagadores muchos y dispersos. Exigir normas generales y acercar el pago a quien recibe el servicio (equivalencia fiscal, en línea con la [v0.37](estudio_v37.md)) corta ese motor, pero el contramodelo advierte que las catástrofes o vulnerabilidades localizadas requieren criterios públicos verificables y no prohibiciones ciegas que desperdicien fondos o congelen el sistema.

## 4. Permanencia en el cargo, rotación y efecto del último mandato

**Modelo.** Se enlaza directamente con `Estudio40.JuezPropio`. Tras `t` periodos en un cargo, la ventaja o red informal acumulada se representa como `gananciaAtrincherada gBase rEntr t := gBase + t * rEntr` frente a una sanción recíproca fija `s`. Frente a la rotación excesiva se modela el coste de curva de aprendizaje por relevo (`costeTransiciones numRelevos cCurva := numRelevos * cCurva`), y frente al límite de mandato sin rendición de cuentas posterior se evalúa el último periodo bajo `Estudio40.regimenAsimetrico s` (donde la sanción electoral cae a `0`).

**Resultado.**

- **Atrincheramiento en tiempo finito sin límite de mandato:** para toda sanción fija `s`, base `gBase` y tasa positiva `rEntr > 0`, existe una permanencia finita `t = s + 1` en la que `s < gananciaAtrincherada gBase rEntr t` y abusar pasa a dominar sobre cumplir.
- **Mandato acotado seguro:** si el límite `T` mantiene `gBase + T * rEntr < s`, durante todo periodo `t ≤ T` del mandato cumplir domina estrictamente a abusar bajo `Estudio40.regimenReciproco s`.
- **Contramodelo 1 (hiperrotación):** en `k > 0` ciclos de duración `T > 1` con coste de aprendizaje `cCurva > 0`, rotar cada periodo (`k * T` relevos) cuesta estrictamente más en pérdida de experiencia que rotar cada `T` periodos (`k` relevos).
- **Contramodelo 2 (efecto último mandato / *lame duck*):** si el control dependía sólo de la reelección y la sanción efectiva del cargo cae a `0` en el último mandato (`regimenAsimetrico s`), toda tentación `0 < g` hace dominante el abuso; sólo unir mandato acotado con responsabilidad recíproca que siga vigente tras dejar el cargo (`regimenReciproco s`) cierra ambos huecos.

[Rotación y desgaste del poder](../lean/Estudio_v54/RotacionYDesgasteDelPoder.lean)

**Lectura.** El célebre aviso de Lord Acton (1887) sobre la corrupción del poder y los contrapesos de James Madison (1788) no requieren suponer que toda persona sea malvada de entrada: basta que el tiempo sin relevo acumule dependencias y reduzca el peso relativo de los frenos externos. El teorema muestra a la vez por qué el relevo obligatorio no es una panacea aislada: rotar demasiado deprisa destruye experiencia útil y, sin responsabilidad legal recíproca tras salir del cargo, el último mandato reabre la impunidad.

## 5. Inercia presupuestaria, competencia con salida y franja sana plural

**Modelo.** Se modela un organismo con coste mínimo real `Cmin` y valor ciudadano `Vmax` (`Cmin < Vmax`): bajo monopolio «todo o nada» la ciudadanía acepta cualquier presupuesto `B ≤ Vmax` (`aceptaSinAlternativa`) con holgura `holguraPresupuestaria B Cmin := B - Cmin`; con un proveedor o territorio comparable de coste `Calt` y coste de salida `cSalida` (`Calt + cSalida < Vmax`), la ciudadanía sale cuando `Calt + cSalida < B` (`prefiereSalir`). En el plano global del tamaño del aparato público, se enlaza con `Estudio53.enCorredorSano Lmin L K` mediante el ajuste acotado `ajustarAFranja Lmin K prop := min K (max Lmin prop)`.

**Resultado.**

- **Holgura presupuestaria sin robo personal (Niskanen 1971):** para todo `Cmin < B ≤ Vmax`, un presupuesto inflado con holgura estricta (`0 < B - Cmin`) sigue siendo aceptado en una decisión «todo o nada» sin alternativa.
- **Techo por referencia comparada y salida creíble:** siempre que `Cmin ≤ Calt + cSalida < Vmax`, pedir más de `Calt + cSalida` activa la salida (`true`) y reduce estrictamente la holgura máxima sostenible respecto al monopolio (`(Calt + cSalida) - Cmin < Vmax - Cmin`).
- **Franja sana plural sin tamaño único dogmático:** para todo `Lmin ≤ K` y toda propuesta `prop`, ajustar dentro de `[Lmin, K]` preserva siempre `Estudio53.enCorredorSano`; y siempre que `Lmin < K`, existen múltiples tamaños válidos distintos (`E1 < E2`) igualmente compatibles con las garantías básicas y la transparencia.
- **Contramodelo de congelación ciega:** si una necesidad real eleva el suelo mínimo a `Lmin'` con `E0 < Lmin' ≤ K`, congelar rígidamente en `E0` rompe `Estudio51.preservaSueloMinimo` (`false`), mientras ajustar dentro de `[Lmin', K]` preserva ambos pilares.

[Presupuesto y franja sana](../lean/Estudio_v54/PresupuestoYFranjaSana.lean)

**Lectura.** William Niskanen (1971) explicó por qué una agencia sin competidores ni referencias claras puede ampliar su presupuesto muy por encima del coste mínimo incluso por celo profesional o prestigio, sin robo personal. Charles Tiebout (1956) y Albert O. Hirschman (1970) mostraron cómo la comparación entre territorios y la salida creíble disciplinan esa holgura sin sustituirla por controles ciegos. Enlace final con la [v0.42](estudio_v42.md) y la [v0.53](estudio_v53.md): el objetivo comprobable no es congelar el Estado en un único punto inmóvil, sino mantenerlo dentro de la **franja sana plural** `[Lmin, K]` —con suficiente margen para cubrir necesidades reales cambiantes y suficiente claridad para que la ciudadanía pueda vigilar y cambiar de rumbo.

## 6. Enumeraciones

`pruebas_v54.py` comprueba por enumeración exhaustiva los cuatro modelos con la biblioteca estándar de Python. [Enumeraciones](pruebas_v54.py)

- **Efecto trinquete en emergencias.** El trinquete (`r < e`) apagó la transparencia en `420/420` casos y la caducidad automática la conservó en `672/672`; prohibir respuesta empeoró la crisis en `189/189` y cortarla prematuramente empeoró en `756/756`.
- **Privilegios concentrados.** La asimetría dejó pasar privilegios ruinosos en `33772/33772` escenarios; la generalidad eliminó ganadores en `252/252` y la equivalencia fiscal anuló ganancia neta en `720/720` (`515` con pérdida estricta); en contra, generalizar ayuda focalizada encareció `420/420` casos y la supermayoría bloqueó medidas beneficiosas en `1008/1008`.
- **Rotación y desgaste del poder.** Sin límite de mandato el atrincheramiento superó la sanción en `216/216` perfiles; el mandato acotado mantuvo cumplimiento en `456/456`; la hiperrotación encareció la curva de aprendizaje en `125/125`; y perder responsabilidad en el último mandato incentivó abuso en `63/63` escenarios.
- **Presupuesto y franja sana.** El monopolio sin alternativa sostuvo holgura en `165/165` presupuestos y la salida comparable acotó la holgura máxima en `709/709`; el ajuste acotado conservó la franja en `540/540` propuestas con pluralidad de tamaños en `36/36` franjas abiertas; y la congelación ciega perforó el nuevo suelo mínimo en `156/156` casos.

## 7. Qué cambia en el estudio

**Cierre del bloque sobre límites al crecimiento del poder sin suposiciones psicológicas fuertes:**

- **Zona objetiva:** sin asumir «voluntad del Estado» ni maldad general, quedan probados los cuatro mecanismos que expanden el poder o el gasto (trinquete de emergencias, privilegios concentrados con costes dispersos, atrincheramiento por permanencia ilimitada y holgura presupuestaria bajo monopolio), sus frenos mínimos (caducidad automática renovable con pruebas, generalidad y equivalencia fiscal, mandato acotado con responsabilidad recíproca posterior, y referencia comparada con salida creíble) y el contramodelo exacto de cada freno cuando se aplica a ciegas.
- **Zona de solapamiento:** elegir la duración concreta de los mandatos (`T`), los plazos de caducidad de emergencia (`Tcad`), los criterios públicos para ayudas localizadas y el punto concreto dentro de la franja sana `[Lmin, K]` pertenece a la decisión plural de cada comunidad ([v0.42](estudio_v42.md), [v0.53](estudio_v53.md)).
- **Lo que queda abierto.** Siguen abiertos cómo calibrar empíricamente la tasa de atrincheramiento frente a la curva de aprendizaje en distintos cargos (jueces, ejecutivos, órganos técnicos), cómo evitar la parálisis partidista al renovar una emergencia real sin vaciar de contenido la caducidad automática, cómo abaratar la salida territorial para personas con menos recursos y cómo auditar presupuestos en servicios sin referente comparable cercano.

## 8. Supuestos nuevos

Siguen vigentes el registro de la [v0.9](estudio_v09.md#7-registro-de-supuestos) y las filas añadidas de la v0.10 a la [v0.53](estudio_v53.md#8-supuestos-nuevos). Se añaden estas filas.

| Supuesto | Clase | Origen | Al retirarlo o variarlo |
|---|---|---|---|
| Crisis repetidas con retirada incompleta (`r < e`) frente a caducidad automática (`r = e`), coste de respuesta (`cEmerg < dCrisis`) y corte prematuro (`Tcad < Tcrisis`) | Dinámica de poderes de emergencia (Higgs 1987; v0.40 y v0.46) | [v0.54](../lean/Estudio_v54/EfectoTrinqueteEmergencias.lean) | Con `r < e` el trinquete apaga la transparencia en crisis finitas y reabre la colusión; con `r = e` se conserva `P0 ≤ K`; pero prohibir la respuesta o cortarla en plena crisis empeora el daño. [`efecto_trinquete_emergencias`](../lean/Estudio_v54/EfectoTrinqueteEmergencias.lean) |
| Beneficio concentrado (`B / m`) frente a coste disperso (`C / N`), regla de generalidad, equivalencia fiscal y ayuda focalizada (`C < B`) | Acción colectiva y reglas fiscales (Olson 1965; Buchanan y Tullock 1962; v0.53) | [v0.54](../lean/Estudio_v54/PrivilegiosConcentrados.lean) | Bajo `costeLobby < B / m` y `C ≤ N * costeRes` prosperan privilegios con pérdida neta; generalidad y equivalencia fiscal anulan ese incentivo, pero generalizar ayudas localizadas o poner supermayorías ciegas encarece o bloquea medidas útiles. [`privilegios_concentrados_y_frenos`](../lean/Estudio_v54/PrivilegiosConcentrados.lean) |
| Atrincheramiento creciente (`gBase + t * rEntr`), curva de aprendizaje (`cCurva`) y sanción posterior al cargo (`regimenReciproco` frente a `regimenAsimetrico`) | Dinámica de cargos y rotación (Acton 1887; Madison 1788; v0.40) | [v0.54](../lean/Estudio_v54/RotacionYDesgasteDelPoder.lean) | Sin límite de mandato el atrincheramiento supera toda sanción `s`; con `gBase + T * rEntr < s` se mantiene el cumplimiento; pero la hiperrotación encarece la transición y el límite de mandato sin responsabilidad posterior incentiva abuso en el último periodo. [`rotacion_y_desgaste_del_poder`](../lean/Estudio_v54/RotacionYDesgasteDelPoder.lean) |
| Presupuesto de monopolio (`Cmin < B ≤ Vmax`), alternativa comparable con salida (`Calt + cSalida < Vmax`) y ajuste acotado a `[Lmin, K]` | Economía del presupuesto y pluralismo institucional (Niskanen 1971; Tiebout 1956; Hirschman 1970; v0.53) | [v0.54](../lean/Estudio_v54/PresupuestoYFranjaSana.lean) | Sin alternativa cabe holgura presupuestaria sin robo; la salida comparable acota la holgura máxima; el ajuste dentro de `[Lmin, K]` preserva la franja y admite múltiples tamaños válidos, mientras congelar a ciegas perfora un suelo mínimo creciente. [`presupuesto_y_franja_sana`](../lean/Estudio_v54/PresupuestoYFranjaSana.lean) |

## 9. Interlocutores

| Resultado del estudio | Interlocutor | Relación |
|---|---|---|
| Efecto trinquete en crisis y caducidad automática frente a parálisis (v0.54) | Higgs (1987); v0.40, v0.46 y v0.51 | Formaliza la deriva acumulativa por crisis genuinas sin asumir mala fe, y delimita la caducidad automática frente a la parálisis y el corte prematuro. |
| Privilegios concentrados, generalidad y equivalencia fiscal (v0.54) | Olson (1965); Buchanan y Tullock (1962); v0.37 y v0.53 | Conecta la dispersión de costes de v0.53 con el crecimiento por privilegios sectoriales y prueba a la vez el coste de la generalidad ciega y del veto por supermayoría. |
| Rotación, atrincheramiento, curva de aprendizaje y último mandato (v0.54) | Acton (1887); Madison (1788); v0.40 | Traduce «el poder tiende a corromper» en acumulación de incentivos sin psicología dogmática, probando por qué los límites de mandato exigen responsabilidad posterior al cargo. |
| Inercia presupuestaria, salida comparable y franja sana plural (v0.54) | Niskanen (1971); Tiebout (1956); Hirschman (1970); v0.42 y v0.53 | Muestra cómo la salida creíble reduce holgura burocrática y sustituye la idea de un tamaño único por la franja sana plural `[Lmin, K]` frente a la congelación ciega. |

## 10. Balance

La v0.54 responde a la pregunta sobre cómo frenar la expansión del Estado sin caer en caricaturas de ningún signo: **no hace falta atribuir al Estado una «voluntad propia» ni suponer que todo gobernante es corrupto para demostrar cuatro motores estructurales de expansión, ni conviene olvidar que cada freno tiene su propio fallo si se vuelve rígido.** Caducidad automática renovable con pruebas para emergencias, normas generales y equivalencia fiscal con excepciones auditables, mandatos acotados con responsabilidad recíproca que siga tras el cargo, y referencia comparada con salida creíble mantienen el poder dentro de una franja sana plural (`Lmin ≤ E ≤ K`) donde caben distintas sociedades libres sin sacrificar las garantías básicas ni apagar la vigilancia ciudadana.

## Fuentes

- Acton, J. E. E. Dalberg-Acton (1887). Carta a Mandell Creighton, 5 de abril de 1887.
- Buchanan, J. M. y Tullock, G. (1962). *The Calculus of Consent*. Citado según Vallier (2026), «Neoliberalism», *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/neoliberalism/)
- Higgs, R. (1987). *Crisis and Leviathan: Critical Episodes in the Growth of American Government*. Nueva York: Oxford University Press.
- Hirschman, A. O. (1970). *Exit, Voice, and Loyalty: Responses to Decline in Firms, Organizations, and States*. Cambridge, MA: Harvard University Press. Citado según Herzog (2025), «Markets», *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/markets/)
- Madison, J. (1788). *The Federalist*, n.º 51. [Project Gutenberg](https://www.gutenberg.org/ebooks/1404)
- Niskanen, W. A. (1971). *Bureaucracy and Representative Government*. Chicago: Aldine-Atherton.
- Olson, M. (1965). *The Logic of Collective Action: Public Goods and the Theory of Groups*. Cambridge, MA: Harvard University Press.
- Tiebout, C. M. (1956). «A Pure Theory of Local Expenditures». *Journal of Political Economy* 64 (5): 416–424.
