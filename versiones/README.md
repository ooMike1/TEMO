# Historial de versiones · Ética comprobable

Resumen de cada entrega de este estudio formal y comprobable de la ética, de la más reciente a la más antigua. La [síntesis](../SINTESIS.md) reúne el estado actual, y el [README](../README.md) explica cómo comprobarlo todo.

El [estudio v0.54](estudio_v54.md) estudia los frenos mínimos frente al crecimiento del poder y del aparato público —y sus propios límites— sin asumir «voluntad del Estado» ni maldad general, con cuatro módulos completamente paramétricos. Primero, formaliza el efecto trinquete en emergencias (Higgs 1987): cualquier retirada incompleta tras crisis reales sucesivas (`r < e`) apaga la transparencia efectiva (`Estudio46`) y reabre la colusión (`Estudio40`) en un número finito de crisis, mientras la caducidad automática completa (`r = e`) preserva `P0 ≤ K`, pero tanto prohibir la respuesta excepcional como dejar caer una caducidad prematura en plena crisis activa empeoran estrictamente el daño. Segundo, conecta con `Estudio_v53` el mecanismo de privilegios concentrados con costes dispersos (Olson 1965; Buchanan y Tullock 1962): medidas con pérdida neta (`B < C`) pasan sin soborno cuando el beneficio por miembro (`B / m`) supera el coste de presionar y el coste por ciudadano (`C / N`) queda por debajo del coste de movilizarse; la regla de generalidad y la equivalencia fiscal anulan ese incentivo, pero generalizar ayudas focalizadas beneficiosas (`C < B`) desperdicia recursos y una supermayoría rígida bloquea medidas útiles. Tercero, modela el atrincheramiento por permanencia ilimitada (Acton 1887; Madison 1788): toda sanción fija `s` queda superada en tiempo finito (`rEntr > 0`), mientras un mandato acotado (`gBase + T * rEntr < s`) preserva el cumplimiento en `Estudio40.JuezPropio`; sin embargo, la hiperrotación multiplica la pérdida por curva de aprendizaje y limitar mandatos sin responsabilidad recíproca posterior incentiva el abuso en el último periodo (*lame duck*). Cuarto, formaliza la holgura presupuestaria bajo monopolio sin alternativa (Niskanen 1971), demuestra cómo la referencia comparada con salida creíble (`Calt + cSalida < Vmax`; Tiebout 1956; Hirschman 1970) acota estrictamente esa holgura, y prueba que mantener el tamaño dentro de la franja sana plural `[Lmin, K]` (`Estudio53`) conserva garantías, transparencia y pluralismo de tamaños, frente a la congelación ciega que perfora un suelo mínimo creciente. La [auditoría](auditoria_v54.md) identifica las premisas y alcances de cada resultado. El [registro](resultados_v54.txt) conserva la ejecución completa de `./verificar.sh`. La entrega añade 4 teoremas a los 560 anteriores.

El [estudio v0.53](estudio_v53.md) somete el propio compendio (`v0.36`–`v0.52`) a una auditoría crítica para reducir suposiciones implícitas, separar teoremas generales de modelos esquemáticos y corregir cuatro flancos concretos con pruebas completamente paramétricas. Primero, retira los pagos fijos `(2, 1, 4)` de la v0.40 e introduce el coste ciudadano de verificar y movilizarse (`costeOrg`): demuestra para cualesquiera pagos (`pSolo < pHonesto < pColusion`, `pSancion < pHonesto`) que bajo dispersión de costes (`D ≤ N * costeOrg`, Olson 1965) la colusión `(corrupto, corrupto)` reaparece incluso con transparencia y revocación formales, y que sólo abaratar el coste efectivo por debajo de `D / N` restaura `(honesto, honesto)` como único equilibrio (fallando siempre sin transparencia o sin revocación). Segundo, expone que la suma interpersonal `u true + u false` de la v0.36 prefería sacrificar a una persona hasta `0` para inflar la suma y la sustituye por cuidado no aditivo (*leximin*; Rawls 1971; Sen 1970): conserva el anonimato, protege siempre al peor situado y mantiene `(false, false)` como equilibrio, óptimo único y salida del choque de Sen sin sumar personas, evitando además la caída a `0` del cuidado unilateral (`(true, true)` con pago `1`) y sacando a la luz la estructura de caza del ciervo. Tercero, sustituye el contraste extremo de la v0.44 (precios infalibles frente a plan inmóvil) por errores de señal (`ePrecio`, `ePlan`) y costes de gestión: prueba que a igual gestión los precios desperdician menos si y sólo si `ePrecio < ePlan`, que precios distorsionados pierden frente a un plan adaptativo (Mongin 2006; Hayek 1945) y que sin cambio de escasez el acierto no ahorra nada. Cuarto, cruza formalmente suelo de garantías y transparencia (demostrando que el corredor sano existe si y sólo si `Lmin ≤ K`, con imposibilidad bajo `K < Lmin` y reapertura por consolidación o ampliación de auditoría `K + bonus` fuera del modelo lineal de la v0.51), y reemplaza la tupla predefinida de la v0.37 por un centro adaptativo con coste de observación `cObs`, probando que la subsidiariedad empata con él si `cObs = 0` y sólo vence a los tres rivales cuando `0 < cObs`, `0 < dLocal` y `cSuelo < dVecino`. La [auditoría](auditoria_v53.md) identifica las premisas y alcances de cada resultado. El [registro](resultados_v53.txt) conserva la ejecución completa de `./verificar.sh`. La entrega añade 4 teoremas a los 556 anteriores.

El [estudio v0.52](estudio_v52.md) somete a prueba la propuesta de constituir todo sistema autónomo dirigido por IA como persona jurídica tutelada por el laboratorio creador, y comprueba cómo encaja la exigencia alternativa con el resto del estudio. Prueba primero que una persona jurídica IA infracapitalizada (`capIA < dano`) actúa como escudo de impunidad dejando daño sin reparar y exonerando al operador (Bryson, Diamantis y Grant 2017 vía Müller 2026; Nissenbaum vía Noorman 2023), y que ningún pago automático sin reconocimiento humano repara el daño moral (v0.38, v0.39), frente a exigir un operador identificable con respaldo o fondo compartido. Demuestra después que imponer tutela perpetua al laboratorio castiga el desarrollo abierto prudente ante abusos imprevisibles (`soloCausa`), expulsa con su coste fijo a pequeños laboratorios blindando oligopolios (v0.45, v0.46) y concentra poder unilateral (v0.40), mientras la regla por previsibilidad (v0.38) responsabiliza al creador ante riesgos previsibles sin eximir jamás al operador libre. Prueba luego la ortogonalidad completa entre protección moral por precaución (v0.18, v0.43; Birch 2024) y exigencia civil de operador responsable (las cuatro combinaciones de `Bool × Bool`). Por último, independiza los cuatro requisitos de gobernanza de IA, prueba que exigir operador con respaldo supera los cuatro filtros legales de la v0.46 (mientras la tutela obligatoria del laboratorio resulta ley sobrante) y verifica su encaje sin contradicción en el mapa de tres zonas (v0.42), dejando el umbral de fondo previo obligatorio al pluralismo razonable. La [auditoría](auditoria_v52.md) identifica las premisas de cada resultado. El [registro](resultados_v52.txt) conserva la ejecución completa de `./verificar.sh`. La entrega añade 4 teoremas a los 552 anteriores.

El [estudio v0.51](estudio_v51.md) pasa de la estructura estática al mantenimiento de una sociedad abierta en el tiempo, cerrando preguntas abiertas de la v0.39, la v0.45 y la v0.46. Prueba primero que bajo incertidumbre un piloto local reversible (`cRev < (n * T - 1) * d`) acota la pérdida y evita la ruina social que provoca imponer una reforma total de golpe (Popper 1945 vía Thornton 2026; Follesdal 2022), explicitando su coste de retraso `(n - 1) * g` si la reforma es buena y su límite inverso ante umbrales irreversibles inminentes (v0.43). Demuestra después en dinámica temporal (`t : Nat`) que incluso partiendo de un Estado mínimo claro (`L0 ≤ K`), acumular leyes sin poda o con poda insuficiente (`p < a`) apaga la transparencia efectiva en tiempo finito y reabre la colusión (v0.40, v0.46; Rundle y Waldron 2026), mientras la poda ciega perfora el suelo mínimo y sólo la poda acotada (`Lmin ≤ L0 ≤ K`, `a ≤ p`) preserva ambos límites indefinidamente. Prueba luego que la interoperabilidad y portabilidad sin fricción (`cCambio = 0`) cancelan el encierro de red de la v0.45 y restauran la competencia por calidad sin fijar precios (Herzog 2025; Hirschman 1970), acotando el bloqueo por coste de cambio residual y el riesgo de estándares pesados excluyentes. Por último, demuestra la paradoja del cobro asfixiante ante deudas de la v0.39 (proteger el mínimo vital recobra estrictamente más incluso para la víctima cuando `ing < T * (ing - mVital)`; de Bruin et al. 2023), delimita la segunda oportunidad frente al perdón ciego y la deuda perpetua, independiza las cuatro salvaguardas y sitúa los plazos intermedios en el mapa de tres zonas (v0.42). La [auditoría](auditoria_v51.md) identifica las premisas de cada resultado. El [registro](resultados_v51.txt) conserva la ejecución completa de `./verificar.sh`. La entrega añade 4 teoremas a los 548 anteriores.

El [estudio v0.50](estudio_v50.md) somete a pruebas y contramodelos la idea de que vivir exige cierta huella contaminante y que es deber moral minimizarla al extremo o hacerla lo más negativa posible, cerrando además la pregunta abierta en la v0.43 sobre cuotas con necesidades desiguales. Prueba primero tres límites de la versión extrema: si vivir exige huella `hVital > 0` absorbible sin colapso (`hVital ≤ cap`), minimizar huella a toda costa antepone no vivir al bienestar vital; en un entorno ya limpio (`stock = 0`), dejar menos contaminación que cero es físicamente imposible y no puede obligar bajo «deber implica poder» (v0.34); y exigir saldo negativo sin tope borra la línea entre obligación y generosidad (v0.22). Demuestra después que ante necesidades vitales desiguales sostenibles (`nA + nB ≤ u`, `u / 2 < nB`), el reparto igualitario ciego deja descubierta a la persona más vulnerable mientras la prioridad de subsistencia sobre el lujo (Shue 2014 vía Caney 2020; Meyer 2026) cubre ambos mínimos sin colapso, y la regeneración activa (`reg > 0`) amplía la capacidad efectiva a `u + reg`. Separa luego tres planos —exceso dañino que exige reparación, cumplimiento justo dentro de cuota y regeneración supererogatoria de huella neta negativa (Heyd 2024; v0.36)— junto al reparto sin ruina ante deuda heredada (v0.39). Por último, prueba la dominancia de la sustitución limpia (`hL ≤ u < hS`) sobre contaminar sin techo y recortar bienestar vital, caracteriza cuatro requisitos independientes y sitúa la huella ecológica en las tres zonas (v0.42). La [auditoría](auditoria_v50.md) identifica las premisas de cada resultado. El [registro](resultados_v50.txt) conserva la ejecución completa de `./verificar.sh`. La entrega añade 4 teoremas a los 544 anteriores.

El [estudio v0.49](estudio_v49.md) analiza qué aporta al estudio la existencia real de Bitcoin y de los registros abiertos verificables sin árbitro único (*blockchain*), y traza con precisión sus límites frente al mundo físico. Prueba primero que en reglas internas puramente digitales (evitar doble gasto `gasto ≤ saldo` y fijar un tope de emisión `emitido + emisionExtra ≤ tope`) la verificación mecánica bloquea automáticamente el abuso sin depender de un árbitro único impune (v0.40; Nakamoto 2008; Hayek 1978 [1976] vía de Bruin et al. 2023), y que disponer de salida abierta (`cSalida < perdidaAbuso`) reduce la pérdida frente a quedar atrapado sin salida (v0.37). Demuestra después la frontera con el mundo físico: entrega libre y engaño o coacción producen la misma firma digital válida (v0.18), conectar el código a hechos físicos reintroduce un oráculo humano vulnerable a abuso y colusión (v0.40), y existe un compromiso real entre ahorrar costes sin fraude (`0 < cMed`) y proteger con mediación o depósito en garantía (*escrow*) ante el fraude (`cMed < danoFraude`). Prueba luego que la seguridad sin Estado exige mayoría honesta (`poderAtacante < poderHonesto`, Nakamoto 2008), puede degradarse por costes fijos de validación o efecto de red (v0.45, v0.46) y sigue ciega frente al colapso de bienes comunes físicos (v0.43, v0.44). Por último, formaliza cuatro condiciones independientes de uso sin árbitro y sitúa el pluralismo entre pago irreversible y mediación sobre el mapa de tres zonas (v0.42). La [auditoría](auditoria_v49.md) identifica las premisas de cada resultado. El [registro](resultados_v49.txt) conserva la ejecución completa de `./verificar.sh`. La entrega añade 4 teoremas a los 540 anteriores.

El [estudio v0.48](estudio_v48.md) amplía la v0.26 al problema de las experiencias místicas frente a estados alterados de conciencia, testigos contradictorios y legitimación política de gobiernos. Prueba primero que cuando causa trascendente y estado alterado producen la misma vivencia interna y el mismo relato observable (v0.18), la observación no decide ni refuta ninguna hipótesis y multiplicar `k` testigos con origen común o frecuencias empatadas conserva el empate (v0.26; James 1902). Demuestra después que ante testigos místicos contradictorios (Jones y Gellman 2026 [2004]), al menos uno falla necesariamente, la intensidad subjetiva de la convicción no desempata (Locke 1689, IV.19) y la experiencia mística enfrentada no puede conferir autoridad por sí sola en ninguna moral coherente (v0.33) ni composible (v0.34). Prueba luego que legitimar gobiernos en credenciales místicas privadas inauditables o en mandatos sagrados irrevocables convierte al gobernante en juez de su propia causa y mantiene viva la colusión `(corrupto, corrupto)` en los tres perfiles defectuosos (v0.40), mientras sólo la razón pública verificable (`L ≤ K`, v0.46) con revocación ciudadana deja `(honesto, honesto)` como único equilibrio (Quong 2022). Por último, formaliza cuatro condiciones independientes de espiritualidad compatible —adhesión voluntaria, salida libre, sin coacción a terceros y separación del cargo público— (Locke 1689, *Letter Concerning Toleration*) y ubica la experiencia mística en el mapa de tres zonas (v0.42). La [auditoría](auditoria_v48.md) identifica las premisas de cada resultado. El [registro](resultados_v48.txt) conserva la ejecución completa de `./verificar.sh`. La entrega añade 4 teoremas a los 536 anteriores.

El [estudio v0.47](estudio_v47.md) aborda la paradoja de la tolerancia y la trampa simétrica de la censura, conectando la defensa limitada (N5) con la composibilidad (v0.34), el control recíproco (v0.40), el pluralismo (v0.42) y los filtros legales (v0.46). Prueba primero que la libertad igual para todos es realizable en conjunto (`Composible`), mientras proteger a la vez el sometimiento de uno y la libertad de su víctima no lo es (`¬ Composible`); distingue formalmente vetar el sometimiento de suprimir libertades pacíficas (Forst 2026) y demuestra en dinámica temporal el colapso en tiempo finito tanto de la tolerancia ilimitada ante coerción activa (`L ≤ t * c`, Popper 1945) como de la represión sobre libertades pacíficas (`L ≤ t * r`), mientras una defensa acotada (`c ≤ d`) conserva intacta la libertad abierta. Demuestra después la dominancia del corte entre ideas debatibles y fuerza o peligro inminente sin margen de debate (Mill 1859, cap. 3; Howard 2024): mientras el contraargumento y la opinión pública contengan la idea (`dano < arg + rep`), debatir cuesta `0` frente a la censura (`0 < cCens`), y ante coacción o incitación inminente la defensa proporcionada (`cDef < dano`) supera a confiar sólo en el debate (y bajo `Estudio_v46`, prohibir ideas debatibles es ley sobrante mientras frenar la coacción está justificado). Prueba luego el riesgo de captura del censor: un censor impune tiene incentivo estricto a silenciar críticos pacíficos (v0.40), una etiqueta vaga (`K < V`) apaga la transparencia efectiva y reabre la colusión `(corrupto, corrupto)` (v0.46), y sancionar por etiqueta sin prueba induce silencio en el disidente pacífico (`0 < v < s`). Por último, formaliza cuatro requisitos independientes de la defensa legítima —conducta coactiva o inminente, prueba pública y criterio verificable, control recíproco con revocación y proporcionalidad— y traza el umbral de estabilidad institucional (Rawls 1971, § 35) sobre el mapa de las tres zonas (v0.42). La [auditoría](auditoria_v47.md) identifica las premisas de cada resultado. El [registro](resultados_v47.txt) conserva la ejecución completa de `./verificar.sh`. La entrega añade 4 teoremas a los 532 anteriores.

El [estudio v0.46](estudio_v46.md) analiza hasta dónde pueden funcionar las reglas comunes de forma natural por moral compartida y presión social sin legislación estatal forzada, y deduce un criterio operativo para detectar leyes sobrantes en sistemas hipercomplejos. Prueba primero que en comunidades visibles donde el freno moral y reputacional supera la tentación (`tent < m + rep`) el cumplimiento se sostiene con coste coercitivo cero (Bicchieri, Muldoon y Sontuoso 2023; Ostrom 2000), pero demuestra sus límites estructurales ante el anonimato (`m = rep = 0`), el coste individual de sancionar (`c > 0`), los rumores sin pruebas sobre inocentes (Mill 1859; Hart 1961 vía Green y Adams 2025), las minorías atrapadas (v0.37) y los bienes comunes (v0.43). Demuestra después el desplazamiento moral por multas mal calibradas (Gneezy y Rustichini 2000 vía Herzog 2025; Bowles 1998): donde la moral ya bastaba (`e < m`), una multa débil (`f ≤ e`) rompe el cumplimiento y agrava el coste social de `0` a `d + a`, mientras una multa fuerte redundante desperdicia gestión (`a > 0`); sólo cuando falta freno moral (`m ≤ e`) una norma calibrada (`e < f`, `a < d`) mejora el balance. Prueba luego cómo la hipercomplejidad legal destruye a la vez la transparencia de la v0.40 (al superar la capacidad ciudadana de auditoría `K < L`, reabriendo la colusión `(corrupto, corrupto)`; Fuller 1969 vía Rundle y Waldron 2026) y la libre entrada de la v0.45 (el coste fijo de cumplimiento `mPeq < fComplejo ≤ mGra` expulsa al pequeño competidor y conserva al grande). Por último, formaliza un criterio de cuatro filtros independientes —tercero o bien común, insuficiencia moral, coste neto y claridad con acceso igualitario— (Mill 1859; Stanton-Ife 2022), probando que existen tanto leyes objetivamente sobrantes como un suelo legal mínimo necesario, y situando los casos grises de precaución en el pluralismo legítimo de la v0.42. La [auditoría](auditoria_v46.md) identifica las premisas de cada resultado. El [registro](resultados_v46.txt) conserva la ejecución completa de `./verificar.sh`. La entrega añade 4 teoremas a los 528 anteriores.

El [estudio v0.45](estudio_v45.md) examina la hipótesis de un mercado libre sin Estado protector de monopolios en el que la ganancia extraordinaria media tiende a cero, precisando qué sostiene y dónde encuentra límites. Prueba primero en competencia discreta de Bertrand sin barreras que operar al coste real `(c, c)` es equilibrio de margen cero que maximiza el acceso y erosiona los sobreprecios holgados (`c + 3 ≤ p`; Smith 1776), pero muestra el límite estadístico de la media sola: un mercado polarizado `[+m, -m]` también tiene media cero ocultando una renta monopolística `m > 0`. Demuestra después tres monopolios que surgen sin intervención estatal: monopolio natural por costes fijos altos (subaditividad estricta y franja `F ≤ M < 2F`), concentración por efecto de red bajo elección libre (Nozick 1974 vía Mack 2026) y cárteles voluntarios (v0.17). A continuación prueba la paradoja del margen cero instantáneo frente a la innovación con coste fijo `F > 0`: forzar margen cero desde el día uno destruye el acceso (`0`), mientras la competencia dinámica `(p₁, c)` —margen temporal seguido de erosión al coste— supera a ambos extremos con margen medio bajo y positivo (y sólo la financiación previa aparte permite coste desde el día uno). Por último, cierra la pregunta sobre captura regulatoria de la v0.44: un árbitro impune vuelve rentable blindar monopolios por ley (Buchanan y Tullock 1962 vía Vallier 2026; v0.40), mientras retirar todo suelo común colapsa bienes compartidos (v0.43, v0.44); sólo combinar libre entrada con suelo común bajo control recíproco, transparencia y revocación cierra ambos fallos. La [auditoría](auditoria_v45.md) identifica las premisas de cada resultado. El [registro](resultados_v45.txt) conserva la ejecución completa de `./verificar.sh`. La entrega añade 4 teoremas a los 524 anteriores.

El [estudio v0.44](estudio_v44.md) integra el cálculo económico y el dinero en el estudio y delimita qué dice la economía como hecho frente a qué exige una premisa moral. Prueba primero que en bienes sustituibles con escasez cambiante (`cBajo < cAlto`), las señales de precio desperdician estrictamente menos que cualquier plan fijo ciego (Mises 1949; Hayek 1945; Herzog 2025), mientras que si la escasez no cambia (`cBajo = cAlto`) la ventaja desaparece. Demuestra después la frontera entre hecho y valor (Mongin 2006; v0.28): menos desperdicio es un hecho descriptivo compatible con la neutralidad o incluso con un criterio antieficiencia, y sólo al añadir explícitamente la premisa N1 («menos desperdicio es mejor») el mundo con cálculo económico resulta objetivamente preferible. Expone luego tres cegueras estructurales del precio aislado: aprueba extracciones privadas que colapsan bienes comunes (v0.43), amplifica por igual el bienestar y el abuso según el fin del agente (v0.20), y deja invisibles a seres sintientes sin capacidad de pago (v0.43). Por último, prueba por qué vender cargos públicos, comprar impunidad o tasar con dinero el daño moral y la vida humana corrompe la imparcialidad (v0.41), la reciprocidad ante la ley (v0.40) y la dignidad (v0.38; Anderson 1993; Sandel 2012; Satz 2010), fijando el dinero como herramienta acotada dentro de un suelo común justo. La [auditoría](auditoria_v44.md) identifica las premisas de cada resultado. El [registro](resultados_v44.txt) conserva la ejecución completa de `./verificar.sh`. La entrega añade 4 teoremas a los 520 anteriores.

El [estudio v0.43](estudio_v43.md) somete el estudio a cuatro objeciones centrales de tradiciones filosóficas no occidentales (china, budista y africana) para contrarrestar el sesgo individualista-contractual de entregas anteriores. Prueba primero que el intercambio simultáneo abandona a niños pequeños y mayores vulnerables, mientras la obediencia jerárquica ciega avala órdenes dañinas contra terceros; la reciprocidad diferida acotada por justicia (en diálogo con la tradición confuciana y la ética comunitaria africana, Gyekye 2010) sostiene a todas las generaciones sin sometimiento ciego. Cierra después el hueco abierto en la v0.19 sobre seres sintientes que no pueden pactar ni cooperar (Śāntideva, según Goodman 2024): proteger por sintiencia (N1) les asegura protección pasiva sin imponerles deberes imposibles (v0.34). Demuestra luego un teorema general de colapso por acumulación en bienes interdependientes: para toda capacidad `u ≥ 1`, ningún acto aislado colapsa el sistema pero `u + 1` actos «inofensivos» lo derrumban, exigiendo límites compartidos sostenibles. Por último, enlaza la v0.41 con el debate clásico entre Mozi (Fraser 2024) y Mencio (Van Norden 2024), probando que el cuidado gradual acotado por justicia supera a la vez la agresión tribal, el borrado familiar y el nepotismo en cargos comunes. La [auditoría](auditoria_v43.md) identifica las premisas de cada resultado. El [registro](resultados_v43.txt) conserva la ejecución completa de `./verificar.sh`. La entrega añade 4 teoremas a los 516 anteriores.

El [estudio v0.42](estudio_v42.md) ejecuta la prueba conjunta unificada de toda la arquitectura del estudio construida de la v0.33 a la v0.41, sin añadir nuevas premisas éticas ni recurrir a sumas interpersonales que autoricen dañar a terceros. Demuestra primero la consistencia conjunta no trivial exhibiendo una sociedad concreta (`sociedadBase`) que cumple simultáneamente los siete pilares integrados (núcleo lógico no vacío, cooperación y amor bajo justicia, subsidiariedad, responsabilidad individual separada, fondo social filtrado con respaldo, control recíproco sin colusión y vínculos cercanos bajo separación de esferas; Tarski 1936; Hodges 2020). Prueba después la independencia exacta de los siete pilares: en una prueba de estrés de `128` combinaciones (`2⁷`), retirar cualquiera de los siete activa un contramodelo formal probado en su versión y sólo la configuración completa pasa todas las pruebas. A continuación demuestra el pluralismo razonable (Rawls 1993; Wenar 2025): existen sociedades válidas distintas (`sociedadBase` y `sociedadAlternativa`) que deciden al revés en casos intermedios sin infringir ningún límite objetivo, mientras la moral vacía y los empates simétricos marcan los límites del núcleo lógico. Por último, formaliza el mapa de las tres zonas de la investigación (objetiva, solapamiento y subjetiva) sobre el espacio de todas las sociedades válidas. La [auditoría](auditoria_v42.md) identifica las premisas de cada resultado. El [registro](resultados_v42.txt) conserva la ejecución completa de `./verificar.sh`. La entrega añade 4 teoremas a los 512 anteriores.

El [estudio v0.41](estudio_v41.md) resuelve la tensión cotidiana entre los vínculos cercanos (familia, amistad) y la imparcialidad (N2), tendiendo un puente entre el amor de la v0.36 y la imparcialidad de los cargos comunes de la v0.40. Prueba primero que la regla relacional «cada cual cuida especialmente de los suyos» cumple estrictamente el anonimato bajo cualquier cambio de nombres (imparcialidad de segundo nivel, Barry 1995; Hooker 2013), rompiendo el empate de la v0.36 sin introducir privilegios por nombre propio. Separa después la esfera privada (donde usar tiempo y recursos propios a favor de un cercano sin dañar a terceros nunca es nepotismo) del cargo común (donde favorecer a un allegado por debajo en mérito perjudica a terceros y exige recusación e incentivos recíprocos, v0.40). Aborda luego la objeción distributiva (Scheffler 1997): el muro negativo de N3 veta siempre dañar a terceros inocentes por grande que sea el beneficio para el cercano, mientras que en la ayuda positiva frente a urgencias extremas ajenas la parcialidad acotada concilia ambos polos al coste explícito de elegir un umbral (como en la v0.22). Por último, responde a la objeción voluntarista (Jeske 2026): los deberes especiales legítimos nacen de la aceptación libre o la dependencia creada (v0.24–v0.25), rechazando las etiquetas grupales impuestas y cualquier complicidad contra terceros. La [auditoría](auditoria_v41.md) identifica las premisas de cada resultado. El [registro](resultados_v41.txt) conserva la ejecución completa de `./verificar.sh`. La entrega añade 4 teoremas a los 508 anteriores.

El [estudio v0.40](estudio_v40.md) cierra el flanco común abierto en las entregas v0.37–v0.39: cómo evitar que se corrompa el árbitro que aplica el suelo común, juzga la previsibilidad o gestiona el fondo compartido, situando la **reciprocidad de la responsabilidad** en el centro. Prueba primero un teorema general sobre organizaciones finitas: toda vigilancia puramente jerárquica (irreflexiva y transitiva) deja necesariamente al menos una cima sin vigilante, mientras que a partir de 2 posiciones un ciclo recíproco vigila a todos sin que nadie se juzgue a sí mismo. Demuestra después que dejar al árbitro como juez en su propia causa o impune frente al ciudadano incentiva su abuso y viola la reciprocidad ante la norma (Locke 1689; Rundle 2026), mientras la responsabilidad recíproca alinea el cumplimiento de ambos. Muestra luego que los contrapesos mutuos (Montesquieu 1748) frenan la corrupción unilateral pero permiten el equilibrio de colusión cuando falta transparencia o falta capacidad de revocación ciudadana; sólo cerrar el circuito completo (Madison 1788) deja la honestidad como único equilibrio. Por último, conecta este control recíproco con la subsidiariedad de la v0.37 —restaurando su superioridad sobre los dos extremos cuando el circuito se cierra— y prueba el límite de la burocracia: apilar capas de control sin tope acaba costando más que la corrupción evitada. La [auditoría](auditoria_v40.md) identifica las premisas de cada resultado. El [registro](resultados_v40.txt) conserva la ejecución completa de `./verificar.sh`. La entrega añade 4 teoremas a los 504 anteriores.

El [estudio v0.39](estudio_v39.md) examina cuándo corresponde a la sociedad reparar un daño sin culpable —o respaldar a la víctima cuando un culpable no puede pagar—, tendiendo un puente entre la descentralización de la v0.37 y la responsabilidad individual de la v0.38. Prueba primero que en un accidente imprevisible grande (`d > 2 * u`), ningún reparto bilateral entre los dos inocentes evita arruinar al menos a uno, mientras que un fondo compartido entre los participantes de la actividad común repara el daño sin arruinar ni empeorar a nadie (Calabresi 1965; Ripstein 2026). Demuestra después la frontera de legitimidad del grupo responsable: cobrar a terceros ajenos sin actividad compartida ni acuerdo previo los empeora sin vínculo ni consentimiento (N3–N4), sin confundir la co-responsabilidad de actividad con culpa colectiva (Smiley 2022), y en infortunios totalmente ajenos a toda cooperación la cobertura solidaria requiere una propuesta adicional (N1 o v0.36). A continuación prueba un teorema general de riesgo moral en grupos de cualquier tamaño `n ≥ 2`: un fondo ciego que cubra también imprudencias evitables hace que ser imprudente domine a cuidarse y empeora a todos, mientras que filtrarlo por previsibilidad —cubrir sólo la mala suerte bruta (Dworkin 2000)— devuelve la prudencia como estrategia dominante y único equilibrio. Por último, demuestra que ante un culpable sin recursos suficientes, sólo el respaldo social con derecho de recobro repara a la víctima de inmediato sin perdonar la deuda ni exigir hoy lo imposible (Coleman 2001), aunque ningún dinero social sustituye el reconocimiento personal del daño moral (v0.38). La [auditoría](auditoria_v39.md) identifica las premisas de cada resultado. El [registro](resultados_v39.txt) conserva la ejecución completa de `./verificar.sh`. La entrega añade 4 teoremas a los 500 anteriores.

El [estudio v0.38](estudio_v38.md) estudia la medida del daño por su coste de reparación a precio de mercado, sumando el daño moral y una muerte de coste tendiente a infinito, junto con la previsibilidad, la intención y la responsabilidad en cadena. Prueba primero los límites de medir todo por precio de mercado: omitir el daño moral iguala actos que difieren en humillación o trauma y ningún dinero sin reconocimiento repara el daño moral; valorar daños corporales según ingresos contradice la imparcialidad (N2); todo precio finito para la muerte es superado por bastantes daños leves (v0.15); y bajo «deber implica poder» (v0.34), una muerte irreparable no impone el deber imposible de devolver la vida, pero sí permite exigir mitigación y reconocimiento. Demuestra después la paradoja de la suerte moral (Nagel 1979; Williams 1976): ninguna medida única satisface a la vez el principio de control y el daño efectivo, y separar *culpa* (control y previsibilidad) de *deber de reparar* (daño efectivo) disuelve la contradicción. Formaliza luego la distinción causal entre usar un daño como medio (vetado por N3) y causarlo como efecto colateral previsto (doble efecto, McIntyre 2023), mostrando que ser colateral no basta sin ausencia de alternativa, proporcionalidad ni reparación del daño real. Por último, cierra la pregunta abierta en la v0.20 sobre responsabilidad en cadena ante un tercero libre (Hart y Honoré 1959; Moore 2024): la responsabilidad por abuso previsible evita los extremos de la causalidad pura y la ruptura total, imponiendo responsabilidad compartida sin eximir nunca al tercero. La [auditoría](auditoria_v38.md) identifica las premisas de cada resultado. El [registro](resultados_v38.txt) conserva la ejecución completa de `./verificar.sh`. La entrega añade 4 teoremas a los 496 anteriores.

El [estudio v0.37](estudio_v37.md) examina las decisiones colectivas sin unanimidad y la intuición de que un sistema descentralizado tiende a ser más justo que uno centralizado. Prueba primero los límites de las dos reglas centrales clásicas: exigir unanimidad (veto) convierte el punto de partida en un privilegio oculto, mientras que la mayoría simple por pares genera ciclos sin ganador donde decide el orden de votación (Condorcet 1785) y puede imponer pérdidas a minorías. Muestra luego dónde gana la descentralización: en asuntos separables evita imponer normas uniformes a minorías, aprovecha el conocimiento local que un centro agregado no puede observar (Hayek 1945) y permite evitar un error local mediante salida voluntaria (N4). A continuación exhibe tres contramodelos donde la descentralización sola falla: daños a terceros sin voto (río compartido), bienes compartidos con desperdicio (v0.35) y minorías atrapadas sin salida ante mayorías locales. Por último, demuestra que la subsidiariedad justa (decisión local en lo separable más suelo común mínimo) supera estrictamente a ambos extremos, aunque pierde su superioridad si el suelo común se corrompe. La [auditoría](auditoria_v37.md) identifica las premisas de cada resultado. El [registro](resultados_v37.txt) conserva la ejecución completa de `./verificar.sh`. La entrega añade 4 teoremas a los 492 anteriores.

El [estudio v0.36](estudio_v36.md) incorpora el amor al estudio como propuesta explícita de valor y motivación, fuera del núcleo lógico y subordinada a la justicia (N3–N4), comparando lado a lado el amor selectivo y el universal. Prueba que el cuidado mutuo convierte el acuerdo óptimo de la v0.35 en el único equilibrio estable sin fuerza y mueve a ayudar con coste propio más allá del deber (v0.22), pero que el cuidado unilateral frente a un egoísta expone a la explotación. Muestra también que el amor selectivo viola el anonimato y puede perjudicar o ignorar a terceros, mientras que el amor universal es anónimo pero empata en choques simétricos. Desde el núcleo de la v0.33–v0.34 demuestra que el paternalismo enfrentado no puede dar autoridad (Mill) y que bajo «deber implica poder» sólo puede exigirse el cuidado voluntario (amor práctico), no un sentimiento involuntario (Kant). Por último, comprueba la consistencia conjunta de «amor universal delimitado por justicia». La [auditoría](auditoria_v36.md) identifica las premisas de cada resultado. El [registro](resultados_v36.txt) conserva la ejecución completa de `./verificar.sh`. La entrega añade 5 teoremas a los 487 anteriores.

El [estudio v0.35](estudio_v35.md) examina si la protección de una esfera personal (N3) y la regla de «no desperdiciar» (Pareto) caben juntas sin contradecirse. Formaliza el choque general de Amartya Sen (1970) para tres opciones, cuatro opciones y el espacio `Bool × Bool`: con preferencias individuales racionales pero entrometidas, ambos principios forman un ciclo y no dejan ninguna opción sin superar. Prueba luego que el choque exige entrometimiento mutuo: en cualquier producto `A × B`, basta que una sola persona sea tolerante para que N3, «no desperdiciar» y el equilibrio de Nash coincidan sin fricción. Leer N3 como juego de decisiones libres (Nozick; Gaertner, Pattanaik y Suzumura) evita el ciclo con preferencias separables pero cae en un equilibrio que desperdicia; un pacto libre (N4) recupera «no desperdiciar» sin violar N3, aunque es inestable si puede romperse sin vínculo ni confianza (v0.24). Por último, con preferencias condicionales enfrentadas (Gibbard 1974), las esferas privadas chocan incluso sin invocar «no desperdiciar», sin equilibrio puro ni pacto que mejore a ambos. La [auditoría](auditoria_v35.md) identifica las premisas de cada resultado. El [registro](resultados_v35.txt) conserva la ejecución completa de `./verificar.sh`. La entrega añade 4 teoremas a los 483 anteriores.

El [estudio v0.34](estudio_v34.md) examina hasta dónde llega el núcleo lógico de la v0.33 y qué añade cruzarlo con el anonimato y con «deber implica poder». Muestra primero que la v0.33 sólo probó la libertad de no obedecer un título que choca, no el deber ajeno de no forzar: la moral vacía y el estado de naturaleza cumplen la coherencia de la v0.33, y pasar a la prohibición de someter (N3) exige la premisa puente «no forzar sin deber». Al cruzar coherencia y anonimato (v0.7), cae el privilegio de un solo tirano y se demuestra que ninguna precedencia anónima puede desempatar un choque simétrico, aunque siguen cabiendo rasgos arbitrarios (la N2 sustantiva sigue aparte). Al introducir mundos posibles, «deber implica poder» (Kant) formaliza por qué un ser incapaz no es agente moral, pero admite dilemas sin aglomeración (Williams, Marcus); con aglomeración se obtiene la coherencia de la v0.33 y el bloqueo de promesas incompatibles. Por último, la realizabilidad conjunta entre varias personas (composibilidad, Steiner) detecta choques físicos entre deberes de personas distintas —como cruzar a la vez un puente estrecho— que la v0.33 no veía, y se demuestra tanto que la moral vacía sigue cumpliendo todo el núcleo lógico ampliado como que este admite morales no vacías consistentes. La [auditoría](auditoria_v34.md) identifica las premisas de cada resultado. El [registro](resultados_v34.txt) conserva la ejecución completa de `./verificar.sh`. La entrega añade 7 teoremas a los 476 anteriores.

El [estudio v0.33](estudio_v33.md) examina qué premisas del estudio no puede negar una moral objetiva sin contradecirse: las que no pueden negarse se quedan, y las que no queda claro van aparte. Una moral se contradice si manda a alguien una cosa y su contraria, como sostuvo Kant. Con esa condición, la lógica fija los límites de la autoridad, pero no qué cuenta como bien. Un título puede dar autoridad por sí solo en una moral coherente si y sólo si nunca se tiene sobre alguien para cosas contrarias. Poder hacer algo, necesitarlo, saber más, quererlo para los propios fines o tomarlo por el mal menor chocan de hecho, así que se quedan las premisas que les niegan autoridad por sí solos, la primera frase de la N3, las condiciones de la N4 que impiden imponer un acuerdo y que imaginar no es aprobar. Una precedencia, como respetar el acuerdo anterior, evita el choque, pero sin medida común puede faltar qué razón es más fuerte. Van aparte lo que cuenta como bien (N1), la falta de una medida común, la imparcialidad (N2), la defensa (N5) y los conceptos que dependen de la experiencia: negarlos no lleva a contradicción, como objetó Mill a Kant. Las propuestas del estudio no son por ello las mejores conocidas: con su propio criterio gana cualquiera, y entre las reglas de ayuda de la v0.22 ninguna supera a las demás. Quien admita dilemas, como Marcus, verá dilemas donde aquí hay contradicciones. La [auditoría](auditoria_v33.md) identifica las premisas de cada resultado. El [registro](resultados_v33.txt) conserva las ejecuciones en Lean y Python. La entrega añade 5 teoremas a los 471 anteriores.

La v0.32 conserva el [estudio v0.32](estudio_v32.md), la [auditoría](auditoria_v32.md) y el [registro](resultados_v32.txt). El estudio examina qué es lo mejor en términos objetivos a partir de dos propuestas: lo mejor en términos objetivos es el mejor bien conocido, y el menos malo es objetivamente el mejor conocido hasta que se conozca algo objetivamente mejor. La primera arregla los fallos de la v0.31: sólo compiten los bienes, así que ni un mal ni lo que no se puede comparar pasan por lo mejor, y si no se conoce ningún bien, no hay nada mejor en términos objetivos. A cambio, «lo mejor es bueno» se cumple por definición y no añade nada, y el mejor bien conocido puede faltar entre bienes que empatan o que no se pueden comparar. La segunda separa dos «mejores»: lo mejor conocido, lo que nada de lo conocido supera, puede ser el menos malo; lo mejor en términos objetivos siempre es bueno. Con «bueno es mejor», si se conoce algún bien y los bienes se pueden ordenar, coinciden. «Hasta que se conozca algo mejor» fija la lectura de «mejor» como lo que nada supera: así siempre hay algo mejor conocido entre opciones finitas, aunque puede haber varios. «Objetivo» y «conocido» se concilian si el juicio es igual para todos y lo que cambia es lo que cada uno conoce; si cuenta todo lo que puede conocerse, lo mejor es igual para todos, pero puede no existir. Aquella entrega añadió 3 teoremas a los 468 anteriores.

La v0.31 conserva el [estudio v0.31](estudio_v31.md), la [auditoría](auditoria_v31.md) y el [registro](resultados_v31.txt). El estudio examina qué principio une «bueno» con «mejor»: los axiomas «lo mejor es bueno» y «bueno es mejor que malo», y la definición según la cual lo mejor en términos absolutos es aquello frente a lo cual todo lo conocido comparable es malo o peor. Leído como «todo lo que es mejor que algo es bueno», el primer axioma hace buena la verdad, pero borra el mal menor; leído por menús, hace bueno lo que se toma sin alternativa. El segundo deja sitio al mal menor y a lo neutro, y con un punto neutro se sigue de las definiciones, incluso sin medida común; pero no hace buena la verdad, y con la definición de Brogan falla. La definición asegura que haya algo mejor en términos absolutos entre opciones finitas sin empates. Pero, con ella, «lo mejor es bueno» sólo añade algo donde no se conoce nada bueno comparable, y ahí hace bueno el mal mayor, si sólo se conocen males, o lo que no se puede comparar con nada conocido; y si tuviera que valer se sepa lo que se sepa, todo sería bueno. Aquella entrega añadió 4 teoremas a los 464 anteriores.

La v0.30 conserva el [estudio v0.30](estudio_v30.md), la [auditoría](auditoria_v30.md) y el [registro](resultados_v30.txt). El estudio examina qué se obtiene al añadir a los dos axiomas de la v0.29 que «bueno es mejor». Leído como «lo bueno es mejor que lo que no es bueno», el axioma hace esa comparación tan objetiva como lo sea lo bueno y, si «mejor» no va en los dos sentidos, impide que algo que no es bueno supere a algo bueno. Pero no hace bueno lo mejor, porque un mal menor es mejor sin ser bueno, y por eso no se sigue que la verdad sea buena: los tres axiomas pueden cumplirse sin que nada lo sea. La haría buena el axioma inverso, la definición de Brogan, a costa de que lo bueno deje de ser siempre mejor que lo que no lo es. Con la definición de Chisholm y Sosa y una medida común, el axioma se sigue de lo que significa «bueno»; sin medida común, no. Tampoco da un bien supremo: entre infinitas opciones puede no haber ninguna que nada supere, y entre bienes sin medida común puede haber varias y ninguna mejor que todas, así que el mejor de los mundos posibles de Leibniz necesita algo más que el axioma. Ni da deberes. Aquella entrega añadió 4 teoremas a los 460 anteriores.

La v0.29 conserva el [estudio v0.29](estudio_v29.md), la [auditoría](auditoria_v29.md) y el [registro](resultados_v29.txt). El estudio examina qué se sigue de tomar como axiomas que la verdad existe de forma objetiva y que la verdad objetiva es mejor, y si Dios encaja mejor como explicación del bien y del mal objetivos. El primer axioma ya era un teorema; el segundo no se sigue de él, y con los dos hay un bien objetivo: conocer la verdad. Ese bien vale en sí, no en cada resultado: saber algo verdadero puede empeorar un caso concreto, aunque nunca empeora lo que cabe esperar para quien decide bien, como probó Good. No da derecho a imponer la verdad, porque sin una medida común entre el saber y la autonomía imponerla no es mejor que respetar a quien no quiere saber. Que haya un bien y un mal objetivos encaja mejor con Dios que con una teoría sin valores, pero no mejor que con un realismo sin Dios. Con el mal que se observa, depende de lo que se atribuya a Dios, y ninguna hipótesis encaja mejor que otra con todo lo que podría pasar. Aquella entrega añadió 5 teoremas a los 455 anteriores.

La v0.28 conserva el [estudio v0.28](estudio_v28.md), la [auditoría](auditoria_v28.md) y el [registro](resultados_v28.txt). El estudio examina qué conocimiento da deducir. La deducción es lógica por definición y da conocimiento si las premisas son verdaderas y se saben y si se deduce bien; «válido» se dice del razonamiento, no de la conclusión. Si saber es descartar todas las alternativas, quien sabe las premisas sabe lo que deduce, pero sabe muy poco; con el saber sensible de Nozick y Dretske, quien ve una cebra no sabe, aunque lo deduzca, que no es una mula disfrazada. Deducir no da información nueva sobre el mundo, pero sí saber nuevo sobre lo que se sigue, como mostró el último teorema de Fermat. Las primeras premisas no se deducen, como vio Aristóteles, y la regla de deducir no puede ser una premisa más, como mostró Carroll. Por eso no poder negar a Dios no prueba que exista: la reducción al absurdo propuesta en la revisión necesita que toda verdad pueda demostrarse, y esa premisa se contradice si tampoco puede afirmarse a Dios. Y del bien objetivo sólo sale una moral objetiva con un puente entre el bien y el deber que también sea objetivo; en el estudio, ese puente son las normas N1 a N5. Aquella entrega añadió 8 teoremas a los 447 anteriores.

La v0.27 conserva el [estudio v0.27](estudio_v27.md), la [auditoría](auditoria_v27.md) y el [registro](resultados_v27.txt). El estudio examina si puede afirmarse o negarse a Dios sin contradicción. Las dos cosas pueden afirmarse sin contradicción: ni la existencia de Dios ni su imposibilidad están demostradas. El mal no contradice a un Dios bueno si Dios no puede hacer que criaturas libres elijan siempre el bien, como sostuvo Plantinga frente a Mackie, y saberlo todo no exige reunir las verdades en un conjunto, frente a Grim. Pensar a Dios tampoco decide: un ser que no puede faltar existe si es posible y falta si es posible que falte, y las dos cosas pueden pensarse. En cambio, negar que haya alguna verdad, o que alguna sea objetiva, se refuta a sí mismo; lo demuestra la lógica, y la ciencia lo presupone. Pero de que haya verdad no se sigue una Verdad primera, como advirtió Tomás de Aquino, ni que haya algo objetivamente bueno: negar todo bien sólo se refuta si conocer la verdad se tiene por un bien. El estudio no afirma ni niega a Dios; su objetividad sólo chocaría con un bien que dependiera de lo que Dios aprueba. Aquella entrega añadió 9 teoremas a los 438 anteriores.

La v0.26 conserva el [estudio v0.26](estudio_v26.md), la [auditoría](auditoria_v26.md) y el [registro](resultados_v26.txt). El estudio examina si la intuición humana puede ser indicio de algo más grande que el individuo y de la objetividad de la conciencia y la moral. Es posible, pero la intuición sola no lo muestra. Es indicio de la propia conciencia, y una intuición que se impone contra el deseo muestra que no sale del deseo, aunque no de dónde sale. Una intuición sólo es indicio de una verdad si es más frecuente donde esa verdad se cumple: si sale sólo de un origen evolutivo y cultural que no sigue a la verdad, no lo es, por muchos que coincidan, como en el dilema de Sharon Street. Hay tres salidas: que el origen siga a la verdad, que la intuición responda a la verdad además de a su origen, o que coincidan fuentes independientes, y entonces el acuerdo de k personas eleva a k las frecuencias de una. Ninguna se comprueba sólo con intuiciones, porque medir esas frecuencias exige saber por otra vía dónde está la verdad. El relato de una intuición no vale para los demás más que la intuición para quien la tiene, como sostuvo William James. Aquella entrega añadió 7 teoremas a los 431 anteriores.

La v0.25 conserva el [estudio v0.25](estudio_v25.md), la [auditoría](auditoria_v25.md) y el [registro](resultados_v25.txt). El estudio examina si aceptar que uno tiene deberes morales es un principio ético. No es una norma con contenido: aceptar que hay algún deber sólo descarta el nihilismo y no decide ningún caso, igual que el primer principio de Tomás de Aquino, hacer el bien y evitar el mal, que cumple cualquier ética con su propio reparto entre bien y mal. Tampoco es lo que hace que los deberes obliguen: lo que uno sólo acepta ante sí mismo puede soltarlo, como vieron Hobbes y Kant, y atan los deberes aceptados ante otro, que sólo el otro suelta, y los que no suelta nadie. Es un punto de partida, porque un deber justificado por aceptarlo se justifica a sí mismo, y esa forma justifica cualquier cosa. Y es una condición para deliberar: quien duda puede dejar fuera el nihilismo si cuenta como Ross, pero no si lo mete en un valor esperado, como objetó MacAskill. Aceptar las normas del estudio es deliberar con ellas como premisas; no las hace verdaderas ni objetivas. Aquella entrega añadió 10 teoremas a los 421 anteriores.

La v0.24 conserva el [estudio v0.24](estudio_v24.md), la [auditoría](auditoria_v24.md) y el [registro](resultados_v24.txt). El estudio examina si un acto de confianza inicial puede justificar un deber moral. Por sí solo, no basta para que quien confía pueda exigir nada si no se ve lo que gana quien recibe: toda exigencia nacida sólo de haber confiado o no pide nada o puede dejar peor a quien recibe. Sí puede fundar un deber callado de cuidar de quien confió, porque el deber se mide con lo que sabe quien debe y la exigencia, con lo que ven los demás, como en la exigencia callada de Løgstrup. La aceptación lo vuelve exigible, y usar lo recibido sólo vale como aceptar si se sabía el precio. La suma y la regla de no desperdiciar no distinguen entre devolver y quedárselo. Entre quienes sólo cumplen lo exigible, sin una promesa previa nadie confía, como en los granjeros de Hume. Y quien con su acto lleva a otro a depender de él debe cumplir o avisar a tiempo, también cuando es quien confía. Aquella entrega añadió 9 teoremas a los 412 anteriores.

La v0.23 conserva el [estudio v0.23](estudio_v23.md), la [auditoría](auditoria_v23.md) y el [registro](resultados_v23.txt). El estudio examina si lo mejor puede leerse en lo que se debe, de modo que el deber vaya primero. Si lo que se debe es coherente al quitar y al añadir opciones, de él sale un único «mejor», y ese «mejor» devuelve el mismo deber: los dos se definen el uno por el otro, y la lógica no dice cuál va primero. En la suma y en lo que se garantiza se lee la valoración de la que partían; en la regla de no desperdiciar, sólo un «mejor» a medias. Sin saber, se lee lo mejor según lo que se sabe, no lo mejor de hecho. Hay deberes sin ningún «mejor» detrás, como la cortesía de no tomar la última fruta, pero cambian al quitar o al juntar opciones, y si cada opción se describe junto con su menú, todo deber tiene un «mejor» que puede no decir nada nuevo. Aquella entrega añadió 13 teoremas a los 399 anteriores.

La v0.22 conserva el [estudio v0.22](estudio_v22.md), la [auditoría](auditoria_v22.md) y el [registro](resultados_v22.txt). El estudio examina si lo objetivamente mejor obliga cuando se actúa conforme a una ética coherente con lo que se sabe. No sin una premisa más. Lo mejor de verdad puede no saberse: con diez mineros atrapados en uno de dos pozos, lo debido es un acto que se sabe que no es el mejor, y hace falta un criterio para actuar sin saber. No elegir lo que es peor para alguien y mejor para nadie siempre puede cumplirse y obliga a ayudar cuando no cuesta nada, pero no a sacar a un niño de un estanque si mojarse cuesta algo. Hacer lo que más suma obliga también a lanzarse sobre una granada para salvar a otros, y no deja nada por encima del deber. Una regla de clases obliga en el estanque y no en la granada, a costa de un escalón. Ante la decisión de ayudar, las tres son la misma regla con más o menos clases. Aquella entrega añadió 9 teoremas a los 390 anteriores.

La v0.21 conserva el [estudio v0.21](estudio_v21.md), la [auditoría](auditoria_v21.md) y el [registro](resultados_v21.txt). El estudio examina si va contra la razón mantener una preferencia cuando una información nueva indica que otra opción es mejor. Sólo en un caso: cuando se sabe toda la verdad, la otra opción es mejor para el propio fin y ningún compromiso la excluye. Una opción mejor en algo no obliga a quien pesa otras cosas: a todos los fines sólo los obliga la que no es peor en nada. Un dato suelto sólo lleva a algo peor si queda en pie un error sobre la opción nueva o la vieja, y si el error descubierto es común a todas las creencias, mantener la preferencia es lo que se sigue de él. Si lo que se siente no separa los cambios reales de las tentaciones, ninguna regla basada en ello domina a mantener una resolución, y reconsiderarla con calma es mejor. Romper una promesa sólo lo aprueba la vía personal si se paga todo el daño a quien confió; la suma no ve si se paga. Aquella entrega añadió 7 teoremas a los 383 anteriores.

La v0.20 conserva el [estudio v0.20](estudio_v20.md), la [auditoría](auditoria_v20.md) y el [registro](resultados_v20.txt). El estudio examina si transmitir lo que se sabe hace más probable el bien que el mal. El saber sirve al fin de quien lo tiene: acerca al bien a quien lo quiere y al daño a quien quiere dañar. Un saber que no sirve para dañar mejora las cosas en cuanto lo recibe alguien que quiere el bien. Uno de doble uso sólo lo aprueba la vía personal si no lo recibe nadie que quiera dañar, y si la voluntad no se ve, ninguna regla basada en lo que se ve lo consigue; la suma lo aprueba según la proporción entre buenos y malos usos. Para quien la oye, toda la verdad nunca es peor que una mentira ni que el silencio, porque mentir es decidir por él. Pero una verdad suelta, entre creencias falsas, puede empeorar una elección, y la verdad dicha a un agresor puede dañar a su víctima. Aquella entrega añadió 7 teoremas a los 376 anteriores.

La v0.19 conserva el [estudio v0.19](estudio_v19.md), la [auditoría](auditoria_v19.md) y el [registro](resultados_v19.txt). El estudio examina si más conciencia hace mejor el universo. Por sí misma, no. Más vidas lo hacen mejor cuando la cooperación voluntaria mejora la vida de quienes ya existen sin empeorar la de nadie, y las vidas nuevas merecen vivirse. Para eso no hace falta sumar el bien de unos con el de otros, y la suma, si se admite, dice lo mismo; la media, en cambio, puede condenarlo. La vía tiene un límite: cuando más gente deja menos para cada uno, deja de aprobar que se crezca, y desde ahí sólo la suma pide más vidas, hasta la conclusión de Parfit, a la que lleva el resultado de la v0.10. La vía valora a quien coopera, no a quien siente, y añadir a alguien que no cambia la vida de nadie no es mejor ni peor: esa neutralidad no puede ser igualdad sin contradecirse. Aquella entrega añadió 9 teoremas a los 367 anteriores.

La v0.18 conserva el [estudio v0.18](estudio_v18.md), la [auditoría](auditoria_v18.md) y el [registro](resultados_v18.txt). El estudio examina qué puede saberse con la experiencia que cualquiera puede repetir y cómo actuar con lo que no se sabe. Dar por cierto lo que nadie ha refutado acepta a la vez una afirmación y su contraria cuando la experiencia no decide, y superar una prueba tampoco lo impide. Una señal sólo es indicio si es más frecuente donde la afirmación es verdadera, y la de quien imita no lo es. La experiencia decide la propia conciencia si creer que se siente exige sentir, pero no la ajena: atribuirla exige un puente que ningún experimento comprueba. En siete casos, del adulto al programa que conversa, cada indicio tomado como frontera deja fuera a alguien que otro incluye. Tratar como alguien que puede sentir a quien la experiencia no descarta es la regla de precaución, la más estrecha de las reglas seguras. Aquella entrega añadió 7 teoremas a los 360 anteriores.

La v0.17 conserva el [estudio v0.17](estudio_v17.md), la [auditoría](auditoria_v17.md) y el [registro](resultados_v17.txt). El estudio examina qué hace justo un intercambio cuando un pacto perjudica a terceros sin forzarlos, como un cártel. Con el consentimiento como único criterio, un cártel sin fuerza ni engaño es lícito. Para condenarlo hay que admitir que un pacto puede ser injusto aunque cada uno de sus actos, por separado, sea lícito. Los cuatro criterios que lo admiten tienen cada uno su coste. No dañar a terceros condena también la competencia. El precio justo condena al vendedor único y, medido por el precio que daría la competencia, impide inventar lo que cuesta inventar. El juego limpio depende de la regla, y con la de un gremio condena a quien baja el precio. Pactar fuera del margen del mercado condena igual al sindicato ante empresas que compiten. Aquella entrega añadió 5 teoremas a los 355 anteriores.

La v0.16 conserva el [estudio v0.16](estudio_v16.md), la [auditoría](auditoria_v16.md) y el [registro](resultados_v16.txt). El estudio examina si una muerte puede quedar fuera de la suma de daños menores renunciando a la transitividad, de modo que la elección dependa del menú. Renunciar a ella no basta: los costes de la clase de la v0.14 no dependían de la transitividad. Una relevancia que dependa de la distancia entre los daños sí deja fuera de la suma a las muertes largas sin ir contra el juicio de quien sufre, pero entonces siempre hay un menú del que no puede elegirse nada sin que la elección dependa del menú. El estudio examina también la muerte como aumento de la probabilidad de que el universo deje de contener conciencia: ese aumento es la probabilidad de ser el último consciente, ínfima en un universo poblado, y con un valor sin límite obliga a seguir a cualquiera que pueda ser el último. Aquella entrega añadió 6 teoremas a los 349 anteriores.

La v0.15 conserva el [estudio v0.15](estudio_v15.md), la [auditoría](auditoria_v15.md) y el [registro](resultados_v15.txt). El estudio examina si vale algo que el universo contenga conciencia. Por sí mismo, no: que haya conciencia sólo vale a través de quienes la tienen. Darle un valor propio sin límite hace que lo que se debe a alguien dependa de seres a los que ninguna opción afecta, y puede ir contra el juicio del último ser consciente. También examina la tesis de que el valor de la conciencia tiende a infinito: si sólo tiende a infinito, no impide sumar; si es infinito, ningún dolor puede ser más grave que la muerte más corta. Aquella entrega añadió 10 teoremas a los 339 anteriores.

La v0.14 conserva el [estudio v0.14](estudio_v14.md), la [auditoría](auditoria_v14.md) y el [registro](resultados_v14.txt). El estudio examina si una muerte pesa por el futuro que quita. Si pesa así, entre dos muertes que quitan casi lo mismo sólo hay un pequeño paso, y con transitividad una clase que impide sumar contiene todas las muertes o ninguna. Si las contiene, contiene también los daños pasajeros más graves que la muerte más corta, y bastantes de ellos superan a cualquier muerte. La clase y la compensación de las versiones anteriores sólo se conservan si la pretensión de seguir vivo se mide por la voluntad de vivir y no por el futuro que se pierde. Aquella entrega añadió 8 teoremas a los 331 anteriores.

La v0.13 conserva el [estudio v0.13](estudio_v13.md), la [auditoría](auditoria_v13.md) y el [registro](resultados_v13.txt). El estudio examina quién paga la compensación que, según la v0.12, justifica que una clase impida sumar daños. Sólo sirve que pague quien consiente de verdad: si no, la premisa de clase se desplaza a los pagadores, y lo que todos aceptarían antes del daño choca con la clase salvo que alguien rechace siempre el riesgo de morir. Aquella entrega añadió 4 teoremas a los 327 anteriores.

La v0.12 conserva el [estudio v0.12](estudio_v12.md), la [auditoría](auditoria_v12.md) y el [registro](resultados_v12.txt). El estudio examina si la reparación justifica que una diferencia de clase impida sumar daños. Entendida como compensación, la justifica sin comparar a unas personas con otras, pero necesita que un daño más grave nunca sea más fácil de compensar y sólo llega hasta donde llegan los medios. Aquella entrega añadió 7 teoremas a los 320 anteriores.

La v0.11 conserva el [estudio v0.11](estudio_v11.md), la [auditoría](auditoria_v11.md) y el [registro](resultados_v11.txt). El estudio examina si el escalón entre daños de distinta gravedad puede justificarse como una diferencia de clase. Muestra que hace falta una condición, que ningún daño de la clase baja sea más grave que uno de la alta, y una premisa, que la clase impida sumar. Con ellas, el escalón queda fijado y todo el peso recae en un solo par de daños. Aquella entrega añadió 8 teoremas a los 312 anteriores.

La v0.10 conserva el [estudio v0.10](estudio_v10.md), la [auditoría](auditoria_v10.md) y el [registro](resultados_v10.txt). El estudio estudia cómo comparar daños de distinta gravedad sin sumar daños de personas distintas, y muestra tres salidas con su coste: dejar que bastantes daños leves superen a uno grave, admitir un escalón o renunciar a la transitividad. Aquella entrega añadió 11 teoremas a los 301 anteriores.

La v0.9 conserva el [estudio v0.9](estudio_v09.md), la [auditoría](auditoria_v09.md) y el [registro](resultados_v09.txt). El estudio examina cuatro argumentos que intentan pasar de la razón de cada cual ante su propio sufrimiento a razones ante el sufrimiento de los demás: la identidad personal, el fundamento de la razón, la interpelación y la exigencia. Muestra que cada uno añade una premisa y fija hasta dónde llega. Además reúne en una [lista única](estudio_v09.md#7-registro-de-supuestos) los supuestos del estudio, con su clase, su origen y lo que ocurre al retirarlos o variarlos. Aquella entrega añadió 9 teoremas a los 292 anteriores.

La v0.8 conserva el [estudio v0.8](estudio_v08.md), la [auditoría](auditoria_v08.md) y el [registro](resultados_v08.txt). El estudio muestra que la prudencia y el altruismo exigen pasos formales del mismo tipo. También fija cuándo cuenta el número de personas rescatadas y propone un consentimiento presunto para socorrer a quien no puede responder. Además unifica los resultados de alcance exacto, precisa cuándo el silencio vale como aceptación y cuándo prever un conflicto obliga a actuar a tiempo, también si sólo es posible que esperar empeore las cosas. Por último, comprueba qué cambia al contemplar el eco de un acto en el imaginario colectivo. Aquella entrega añadió 53 teoremas a los 239 anteriores: 97 hasta la v0.6 y 142 de la v0.7.

La v0.7 conserva el [estudio sobre voluntades, invariancia, experiencia y aprendizaje](estudio_v07.md), la [auditoría](auditoria_v07.md) y el [registro](resultados_v07.txt).

La v0.6 conserva el [estudio sobre integridad, justicia y derecho natural](estudio_v06.md), la [auditoría](auditoria_v06.md) y el [registro histórico](resultados_v06.txt).

## Dependencias entre versiones

La v0.7 usa las permutaciones de identidades, el orden parcial puntual y el cardinal de conjuntos finitos de Mathlib. La v0.8 usa además el intercambio de dos personas. Las versiones v0.4 a v0.6 sólo importan bibliotecas distribuidas con Lean y módulos propios. La v0.9 y la v0.10 sólo importan sus propios módulos; la v0.11 importa además el módulo `Gravedad` de la v0.10, la v0.12 y la v0.13, los módulos `Clase` y `Ejemplo` de la v0.11, la v0.14, el módulo `Gravedad` de la v0.10, el `Clase` de la v0.11 y el `Reparacion` de la v0.12, la v0.15, el módulo `Ejemplo` de la v0.14, y la v0.16, el módulo `Muerte` de la v0.14 y el `Ejemplo` de la v0.15. La v0.17 no importa nada, la v0.18 importa el módulo `Silencio` de la v0.8, la v0.19, el módulo `Gravedad` de la v0.10, la v0.20, el módulo `Poblacion` de la v0.19, la v0.21, los módulos `Saber` y `Difusion` de la v0.20 y el `Poblacion` de la v0.19, la v0.22 sólo importa sus propios módulos, la v0.23, los módulos `Suma` y `Mineros` de la v0.22 y el `Menu` de la v0.16, la v0.24, el módulo `Compromiso` de la v0.21 y los módulos `Suma` y `Mineros` de la v0.22, la v0.25, el módulo `Revelado` de la v0.23, la v0.26 sólo importa sus propios módulos, la v0.27 no importa ninguno, la v0.28 sólo importa sus propios módulos, la v0.29 y la v0.30 importan además el módulo `Gravedad` de la v0.10, la v0.31, los módulos `Bueno`, `Ausencia` y `Supremo` de la v0.30 y el `Gravedad` de la v0.10, la v0.32, el módulo `Supremo` de la v0.30, el `Absoluto` de la v0.31 y el `Gravedad` de la v0.10, la v0.33, el módulo `MenosMalo` de la v0.32, la v0.34, el módulo `Autoridad` de la v0.33, la v0.35, el módulo `MenosMalo` de la v0.32, la v0.36, módulos de la v0.33, la v0.34 y la v0.35, la v0.37, módulos de la v0.32, la v0.33 y la v0.35, la v0.38, el módulo `Poder` de la v0.34, la v0.39, los módulos `Previsibilidad` y `Reparacion` de la v0.38, la v0.40, el módulo `Subsidiariedad` de la v0.37, la v0.41, el módulo `JuezPropio` de la v0.40, la v0.42, módulos de la v0.34 a la v0.41, la v0.43, el módulo `Poder` de la v0.34 y los módulos `Terceros` y `Esferas` de la v0.41, y la v0.44, `Moral` de la v0.28, `Reparacion` de la v0.38, `JuezPropio` de la v0.40, `Esferas` de la v0.41 e `Interdependencia` y `NoCooperantes` de la v0.43, y la v0.45, `Mercado` de la v0.17, `JuezPropio` y `Contrapesos` de la v0.40, `Interdependencia` de la v0.43 y `CeguerasPrecio` de la v0.44, y la v0.46, `FalloLocal` de la v0.37, `Contrapesos` y `Reciprocidad` de la v0.40, `MapaFrontera` de la v0.42 e `Interdependencia` de la v0.43, y la v0.47, `Poder` de la v0.34, `JuezPropio` de la v0.40, `MapaFrontera` de la v0.42 y `PresionSocialYLimites`, `ComplejidadComoBarrera` y `CriterioLeySobrante` de la v0.46, y la v0.48, `Saber` de la v0.18, `Acuerdo` de la v0.26, `Autoridad` de la v0.33, `Poder` de la v0.34, `FalloLocal` de la v0.37, `JuezPropio`, `Contrapesos` y `Reciprocidad` de la v0.40, `MapaFrontera` de la v0.42 y `ComplejidadComoBarrera` de la v0.46, y la v0.49, `Saber` de la v0.18, `FalloLocal` de la v0.37, `JuezPropio`, `Contrapesos` y `Reciprocidad` de la v0.40, `MapaFrontera` de la v0.42, `CeguerasPrecio` de la v0.44, `MonopolioSinEstado` de la v0.45 y `ComplejidadComoBarrera` de la v0.46, y la v0.50, `Estanque` de la v0.22, `Poder` de la v0.34, `MapaFrontera` de la v0.42 e `Interdependencia` de la v0.43. Cada consulta `lake env lean lean/Estudio_vX.lean` imprime las dependencias transitivas de los teoremas de esa versión, incluso cuando Lake reutiliza compilaciones anteriores. [Lean 4.19.0](https://github.com/leanprover/lean4/releases/tag/v4.19.0) · [Mathlib fijada](https://github.com/leanprover-community/mathlib4/tree/c44e0c8ee63ca166450922a373c7409c5d26b00b).

Python sólo necesita la biblioteca estándar. La v0.6 busca modelos entre tablas de juicios, señales, perfiles afectivos y pagos, y comprueba qué sucede al retirar premisas. Un resultado universal sobre tipos arbitrarios o tiempos ilimitados necesita un argumento aparte.

## Registros

Cada registro `resultados_vX.txt` conserva las órdenes tal como se ejecutaron. Hasta la v0.30 llevan las rutas de entonces, cuando todos los archivos estaban en la carpeta principal; hasta la v0.43 conservan en su texto los nombres históricos originales con los que se ejecutaron; desde la v0.44 reflejan ya la nomenclatura actual. En ellos, la carpeta personal se abrevia como `~`. La verificación hecha al ordenar los archivos en carpetas está en el [registro de publicación](resultados_publicacion.txt).

## Fuentes formales de v0.50

| Archivo | Pregunta |
|---|---|
| [LimiteMinimizacionExtrema](../lean/Estudio_v50/LimiteMinimizacionExtrema.lean) | ¿Por qué falla exigir minimizar la huella hasta sacrificar lo vital o dejar saldo negativo obligatorio en un entorno limpio (v0.22, v0.34)? |
| [CuotasDesigualesYRegeneracion](../lean/Estudio_v50/CuotasDesigualesYRegeneracion.lean) | ¿Cómo repartir cuotas sostenibles con necesidades vitales desiguales (v0.43) y cómo amplía el margen la regeneración neta? |
| [SobrecargaReparacionYSupererogacion](../lean/Estudio_v50/SobrecargaReparacionYSupererogacion.lean) | ¿Cómo se separan el exceso que exige reparación, el cumplimiento justo, la regeneración supererogatoria y la deuda heredada sin ruina (v0.39)? |
| [SustitucionLimpiaYFrontera](../lean/Estudio_v50/SustitucionLimpiaYFrontera.lean) | ¿Por qué la sustitución limpia supera a ambos extremos y cómo se sitúa la huella ecológica en tres zonas (v0.42)? |
| [Raíz de v0.50](../lean/Estudio_v50.lean) | Importaciones y consultas de axiomas |

## Fuentes formales de v0.49

| Archivo | Pregunta |
|---|---|
| [VerificacionSinArbitro](../lean/Estudio_v49/VerificacionSinArbitro.lean) | ¿Qué demuestran Bitcoin y los registros abiertos sobre verificación mecánica sin árbitro único y salida creíble (v0.37, v0.40)? |
| [FronteraMundoFisico](../lean/Estudio_v49/FronteraMundoFisico.lean) | ¿Por qué el registro digital no decide hechos físicos (v0.18), reintroduce el problema del árbitro en el oráculo (v0.40) y exige balancear irreversibilidad y mediación? |
| [ConcentracionYComunes](../lean/Estudio_v49/ConcentracionYComunes.lean) | ¿Por qué la seguridad sin Estado depende de mayoría honesta y sigue expuesta a concentración por costes fijos, efecto de red y colapso de bienes comunes (v0.43–v0.46)? |
| [HerramientaYFrontera](../lean/Estudio_v49/HerramientaYFrontera.lean) | ¿Qué cuatro condiciones delimitan el uso adecuado sin árbitro y cómo se ubica en las tres zonas (v0.42)? |
| [Raíz de v0.49](../lean/Estudio_v49.lean) | Importaciones y consultas de axiomas |

## Fuentes formales de v0.48

| Archivo | Pregunta |
|---|---|
| [CausaYEstadoAlterado](../lean/Estudio_v48/CausaYEstadoAlterado.lean) | ¿Por qué la vivencia mística y el acuerdo de testigos no deciden entre realidad trascendente y estado alterado (v0.18, v0.26)? |
| [TestigosContradictorios](../lean/Estudio_v48/TestigosContradictorios.lean) | ¿Por qué testigos místicos contradictorios impiden que la vivencia mística dé autoridad por sí sola (v0.33, v0.34)? |
| [LegitimacionPolitica](../lean/Estudio_v48/LegitimacionPolitica.lean) | ¿Cómo rompe la legitimación mística de gobiernos la transparencia, la reciprocidad y la revocación ciudadana (v0.40, v0.46)? |
| [EsferaEspiritualYFrontera](../lean/Estudio_v48/EsferaEspiritualYFrontera.lean) | ¿Qué cuatro condiciones hacen compatibles las comunidades espirituales voluntarias y cómo encaja lo místico en tres zonas (v0.37, v0.42)? |
| [Raíz de v0.48](../lean/Estudio_v48.lean) | Importaciones y consultas de axiomas |

## Fuentes formales de v0.47

| Archivo | Pregunta |
|---|---|
| [AsimetriaYComposibilidad](../lean/Estudio_v47/AsimetriaYComposibilidad.lean) | ¿Por qué no se contradice defender la libertad igual (v0.34) y por qué colapsan tanto la tolerancia ilimitada como la represión pacífica? |
| [IdeasFuerzaYCorte](../lean/Estudio_v47/IdeasFuerzaYCorte.lean) | ¿Por qué separar debate pacífico de fuerza e incitación inminente domina a ambos extremos y marca la censura de ideas como ley sobrante (v0.46)? |
| [CapturaDelCensor](../lean/Estudio_v47/CapturaDelCensor.lean) | ¿Cómo abusa un censor impune, por qué una etiqueta vaga reabre la colusión (v0.40, v0.46) y cómo induce silencio sobre disidentes pacíficos? |
| [FronteraTolerancia](../lean/Estudio_v47/FronteraTolerancia.lean) | ¿Qué cuatro requisitos independientes distinguen la defensa legítima del abuso censor y cómo sitúa la estabilidad institucional (Rawls) la frontera en tres zonas (v0.42)? |
| [Raíz de v0.47](../lean/Estudio_v47.lean) | Importaciones y consultas de axiomas |

## Fuentes formales de v0.46

| Archivo | Pregunta |
|---|---|
| [PresionSocialYLimites](../lean/Estudio_v46/PresionSocialYLimites.lean) | ¿Cuándo basta la moral compartida con presión social sin ley coercitiva y dónde falla estructuralmente? |
| [DesplazamientoMoral](../lean/Estudio_v46/DesplazamientoMoral.lean) | ¿Cuándo una multa formal desplaza la motivación moral y empeora el resultado frente a cuándo resulta necesaria? |
| [ComplejidadComoBarrera](../lean/Estudio_v46/ComplejidadComoBarrera.lean) | ¿Cómo apaga la hipercomplejidad legal la transparencia ciudadana (v0.40) y expulsa a pequeños competidores (v0.45)? |
| [CriterioLeySobrante](../lean/Estudio_v46/CriterioLeySobrante.lean) | ¿Qué criterio de cuatro filtros identifica leyes sobrantes, preserva el suelo mínimo y deja los riesgos intermedios al pluralismo (v0.42)? |
| [Raíz de v0.46](../lean/Estudio_v46.lean) | Importaciones y consultas de axiomas |

## Fuentes formales de v0.45

| Archivo | Pregunta |
|---|---|
| [MargenCero](../lean/Estudio_v45/MargenCero.lean) | ¿Cuándo erosiona la libre entrada el margen hacia cero y por qué la media cero puede ocultar un monopolio? |
| [MonopolioSinEstado](../lean/Estudio_v45/MonopolioSinEstado.lean) | ¿Qué monopolios y rentas surgen incluso sin intervención estatal (costes fijos, efecto de red y cárteles)? |
| [InnovacionYMargen](../lean/Estudio_v45/InnovacionYMargen.lean) | ¿Por qué la competencia dinámica supera tanto al margen cero forzado como al monopolio permanente? |
| [CapturaYLibreEntrada](../lean/Estudio_v45/CapturaYLibreEntrada.lean) | ¿Cómo evita el control recíproco la captura monopolística sin perder el suelo común sobre bienes compartidos? |
| [Raíz de v0.45](../lean/Estudio_v45.lean) | Importaciones y consultas de axiomas |

## Fuentes formales de v0.44

| Archivo | Pregunta |
|---|---|
| [Calculo](../lean/Estudio_v44/Calculo.lean) | ¿Cuándo ahorran desperdicio las señales de precio frente a cualquier plan fijo ciego y dónde desaparece esa ventaja? |
| [HechoYValor](../lean/Estudio_v44/HechoYValor.lean) | ¿Basta el hecho de que haya menos desperdicio para declarar peor un mundo sin precios, o hace falta una premisa valorativa explícita? |
| [CeguerasPrecio](../lean/Estudio_v44/CeguerasPrecio.lean) | ¿Qué tres fallos estructurales sufre el cálculo de precios sin suelo moral (bienes comunes, abuso y sintientes sin dinero)? |
| [FueraDeMercado](../lean/Estudio_v44/FueraDeMercado.lean) | ¿Por qué poner precio a cargos públicos, impunidad legal, daño moral o vida humana corrompe las reglas comunes? |
| [Raíz de v0.44](../lean/Estudio_v44.lean) | Importaciones y consultas de axiomas |

## Fuentes formales de v0.43

| Archivo | Pregunta |
|---|---|
| [Generaciones](../lean/Estudio_v43/Generaciones.lean) | ¿Cómo sostener a niños y mayores vulnerables sin intercambio simultáneo ni obediencia ciega? |
| [NoCooperantes](../lean/Estudio_v43/NoCooperantes.lean) | ¿Cómo proteger a seres sintientes que no pueden pactar ni cooperar sin imponerles deberes? |
| [Interdependencia](../lean/Estudio_v43/Interdependencia.lean) | ¿Por qué falla la regla bilateral aislada ante daños colectivos por acumulación? |
| [MoziYMencio](../lean/Estudio_v43/MoziYMencio.lean) | ¿Cómo resuelve el cuidado gradual justo el debate clásico chino entre Mozi y Mencio? |
| [Raíz de v0.43](../lean/Estudio_v43.lean) | Importaciones y consultas de axiomas |

## Fuentes formales de v0.42

| Archivo | Pregunta |
|---|---|
| [Mundo](../lean/Estudio_v42/Mundo.lean) | ¿Son conjuntamente consistentes los siete pilares del estudio (v0.33 a v0.41) en un único modelo no vacío? |
| [Independencia](../lean/Estudio_v42/Independencia.lean) | ¿Es necesario cada pilar, o alguno resulta redundante al retirarlo en pruebas de estrés? |
| [Tensiones](../lean/Estudio_v42/Tensiones.lean) | ¿Admite la teoría pluralismo razonable entre sociedades válidas y dónde persisten la brecha lógica y los empates? |
| [MapaFrontera](../lean/Estudio_v42/MapaFrontera.lean) | ¿Cómo se separan formalmente las zonas objetiva, de solapamiento y subjetiva sobre todas las sociedades válidas? |
| [Raíz de v0.42](../lean/Estudio_v42.lean) | Importaciones y consultas de axiomas |

## Fuentes formales de v0.41

| Archivo | Pregunta |
|---|---|
| [Niveles](../lean/Estudio_v41/Niveles.lean) | ¿Es compatible priorizar a los propios seres queridos con reglas estrictamente anónimas? |
| [Esferas](../lean/Estudio_v41/Esferas.lean) | ¿Qué separa el cuidado legítimo en la esfera privada del nepotismo en un cargo común? |
| [Terceros](../lean/Estudio_v41/Terceros.lean) | ¿Hasta dónde llegan los vínculos ante daños directos y urgencias extremas ajenas? |
| [Voluntad](../lean/Estudio_v41/Voluntad.lean) | ¿De dónde nacen los deberes especiales legítimos frente a las etiquetas grupales impuestas? |
| [Raíz de v0.41](../lean/Estudio_v41.lean) | Importaciones y consultas de axiomas |

## Fuentes formales de v0.40

| Archivo | Pregunta |
|---|---|
| [Jerarquia](../lean/Estudio_v40/Jerarquia.lean) | ¿Puede una jerarquía finita vigilar a todos sin cima impune, o exige un ciclo recíproco? |
| [JuezPropio](../lean/Estudio_v40/JuezPropio.lean) | ¿Qué ocurre cuando el árbitro es juez en su propia causa frente a la responsabilidad recíproca? |
| [Contrapesos](../lean/Estudio_v40/Contrapesos.lean) | ¿Bastan los contrapesos mutuos frente a la colusión, o hacen falta transparencia y revocación ciudadana? |
| [Reciprocidad](../lean/Estudio_v40/Reciprocidad.lean) | ¿Restaura el control recíproco la subsidiariedad de la v0.37 y dónde está el límite de la burocracia? |
| [Raíz de v0.40](../lean/Estudio_v40.lean) | Importaciones y consultas de axiomas |

## Fuentes formales de v0.39

| Archivo | Pregunta |
|---|---|
| [Accidente](../lean/Estudio_v39/Accidente.lean) | ¿Por qué falla todo reparto bilateral ante un accidente imprevisible grande y cuándo lo resuelve un fondo compartido? |
| [QuienResponde](../lean/Estudio_v39/QuienResponde.lean) | ¿Qué grupo responde legítimamente frente a terceros ajenos sin actividad compartida ni pacto? |
| [Abuso](../lean/Estudio_v39/Abuso.lean) | ¿Qué pasa si el fondo cubre igual las imprudencias evitables que la mala suerte imprevisible? |
| [Respaldo](../lean/Estudio_v39/Respaldo.lean) | ¿Cómo respaldar a la víctima cuando el culpable no puede pagar sin borrar la deuda ni el reconocimiento moral? |
| [Raíz de v0.39](../lean/Estudio_v39.lean) | Importaciones y consultas de axiomas |

## Fuentes formales de v0.38

| Archivo | Pregunta |
|---|---|
| [Reparacion](../lean/Estudio_v38/Reparacion.lean) | ¿Hasta dónde llega medir el daño por reparación a precio de mercado, incluyendo daño moral y muerte irreparable? |
| [Previsibilidad](../lean/Estudio_v38/Previsibilidad.lean) | ¿Cabe unir principio de control y daño efectivo en una sola medida, o deben separarse culpa y reparación? |
| [Intencion](../lean/Estudio_v38/Intencion.lean) | ¿Qué separa usar un daño como medio de causarlo como efecto colateral previsto? |
| [Cadena](../lean/Estudio_v38/Cadena.lean) | ¿Cómo se reparte la responsabilidad en cadena cuando interviene un tercero libre? |
| [Raíz de v0.38](../lean/Estudio_v38.lean) | Importaciones y consultas de axiomas |

## Fuentes formales de v0.37

| Archivo | Pregunta |
|---|---|
| [Mayoria](../lean/Estudio_v37/Mayoria.lean) | ¿Qué fallos tienen la unanimidad (veto) y la regla de mayoría (Condorcet y agenda)? |
| [Centralizado](../lean/Estudio_v37/Centralizado.lean) | ¿Cuándo gana la descentralización en asuntos separables, información local y salida? |
| [FalloLocal](../lean/Estudio_v37/FalloLocal.lean) | ¿Dónde falla la descentralización sola ante terceros, bienes compartidos y minorías sin salida? |
| [Subsidiariedad](../lean/Estudio_v37/Subsidiariedad.lean) | ¿Supera la subsidiariedad a ambos extremos y qué ocurre si se corrompe el suelo común? |
| [Raíz de v0.37](../lean/Estudio_v37.lean) | Importaciones y consultas de axiomas |

## Fuentes formales de v0.36

| Archivo | Pregunta |
|---|---|
| [Cuidado](../lean/Estudio_v36/Cuidado.lean) | ¿Estabiliza el cuidado mutuo el pacto de la v0.35 y qué pasa con el cuidado unilateral? |
| [Parcialidad](../lean/Estudio_v36/Parcialidad.lean) | ¿Qué separa el amor selectivo del amor universal ante terceros y empates? |
| [Limites](../lean/Estudio_v36/Limites.lean) | ¿Autoriza el amor el paternalismo o un deber de afecto involuntario? |
| [Propuesta](../lean/Estudio_v36/Propuesta.lean) | ¿Es consistente la propuesta «amor universal bajo justicia (N3–N4)»? |
| [Raíz de v0.36](../lean/Estudio_v36.lean) | Importaciones y consultas de axiomas |

## Fuentes formales de v0.35

| Archivo | Pregunta |
|---|---|
| [Choque](../lean/Estudio_v35/Choque.lean) | ¿Chocan la libertad propia (N3) y «no desperdiciar» con preferencias racionales? |
| [Tolerancia](../lean/Estudio_v35/Tolerancia.lean) | ¿Basta que una sola persona sea tolerante para conciliarlos? |
| [Acuerdo](../lean/Estudio_v35/Acuerdo.lean) | ¿Qué logran el juego de derechos (Nozick) y el pacto libre (N4), y dónde falla el pacto sin vínculo? |
| [Inestable](../lean/Estudio_v35/Inestable.lean) | ¿Choca la propia N3 sin usar «no desperdiciar» cuando las preferencias se invierten según el otro? |
| [Raíz de v0.35](../lean/Estudio_v35.lean) | Importaciones y consultas de axiomas |

## Fuentes formales de v0.34

| Archivo | Pregunta |
|---|---|
| [NoForzar](../lean/Estudio_v34/NoForzar.lean) | ¿Basta no deber obedecer para que esté prohibido forzar? |
| [Simetria](../lean/Estudio_v34/Simetria.lean) | ¿Sobrevive el tirano único con anonimato? ¿Qué precedencia puede desempatar? |
| [Poder](../lean/Estudio_v34/Poder.lean) | ¿Qué añaden «deber implica poder», la aglomeración y la realizabilidad conjunta entre personas? |
| [Nucleo](../lean/Estudio_v34/Nucleo.lean) | ¿Crea deberes el núcleo lógico ampliado y admite reglas consistentes no vacías? |
| [Raíz de v0.34](../lean/Estudio_v34.lean) | Importaciones y consultas de axiomas |

## Fuentes formales de v0.33

| Archivo | Pregunta |
|---|---|
| [Juez](../lean/Estudio_v33/Juez.lean) | ¿Puede juzgarse mejor una propuesta con su propio criterio? |
| [Autoridad](../lean/Estudio_v33/Autoridad.lean) | ¿Qué títulos pueden dar autoridad por sí solos sin contradicción? |
| [Conceptos](../lean/Estudio_v33/Conceptos.lean) | ¿Se contradice tomar imaginar por aprobar, o conocer el mal por cometerlo? |
| [Contenido](../lean/Estudio_v33/Contenido.lean) | ¿Qué deja la coherencia sin decidir? |
| [Raíz de v0.33](../lean/Estudio_v33.lean) | Importaciones y consultas de axiomas |

## Fuentes formales de v0.32

| Archivo | Pregunta |
|---|---|
| [BienConocido](../lean/Estudio_v32/BienConocido.lean) | ¿Qué da y dónde falta el mejor bien conocido? |
| [MenosMalo](../lean/Estudio_v32/MenosMalo.lean) | ¿Cuándo es el menos malo lo mejor conocido? |
| [Objetivo](../lean/Estudio_v32/Objetivo.lean) | ¿Qué tiene de objetivo lo mejor conocido en cada lectura de «conocido»? |
| [Raíz de v0.32](../lean/Estudio_v32.lean) | Importaciones y consultas de axiomas |

## Fuentes formales de v0.31

| Archivo | Pregunta |
|---|---|
| [LoMejor](../lean/Estudio_v31/LoMejor.lean) | ¿Qué da «lo mejor es bueno» en sus tres lecturas? |
| [BuenoMalo](../lean/Estudio_v31/BuenoMalo.lean) | ¿Qué añade «bueno es mejor que malo»? |
| [Absoluto](../lean/Estudio_v31/Absoluto.lean) | ¿Qué da y dónde falla lo mejor en términos absolutos? |
| [Raíz de v0.31](../lean/Estudio_v31.lean) | Importaciones y consultas de axiomas |

## Fuentes formales de v0.30

| Archivo | Pregunta |
|---|---|
| [Bueno](../lean/Estudio_v30/Bueno.lean) | ¿Qué da «bueno es mejor» junto a los axiomas de la v0.29? |
| [Ausencia](../lean/Estudio_v30/Ausencia.lean) | ¿Hace buena la verdad la definición de Brogan? |
| [Indiferente](../lean/Estudio_v30/Indiferente.lean) | ¿Se sigue «bueno es mejor» de la definición de Chisholm y Sosa? |
| [Supremo](../lean/Estudio_v30/Supremo.lean) | ¿Da el axioma un bien supremo? |
| [Raíz de v0.30](../lean/Estudio_v30.lean) | Importaciones y consultas de axiomas |

## Fuentes formales de v0.29

| Archivo | Pregunta |
|---|---|
| [Axiomas](../lean/Estudio_v29/Axiomas.lean) | ¿Qué se sigue de que la verdad exista de forma objetiva y sea mejor? |
| [Promedio](../lean/Estudio_v29/Promedio.lean) | ¿Empeora saber lo que cabe esperar? ¿Puede una hipótesis encajar mejor con todo? |
| [Imponer](../lean/Estudio_v29/Imponer.lean) | ¿Da derecho a imponer la verdad que conocerla sea mejor? |
| [Explicar](../lean/Estudio_v29/Explicar.lean) | ¿Encaja Dios mejor con el bien y el mal objetivos? |
| [Raíz de v0.29](../lean/Estudio_v29.lean) | Importaciones y consultas de axiomas |

## Fuentes formales de v0.28

| Archivo | Pregunta |
|---|---|
| [Validez](../lean/Estudio_v28/Validez.lean) | ¿Hace verdadera su conclusión un razonamiento válido? |
| [Cierre](../lean/Estudio_v28/Cierre.lean) | ¿Sabe la conclusión quien sabe las premisas y deduce bien? |
| [Nuevo](../lean/Estudio_v28/Nuevo.lean) | ¿Da conocimiento nuevo deducir? |
| [Premisas](../lean/Estudio_v28/Premisas.lean) | ¿De dónde salen las primeras premisas y la regla de deducir? |
| [Ignorancia](../lean/Estudio_v28/Ignorancia.lean) | ¿Demuestra algo no poder negarlo? |
| [Moral](../lean/Estudio_v28/Moral.lean) | ¿Se desprende una moral objetiva de un bien objetivo? |
| [Raíz de v0.28](../lean/Estudio_v28.lean) | Importaciones y consultas de axiomas |

## Fuentes formales de v0.27

| Archivo | Pregunta |
|---|---|
| [Mal](../lean/Estudio_v27/Mal.lean) | ¿Contradice el mal a un Dios todopoderoso y bueno? |
| [Omnisciencia](../lean/Estudio_v27/Omnisciencia.lean) | ¿Impide el teorema de Cantor saberlo todo? |
| [Pensar](../lean/Estudio_v27/Pensar.lean) | ¿Basta pensar a Dios para que exista? |
| [Bien](../lean/Estudio_v27/Bien.lean) | ¿Exige la verdad, o el bien, un ser que sea su medida? ¿Depende el bien de lo que Dios aprueba? |
| [Negar](../lean/Estudio_v27/Negar.lean) | ¿Qué negaciones se refutan a sí mismas? |
| [Raíz de v0.27](../lean/Estudio_v27.lean) | Importaciones y consultas de axiomas |

## Fuentes formales de v0.26

| Archivo | Pregunta |
|---|---|
| [Origen](../lean/Estudio_v26/Origen.lean) | ¿Es indicio de la verdad una intuición que sale de un origen que no la sigue? |
| [Acuerdo](../lean/Estudio_v26/Acuerdo.lean) | ¿Cuánto añade que muchas personas coincidan? |
| [Imponerse](../lean/Estudio_v26/Imponerse.lean) | ¿Qué muestra una intuición que va contra el deseo? |
| [Relato](../lean/Estudio_v26/Relato.lean) | ¿Cuánto vale para los demás el relato de una experiencia? |
| [Raíz de v0.26](../lean/Estudio_v26.lean) | Importaciones y consultas de axiomas |

## Fuentes formales de v0.25

| Archivo | Pregunta |
|---|---|
| [Neutral](../lean/Estudio_v25/Neutral.lean) | ¿Decide algún caso aceptar que hay deberes? |
| [Principio](../lean/Estudio_v25/Principio.lean) | ¿Qué contenido tiene el primer principio, hacer el bien y evitar el mal? |
| [Atarse](../lean/Estudio_v25/Atarse.lean) | ¿Ata un deber que uno mismo puede soltar? ¿Y uno que suelta otro o nadie? |
| [Primero](../lean/Estudio_v25/Primero.lean) | ¿Puede el primer deber justificarse con otro? |
| [Nihilismo](../lean/Estudio_v25/Nihilismo.lean) | ¿Puede dejarse fuera el nihilismo al deliberar sin saber? |
| [Raíz de v0.25](../lean/Estudio_v25.lean) | Importaciones y consultas de axiomas |

## Fuentes formales de v0.24

| Archivo | Pregunta |
|---|---|
| [Reglas](../lean/Estudio_v24/Reglas.lean) | ¿Distinguen la suma, no desperdiciar y la vía personal entre devolver y quedárselo? |
| [Exigir](../lean/Estudio_v24/Exigir.lean) | ¿Qué puede exigirse a quien recibe? ¿Qué cambia al aceptar o al usar lo recibido? |
| [Dependencia](../lean/Estudio_v24/Dependencia.lean) | ¿Hace falta un deber previo para confiar? ¿Quién debe cumplir o avisar? ¿Y en la urgencia? |
| [Raíz de v0.24](../lean/Estudio_v24.lean) | Importaciones y consultas de axiomas |

## Fuentes formales de v0.23

| Archivo | Pregunta |
|---|---|
| [Revelado](../lean/Estudio_v23/Revelado.lean) | ¿Cuándo hay un «mejor» detrás de un deber? ¿Es único? ¿Devuelve el mismo deber? |
| [Reglas](../lean/Estudio_v23/Reglas.lean) | ¿Qué «mejor» se lee en la suma, en lo que se garantiza y en no desperdiciar? ¿Y sin saber? |
| [SinMejor](../lean/Estudio_v23/SinMejor.lean) | ¿Hay deberes sin ningún «mejor» detrás? ¿Qué cuestan? |
| [Raíz de v0.23](../lean/Estudio_v23.lean) | Importaciones y consultas de axiomas |

## Fuentes formales de v0.22

| Archivo | Pregunta |
|---|---|
| [Mineros](../lean/Estudio_v22/Mineros.lean) | ¿Puede ser debido un acto que se sabe que no es el mejor? ¿Decide sin saber la regla de no desperdiciar? |
| [Desperdicio](../lean/Estudio_v22/Desperdicio.lean) | ¿Puede cumplirse siempre la regla de no elegir lo que es peor para alguien y mejor para nadie? |
| [Suma](../lean/Estudio_v22/Suma.lean) | ¿Cuándo obligan a ayudar esa regla y la suma? ¿Deja la suma algo por encima del deber? |
| [Estanque](../lean/Estudio_v22/Estanque.lean) | ¿Qué regla obliga en el estanque y no en la granada? ¿Qué tienen en común las tres reglas? |
| [Raíz de v0.22](../lean/Estudio_v22.lean) | Importaciones y consultas de axiomas |

## Fuentes formales de v0.21

| Archivo | Pregunta |
|---|---|
| [Juicio](../lean/Estudio_v21/Juicio.lean) | ¿Qué pierde quien mantiene su preferencia sabiendo toda la verdad? ¿Cuándo obliga a todos los fines saber que otra opción es mejor? |
| [Revision](../lean/Estudio_v21/Revision.lean) | ¿Qué error exige pasar a una opción peor? ¿Qué se sigue de descubrir un error común? |
| [Resolucion](../lean/Estudio_v21/Resolucion.lean) | ¿Puede una regla basada en lo que se siente distinguir la tentación de un cambio real? |
| [Compromiso](../lean/Estudio_v21/Compromiso.lean) | ¿Cuándo aprueban la vía personal y la suma romper una promesa por una opción mejor? |
| [Raíz de v0.21](../lean/Estudio_v21.lean) | Importaciones y consultas de axiomas |

## Fuentes formales de v0.20

| Archivo | Pregunta |
|---|---|
| [Saber](../lean/Estudio_v20/Saber.lean) | ¿Acerca saber más al bien? ¿Puede empeorar una verdad suelta? |
| [Mentira](../lean/Estudio_v20/Mentira.lean) | ¿Decide la mentira por el otro? ¿Qué hacen la verdad, la mentira y el silencio ante un agresor? |
| [Difusion](../lean/Estudio_v20/Difusion.lean) | ¿Cuándo aprueban la vía personal y la suma transmitir un saber? ¿Y si la voluntad no se ve? |
| [Raíz de v0.20](../lean/Estudio_v20.lean) | Importaciones y consultas de axiomas |

## Fuentes formales de v0.19

| Archivo | Pregunta |
|---|---|
| [Poblacion](../lean/Estudio_v19/Poblacion.lean) | ¿Basta la cooperación sin sumar? ¿Qué no ve? |
| [Limite](../lean/Estudio_v19/Limite.lean) | ¿Hasta dónde aprueba crecer cada criterio? ¿Lleva la suma a la conclusión de Parfit? |
| [Neutralidad](../lean/Estudio_v19/Neutralidad.lean) | ¿Puede ser igualdad la neutralidad de añadir a alguien? |
| [Raíz de v0.19](../lean/Estudio_v19.lean) | Importaciones y consultas de axiomas |

## Fuentes formales de v0.18

| Archivo | Pregunta |
|---|---|
| [Saber](../lean/Estudio_v18/Saber.lean) | ¿Qué acepta dar por cierto lo no refutado? ¿Basta superar una prueba? ¿Cuándo es una señal un indicio? |
| [Mentes](../lean/Estudio_v18/Mentes.lean) | ¿Decide la experiencia la propia conciencia y la ajena? |
| [Precaucion](../lean/Estudio_v18/Precaucion.lean) | ¿Qué regla protege a quien quizá siente? ¿Qué dicen cinco puentes en siete casos? |
| [Raíz de v0.18](../lean/Estudio_v18.lean) | Importaciones y consultas de axiomas |

## Fuentes formales de v0.17

| Archivo | Pregunta |
|---|---|
| [Mercado](../lean/Estudio_v17/Mercado.lean) | ¿Qué precio vende más? ¿Se distingue un cártel de un vendedor único por sus efectos? ¿Qué precios permiten inventar? |
| [Pacto](../lean/Estudio_v17/Pacto.lean) | ¿Qué prohíbe el juego limpio? ¿Qué condenan cinco lecturas de la cláusula de la N4 sobre terceros en nueve casos? |
| [Raíz de v0.17](../lean/Estudio_v17.lean) | Importaciones y consultas de axiomas |

## Fuentes formales de v0.16

| Archivo | Pregunta |
|---|---|
| [Menu](../lean/Estudio_v16/Menu.lean) | ¿Cambia algo la clase sin transitividad? ¿Qué cuesta que una muerte larga pase delante de cualquier número de daños menores? |
| [Ejemplo](../lean/Estudio_v16/Ejemplo.lean) | ¿Puede una muerte larga quedar fuera de la suma respetando el juicio de quien sufre? |
| [Probabilidad](../lean/Estudio_v16/Probabilidad.lean) | ¿Qué cuesta valorar la muerte por lo que aumenta el riesgo de que no quede conciencia? |
| [Raíz de v0.16](../lean/Estudio_v16.lean) | Importaciones y consultas de axiomas |

## Fuentes formales de v0.15

| Archivo | Pregunta |
|---|---|
| [Conciencia](../lean/Estudio_v15/Conciencia.lean) | ¿Qué cuesta dar valor propio a que haya conciencia? ¿Se sigue de la conciencia presente que haya existido siempre? |
| [Ejemplo](../lean/Estudio_v15/Ejemplo.lean) | ¿Impide sumar un valor de la muerte que tiende a infinito? ¿Y uno infinito? |
| [Raíz de v0.15](../lean/Estudio_v15.lean) | Importaciones y consultas de axiomas |

## Fuentes formales de v0.14

| Archivo | Pregunta |
|---|---|
| [Muerte](../lean/Estudio_v14/Muerte.lean) | ¿Puede la muerte formar una clase aparte si pesa por el futuro que quita? |
| [Ejemplo](../lean/Estudio_v14/Ejemplo.lean) | ¿Qué cambia si toda muerte pesa más que cualquier daño pasajero? |
| [Raíz de v0.14](../lean/Estudio_v14.lean) | Importaciones y consultas de axiomas |

## Fuentes formales de v0.13

| Archivo | Pregunta |
|---|---|
| [Riesgo](../lean/Estudio_v13/Riesgo.lean) | ¿Cuándo es compatible con la clase el juicio unánime antes del daño? |
| [Ejemplo](../lean/Estudio_v13/Ejemplo.lean) | ¿Qué cambia si se sabe quién morirá? |
| [Raíz de v0.13](../lean/Estudio_v13.lean) | Importaciones y consultas de axiomas |

## Fuentes formales de v0.12

| Archivo | Pregunta |
|---|---|
| [Reparación](../lean/Estudio_v12/Reparacion.lean) | ¿Qué exige la compensación y hasta dónde impide sumar? |
| [Ejemplo](../lean/Estudio_v12/Ejemplo.lean) | ¿Cuánto alcanza con medios limitados y qué pasa si la autonomía no se compensa? |
| [Raíz de v0.12](../lean/Estudio_v12.lean) | Importaciones y consultas de axiomas |

## Fuentes formales de v0.11

| Archivo | Pregunta |
|---|---|
| [Clase](../lean/Estudio_v11/Clase.lean) | ¿Qué exige que una clase impida sumar daños y qué clase alta es la mayor coherente? |
| [Ejemplo](../lean/Estudio_v11/Ejemplo.lean) | ¿Basta clasificar por el bien afectado y qué juicios da la clase sin ciclos? |
| [Raíz de v0.11](../lean/Estudio_v11.lean) | Importaciones y consultas de axiomas |

## Fuentes formales de v0.10

| Archivo | Pregunta |
|---|---|
| [Gravedad](../lean/Estudio_v10/Gravedad.lean) | ¿Qué se sigue sin intercambios entre gravedades, adónde llevan los pequeños pasos y dónde puede estar un escalón? |
| [Regímenes](../lean/Estudio_v10/Regimenes.lean) | ¿Hace falta cada premisa del trilema? |
| [Menú](../lean/Estudio_v10/Menu.lean) | ¿Qué ocurre al elegir cuando la comparación forma un ciclo? |
| [Raíz de v0.10](../lean/Estudio_v10.lean) | Importaciones y consultas de axiomas |

## Fuentes formales de v0.9

| Archivo | Pregunta |
|---|---|
| [Identidad](../lean/Estudio_v09/Identidad.lean) | ¿Lleva a los demás que sólo importe la conexión psicológica (Parfit)? |
| [Publicidad](../lean/Estudio_v09/Publicidad.lean) | ¿Hasta dónde llegan la publicidad normativa, el fundamento de la razón y la interpelación (Nagel, Korsgaard)? |
| [Exigencia](../lean/Estudio_v09/Exigencia.lean) | ¿A qué compromete exigir algo a otro (Darwall)? |
| [Rutas](../lean/Estudio_v09/Rutas.lean) | ¿Pueden cumplirse a la vez varias rutas sin alcanzar a un animal que sufre? |
| [Raíz de v0.9](../lean/Estudio_v09.lean) | Importaciones y consultas de axiomas |

## Fuentes formales de v0.8

| Archivo | Pregunta |
|---|---|
| [Método](../lean/Estudio_v08/Metodo.lean) | ¿Qué forma comparten los resultados de alcance exacto y dónde dejan de aplicarse? |
| [Instancias](../lean/Estudio_v08/Instancias.lean) | ¿Se reobtienen doce teoremas de v0.7 con esa forma común? |
| [Paridad](../lean/Estudio_v08/Paridad.lean) | ¿Tiene la prudencia alguna ventaja formal sobre el altruismo? |
| [Número](../lean/Estudio_v08/Numero.lean) | ¿Qué premisas hacen que cuente el número de personas rescatadas? |
| [Urgencia](../lean/Estudio_v08/Urgencia.lean) | ¿Cuándo puede socorrerse a quien no puede consentir? |
| [Silencio](../lean/Estudio_v08/Silencio.lean) | ¿Cuándo vale callar como aceptar? |
| [Previsión](../lean/Estudio_v08/Prevision.lean) | ¿Cuándo obliga prever un conflicto a actuar a tiempo? |
| [Mal menor](../lean/Estudio_v08/MalMenor.lean) | ¿Basta la posibilidad de empeorar y qué riesgo de error queda? |
| [Imaginario](../lean/Estudio_v08/Imaginario.lean) | ¿Cambia algo contemplar lo que un acto enseña a los demás? |
| [Raíz de v0.8](../lean/Estudio_v08.lean) | Importaciones y consultas de axiomas |

## Fuentes formales de v0.7

| Archivo | Pregunta |
|---|---|
| [Fundamentos](../lean/Estudio_v07/Fundamentos.lean) | ¿Qué permite inferir un hecho descriptivo? |
| [Simetría](../lean/Estudio_v07/Simetria.lean) | ¿Qué razones alcanzan a otras personas bajo permutación de identidades? |
| [Aprendizaje](../lean/Estudio_v07/Aprendizaje.lean) | ¿Cuándo una señal basta para juzgar y cuándo converge la revisión? |
| [Juegos](../lean/Estudio_v07/Juegos.lean) | ¿Quién gana y quién soporta las cargas de un equilibrio por etapas? |
| [Ideales](../lean/Estudio_v07/Ideales.lean) | ¿Cuándo existe o se alcanza un perfil superior en todos los criterios? |
| [Auxilio](../lean/Estudio_v07/Auxilio.lean) | ¿Cuándo debe el testigo prestar o procurar ayuda y cómo se resuelven dos rescates incompatibles? |
| [Derecho](../lean/Estudio_v07/Derecho.lean) | ¿Qué se sigue del derecho a la vida, de una promesa y de un título de autoridad? |
| [No agresión](../lean/Estudio_v07/NoAgresion.lean) | ¿Cuándo puede acreditarse una mejora y qué poder de decisión excluye la imposición unilateral? [Análisis de P1–P14 y C1–C7](estudio_v07.md#el-principio-de-no-agresión-y-la-autonomía-racional-finita) |
| [Raíz de v0.7](../lean/Estudio_v07.lean) | Importaciones y consultas de axiomas |

## Fuentes formales de v0.6

| Archivo | Contenido |
|---|---|
| [Razon](../lean/Estudio_v06/Razon.lean) | Coherencia, preferencias, renuncia voluntaria al bienestar propio y fundamento de una pretensión |
| [Anticipacion](../lean/Estudio_v06/Anticipacion.lean) | Miedo presente, autoría y anticipación empática de las consecuencias de omitir el socorro |
| [Prudencia](../lean/Estudio_v06/Prudencia.lean) | Dominancia bajo incertidumbre, política por señal, coste y corrección |
| [Juegos](../lean/Estudio_v06/Juegos.lean) | Desviaciones, juegos condicionados, dinámica y daños por persona y periodo |
| [Justicia](../lean/Estudio_v06/Justicia.lean) | Frontera admisible, consentimiento, deberes dirigidos, no agresión, auxilio restaurador, solidaridad y límites de la potestad sancionadora |
| [Acuerdos](../lean/Estudio_v06/Acuerdos.lean) | Consentimiento bilateral, incentivos antes y después de contratar, deuda, salida con preaviso y juicio anticipado |
| [Autoridad moral](../lean/Estudio_v06/AutoridadMoral.lean) | Integridad acreditada, confianza revisable y límites de la potestad |
| [Raíz de la biblioteca](../lean/Estudio_v06.lean) | Importaciones y consultas de axiomas |
