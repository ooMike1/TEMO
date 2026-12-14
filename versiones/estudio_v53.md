# Estudio v0.53 · Auditoría crítica y endurecimiento de supuestos (v0.36–v0.52)

¿Qué sobrevive del estudio —y qué supuestos fuertes o atajos se habían colado— cuando se revisan a fondo las entregas de diseño social ([v0.36](estudio_v36.md)–[v0.52](estudio_v52.md)) para quedarse con la máxima verdad comprobable y el mínimo de suposiciones? **El núcleo lógico ([v0.4](estudio_v04.md)–[v0.35](estudio_v35.md)) y los teoremas estructurales generales (imposibilidad de jerarquía sin cima impune, separación culpa/reparación, riesgo moral en fondos ciegos y colapso acumulativo de bienes comunes) resisten intactos; en cambio, la auditoría detecta cinco simplificaciones en v0.36–v0.52 —pagos fijos que suponen ciudadanos siempre movilizados, suma interpersonal en el cuidado de v0.36, precios infalibles frente a un plan inmóvil en v0.44, pilares comprobados en paralelo sin tensiones entre sí ni coste del suelo común en v0.37/v0.42/v0.51, y perfiles de casillas predefinidas— y demuestra en Lean 4 cuatro resultados paramétricos generales que corrigen o delimitan con precisión cada flanco. Primero, al parametrizar `v0.40` sin pagos fijos y añadir el coste ciudadano de verificar y organizarse (`costeOrg`), incluso con transparencia y revocación formales la dispersión de costes (`D ≤ N * costeOrg`, Olson 1965) reabre la colusión `(corrupto, corrupto)`, y sólo abaratar la vigilancia efectiva por debajo de `D / N` devuelve `(honesto, honesto)` como único equilibrio. Segundo, exponer y retirar la suma interpersonal oculta en `v0.36` (`u true + u false`, que prefería sacrificar a una persona hasta `0` para inflar la suma) sustituyéndola por cuidado no aditivo (*leximin*) conserva anonimato, separación de personas (Rawls 1971) y estabilidad de la cooperación `(false, false)` sin sumar personas, evitando además que el cuidado unilateral caiga a `0` —a costa explícita de dejar `(true, true)` como trampa de coordinación (caza del ciervo). Tercero, al comparar precios con ruido frente a planes adaptativos con errores y costes de gestión, los precios desperdician menos si y sólo si cometen menos errores de escasez (o compensan en gestión), y precios distorsionados pierden frente a un plan adaptativo: la ventaja de `v0.44` descansa en la premisa epistémica de conocimiento disperso (Hayek 1945), no en una superioridad incondicional. Cuarto, al cruzar protección y transparencia, existe un marco sano si y sólo si `Lmin ≤ K` (con `K < Lmin` ningún nivel normativo cumple ambos pilares a la vez); consolidar normas y ampliar la capacidad cívica de auditoría rompen la rigidez lineal de `v0.51`; y al modelar un centro adaptativo sin tupla predefinida, la subsidiariedad de `v0.37` sólo vence si existen costes reales de observación central (`0 < cObs`) y el suelo común pesa menos que el daño que evita (`cSuelo < dVecino`).** [Demostraciones en Lean](../lean/Estudio_v53.lean)

La [v0.52](estudio_v52.md) se conserva íntegra.

## 1. El problema

Al llegar a la v0.52, el estudio acumulaba 556 teoremas y un mapa detallado de diseño institucional. Una auditoría exigente hacia dentro obliga a preguntar con la misma severidad que hacia fuera ([CLAUDE.md](../CLAUDE.md)): **¿dónde hay teoremas generales con supuestos mínimos y dónde se habían colado definiciones que ya incluían la conclusión, números puestos a mano o ejemplos demasiado cómodos?**

La revisión de los módulos de `v0.36` a `v0.52` aisló cinco puntos concretos:

1. **Pagos fijados a mano y ciudadanía siempre movilizada ([v0.40](estudio_v40.md)):** en `Contrapesos.lean`, los pagos `(2, 1, 4)` asumían que, con `transparente = true` y `revocable = true`, los ciudadanos siempre detectan el pacto secreto y siempre se organizan para sancionar a ambos árbitros, ignorando la apatía racional y el problema de acción colectiva.
2. **Suma interpersonal oculta en el cuidado ([v0.36](estudio_v36.md)):** pese a rechazar sumar personas en el marco general, `Cuidado.lean` y `Parcialidad.lean` definieron el cuidado mutuo y universal sumando `u true + u false`.
3. **Comparación extrema en el cálculo económico ([v0.44](estudio_v44.md)):** `Calculo.lean` enfrentó precios que aciertan siempre (`eligeConPrecio`) contra un plan completamente inmóvil (`planCiego`), sin contemplar precios con ruido o distorsiones ni planes adaptativos.
4. **Pilares comprobados en paralelo, rigidez lineal y tupla predefinida ([v0.37](estudio_v37.md), [v0.42](estudio_v42.md), [v0.51](estudio_v51.md)):** `Subsidiariedad.lean` asignó por decreto `(false, true, true)` al centro uniforme; `Mundo.lean` comprobó siete modelos pequeños en paralelo sin cruzar el coste normativo de proteger frente al límite de transparencia; y `CaducidadYPodaNormativa.lean` modeló la complejidad como una suma lineal fija `L0 + t * a` con capacidad `K` constante.
5. **Perfiles de casillas y testigos numéricos locales ([v0.46](estudio_v46.md)–[v0.52](estudio_v52.md)):** comprobar que una conjunción de cuatro condiciones `A && B && C && D` exige las cuatro —o que un testigo con números elegidos a mano pasa un filtro— ilustra la coherencia de una lista de criterios, pero no sustituye a un teorema estructural general ni prueba que una regulación real tenga esos números.

Los cuatro módulos de esta entrega endurecen formalmente los puntos 1 a 4 con teoremas completamente paramétricos (sin pagos fijos ni casillas predefinidas) y el punto 5 queda recogido de forma explícita en el mapa de alcance de la síntesis y las portadas.

## 2. Control paramétrico del árbitro y límite de la apatía ciudadana

**Modelo.** Se generaliza `Estudio40.Contrapesos` sustituyendo `(2, 1, 4)` por cuatro pagos paramétricos cualesquiera (`pSolo`, `pHonesto`, `pColusion`, `pSancion`) y añadiendo el coste personal de verificar y movilizarse (`ciudadanoMoviliza t r perdidaIndiv costeOrg := t && r && decide (costeOrg < perdidaIndiv)`). Cuando el perjuicio total `D` de la colusión se reparte entre `N` ciudadanos, cada uno sufre `perdidaPorCiudadano D N := D / N`.

**Resultado.**

- **Generalización paramétrica de v0.40:** para cualesquiera pagos con `pSolo < pHonesto` y `pSancion < pHonesto`, la movilización se activa si y sólo si coinciden transparencia, revocación y `costeOrg < perdidaIndiv`; cuando se activa, `(honesto, honesto)` es el **único** equilibrio de Nash.
- **Contramodelo por apatía racional:** para todo `pHonesto < pColusion` y `perdidaIndiv ≤ costeOrg`, **incluso con `transparente = true` y `revocable = true`**, la ciudadanía no se moviliza y `(corrupto, corrupto)` reaparece como equilibrio estable con pago estrictamente superior al honesto.
- **Dispersión de costes (Olson 1965):** para todo daño total `D`, población `N > 0` y coste individual `c` con `D ≤ N * c`, el perjuicio por ciudadano `D / N ≤ c` bloquea la movilización pese a la transparencia y la revocación formales, manteniendo viva la colusión.
- **Recuperación al abaratar la vigilancia y su límite:** reducir el coste efectivo de verificar y revocar a `cBajo < D / N` (por ejemplo, mediante auditoría cívica compartida o mecanismos automáticos de baja fricción) devuelve `(honesto, honesto)` como único equilibrio —pero sólo si permanecen activas tanto la transparencia como la revocación; sin cualquiera de las dos, ni siquiera `cBajo = 0` elimina la colusión.

[Control paramétrico y apatía](../lean/Estudio_v53/ControlConCosteCiudadano.lean)

**Lectura.** El resultado corrige una debilidad optimista de la [v0.40](estudio_v40.md). James Madison (1788, *Federalist* n.º 51, ya citado en [v0.40](estudio_v40.md)) insistía en combinar rivalidad institucional con dependencia respecto al pueblo, pero Mancur Olson (1965) mostró por qué en grupos grandes los costes dispersos generan apatía racional: aunque el daño agregado sea enorme, ningún ciudadano aislado recupera su esfuerzo individual al vigilar u organizarse. Formalizarlo sin pagos fijos revela que transparencia y revocación son necesarias pero **insuficientes** si ejercerlas resulta más caro que la pérdida individual percibida.

## 3. Cuidado mutuo sin sumar personas (corrección del sesgo aditivo de v0.36)

**Modelo.** Se contrasta `Estudio36.valUniversal` (`u true + u false`) con el criterio no aditivo *leximin* (`prefLeximin`), que compara primero el bienestar de la persona peor situada (`minBien`) y, en empate, el de la otra (`maxBien`), sin sumar jamás personas entre sí. Se aplica sobre el perfil de estados de `Estudio35.valorEntrometido` tanto en cuidado mutuo (`prefCuidadoNoAditivo`) como en cuidado unilateral (`prefCuidadoNoAditivoUnilateral`).

**Resultado.**

- **Defecto del modelo aditivo de v0.36:** para todo nivel `b > 0` y todo `extra`, `Estudio36.valUniversal` prefiere sacrificar a una persona hasta `0` (`perfil 0 (2 * b + 1 + extra)`) antes que mantener a ambas en `b`.
- **Anonimato y separación de personas sin suma:** `prefLeximin` es estrictamente anónimo ante cualquier permutación de personas (`Estudio34.Perm Bool`) y, para cualesquiera `a < b` y cualquier `c` por enorme que sea, prefiere siempre `perfil b b` a `perfil a c`.
- **Estabilidad de la cooperación y revelación oculta en v0.36:** sobre `Estudio_v35`, el cuidado mutuo no aditivo sigue estabilizando `(false, false)` como equilibrio de Nash, **único** óptimo de Pareto (supera estrictamente a los otros tres estados para ambos) y opción sin superar en `Estudio35.mejorMinimo`, disolviendo el choque de Sen sin sumar personas. A la vez revela un detalle que la suma de v0.36 ocultaba: `(true, true)` pasa a ser también equilibrio de coordinación (*caza del ciervo*), porque la v0.36 sólo lo descartaba exigiendo que uno se sacrificara hasta `0` para subir la suma de `2` a `3`.
- **Cuidado unilateral sin servidumbre total:** precisamente por no exigir autosacrificio por la suma, el cuidado unilateral no aditivo frente al egoísta de v0.35 tiene como único equilibrio `(true, true)` —donde Ana conserva `1 > 0` en lugar de hundirse a `0` como en `v0.36`—, aunque sigue perdiendo el excedente cooperativo de `(false, false)` (`1 < 2`).

[Cuidado sin sumar personas](../lean/Estudio_v53/CuidadoSinSumarPersonas.lean)

**Lectura.** John Rawls (1971, § 5; ya discutido en [v0.12](estudio_v12.md)) objetó que sumar bienestares entre individuos trata a la sociedad como una sola persona y permite sacrificar a unos por la ganancia agregada de otros; Amartya Sen desarrolló el orden *leximin* como criterio anónimo no aditivo. El teorema muestra algo más profundo que una mera corrección estética: quitar la suma interpersonal de la [v0.36](estudio_v36.md) no sólo devuelve coherencia con el principio del estudio de no sumar personas, sino que muestra el verdadero juego que produce el cuidado respetuoso consigo mismo y con el otro —una caza del ciervo que protege frente a la explotación total y requiere coordinación mutua para pasar de `(1, 1)` a `(2, 2)`.

## 4. Precios con ruido frente a planificación adaptativa

**Modelo.** Se generaliza `Estudio44.Calculo` a `T` episodios de escasez cambiante (`cBajo < cAlto`) donde cualquier mecanismo de asignación (precios o plan adaptativo) comete `errores ≤ T` fallos de señal y soporta un coste de gestión `gestion`: `costeAsignacion T errores cBajo cAlto gestion := (T - errores) * cBajo + errores * cAlto + gestion`.

**Resultado.**

- **Equivalencia exacta con igual gestión:** para cualesquiera `cBajo < cAlto` y `ePrecio, ePlan ≤ T`, el sistema de precios desperdicia menos que un plan adaptativo **si y sólo si** comete estrictamente menos errores de escasez (`ePrecio < ePlan`).
- **Contramodelo con precios distorsionados:** siempre que un plan adaptativo yerre menos que precios afectados por burbujas, monopolios o externalidades (`ePlan < ePrecio`) y su sobrecoste de gestión sea menor que el ahorro en errores (`gPlan < gPrecio + (ePrecio - ePlan) * (cAlto - cBajo)`), el plan adaptativo desperdicia estrictamente menos.
- **Premisa real de Hayek y encaje con v0.44:** los precios vencen exactamente cuando su ventaja informativa y administrativa supera la del plan (`gPrecio < gPlan + (ePlan - ePrecio) * (cAlto - cBajo)`); a igual tasa de acierto decide únicamente el coste de gestión (`g1 < g2`); y `Estudio44.Calculo` aparece como el caso particular `T = 2, g = 0, ePrecio = 0, ePlan = 1`.
- **Límite sin variación de escasez:** cuando `cBajo = cAlto`, el coste colapsa exactamente a `T * c + g`, borrando toda ventaja del acierto informativo.

[Precios con ruido y plan adaptativo](../lean/Estudio_v53/PreciosConRuidoYPlanAdaptativo.lean)

**Lectura.** Como advertía Philippe Mongin (2006, citado vía Herzog 2025 en [v0.44](estudio_v44.md)), conviene explicitar los supuestos incrustados en los modelos económicos. La [v0.44](estudio_v44.md) demostraba una ventaja real bajo precios veraces frente a un plan fijo, pero dejaba implícito que los precios aciertan siempre. Este teorema deja al descubierto la premisa empírica exacta del argumento de Friedrich Hayek (1945): el cálculo con precios no vence por lógica pura a toda planificación, sino en la medida en que el conocimiento disperso produce efectivamente menos errores de escasez y menos fricción que un plan adaptativo.

## 5. Tensiones reales entre pilares y subsidiariedad sin etiquetas fijas

**Modelo.** Primero se cruzan directamente dos pilares separados en la [v0.42](estudio_v42.md): el suelo mínimo de garantías (`Estudio51.preservaSueloMinimo L Lmin`) y la transparencia efectiva (`Estudio46.transparenciaEfectiva L K`), definiendo `enCorredorSano Lmin L K`, junto a la complejidad necesaria para `numGarantias` reglas (`numGarantias * lPorRegla`), la consolidación normativa (`lNueva < k * lVieja`) y la ampliación de auditoría cívica (`K + bonus`). Segundo, para reemplazar la tupla predefinida de [v0.37](estudio_v37.md), se modelan cuatro arquitecturas con costes explícitos sobre `n` comunidades locales y daño a vecinos `dVecino`: centro uniforme (`nFallo * dLocal + cSuelo`), centro adaptativo que observa cada comunidad (`n * cObs + cSuelo`), descentralización sin suelo (`dVecino`) y subsidiariedad (`cSuelo`).

**Resultado.**

- **Tensión real entre pilares (imposibilidad bajo sobrecarga):** existe un tamaño normativo `L` que preserve a la vez el suelo mínimo y la transparencia **si y sólo si** `Lmin ≤ K`. En particular, cuando proteger las garantías exigidas supera la capacidad ciudadana de auditoría (`K < numGarantias * lPorRegla`), **ningún** nivel de leyes `L` satisface ambos pilares simultáneamente.
- **Salidas fuera de la dinámica lineal de v0.51:** frente a la trayectoria rígida `L0 + t * a` con `K` fijo de la [v0.51](estudio_v51.md), tanto consolidar `k` reglas dispersas en una norma general más clara (`Lmin ≤ lNueva ≤ K < k * lVieja`) como elevar la capacidad efectiva de auditoría (`K < Lmin ≤ K + bonus`) reabren el corredor sano.
- **Corrección de la uniformidad por decreto de v0.37:** un centro adaptativo puede acertar en ambas comunidades locales (`politicaCentroAdaptativo k = necesidadOpuesta k`), empata exactamente con la subsidiariedad cuando la observación local no cuesta nada (`cObs = 0`) y supera estrictamente al centro uniforme siempre que `n * cObs < nFallo * dLocal`.
- **Condición exacta y dos fallos de la subsidiariedad:** con `0 < n`, `0 < cObs`, `0 < nFallo` y `0 < dLocal`, la subsidiariedad supera estrictamente tanto al centro uniforme como al adaptativo, y supera a lo local sin suelo **si y sólo si** `cSuelo < dVecino`. Si el suelo común pesa tanto o más que el daño evitado (`dVecino ≤ cSuelo`), lo local no empeora; y si `K < Lmin`, ni siquiera con `cSuelo < dVecino` existe solución dentro del corredor de transparencia.

[Tensión entre pilares y subsidiariedad](../lean/Estudio_v53/TensionEntrePilaresYLimites.lean)

**Lectura.** Kristen Rundle y Jeremy Waldron (2026 [2016], § 1, ya citados en [v0.51](estudio_v51.md)) subrayan que el derecho debe ser epistémicamente accesible para las personas corrientes, y Andreas Follesdal (2022 [2003], § 3.2) examina la subsidiariedad por sus ventajas epistémicas y de rendición de cuentas. Cruzar ambos ejes demuestra dos límites que la [v0.37](estudio_v37.md) y la [v0.42](estudio_v42.md) no veían: (a) la subsidiariedad no gana por definición contra un centro supuestamente uniforme, sino bajo la doble condición real de que observar lo local desde el centro cuesta (`0 < cObs`) y el suelo común cuesta menos que el daño transfronterizo (`cSuelo < dVecino`); y (b) apilar garantías justas puede chocar de frente con la transparencia si el conjunto rebasa `K`, obligando a simplificar reglas o reforzar la auditoría cívica.

## 6. Enumeraciones

`pruebas_v53.py` comprueba por enumeración exhaustiva los cuatro modelos con la biblioteca estándar de Python. [Enumeraciones](pruebas_v53.py)

- **Control paramétrico y apatía.** En `50/50` perfiles generales de pagos (`pSolo < pHonesto < pColusion`, `pSancion < pHonesto`), la movilización dejó `(H, H)` como único equilibrio y la apatía reactivó `(C, C)` en `50/50`; con costes dispersos (`D ≤ N * c`), la movilización falló pese a transparencia y revocación en `593/593` escenarios; y abaratar el coste ciudadano por debajo de `D / N` la recuperó en `753/753` (fallando siempre sin transparencia o sin revocación).
- **Cuidado sin sumar personas.** La suma de v0.36 prefirió sacrificar a alguien hasta `0` en `140/140` casos; `leximin` mantuvo anonimato exacto en `625/625` perfiles y protegió al peor situado frente a cualquier suma en `1350/1350`; sobre el juego de v0.35 fijó equilibrios mutuos `(F, F)` y `(T, T)` con `(F, F)` como óptimo único, y bajo cuidado unilateral dio `(T, T)` como único equilibrio evitando caer a `0`.
- **Precios con ruido y plan adaptativo.** La equivalencia (menor coste ↔ menos errores con igual gestión) se cumplió en `5040/5040` escenarios; con precios distorsionados el plan adaptativo desperdició menos en `9228/9228` casos; y sin variación de escasez los errores fueron irrelevantes en `1800/1800`.
- **Tensión entre pilares y subsidiariedad.** La existencia del corredor sano cumplió la equivalencia `Lmin ≤ K` en `144/144` pares (`66` conflictos imposibles con `K < Lmin`); la consolidación y la ampliación de auditoría reabrieron el corredor en `836` y `285` casos; el centro adaptativo empató con la subsidiariedad en `1200` escenarios con `cObs = 0` y venció al uniforme en `2925`; la subsidiariedad superó a los tres rivales en `1920` casos y perdió ventaja frente a lo local en `3600` cuando `dVecino ≤ cSuelo`.

## 7. Qué cambia en el estudio

**Endurecimiento metodológico y separación explícita entre teoremas generales y modelos esquemáticos:**

- **Corrección de cinco flancos de `v0.36`–`v0.52`:**
  1. [v0.40](estudio_v40.md) queda parametrizada sin pagos fijos y acotada por el coste ciudadano de movilización (`costeOrg < D / N`).
  2. [v0.36](estudio_v36.md) queda depurada de la suma interpersonal mediante cuidado no aditivo (*leximin*), revelando la estructura de caza del ciervo y la autoprotección frente a la explotación unilateral.
  3. [v0.44](estudio_v44.md) queda acotada a su premisa epistémica real (`ePrecio < ePlan` frente a precios con ruido y planes adaptativos).
  4. [v0.37](estudio_v37.md), [v0.42](estudio_v42.md) y [v0.51](estudio_v51.md) incorporan la tensión real entre suelo de garantías y transparencia (`Lmin ≤ K`), dos palancas no lineales (consolidación y auditoría cívica) y la subsidiariedad sin tupla predefinida.
  5. La [síntesis](../SYNTHESIS.es.md) y las siete portadas (`README`) separan explícitamente los **teoremas estructurales generales** de los **modelos esquemáticos y listas de criterios ilustrativos** (como las casillas de `v0.46`–`v0.52` o el salto no modelado de `v0.49` hacia la gobernanza de red).
- **Lo que queda abierto.** Siguen abiertos cómo diseñar intermediarios de auditoría cívica (prensa, organismos independientes, alertas automáticas) que bajen `costeOrg` sin abrir un nuevo foco de captura, cómo salir de trampas de coordinación `(true, true)` bajo cuidado no aditivo sin recurrir a fuerza ni a autosacrificio, cómo medir empíricamente `ePrecio` frente a `ePlan` en sectores con burbujas o monopolios y cómo resolver conflictos reales cuando la complejidad técnica de proteger derechos rebasa temporalmente `K`.

## 8. Supuestos nuevos

Siguen vigentes el registro de la [v0.9](estudio_v09.md#7-registro-de-supuestos) y las filas añadidas de la v0.10 a la [v0.52](estudio_v52.md#8-supuestos-nuevos), con las matizaciones explícitas que introduce esta auditoría. Se añaden estas filas.

| Supuesto | Clase | Origen | Al retirarlo o variarlo |
|---|---|---|---|
| Movilización ciudadana condicionada al coste (`costeOrg < D / N`) sobre pagos paramétricos generales (`pSolo < pHonesto < pColusion`, `pSancion < pHonesto`) | Condición de acción colectiva (Olson 1965; endurece v0.40) | [v0.53](../lean/Estudio_v53/ControlConCosteCiudadano.lean) | Si `D ≤ N * costeOrg`, incluso con transparencia y revocación formales reaparece `(corrupto, corrupto)`; abaratar el coste por debajo de `D / N` recupera `(honesto, honesto)` siempre que sigan activas transparencia y revocación. [`control_parametrico_y_apatia`](../lean/Estudio_v53/ControlConCosteCiudadano.lean) |
| Cuidado no aditivo (*leximin*: `minBien` y `maxBien`) frente a la suma interpersonal de v0.36 | Criterio de cuidado respetuoso con la separación de personas (Rawls 1971; Sen 1970; corrige v0.36) | [v0.53](../lean/Estudio_v53/CuidadoSinSumarPersonas.lean) | Elimina el sacrificio de una persona por la suma y protege al cuidador unilateral (`1` frente a `0`), conservando `(false, false)` como óptimo único pero dejando `(true, true)` como equilibrio de coordinación. [`cuidado_sin_sumar_personas`](../lean/Estudio_v53/CuidadoSinSumarPersonas.lean) |
| Errores de señal (`ePrecio`, `ePlan`) y costes de gestión (`gPrecio`, `gPlan`) en asignación bajo escasez cambiante | Condición epistémica simétrica (Hayek 1945; Mongin 2006; endurece v0.44) | [v0.53](../lean/Estudio_v53/PreciosConRuidoYPlanAdaptativo.lean) | A igual gestión los precios ganan si y sólo si `ePrecio < ePlan`; con precios distorsionados (`ePlan < ePrecio`) vence el plan adaptativo; sin cambio de escasez los errores no ahorran nada. [`precios_con_ruido_y_plan_adaptativo`](../lean/Estudio_v53/PreciosConRuidoYPlanAdaptativo.lean) |
| Corredor `Lmin ≤ L ≤ K`, consolidación/auditoría ampliada (`K + bonus`) y centro adaptativo con coste de observación `cObs` | Interacción entre pilares y subsidiariedad sin tupla fija (endurece v0.37, v0.42 y v0.51) | [v0.53](../lean/Estudio_v53/TensionEntrePilaresYLimites.lean) | Con `K < Lmin` ningún nivel legal cumple ambos pilares; consolidar o elevar `K` reabre el corredor; con `cObs = 0` el centro adaptativo empata con la subsidiariedad y con `dVecino ≤ cSuelo` lo local no empeora. [`tension_entre_pilares_y_limites`](../lean/Estudio_v53/TensionEntrePilaresYLimites.lean) |

## 9. Interlocutores

| Resultado del estudio | Interlocutor | Relación |
|---|---|---|
| Control paramétrico del árbitro y dispersión de costes (v0.53) | Olson (1965); Madison (1788); v0.40 | Muestra que la acción colectiva costosa bloquea la revocación incluso con transparencia formal, precisando el requisito real para cerrar la colusión. |
| Cuidado no aditivo *leximin* frente a la suma de v0.36 (v0.53) | Rawls (1971), § 5; Sen (1970); v0.35 y v0.36 | Elimina el sesgo aditivo de v0.36 manteniendo el anonimato y la estabilidad cooperativa, y saca a la luz el paso de dilema del prisionero a caza del ciervo. |
| Precios con ruido frente a plan adaptativo (v0.53) | Hayek (1945); Mongin (2006) vía Herzog (2025); v0.44 | Sustituye el contraste con un plan inmóvil por la condición exacta de ventaja informativa y coste de gestión. |
| Tensión entre pilares y subsidiariedad con centro adaptativo (v0.53) | Follesdal (2022 [2003]); Rundle y Waldron (2026 [2016]); v0.37, v0.42 y v0.51 | Reemplaza la tupla predefinida de v0.37 por costes explícitos y prueba el límite de compatibilidad `Lmin ≤ K` entre proteger y mantener la transparencia. |

## 10. Balance

La v0.53 aplica al propio compendio su norma principal de honestidad: **menos suposiciones ocultas producen conclusiones menos grandilocuentes, pero más difíciles de refutar.** Al retirar pagos fijos, sumas interpersonales escondidas, rivales de paja y etiquetas puestas a mano, el núcleo del estudio sale más limpio: el control del poder necesita además abaratar la vigilancia ciudadana frente a costes dispersos; el cuidado coherente con la separación de personas no requiere sumar individuos y evita la servidumbre unilateral; el cálculo con precios depende de cometer menos errores reales que una alternativa adaptativa; y proteger derechos sin apagar la transparencia sólo es posible dentro de la franja `Lmin ≤ K`, donde consolidar reglas y ampliar la capacidad de auditoría importan tanto como podar leyes.

## Fuentes

- Follesdal, A. (2022 [2003]). «Federalism». *Stanford Encyclopedia of Philosophy*, revisión sustantiva del 2 de noviembre de 2022. [Entrada](https://plato.stanford.edu/entries/federalism/)
- Hayek, F. A. (1945). «The Use of Knowledge in Society». *American Economic Review* 35 (4): 519–530. Citado según Schmidtz y Boettke (2025), «Friedrich Hayek», *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/friedrich-hayek/)
- Herzog, L. (2025 [2013]). «Markets». *Stanford Encyclopedia of Philosophy*, revisión sustantiva del 27 de agosto de 2025. [Entrada](https://plato.stanford.edu/entries/markets/)
- Madison, J. (1788). *The Federalist*, n.º 51. [Project Gutenberg](https://www.gutenberg.org/ebooks/1404)
- Mongin, P. (2006). «Value Judgments and Value Neutrality in Economics». *Economica* 73: 257–286. Citado según Herzog (2025), «Markets», *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/markets/)
- Olson, M. (1965). *The Logic of Collective Action: Public Goods and the Theory of Groups*. Cambridge, MA: Harvard University Press.
- Rawls, J. (1971). *A Theory of Justice*, § 5. Cambridge, MA: Harvard University Press.
- Rundle, K. y Waldron, J. (2026 [2016]). «The Rule of Law». *Stanford Encyclopedia of Philosophy*, revisión sustantiva del 17 de junio de 2026. [Entrada](https://plato.stanford.edu/entries/rule-of-law/)
- Sen, A. (1970). *Collective Choice and Social Welfare*. San Francisco: Holden-Day.
